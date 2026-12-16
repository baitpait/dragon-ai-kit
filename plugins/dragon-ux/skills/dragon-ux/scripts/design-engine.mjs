import fs from 'node:fs';
import path from 'node:path';
import {fileURLToPath} from 'node:url';
const skillRoot=path.resolve(path.dirname(fileURLToPath(import.meta.url)),'..');
const read=file=>JSON.parse(fs.readFileSync(file,'utf8'));
const axes=['density','expression','warmth','tonalContrast','depth','radius','motion','imagery'];
export function catalog(){const index=read(path.join(skillRoot,'data/styles/index.json'));return index.profiles.flatMap(p=>read(path.join(skillRoot,'data/styles',p.file)).profiles.filter(x=>x.id===p.id));}
export function profile(id){const p=catalog().find(p=>p.id===id);if(!p)throw Error(`Unknown style ID: ${id}`);return p;}
const words=s=>new Set(String(s).toLowerCase().split(/[^a-z0-9]+/).filter(s=>s.length>2));
export function searchStyles({query='',domain='',limit=3}={}){
 if(!Number.isInteger(limit)||limit<1||limit>10)throw Error('limit must be an integer from 1 to 10');
 const tokens=words(query),hasQuery=String(query).trim().length>0;let candidates=catalog().filter(p=>!domain||p.domains.includes(domain)).filter(p=>!domain||!p.avoidDomains.includes(domain));
 const ranked=candidates.map(p=>{const text=words([p.id,p.name,p.goal,p.composition,...p.domains].join(' '));const matches=[...tokens].filter(t=>text.has(t));return {id:p.id,name:p.name,family:p.family,score:matches.length,scoreKind:'lexical/task compatibility points, not preference or accuracy',matchedWords:matches,goal:p.goal,composition:p.composition,antiPatterns:p.antiPatterns};}).filter(p=>!hasQuery||p.score>0).sort((a,b)=>b.score-a.score||a.id.localeCompare(b.id));
 return {query,domain,results:ranked.slice(0,limit),limitations:['English lexical lookup is a convenience, not semantic understanding; the agent interprets multilingual goals.','Hard task/brand/accessibility constraints override rankings. No match means inspect the brief, not select an arbitrary style.']};
}
export function detectStyle(input){
 if(!input||typeof input!=='object'||!input.features||typeof input.features!=='object')throw Error('features object required');
 const features=Object.entries(input.features);if(features.some(([key,v])=>!axes.includes(key)||!v||!Number.isFinite(v.value)||v.value<0||v.value>4||!['observed','inferred'].includes(v.evidence)||typeof v.anchor!=='string'||!v.anchor.trim()))throw Error('Each feature needs a known axis, 0..4 value, observed/inferred evidence and anchor');
 if(!features.length)throw Error('At least one supported feature is required');
 const ranked=catalog().filter(p=>!input.domain||!p.avoidDomains.includes(input.domain)).map(p=>{let weighted=0,total=0;for(const[key,f]of features){const weight=f.evidence==='observed'?1:.5;weighted+=Math.abs(f.value-p.axes[key])*weight;total+=4*weight;}return {id:p.id,name:p.name,compatibilityPoints:Math.round((1-weighted/total)*100),support:features.length<3?'limited':'partial',matchedFeatures:features.filter(([k,f])=>Math.abs(f.value-p.axes[k])<=1).map(([k])=>k),contradictions:features.filter(([k,f])=>Math.abs(f.value-p.axes[k])>=3).map(([k])=>k)};}).sort((a,b)=>b.compatibilityPoints-a.compatibilityPoints||a.id.localeCompare(b.id));
 return {basis:features.map(([axis,f])=>({axis,...f})),observedAxes:features.filter(([,f])=>f.evidence==='observed').length,inferredAxes:features.filter(([,f])=>f.evidence==='inferred').length,results:ranked.slice(0,3),ambiguous:features.length<3||ranked.length>1&&ranked[0].compatibilityPoints-ranked[1].compatibilityPoints<8,limitations:['Compatibility points are a hand-authored distance heuristic, not probability, confidence or trained vision accuracy.','Features are supplied observations, not measurements made by this helper. Missing axes and contradictory traits limit conclusions.']};
}
export function contrast(foreground,background){
 const lum=hex=>{if(!/^#[\da-f]{6}$/i.test(hex))throw Error('Only opaque six-digit sRGB colors supported; resolve/composite other colors first');return [1,3,5].map(i=>parseInt(hex.slice(i,i+2),16)/255).map(v=>v<=.04045?v/12.92:((v+.055)/1.055)**2.4).reduce((n,v,i)=>n+v*[.2126,.7152,.0722][i],0);};const ls=[lum(foreground),lum(background)].sort((a,b)=>a-b);return (ls[1]+.05)/(ls[0]+.05);
}
export function audit(input){
 if(!input||!Array.isArray(input.observations)||!input.context||typeof input.context.route!=='string')throw Error('context.route and observations array required');
 const findings=[],unknowns=[],exceptions=[],ids=new Set();const allowed=['live-test','source-review','screenshot','unavailable'];
 for(const o of input.observations){
  if(!o||typeof o.id!=='string'||!o.id||ids.has(o.id)||typeof o.locator!=='string'||!o.locator||!allowed.includes(o.evidence))throw Error('Observations require unique id, locator and evidence mode');ids.add(o.id);
  for(const key of ['fontPx','width','height','scrollWidth','clientWidth','durationSeconds','appliedCount','centerDelta','tolerance'])if(o[key]!==undefined&&(!Number.isFinite(o[key])||o[key]<0))throw Error(`Invalid numeric observation field: ${key}`);
  if(o.fontPx===0)throw Error('Font size must be positive');
  if(o.exception&&!['spacing','equivalent','inline','ua','essential'].includes(o.exception))throw Error('Unknown target exception');
  if(o.evidence==='unavailable'){unknowns.push({id:o.id,reason:'Check unavailable'});continue;}
  const result=(rule,severity,problem,fix,verify,criterion=null,values={})=>findings.push({id:o.id,where:o.locator,rule,severity,problem,fix,verify,criterion,values,evidence:o.evidence,status:o.evidence==='live-test'&&input.context.artifact?'candidate-observed':'candidate-inferred',context:input.context});
  const unknown=reason=>unknowns.push({id:o.id,where:o.locator,reason});
  switch(o.type){
   case 'alignment': if(o.evidence==='screenshot'||o.expectedAlignment!=='center'||!['horizontal','vertical'].includes(o.axis)||!Number.isFinite(o.centerDelta)||!Number.isFinite(o.tolerance))unknown('Explicit center intent, axis, measured geometry and project tolerance required; screenshot/optical judgment cannot be auto-passed');else if(o.centerDelta>o.tolerance)result('ALIGN-01','P2',`Supplied ${o.axis} center difference ${o.centerDelta}px exceeds project tolerance ${o.tolerance}px.`, 'Inspect layout axes, line-height, SVG bounds and intended group alignment; scope any correction.','Re-measure the declared boxes across labels, locales and states; inspect optical balance separately.',null,{centerDelta:o.centerDelta,tolerance:o.tolerance});break;
   case 'contrast':{
    if(o.exempt===true){exceptions.push({id:o.id,reason:o.exemptionReason||'Supplied exemption must be verified against A11Y-01'});break;}
    if(o.evidence==='screenshot'||o.composited!==true){unknown('Specified/composited colors are not established; do not sample antialiased screenshot text as a passing pair');break;}
    if(!Number.isFinite(o.fontPx)||typeof o.bold!=='boolean'){unknown('Font size/weight required to select the text threshold');break;}
    let ratio;try{ratio=contrast(o.foreground,o.background);}catch(e){unknown(e.message);break;}
    const threshold=o.fontPx>=24||o.bold&&o.fontPx>=14*96/72?3:4.5;
    if(ratio<threshold)result('A11Y-01','P1',`${o.foreground} on ${o.background} is ${ratio.toFixed(3)}:1; required threshold ${threshold}:1 for the supplied font.`, 'Try approved foregrounds/shades before changing the brand role; see A11Y-09.','Recheck actual composited pairs across applicable states/themes.','1.4.3 AA',{ratio,threshold,foreground:o.foreground,background:o.background});break;
   }
   case 'target':{
    if(o.exception){exceptions.push({id:o.id,reason:`Supplied ${o.exception} exception; verify applicability under A11Y-06`});break;}
    if(!Number.isFinite(o.width)||!Number.isFinite(o.height)){unknown('Target bounds unavailable');break;}
    if(o.width<24||o.height<24){if(o.spacingPass===undefined){unknown('Undersized target requires spacing/equivalent/inline/UA/essential exception review before declaring failure');break;}if(o.spacingPass===false)result('A11Y-06','P1',`Target is ${o.width}x${o.height} CSS px with supplied spacing failure.`, 'Increase the hit area or establish a valid exception.','Measure hit region and circle-spacing geometry.','2.5.8 AA');}break;
   }
   case 'overflow': if(!Number.isFinite(o.scrollWidth)||!Number.isFinite(o.clientWidth))unknown('Layout widths unavailable');else if(o.scrollWidth>o.clientWidth+1){if(o.twoDimensional===true)exceptions.push({id:o.id,reason:'Supplied two-dimensional content exception; keep scrolling local'});else result('A11Y-05','P1',`Content width ${o.scrollWidth}px exceeds container ${o.clientWidth}px.`, 'Inspect fixed/min widths, flex children and long strings; adapt priority/reflow.','Test at the required reflow conditions and review genuine 2D exceptions.',input.context.viewport?.width===320?'1.4.10 AA':null,{scrollWidth:o.scrollWidth,clientWidth:o.clientWidth});}break;
   case 'clipping': if(o.clipped===true&&!o.intentionalDisclosure)result('LAY-02','P2','Decision-relevant text is reported clipped in this state.','Remove inappropriate fixed height/overflow or provide an intentional accessible disclosure.','Retest real long content at the same width/locale and resize.');break;
   case 'keyboard': if(o.tested!==true)unknown('Keyboard execution not established');else if(o.trapped===true)result('A11Y-03','P1','The supplied keyboard test cannot leave this component.','Implement the expected navigation/dismissal/return-focus contract.','Reproduce Tab/Shift+Tab, close and focus return.','2.1.2 A');break;
   case 'focus': if(o.entirelyCovered===true&&o.authorContent===true&&!o.userOpenedRecoverable)result('A11Y-03','P1','Focused component is entirely covered by author content.','Adapt sticky/overlay placement and scrolling while retaining task context.','Tab through affected fields with the same viewport/zoom.','2.4.11 AA');break;
   case 'name': if(o.interactive===true&&o.hasName===false)result('A11Y-04','P1','Interactive control has no supplied programmatic name.','Use the actual action/destination in a programmatic label.','Inspect the computed accessible name and relevant interaction.','4.1.2 A');break;
   case 'label': if(o.input===true&&o.hasLabel===false)result('A11Y-04','P1','Input has no supplied label/instruction.','Add a meaningful associated label; preserve relevant helper/error relationships.','Inspect visible and programmatic label associations.','3.3.2 A');break;
   case 'payment': if(o.acceptedThenLost===true&&o.retryCreatesNewIntent===true)result('COPY-04','P0','An accepted payment with a lost response can be retried as a new intent.','Keep intent identity stable, reconcile status, and prevent duplicate submission.','Use synthetic accepted/lost/retry scenarios; assert one logical transaction.');break;
   case 'filters': if(o.appliedCount>0&&o.activeStateVisible===false)result('HIE-03','P2','Applied filters are hidden while affecting results.','Show active selections/removal near the results and preserve draft/apply state.','Apply, reopen, cancel, clear and navigate Back on mobile.');break;
   case 'empty': if(o.noMatches===true&&o.presentedAsError===true)result('COPY-06','P2','Zero matches are presented as a service error.','Explain no matches and offer to change/clear filters while retaining the query.','Exercise no-data, no-matches, loading and real error separately.');break;
   case 'back': if(o.tested===true&&o.stateLost===true)result('HIE-04','P2','Returning to results loses the supplied page/filter/focus context.','Restore the relevant location and selection with safe navigable state.','Open detail then Back at the same filter/page and inspect scroll/focus.');else if(o.tested!==true)unknown('Back behavior not executed');break;
   case 'motion': if(o.automatic===true&&o.parallelContent===true&&o.durationSeconds>5&&o.pauseAvailable===false&&!o.essential)result('A11Y-08','P1','Supplied automatic movement lasts over five seconds alongside content without a control.','Provide pause/stop/hide or remove nonessential automatic movement.','Test motion controls and reduced-motion/static fallback.','2.2.2 A');break;
   case 'tokens': if(o.sameRoleAndContext===true&&Array.isArray(o.values)&&new Set(o.values).size>1)result('SYS-02','P3','One semantic role uses inconsistent values in the same supplied context.','Trace existing consumers and normalize the role only after checking intentional variants.','Compare variants, states, themes and shared consumers.');break;
   default: unknown('Unsupported observation type; use manual review');
  }
 }
 findings.sort((a,b)=>Number(a.severity.slice(1))-Number(b.severity.slice(1))||a.id.localeCompare(b.id));
 return {kind:'structured heuristic candidates, not a complete audit',findings,unknowns,exceptions,limitations:['The helper trusts supplied observations and performs no browser, keyboard, network or source execution.','Assess applicability and exceptions manually; candidate-observed is not conformance certification.']};
}
export function searchAssets({query='',kind='',limit=3}={}){
 if(!Number.isInteger(limit)||limit<1||limit>10)throw Error('limit must be an integer from 1 to 10');
 const data=JSON.parse(fs.readFileSync(new URL('../data/assets.json',import.meta.url),'utf8'));
 if(kind&&!data.providers.some(p=>p.kind===kind))throw Error('Unknown asset kind');
 const tokens=words(query),hasQuery=String(query).trim().length>0;
 return {results:data.providers.filter(p=>!kind||p.kind===kind).map(p=>({...p,score:[...tokens].filter(t=>words([p.id,p.visualLanguage,...p.tags,...(p.brands||[])].join(' ')).has(t)).length})).filter(p=>!hasQuery||p.score>0).sort((a,b)=>b.score-a.score||a.id.localeCompare(b.id)).slice(0,limit),limitations:['Lexical shortlist, not semantic selection or rights approval.','No network, download or package installation; verify actual assets and licenses before use.']};
}
export function workflowContract({command,mode,scope='current'}={}){
 const discovery=['seo','geo'].includes(command),architecture=['ia','userflow'].includes(command);
 if(!discovery&&!architecture)throw Error('command must be seo, geo, ia or userflow');
 const modes=discovery?['audit','plan','implement','validate']:command==='ia'?['generate','review','improve','document']:['generate','review','improve','test'];
 mode=mode||modes[0];if(mode==='check'&&discovery)mode='audit';
 if(!modes.includes(mode))throw Error('Unsupported mode for '+command);
 if(typeof scope!=='string'||!scope.trim()||/[\r\n\u0000]/.test(scope))throw Error('Invalid scope');
 scope=scope.trim();let kind=scope,target=null;
 if(scope.includes(':')){const split=scope.indexOf(':');kind=scope.slice(0,split);target=scope.slice(split+1).trim();if(!target)throw Error('Named scope requires a target');}
 const allowed=discovery?['component','page','feature']:['task','feature','role'];
 if(!(['app','current'].includes(kind)&&target===null)&&!(allowed.includes(kind)&&target))throw Error('Unsupported scope for '+command);
 return {command,mode,scope:{kind,target},readOnly:mode!=='implement',permittedWrites:mode==='implement'?'Requested public content/template/metadata only; preserve authentication and crawler/training policy.':'None by default; explicitly requested document saves or UI edits require their own scoped authorization.',rules:discovery?['DISC-01','DISC-02','DISC-03','DISC-04',...(command==='geo'?['DISC-05','DISC-06']:[]),'DISC-07']:command==='ia'?['IA-01','CTX-01','CTX-03']:['FLOW-01','CTX-02','COPY-04'],limitations:['Contract routing only; no project inspection, execution, permission verification or completeness claim.',discovery?'Classify route intent first; private routes are excluded and policy/account/publication mutations require explicit authorization.':'Generate/review diagrams do not establish tested behavior; inspect real routes, permissions and states.']};
}
export function instructionBlock(){
 const text=fs.readFileSync(path.join(skillRoot,'references/continuous.md'),'utf8');
 const block=text.match(/```markdown\r?\n([\s\S]*?)\r?\n```/);if(!block)throw Error('Instruction block unavailable');return block[1];
}
export function mergeInstructions(existing){
 if(typeof existing!=='string')throw Error('Existing instruction text must be a string');
 const start='<!-- dragon-ux:start -->',end='<!-- dragon-ux:end -->',starts=existing.split(start).length-1,ends=existing.split(end).length-1;
 if(starts!==ends||starts>1||starts===1&&existing.indexOf(start)>existing.indexOf(end))throw Error('Conflicting or unbalanced Dragon UX markers; preserve file and resolve manually');
 const newline=existing.includes('\r\n')?'\r\n':'\n',block=instructionBlock().replace(/\r?\n/g,newline);
 if(starts===1)return existing.slice(0,existing.indexOf(start))+block+existing.slice(existing.indexOf(end)+end.length);
 return existing+(existing?(existing.endsWith('\n')?newline:newline+newline):'')+block+newline;
}
const help='Commands: instructions | workflow FILE.json | assets --query TEXT [--kind KIND] [--limit 1..10] | styles --query TEXT [--domain DOMAIN] [--limit 1..10] | show STYLE_ID | detect FILE.json | audit FILE.json';
if(process.argv[1]===fileURLToPath(import.meta.url)){
 try{const[command,...args]=process.argv.slice(2);let result;if(command==='instructions'){if(args.length)throw Error('instructions takes no arguments and writes no files');console.log(instructionBlock());}else{if(command==='workflow'){if(args.length!==1)throw Error('One workflow JSON file required');result=workflowContract(read(args[0]));}else if(command==='show')result=profile(args[0]);else if(command==='detect'||command==='audit'){if(!args[0])throw Error('Input file required');result=command==='detect'?detectStyle(read(args[0])):audit(read(args[0]));}else if(command==='styles'||command==='assets'){const options={};for(let i=0;i<args.length;i+=2){const key=args[i];if(!(command==='assets'?['--query','--kind','--limit']:['--query','--domain','--limit']).includes(key)||args[i+1]===undefined)throw Error(help);options[key.slice(2)]=key==='--limit'?Number(args[i+1]):args[i+1];}result=command==='assets'?searchAssets(options):searchStyles(options);}else throw Error(help);console.log(JSON.stringify(result,null,2));}}catch(e){console.error(e.message);process.exitCode=1;}
}
