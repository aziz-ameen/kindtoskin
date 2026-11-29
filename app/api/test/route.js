import {getSupabase} from '../../../lib/supabase';
import {brandName,json} from '../../../lib/catalog';
export const dynamic='force-dynamic';
export async function GET(){try{const {data,error}=await getSupabase().from('brands').select('name,slug').eq('published',true).order('name');if(error)throw error;return json({connected:true,brands:data.map(b=>({...b,name:brandName(b)})),unicodeTest:'\u00e9 \ud55c \u65e5'})}catch{return json({connected:false,message:'Database query failed'},503)}}
