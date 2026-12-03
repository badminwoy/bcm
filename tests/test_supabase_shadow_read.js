'use strict';
const assert = require('assert');
const fs = require('fs');
const vm = require('vm');
const source = fs.readFileSync(__dirname + '/../Code.gs', 'utf8');
const sandbox = {
  PropertiesService: { getScriptProperties: () => ({ getProperty: key => ({
    SUPABASE_URL: 'https://demo-project.supabase.co',
    SUPABASE_SECRET_KEY: 'sb_secret_test_only_not_real'
  }[key] || '') }) },
  UrlFetchApp: { fetch: () => { throw new Error('UrlFetchApp mock not configured'); } },
  Date, Math, Number, String, Object, Array, JSON, RegExp, Error, Set, Map,
  Utilities: { newBlob: value => ({ getDataAsString: () => String(value) }), base64DecodeWebSafe: value => Buffer.from(value, 'base64url') }
};
vm.createContext(sandbox);
vm.runInContext(source, sandbox, { filename: 'Code.gs' });

let passed = 0;
function test(name, fn) { fn(); passed++; console.log('PASS ' + name); }
function response(status, headers) {
  return { getResponseCode: () => status, getAllHeaders: () => headers || {}, getHeaders: () => headers || {} };
}
let lastRequest = null;
sandbox.UrlFetchApp.fetch = (url, options) => {
  lastRequest = { url, options };
  return response(200, { 'Content-Range': '*/14' });
};

// Use the actual helpers from the source, with only Apps Script network/property services mocked.
test('exact count succeeds without returning rows', () => {
  const result = sandbox.supabaseReadOnlyMembersCount_();
  assert.equal(result.status, 'PASS');
  assert.equal(result.memberCount, 14);
  assert.equal(result.rowsReturned, 0);
  assert.match(lastRequest.url, /\/rest\/v1\/members\?select=id&limit=0$/);
  assert.equal(lastRequest.options.method, 'get');
  assert.equal(lastRequest.options.headers.Prefer, 'count=exact');
  assert.equal(lastRequest.options.headers.apikey, 'sb_secret_test_only_not_real');
  assert.equal(lastRequest.options.headers.Authorization, undefined);
});

test('206 partial response count metadata is accepted', () => {
  sandbox.UrlFetchApp.fetch = () => response(206, { 'content-range': '0-0/9' });
  const result = sandbox.supabaseReadOnlyMembersCount_();
  assert.equal(result.status, 'PASS');
  assert.equal(result.memberCount, 9);
});

test('empty Supabase table parses as zero', () => {
  sandbox.UrlFetchApp.fetch = () => response(200, { 'Content-Range': '*/0' });
  const result = sandbox.supabaseReadOnlyMembersCount_();
  assert.equal(result.status, 'PASS');
  assert.equal(result.memberCount, 0);
});

test('missing Content-Range does not claim count success', () => {
  sandbox.UrlFetchApp.fetch = () => response(200, { 'Content-Type': 'application/json' });
  assert.equal(sandbox.supabaseReadOnlyMembersCount_().status, 'WARNING');
});

test('malformed Content-Range does not claim count success', () => {
  sandbox.UrlFetchApp.fetch = () => response(200, { 'Content-Range': '*/unknown' });
  assert.equal(sandbox.supabaseReadOnlyMembersCount_().status, 'WARNING');
});

test('401/403 is a configuration or permission failure', () => {
  sandbox.UrlFetchApp.fetch = () => response(403, {});
  assert.equal(sandbox.supabaseReadOnlyMembersCount_().status, 'FAIL');
});

test('404 is reported as a missing Data API resource', () => {
  sandbox.UrlFetchApp.fetch = () => response(404, {});
  assert.equal(sandbox.supabaseReadOnlyMembersCount_().status, 'FAIL');
});

test('429/5xx is a recoverable warning', () => {
  sandbox.UrlFetchApp.fetch = () => response(503, {});
  assert.equal(sandbox.supabaseReadOnlyMembersCount_().status, 'WARNING');
});

test('network error is isolated as warning', () => {
  sandbox.UrlFetchApp.fetch = () => { throw new Error('mock network failure'); };
  const result = sandbox.supabaseReadOnlyMembersCount_();
  assert.equal(result.status, 'WARNING');
  assert.match(result.technicalDetail, /mock network failure/);
});

test('pre-migration empty Supabase is INFO, not warning', () => {
  const result = sandbox.buildSupabaseMembersShadowResult_(14, { status:'PASS', memberCount:0 });
  assert.equal(result.status, 'INFO');
  assert.equal(result.sheetCount, 14);
  assert.equal(result.supabaseCount, 0);
  assert.equal(result.rowsCompared, 0);
});

test('equal row counts are PASS with explicit count-only caveat', () => {
  const result = sandbox.buildSupabaseMembersShadowResult_(14, { status:'PASS', memberCount:14 });
  assert.equal(result.status, 'PASS');
  assert.match(result.message, /count-only validation/);
});

test('unexplained row count difference is WARNING', () => {
  const result = sandbox.buildSupabaseMembersShadowResult_(14, { status:'PASS', memberCount:12 });
  assert.equal(result.status, 'WARNING');
  assert.match(result.message, /Do not switch the production data source/);
});

test('unavailable Supabase count is not reported as PASS', () => {
  const result = sandbox.buildSupabaseMembersShadowResult_(14, { status:'FAIL', memberCount:null });
  assert.equal(result.status, 'FAIL');
  assert.equal(result.supabaseCount, null);
});

test('unavailable Sheets count is SKIPPED', () => {
  const result = sandbox.buildSupabaseMembersShadowResult_(null, { status:'PASS', memberCount:0 });
  assert.equal(result.status, 'SKIPPED');
});

test('missing Script Properties skips safely without a network request', () => {
  const original = sandbox.PropertiesService;
  sandbox.PropertiesService = { getScriptProperties: () => ({ getProperty: () => '' }) };
  const result = sandbox.supabaseReadOnlyMembersCount_();
  assert.equal(result.status, 'SKIPPED');
  sandbox.PropertiesService = original;
});

test('diagnostics result does not include secret key', () => {
  sandbox.UrlFetchApp.fetch = () => response(200, { 'Content-Range': '*/14' });
  const resultText = JSON.stringify(sandbox.supabaseReadOnlyMembersCount_());
  assert.equal(resultText.includes('sb_secret_test_only_not_real'), false);
});

test('legacy connectivity function delegates to the new safe count probe', () => {
  sandbox.UrlFetchApp.fetch = () => response(200, { 'Content-Range': '*/3' });
  const result = sandbox.supabaseReadOnlyConnectionCheck_();
  assert.equal(result.status, 'PASS');
  assert.equal(result.memberCount, 3);
});

console.log(`\n${passed} Supabase shadow-read assertions passed.`);
