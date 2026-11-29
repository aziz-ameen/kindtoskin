import { getSupabase } from '../../../lib/supabase';

export const dynamic = 'force-dynamic';

export async function GET() {
  try {
    const { data, error } = await getSupabase()
      .from('brands')
      .select('name, slug')
      .eq('published', true)
      .order('name');
    if (error) throw error;
    return Response.json({ connected: true, brands: data });
  } catch {
    return Response.json(
      { connected: false, message: 'Database connection or query failed' },
      { status: 503 }
    );
  }
}
