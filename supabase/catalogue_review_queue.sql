-- Read-only editorial review queues. Run in Supabase SQL Editor.
SELECT name,slug,country,website_url,description,published FROM public.brands ORDER BY published DESC,name;
SELECT name,slug,inci_name,function,source_url,published FROM public.ingredients ORDER BY name;
SELECT b.name AS brand,p.name,p.slug,p.category,p.official_url,p.formulation_region,p.ingredient_source_url,p.verified_at,p.published FROM public.products p JOIN public.brands b ON b.id=p.brand_id ORDER BY b.name,p.name;
