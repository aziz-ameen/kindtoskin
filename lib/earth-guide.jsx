import {earthCopy} from './earth-copy';
const labels={en:['Skincare and the planet','From ingredients to disposal','Further reading','Raw materials','Manufacture','Packaging','Transport','Use','End of life'],fr:['Les soins et la planète','Des ingrédients à la fin de vie','Pour aller plus loin','Matières premières','Fabrication','Emballage','Transport','Utilisation','Fin de vie'],ko:['스킨케어와 지구','원료부터 폐기까지','참고 자료','원료','제조','포장','운송','사용','폐기'],ja:['スキンケアと地球','原料から廃棄まで','参考資料','原料','製造','包装','輸送','使用','廃棄']};
function Sketch({index}){const paths=[
'M20 45 Q45 8 72 45 Q45 82 20 45 M45 18 V72 M30 32 L60 57',
'M45 78 V20 M45 42 Q12 42 18 15 Q45 14 45 42 M45 58 Q78 58 75 31 Q45 30 45 58',
'M45 10 Q15 48 22 65 Q45 90 68 65 Q75 48 45 10',
'M27 25 H63 V75 H27 Z M34 25 V14 H56 V25 M33 45 H57',
'M27 25 H63 V75 H27 Z M34 25 V14 H56 V25 M12 38 Q5 12 29 9 M12 38 L5 30 M78 52 Q85 78 61 81 M78 52 L85 60',
'M10 30 H53 V62 H10 Z M53 42 H69 L80 54 V62 H53 M23 62 A8 8 0 1 0 39 62 M60 62 A8 8 0 1 0 76 62',
'M10 40 Q22 25 35 40 T60 40 T85 40 M10 58 Q22 43 35 58 T60 58 T85 58 M32 25 Q45 10 58 25 Q45 40 32 25',
'M12 30 Q45 15 78 30 M12 65 Q45 50 78 65 M25 42 h3 M42 49 h3 M62 38 h3 M72 55 h3',
'M45 70 Q8 45 18 28 Q30 15 45 35 Q60 15 72 28 Q82 45 45 70',
'M25 28 H65 V75 H25 Z M35 28 V15 H55 V28 M34 50 L42 58 L58 40',
'M15 15 H62 V68 H15 Z M24 28 H53 M24 40 H48 M24 52 H40 M55 61 A14 14 0 1 0 83 61 A14 14 0 1 0 55 61 M79 72 L88 82',
'M45 12 L73 23 V50 Q73 70 45 82 Q17 70 17 50 V23 Z M29 45 L40 57 L62 32'];
return <svg aria-hidden="true" viewBox="0 0 90 90" style={{width:'100%',maxWidth:110,background:'#edf0e8',borderRadius:14}}><path d={paths[index]} stroke="#536b55" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" fill="none"/></svg>}
export default function EarthGuide({lang='en'}){const l=labels[lang]||labels.en;return <div style={{display:'grid',gap:20}}><div style={{background:'#e5ebe1',color:'#303b34',borderRadius:18,padding:24}}><h2>{l[0]}</h2><p>{l[1]}</p><div style={{display:'flex',flexWrap:'wrap',gap:10,alignItems:'center'}}>{l.slice(3).map((v,i)=><span key={v} style={{display:'inline-flex',gap:10,alignItems:'center'}}><span style={{border:'1px solid #a7bba6',padding:'8px 12px',borderRadius:20}}>{v}</span>{i<5&&<span aria-hidden="true">→</span>}</span>)}</div></div><div className="brand-card-grid">{(earthCopy[lang]||earthCopy.en).map(([title,body],i)=><div className="brand-card" key={i}><div style={{display:'flex',gap:14,alignItems:'flex-start'}}><div style={{flex:'0 0 72px'}}><Sketch index={i}/></div><div style={{flex:1,minWidth:0}}><h3>{title}</h3><p>{body}</p></div></div></div>)}</div><div className="brand-card"><h3>{l[2]}</h3><p><a href="https://www.unep.org/" target="_blank" rel="noopener noreferrer">UN Environment Programme</a> · <a href="https://echa.europa.eu/" target="_blank" rel="noopener noreferrer">European Chemicals Agency</a> · <a href="https://ghgprotocol.org/" target="_blank" rel="noopener noreferrer">GHG Protocol</a> · <a href="https://www.rspo.org/" target="_blank" rel="noopener noreferrer">RSPO</a></p></div></div>}
