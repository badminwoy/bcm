const nativeAssert = require('assert');
let assertionCount = 0;
const assert = new Proxy(nativeAssert,{get(target,key){const value=target[key];return typeof value==='function'?function(...args){assertionCount++;return value.apply(target,args);}:value;}});
const fs = require('fs');
const vm = require('vm');
const crypto = require('crypto');
const path = require('path');
const source = fs.readFileSync(path.join(__dirname, '..', 'Code.gs'),'utf8');
const props = {BWY_PIN_PEPPER:'test-existing-bwy-pin-pepper',SUPABASE_URL:'https://test-project.supabase.co',SUPABASE_SECRET_KEY:'sb_secret_test_only'};
const fields=['MemberID','Name','Username','Email','Phone','JoinDate','Status','Role','PIN','Notes','ProfilePicture','GearRacketBrand','GearRacketModel','GearShoeBrand','GearShoeModel'];
let fixtureRows=[];
let targetRows=new Map();
let adminAllowed=true;
let backupCalls=0;
let failAfterCommitOnce=false;
let targetReadbackMismatch=false;
let sourceSheetExists=true;
let backupFails=false;
let backupUnverified=false;
let backupRows=[];
let backupHeaders=[];
let countUnavailable=false;
const utf8='utf8';
function bytes(input){return Buffer.isBuffer(input)?input:Buffer.from(String(input),utf8)}
function web64(input){return Buffer.from(input).toString('base64').replace(/=/g,'').replace(/\+/g,'-').replace(/\//g,'_')}
function response(status, body, headers={}){return {getResponseCode:()=>status,getContentText:()=>typeof body==='string'?body:JSON.stringify(body),getAllHeaders:()=>headers,getHeaders:()=>headers}}
const clone = value => JSON.parse(JSON.stringify(value));
const sandbox={
  console,Date,JSON,Math,Number,String,Object,Array,Map,Set,RegExp,Error,Uint8Array,
  PropertiesService:{getScriptProperties:()=>({getProperty:k=>props[k]||null,setProperty:(k,v)=>{props[k]=String(v)},deleteProperty:k=>{delete props[k]},setProperties:o=>Object.keys(o).forEach(k=>props[k]=String(o[k]))})},
  Utilities:{
    Charset:{UTF_8:'UTF-8'},DigestAlgorithm:{SHA_256:'SHA-256'},
    computeDigest:(_alg,payload)=>Array.from(crypto.createHash('sha256').update(bytes(payload)).digest()).map(v=>v>127?v-256:v),
    computeHmacSha256Signature:(payload,key)=>Array.from(crypto.createHmac('sha256',bytes(key)).update(bytes(payload)).digest()).map(v=>v>127?v-256:v),
    base64EncodeWebSafe:input=>web64(Buffer.from(input.map(v=>(Number(v)+256)&255))),
    formatDate:(date,_tz,fmt)=>fmt==='yyyy-MM-dd'?date.toISOString().slice(0,10):date.toISOString(),
    getUuid:()=>crypto.randomUUID()
  },
  LockService:{getScriptLock:()=>({tryLock:()=>true,waitLock:()=>true,releaseLock:()=>{}})},
  SpreadsheetApp:{openById:id=>({getId:()=>String(id),getName:()=> 'BADMINWOY Verified Snapshot',getSpreadsheetTimeZone:()=> 'Asia/Jakarta',__rows:clone(backupRows),getSheetByName:name=>name==='Members'?({getLastRow:()=>backupRows.length+1,getLastColumn:()=>backupHeaders.length,getRange:(row)=>({getValues:()=>row===1?[backupHeaders]:backupRows.map(record=>backupHeaders.map(header=>record[header]??''))})}):null})},
  UrlFetchApp:{fetch:(url,options={})=>{
    if(String(options.method||'get').toLowerCase()==='post'){
      const body=JSON.parse(options.payload);
      body.forEach(row=>targetRows.set(row.id,JSON.parse(JSON.stringify(row))));
      if(failAfterCommitOnce){failAfterCommitOnce=false;return response(503,{message:'simulated response lost'});}
      return response(201,'');
    }
    const u=new URL(url);
    const idsMatch=u.search.match(/[?&]id=in\.\(([^)]*)\)/);
    if(idsMatch){
      const ids=idsMatch[1].split(',');
      let rows=ids.map(id=>targetRows.get(id)).filter(Boolean).map(x=>JSON.parse(JSON.stringify(x)));
      if(targetReadbackMismatch&&rows.length)rows[0].Name='MISMATCHED_PRIVATE_VALUE';
      return response(200,rows);
    }
    return response(404,{message:'unexpected test GET'});
  }}
};
vm.createContext(sandbox);
vm.runInContext(source,sandbox,{filename:'Code.gs'});
sandbox.requireAdmin_=token=>{if(!adminAllowed||token!=='admin')throw new Error('ADMIN_REQUIRED');return {role:'ADMIN',memberId:'ADMIN-01'};};
sandbox.getSS_=()=>({getId:()=> 'test-spreadsheet-id',getName:()=> 'BADMINWOY Test Club',getSpreadsheetTimeZone:()=> 'Asia/Jakarta',__rows:fixtureRows,getSheetByName:name=>name==='Members'&&sourceSheetExists?({getLastRow:()=>fixtureRows.length+1,getLastColumn:()=>fields.length,getRange:()=>({getValues:()=>[fields]})}):null});
sandbox.readDiagnosticObjects_=()=>fixtureRows;
sandbox.readMembersMigrationSourceRows_=(spreadsheet)=>spreadsheet&&Array.isArray(spreadsheet.__rows)?spreadsheet.__rows:fixtureRows;
sandbox.getSupabaseBackendConfig_=()=>({configured:true,url:'https://test-project.supabase.co',secretKey:props.SUPABASE_SECRET_KEY,keyType:'secret'});
sandbox.supabaseReadOnlyMembersCount_=()=>({status:countUnavailable?'WARNING':'PASS',memberCount:countUnavailable?null:targetRows.size,httpStatus:countUnavailable?503:200,checkedAt:new Date().toISOString()});
sandbox.createBadminwoyBackup_=()=>{backupCalls++;if(backupFails)throw new Error('simulated backup failure');backupRows=clone(fixtureRows);backupHeaders=fields.slice();return {id:'backup-1',name:'CLUBDB_BACKUP_TEST_PRE_MEMBERS_MIGRATION',createdAt:new Date().toISOString(),verified:!backupUnverified};};
function validHmacPin(memberId){const salt='a'.repeat(64);const digest=web64(crypto.createHmac('sha256',props.BWY_PIN_PEPPER).update(salt+':123456').digest());return 'HMACSHA256$'+salt+'$'+digest;}
function row(i,pin){return {MemberID:'M-'+String(i).padStart(3,'0'),Name:'PRIVATE NAME '+i,Username:'privateuser'+i,Email:'private'+i+'@example.test',Phone:'0812345'+String(i).padStart(4,'0'),JoinDate:'2025-01-01',Status:'ACTIVE',Role:i===1?'ADMIN':'MEMBER',PIN:pin===undefined?'123456':pin,Notes:'PRIVATE NOTES '+i,ProfilePicture:'https://example.test/private-'+i+'.jpg',GearRacketBrand:'BRAND',GearRacketModel:'MODEL',GearShoeBrand:'SHOE',GearShoeModel:'SHOE MODEL'};}
function reset(count=27){if(sandbox.membersMigrationStatePropertyKey_)delete props[sandbox.membersMigrationStatePropertyKey_()];fixtureRows=Array.from({length:count},(_,i)=>row(i+1,i===0?validHmacPin('M-001'):'123456'));targetRows=new Map();adminAllowed=true;backupCalls=0;failAfterCommitOnce=false;targetReadbackMismatch=false;sourceSheetExists=true;backupFails=false;backupUnverified=false;backupRows=[];backupHeaders=fields.slice();countUnavailable=false;}
function preview(){return sandbox.buildMembersMigrationPreflight_();}
function apiCall(name,...args){return sandbox[name](...args,'admin');}
reset(27);
let p=preview();
assert.strictEqual(p.status,'READY');assert.strictEqual(p.candidateRows,27);assert.strictEqual(p.legacyPlaintextPinRows,26);
assert.ok(!JSON.stringify(p).includes('PRIVATE NAME'));
assert.throws(()=>sandbox.apiAdminStartMembersMigration('IMPORT MEMBERS',p.fingerprint,'member'),/ADMIN_REQUIRED/);
assert.throws(()=>apiCall('apiAdminStartMembersMigration','wrong',p.fingerprint),/confirmation/i);
assert.throws(()=>apiCall('apiAdminStartMembersMigration','IMPORT MEMBERS','0'.repeat(64)),/no longer matches|blocker/i);
backupFails=true;
assert.throws(()=>apiCall('apiAdminStartMembersMigration','IMPORT MEMBERS',p.fingerprint),/backup failure/i);
assert.strictEqual(targetRows.size,0,'backup failure must not write Supabase');
backupFails=false;
backupUnverified=true;
assert.throws(()=>apiCall('apiAdminStartMembersMigration','IMPORT MEMBERS',p.fingerprint),/did not return a verified snapshot/i);
assert.strictEqual(targetRows.size,0,'unverified backup must prevent a migration start');
backupUnverified=false;
let started=apiCall('apiAdminStartMembersMigration','IMPORT MEMBERS',p.fingerprint);
assert.strictEqual(started.success,true);assert.strictEqual(started.migration.status,'IN_PROGRESS');assert.strictEqual(started.migration.processedRows,0);assert.strictEqual(backupCalls,3,'failed, unverified and successful backup attempts are isolated');
assert.ok(started.migration.backupName.includes('PRE_MEMBERS_MIGRATION'));
let stateRaw=Object.keys(props).filter(k=>k.startsWith('BWY_MEMBERS_MIGRATION_V1_')).map(k=>props[k]).join('');
assert.ok(!stateRaw.includes('PRIVATE NAME'));assert.ok(!stateRaw.includes('private1@example.test'));assert.ok(!stateRaw.includes('123456'));
adminAllowed=false;assert.throws(()=>sandbox.apiAdminRunMembersMigrationBatch(started.migration.runId,'member'),/ADMIN_REQUIRED/);adminAllowed=true;
let batch1=apiCall('apiAdminRunMembersMigrationBatch',started.migration.runId);
assert.strictEqual(batch1.migration.processedRows,25);assert.strictEqual(batch1.migration.status,'IN_PROGRESS');assert.strictEqual(targetRows.size,25);assert.strictEqual(batch1.migration.lastBatchVerified,true);
assert.ok(!JSON.stringify(batch1).includes('PRIVATE NAME'));assert.ok(!JSON.stringify(batch1).includes('private1@example.test'));assert.ok(!JSON.stringify(batch1).includes('123456'));
const importedFirst=Array.from(targetRows.values()).find(x=>x.MemberID==='M-001');
assert.ok(importedFirst.PIN.startsWith('HMACSHA256$'),'existing HMAC PIN should be preserved');
const importedSecond=Array.from(targetRows.values()).find(x=>x.MemberID==='M-002');
assert.ok(importedSecond.PIN.startsWith('HMACSHA256$'),'legacy plaintext PIN must be re-hashed server-side');
assert.notStrictEqual(importedSecond.PIN,'123456');
assert.strictEqual(sandbox.verifyPin_(importedSecond.PIN,'123456'),true,'new HMAC hash must remain login-compatible');
let batch2=apiCall('apiAdminRunMembersMigrationBatch',started.migration.runId);
assert.strictEqual(batch2.migration.processedRows,27);assert.strictEqual(batch2.migration.status,'COMPLETED');assert.strictEqual(batch2.migration.progressPercent,100);assert.strictEqual(targetRows.size,27);
let status=apiCall('apiAdminGetMembersMigrationStatus');assert.strictEqual(status.migration.status,'COMPLETED');
// An uncertain POST response is retried against deterministic UUIDs and stable PIN salt.
reset(2);p=preview();started=apiCall('apiAdminStartMembersMigration','IMPORT MEMBERS',p.fingerprint);failAfterCommitOnce=true;
let paused=apiCall('apiAdminRunMembersMigrationBatch',started.migration.runId);
assert.strictEqual(paused.migration.status,'PAUSED_RETRYABLE');assert.strictEqual(targetRows.size,2,'simulated network response loss occurs after commit');
let resumed=apiCall('apiAdminRunMembersMigrationBatch',started.migration.runId);
assert.strictEqual(resumed.migration.status,'COMPLETED');assert.strictEqual(targetRows.size,2,'retry must not duplicate rows');
// A source edit after one verified batch pauses the next batch before writing.
reset(27);p=preview();started=apiCall('apiAdminStartMembersMigration','IMPORT MEMBERS',p.fingerprint);batch1=apiCall('apiAdminRunMembersMigrationBatch',started.migration.runId);fixtureRows[26].Name='CHANGED AFTER MIGRATION START';
paused=apiCall('apiAdminRunMembersMigrationBatch',started.migration.runId);
assert.strictEqual(paused.migration.status,'PAUSED_SOURCE_CHANGED');assert.strictEqual(targetRows.size,25,'no second batch after source mutation');
// External target rows / count mismatch are never overwritten as part of another run.
reset(2);targetRows.set('external-row',{id:'external-row'});p=preview();assert.strictEqual(p.status,'BLOCKED');assert.throws(()=>apiCall('apiAdminStartMembersMigration','IMPORT MEMBERS',p.fingerprint),/preflight|source no longer/i);
// If preflight used the server secret as its HMAC fallback, initializing the PIN pepper must not change the approved fingerprint.
reset(2);fixtureRows.forEach(x=>x.PIN='123456');delete props.BWY_PIN_PEPPER;p=preview();assert.strictEqual(p.fingerprintKeySource,'SUPABASE_SECRET_KEY');started=apiCall('apiAdminStartMembersMigration','IMPORT MEMBERS',p.fingerprint);assert.ok(props.BWY_PIN_PEPPER,'server initializes the PIN pepper before import');batch1=apiCall('apiAdminRunMembersMigrationBatch',started.migration.runId);assert.strictEqual(batch1.migration.status,'COMPLETED');assert.ok(Array.from(targetRows.values()).every(x=>x.PIN.startsWith('HMACSHA256$')));
// A temporary count outage remains retryable and never writes a batch without an exact count.
reset(2);p=preview();started=apiCall('apiAdminStartMembersMigration','IMPORT MEMBERS',p.fingerprint);countUnavailable=true;paused=apiCall('apiAdminRunMembersMigrationBatch',started.migration.runId);assert.strictEqual(paused.migration.status,'PAUSED_CONNECTIVITY');assert.strictEqual(targetRows.size,0);countUnavailable=false;resumed=apiCall('apiAdminRunMembersMigrationBatch',started.migration.runId);assert.strictEqual(resumed.migration.status,'COMPLETED');
// A changed backup schema or backup row value is a permanent safety stop.
reset(2);p=preview();started=apiCall('apiAdminStartMembersMigration','IMPORT MEMBERS',p.fingerprint);backupHeaders.push('UnmappedBackupField');paused=apiCall('apiAdminRunMembersMigrationBatch',started.migration.runId);assert.strictEqual(paused.migration.status,'PAUSED_BACKUP_INVALID');assert.strictEqual(targetRows.size,0);
reset(2);p=preview();started=apiCall('apiAdminStartMembersMigration','IMPORT MEMBERS',p.fingerprint);backupRows[0].Name='CORRUPTED SNAPSHOT';paused=apiCall('apiAdminRunMembersMigrationBatch',started.migration.runId);assert.strictEqual(paused.migration.status,'PAUSED_BACKUP_INVALID');assert.strictEqual(targetRows.size,0);
// Readback mismatch retains the pending checkpoint and does not advance processed count.
reset(2);p=preview();started=apiCall('apiAdminStartMembersMigration','IMPORT MEMBERS',p.fingerprint);targetReadbackMismatch=true;
paused=apiCall('apiAdminRunMembersMigrationBatch',started.migration.runId);
assert.strictEqual(paused.migration.status,'PAUSED_VERIFY_FAILED');assert.strictEqual(paused.migration.processedRows,0);
console.log('PASS: '+assertionCount+' controlled Members migration assertions');
