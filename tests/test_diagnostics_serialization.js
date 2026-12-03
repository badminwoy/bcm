/* Regression tests for the Diagnostics RPC payload contract (Node.js, no live services). */
const fs = require('fs');
const path = require('path');
const vm = require('vm');
const root = path.resolve(__dirname, '..');
const source = fs.readFileSync(path.join(root, 'Code.gs'), 'utf8');
const clientSource = fs.readFileSync(path.join(root, 'client.html'), 'utf8');

function extractBetween(text, startMarker, endMarker) {
  const start = text.indexOf(startMarker);
  const end = text.indexOf(endMarker, start + startMarker.length);
  if (start < 0 || end < 0) throw new Error('Could not locate source block: ' + startMarker);
  return text.slice(start, end);
}
function assert(condition, label) {
  if (!condition) throw new Error('FAIL: ' + label);
  console.log('PASS: ' + label);
}

const backendBlock = extractBetween(
  source,
  'function readSystemErrorDiagnostics_(spreadsheet)',
  'function apiAdminGetSystemHealth(token)'
);
const backendContext = {
  Date, String, Number, Object, Array, JSON, Math, isFinite, console,
  canonicalHeader_: (_sheetName, header) => String(header)
};
vm.createContext(backendContext);
vm.runInContext(backendBlock, backendContext);

const date = new Date('2026-12-03T10:20:30.000Z');
const nested = backendContext.diagnosticsRpcSafeValue_({
  when: date,
  rows: [{ createdAt: date }],
  bad: Infinity,
  omit: undefined
});
assert(nested.when === '2026-12-03T10:20:30.000Z', 'nested Date becomes an ISO string');
assert(nested.rows[0].createdAt === '2026-12-03T10:20:30.000Z', 'Date inside nested arrays becomes an ISO string');
assert(nested.bad === null, 'non-finite numbers become null');
assert(!Object.prototype.hasOwnProperty.call(nested, 'omit'), 'undefined object properties are omitted');
const circular = {}; circular.self = circular;
assert(backendContext.diagnosticsRpcSafeValue_(circular).self === '[Circular]', 'circular references are made RPC-safe');

const now = new Date();
const headers = ['ErrorID', 'DateTime', 'Stage', 'Message', 'Stack', 'Build', 'Source', 'UserID', 'Page', 'UserAgent'];
const values = ['ERR-1', now, 'TEST', 'test error', '', '26.52.5', 'SERVER', '', 'admin', ''];
const sheet = {
  getLastRow: () => 2,
  getLastColumn: () => headers.length,
  getRange: (row, col, _count, width) => ({
    getValues: () => row === 1 ? [headers] : [values.slice(col - 1, col - 1 + (width || 1))],
    getDisplayValues: () => row === 1 ? [headers] : [[String(values[col - 1] || '')]]
  })
};
const result = backendContext.readSystemErrorDiagnostics_({ getSheetByName: () => sheet });
assert(typeof result.recentRows[0].dateTime === 'string', 'SystemErrors DateTime is normalized before RPC response');
assert(!Number.isNaN(Date.parse(result.recentRows[0].dateTime)), 'normalized SystemErrors timestamp remains parseable');

const frontendBlock = extractBetween(
  clientSource,
  'function normalizeAdminSystemHealthResponse_(result)',
  'async function runAdminOperationsReadiness_()'
);
const frontendContext = { JSON, Object, Array, Error, String, console };
vm.createContext(frontendContext);
vm.runInContext(frontendBlock, frontendContext);
const normalize = frontendContext.normalizeAdminSystemHealthResponse_;
const sampleHealth = { status: 'HEALTHY', diagnosticChecks: [{ status: 'PASS' }] };
assert(normalize({ success: true, health: sampleHealth }).status === 'HEALTHY', 'canonical server envelope is accepted');
assert(normalize(sampleHealth).status === 'HEALTHY', 'legacy direct health payload is accepted safely');
assert(normalize(JSON.stringify({ success: true, health: sampleHealth })).status === 'HEALTHY', 'JSON-string health envelope is parsed');
let mismatch = false;
try { normalize({ ok: true, data: {} }); } catch (error) { mismatch = /contract mismatch/i.test(error.message); }
assert(mismatch, 'unexpected payload receives an actionable contract-mismatch error');

console.log('All Diagnostics serialization regression tests passed.');
