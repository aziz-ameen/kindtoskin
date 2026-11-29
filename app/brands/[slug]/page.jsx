import {catalog} from '../../../lib/catalog';
import {notFound} from 'next/navigation';
export const dynamic='force-dynamic';
export default async function Detail({params}){const {slug}=await params;let data;try{data=await catalog()}catch{return <main><p>Catalogue unavailable.</p><a href="/">Kind to Skin</a></main>}const item=data.brands.find(x=>x.slug===slug);if(!item)notFound();return <main><a href="/">Kind to Skin</a><h1>{item.name}</h1><div className="grid">{data.products.filter(p=>p.brand_id===item.id).map(p=><article key={p.id}><a href={'/products/'+p.slug}>{p.name}</a></article>)}</div>{!data.products.some(p=>p.brand_id===item.id)&&<p>No verified products yet.</p>}</main>}
