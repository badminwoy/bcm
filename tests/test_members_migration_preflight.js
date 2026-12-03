const nativeAssert = require('assert');
let assertionCount = 0;
const assert = new Proxy(nativeAssert,{get(target,key){const value=target[key];return typeof value==='function'?function(...args){assertionCount++;return value.apply(target,args);}:value;}});
const fs = require('fs');
const vm = require('vm');
const crypto = require('crypto');
const path = require('path');
const source = fs.readFileSync(path.join(__dirname, '..', 'Code.gs'), 'utf8');
const props = {BWY_PIN_PEPPER:'test-pin-pepper', SUPABASE_URL:'https://test-project.supabase.co', SUPABASE_SECRET_KEY:'sb_secret_test_only'};
let fixtureHeaders = ['MemberID','Name','Username','Email','Phone','JoinDate','Status','Role','PIN','Notes','ProfilePicture','GearRacketBrand','GearRacketModel','GearShoeBrand','GearShoeModel'];
let fixtureRows = [];
let targetCount = 0;
let targetStatus = 'PASS';
let sourceSheetExists = true;
let fixtureBlankHeaderData = false;
let adminAllowed = true;
const sandbox = {
  console, Date, JSON, Math, Number, String, Object, Array, Map, Set, RegExp, Error,
  PropertiesService:{getScriptProperties:()=>({getProperty:k=>props[k]||''})},
  Utilities:{Charset:{UTF_8:'UTF-8'},computeHmacSha256Signature:(payload,key)=>Array.from(crypto.createHmac('sha256',key).update(payload).digest())},
  APP:null
};
vm.createContext(sandbox);
vm.runInContext(source, sandbox, {filename:'Code.gs'});
sandbox.requireAdmin_ = token => { if(!adminAllowed || token!=='admin') throw new Error('ADMIN_REQUIRED'); return {role:'ADMIN'}; };
sandbox.getSS_ = () => ({getSheetByName:name=>name==='Members'&&sourceSheetExists?({getLastRow:()=>2,getLastColumn:()=>fixtureHeaders.length,getRange:(row)=>({getValues:()=>row===1?[fixtureHeaders]:[fixtureHeaders.map((h,i)=>!String(h||'').trim()&&fixtureBlankHeaderData&&i===fixtureHeaders.length-1?'UNMAPPED DATA':'')]})}):null});
sandbox.readDiagnosticObjects_ = () => fixtureRows;
sandbox.readMembersMigrationSourceRows_ = () => fixtureRows;
sandbox.canonicalHeader_ = (_sheet,h)=>fixtureHeaders.includes(String(h))?String(h):String(h);
sandbox.normalizeId_ = v=>v==null?'':String(v).trim();
sandbox.normalizePin_ = v=>typeof v==='number'?String(v).padStart(6,'0'):String(v==null?'':v).trim();
sandbox.isHashedPin_ = v=>/^(?:SHA256|HMACSHA256)\$[^$]+\$[^$]+$/.test(String(v||''));
sandbox.getSupabaseBackendConfig_ = ()=>({configured:true,secretKey:props.SUPABASE_SECRET_KEY});
sandbox.supabaseReadOnlyMembersCount_ = ()=>({status:targetStatus,memberCount:targetStatus==='PASS'?targetCount:null,httpStatus:targetStatus==='PASS'?200:503});
const clone = value=>JSON.parse(JSON.stringify(value));
const valid = [
 {MemberID:'M-001',Name:'PRIVATE NAME ONE',Username:'private-user-one',Email:'private1@example.test',Phone:'123456789',JoinDate:'2025-01-01',Status:'ACTIVE',Role:'ADMIN',PIN:'HMACSHA256$'+'a'.repeat(64)+'$'+'a'.repeat(43),Notes:'PRIVATE NOTE',ProfilePicture:'private-url',GearRacketBrand:'X',GearRacketModel:'Y',GearShoeBrand:'Z',GearShoeModel:'Q'},
 {MemberID:'M-002',Name:'PRIVATE NAME TWO',Username:'private-user-two',Email:'private2@example.test',Phone:'987654321',JoinDate:'2025-02-01',Status:'ACTIVE',Role:'MEMBER',PIN:'123456',Notes:'PRIVATE NOTE 2',ProfilePicture:'',GearRacketBrand:'',GearRacketModel:'',GearShoeBrand:'',GearShoeModel:''}
];
function run(rows=valid,count=0){fixtureRows=clone(rows);targetCount=count;targetStatus='PASS';fixtureBlankHeaderData=false;fixtureHeaders=['MemberID','Name','Username','Email','Phone','JoinDate','Status','Role','PIN','Notes','ProfilePicture','GearRacketBrand','GearRacketModel','GearShoeBrand','GearShoeModel'];sourceSheetExists=true;return sandbox.buildMembersMigrationPreflight_();}
let p=run();
assert.strictEqual(p.status,'READY');assert.strictEqual(p.preflightReady,true);assert.strictEqual(p.candidateRows,2);assert.strictEqual(p.writesPerformed,0);assert.strictEqual(p.recordsReturnedToClient,0);
assert.ok(p.fingerprint.length===64);assert.ok(!JSON.stringify(p).includes('PRIVATE NAME'));assert.ok(!JSON.stringify(p).includes('private1@example.test'));assert.ok(!JSON.stringify(p).includes('123456'));
let api=sandbox.apiAdminPreviewMembersMigration('admin');assert.strictEqual(api.success,true);assert.strictEqual(api.preview.status,'READY');assert.ok(!JSON.stringify(api).includes('PRIVATE NOTE'));
p=run([{...valid[0],MemberID:''}]);assert.strictEqual(p.status,'BLOCKED');assert.strictEqual(p.missingMemberIdRows,1);
p=run([valid[0],{...valid[1],MemberID:'M-001'}]);assert.strictEqual(p.status,'BLOCKED');assert.strictEqual(p.duplicateMemberIdGroups,1);
p=run([valid[0],{...valid[1],Username:'private-user-one'}]);assert.strictEqual(p.status,'BLOCKED');assert.strictEqual(p.duplicateActiveUsernameGroups,1);
p=run([valid[0],{...valid[1],Email:'private1@example.test'}]);assert.strictEqual(p.status,'BLOCKED');assert.strictEqual(p.duplicateActiveEmailGroups,1);
p=run([valid[0],{...valid[1],PIN:'not-a-pin'}]);assert.strictEqual(p.status,'BLOCKED');assert.strictEqual(p.invalidPinRows,1);
p=run(valid,2);assert.strictEqual(p.status,'BLOCKED');assert.ok(p.blockers.some(x=>x.includes('already contains 2')));
p=run([],0);assert.strictEqual(p.status,'BLOCKED');
p=run();fixtureHeaders=fixtureHeaders.filter(x=>x!=='Notes');p=sandbox.buildMembersMigrationPreflight_();assert.strictEqual(p.status,'BLOCKED');assert.ok(p.missingHeaders.includes('Notes'));
p=run();fixtureHeaders.push('LegacyCustomColumn');p=sandbox.buildMembersMigrationPreflight_();assert.strictEqual(p.status,'BLOCKED');assert.ok(p.unexpectedHeaders.includes('LegacyCustomColumn'));
p=run();fixtureHeaders.push('MemberID');p=sandbox.buildMembersMigrationPreflight_();assert.strictEqual(p.status,'BLOCKED');assert.ok(p.duplicateCanonicalHeaders.includes('MemberID'));
p=run();fixtureHeaders.push('');fixtureBlankHeaderData=true;p=sandbox.buildMembersMigrationPreflight_();assert.strictEqual(p.status,'BLOCKED');assert.strictEqual(p.blankHeaderDataCells,1);
p=run([{...valid[0],Username:'',Email:''}]);assert.strictEqual(p.status,'BLOCKED');assert.strictEqual(p.activeRowsMissingLoginIdentifier,1);
p=run([{...valid[0],PIN:''}]);assert.strictEqual(p.status,'BLOCKED');assert.strictEqual(p.activeRowsMissingPin,1);
props.BWY_PIN_PEPPER='';p=run([valid[0]]);assert.strictEqual(p.status,'BLOCKED');assert.ok(p.blockers.some(x=>x.includes('BWY_PIN_PEPPER')));props.BWY_PIN_PEPPER='test-pin-pepper';
p=run();targetStatus='WARNING';p=sandbox.buildMembersMigrationPreflight_();assert.strictEqual(p.status,'BLOCKED');assert.ok(p.blockers.some(x=>x.includes('exact member count is unavailable')));
p=run([{...valid[0],PIN:'123456'}]);assert.strictEqual(p.status,'READY');assert.strictEqual(p.legacyPlaintextPinRows,1);assert.ok(p.warnings.some(x=>x.includes('re-hashed server-side')));
adminAllowed=false;assert.throws(()=>sandbox.apiAdminPreviewMembersMigration('member'),/ADMIN_REQUIRED/);adminAllowed=true;
console.log('PASS: '+assertionCount+' Members migration preflight assertions');
