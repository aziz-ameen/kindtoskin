import {catalog,json} from '../../../lib/catalog';
export const dynamic='force-dynamic';
export async function GET(){try{return json(await catalog())}catch{return json({error:'Catalogue unavailable'},503)}}
