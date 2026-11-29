import {getSupabase} from './supabase';
export async function rows(table,columns,filter){let q=getSupabase().from(table).select(columns).eq('published',true);if(filter)q=q.eq(filter[0],filter[1]);const {data,error}=await q;if(error)throw error;return data}
export function safeUrl(s){try{const u=new URL(s);return u.protocol==='https:'?u.href:null}catch{return null}}
