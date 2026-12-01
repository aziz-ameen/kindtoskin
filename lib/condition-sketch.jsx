export default function ConditionSketch({index,label}) {
 const face=[0,1,5,6,9,13].includes(index);
 const pigment=[13,14,18].includes(index);
 const dry=[2,3,5,7,10,11,17].includes(index);
 const bumps=[6,9,12,16,19].includes(index);
 const spots=Array.from({length:12},(_,i)=>[38+(i*37)%82,44+(i*23)%70]);
 const tone=index%3===0?'#c49b80':index%3===1?'#e5c4a8':'#b58b70';
 return <svg viewBox="0 0 160 150" role="img" aria-label={label} style={{width:'100%',height:'auto',borderRadius:12,background:'#f5f2e9'}}><g stroke="#79695d" strokeWidth="1.1" strokeLinejoin="round">
 {face?<><path d="M80 17 C44 17 30 44 35 83 Q39 120 80 136 Q121 120 125 83 C130 44 116 17 80 17Z" fill={tone}/><path d="M47 59 Q56 54 65 59 M95 59 Q104 54 113 59 M80 62 L75 83 L84 84 M67 104 Q80 109 93 104" fill="none"/></>:<rect x="20" y="22" width="120" height="106" rx="28" fill={tone}/>}
 {pigment?<g fill={index===18?'#f4e4ce':'#8f624c'} stroke="none" opacity=".75"><path d="M42 58 Q55 43 67 58 T63 84 Q40 92 42 58Z"/><path d="M91 78 Q112 58 124 81 T108 111 Q88 107 91 78Z"/></g>:null}
 {dry?<g fill="none" stroke="#f5e5d3" strokeWidth="1.6">{spots.map(([x,y],i)=><path key={i} d={'M'+x+' '+y+' l5 -3 5 4 -3 5'}/>)}</g>:null}
 {bumps?<g fill="#b96e65" stroke="#925e54">{spots.map(([x,y],i)=><circle key={i} cx={index===6?58+(i*13)%45:x} cy={index===6?91+(i*7)%25:y} r={index===12?1.7:3}/>)}</g>:null}
 {index===1?<g fill="#bd7770" opacity=".6" stroke="none"><ellipse cx="53" cy="82" rx="15" ry="12"/><ellipse cx="107" cy="82" rx="15" ry="12"/><ellipse cx="80" cy="79" rx="7" ry="12"/></g>:null}
 {[0,2,3,4,8,11,15].includes(index)?<g fill="#bd7770" opacity=".45" stroke="none"><ellipse cx="55" cy="79" rx="20" ry="13"/><ellipse cx="105" cy="91" rx="16" ry="12"/></g>:null}
 {index===7?<g stroke="#806d5b" fill="none">{[0,1,2].map(i=><path key={i} d={'M30 '+(48+i*22)+' h100 m-70 0 v10 m40 -10 v10'}/>)}</g>:null}
 </g></svg>;
}
