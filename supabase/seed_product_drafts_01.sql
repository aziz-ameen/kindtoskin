BEGIN;
INSERT INTO public.products (brand_id,name,slug,category,published)
SELECT b.id,v.name,v.slug,v.category,false FROM (VALUES
('avene','Tolerance Control Soothing Skin Recovery Cream','tolerance-control-cream','Moisturizer'),
('avene','Cicalfate+ Restorative Protective Cream','cicalfate-plus-cream','Moisturizer'),
('la-roche-posay','Toleriane Dermallergo Cream','toleriane-dermallergo-cream','Moisturizer'),
('la-roche-posay','Cicaplast Baume B5+','cicaplast-baume-b5-plus','Balm'),
('la-roche-posay','Toleriane Hydrating Gentle Cleanser','toleriane-hydrating-gentle-cleanser','Cleanser'),
('bioderma','Sensibio H2O','sensibio-h2o','Cleanser'),
('bioderma','Atoderm Intensive Baume','atoderm-intensive-baume','Moisturizer'),
('bioderma','Sensibio Defensive','sensibio-defensive','Moisturizer'),
('curel','Intensive Moisture Facial Cream','curel-intensive-moisture-facial-cream','Moisturizer'),
('curel','Foaming Facial Wash','curel-foaming-facial-wash','Cleanser'),
('vanicream','Gentle Facial Cleanser','vanicream-gentle-facial-cleanser','Cleanser'),
('vanicream','Moisturizing Cream','vanicream-moisturizing-cream','Moisturizer'),
('cerave','Hydrating Facial Cleanser','cerave-hydrating-facial-cleanser','Cleanser'),
('cerave','Moisturizing Cream','cerave-moisturizing-cream','Moisturizer'),
('cerave','Daily Moisturizing Lotion','cerave-daily-moisturizing-lotion','Moisturizer'),
('cetaphil','Gentle Skin Cleanser','cetaphil-gentle-skin-cleanser','Cleanser'),
('cetaphil','Moisturizing Cream','cetaphil-moisturizing-cream','Moisturizer'),
('eucerin','Aquaphor Healing Ointment','aquaphor-healing-ointment','Ointment'),
('aestura','Atobarrier 365 Cream','atobarrier-365-cream','Moisturizer'),
('illiyoon','Ceramide Ato Concentrate Cream','ceramide-ato-concentrate-cream','Moisturizer')
) AS v(brand_slug,name,slug,category) JOIN public.brands b ON b.slug=v.brand_slug
WHERE NOT EXISTS (SELECT 1 FROM public.products p WHERE p.slug=v.slug);
COMMIT;
SELECT COUNT(*) AS total_products FROM public.products;
