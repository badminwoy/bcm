const nativeAssert = require('assert');
let assertionCount = 0;
const assert = new Proxy(nativeAssert,{get(target,key){const value=target[key];return typeof value==='function'?function(...args){assertionCount++;return value.apply(target,args);}:value;}});
const fs = require('fs');
const vm = require('vm');
const path = require('path');
const source = fs.readFileSync(path.join(__dirname, '..', 'Code.gs'), 'utf8');
const headers = ['MemberID','Name','Username','Email','Phone','JoinDate','Status','Role','PIN','Notes','ProfilePicture','GearRacketBrand','GearRacketModel','GearShoeBrand','GearShoeModel'];
const date = new Date('2025-12-31T16:00:00.000Z');
const values = [headers, [123,'Example Member','member01','member@example.test',812345,date,'ACTIVE','MEMBER',12345,'Notes','','','','',''], ['', '', '', '', '', '', '', '', '', '', '', '', '', '', '']];
const display = [headers, ['00123','Example Member','member01','member@example.test','00812345','01/01/2026','ACTIVE','MEMBER','012345','Notes','','','','',''], Array(headers.length).fill('')];
const sheet = {
  getLastRow:()=>3,
  getLastColumn:()=>headers.length,
  getRange:(row,col,numRows,numCols)=>({
    getValues:()=>values.slice(row-1,row-1+numRows).map(r=>r.slice(col-1,col-1+numCols)),
    getDisplayValues:()=>display.slice(row-1,row-1+numRows).map(r=>r.slice(col-1,col-1+numCols))
  })
};
const spreadsheet = {getSpreadsheetTimeZone:()=> 'Asia/Jakarta',getSheetByName:name=>name==='Members'?sheet:null};
const sandbox = {
  console,Date,JSON,Math,Number,String,Object,Array,Map,Set,RegExp,Error,
  PropertiesService:{getScriptProperties:()=>({getProperty:()=>''})},
  Utilities:{formatDate:(value,tz,format)=>{assert.strictEqual(tz,'Asia/Jakarta');assert.strictEqual(format,'yyyy-MM-dd');return '2026-01-01';}},
  getSS_:()=>spreadsheet,
  canonicalHeader_:(_sheet,header)=>String(header||'').trim(),
  normalizePin_:value=>typeof value==='number'?String(value).padStart(6,'0'):String(value==null?'':value).trim()
};
vm.createContext(sandbox);
vm.runInContext(source,sandbox,{filename:'Code.gs'});
const rows=sandbox.readMembersMigrationSourceRows_(spreadsheet);
assert.strictEqual(rows.length,1,'blank trailing rows are ignored');
assert.strictEqual(rows[0].MemberID,'00123','numeric MemberID display formatting is preserved');
assert.strictEqual(rows[0].Phone,'00812345','numeric phone display formatting is preserved');
assert.strictEqual(rows[0].__numericMemberIdValue,true,'numeric MemberID source is flagged for admin review');
assert.strictEqual(rows[0].__numericPhoneValue,true,'numeric phone source is flagged for admin review');
assert.strictEqual(sandbox.membersMigrationCellValue_('JoinDate',date),'2026-01-01','calendar JoinDate is serialized in spreadsheet timezone');
assert.strictEqual(sandbox.membersMigrationCellValue_('PIN',12345),'012345','numeric PIN retains the six-digit leading zero');
console.log('PASS: '+assertionCount+' Members source reader assertions');
