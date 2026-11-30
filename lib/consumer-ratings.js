// Supabase views expose only approved consumer review pools.
export function consumerRating(product) {
 const r=product?.consumer_rating;
 if(!r)return null;
 const score=Number(r.score),count=Number(r.count);
 if(!Number.isFinite(score)||score<0||score>5||!Number.isSafeInteger(count)||count<1)return null;
 return {...r,score,count,sources:Array.isArray(r.sources)?r.sources:[],checkedAt:r.checked_at?String(r.checked_at).slice(0,10):''};
}
