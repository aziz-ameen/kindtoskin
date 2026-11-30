// Only publish reviewed, permission-cleared records here, keyed by exact product slug.
// Each record: {score: number, count: number, sources: [{name,url}], checkedAt: string}
export const consumerRatings = {};
export function consumerRating(product) {
 const r=consumerRatings[product.slug];
 return r && Number.isFinite(r.score) && r.score>=1 && r.score<=5 && Number.isInteger(r.count) && r.count>0 ? r : null;
}
