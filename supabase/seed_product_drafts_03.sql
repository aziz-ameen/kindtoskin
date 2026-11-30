-- Draft candidates only. Does not publish or modify existing products.
BEGIN;
CREATE TEMP TABLE candidate_products_03 (brand_slug text, name text, slug text primary key, category text) ON COMMIT DROP;
INSERT INTO candidate_products_03 VALUES
('pyunkang-yul','ATO Moisturizing Soothing Gel Lotion','pyunkang-yul-ato-moisturizing-soothing-gel-lotion','Lotion'),
('eucerin','Advanced Repair Lotion','eucerin-advanced-repair-lotion','Lotion'),
('svr','Sebiaclear Mat + Pores Cream','svr-sebiaclear-mat-plus-pores-cream','Cream'),
('bioderma','Sensibio AR+ Cream','bioderma-sensibio-ar-plus-cream','Cream'),
('mustela','Soothing Moisturizing Face Cream','mustela-soothing-moisturizing-face-cream','Cream'),
('vichy','Mineral 89 Fragrance Free Cream','vichy-mineral-89-fragrance-free-cream','Cream'),
('uriage','Cica Daily Repairing Gel-Cream','uriage-cica-daily-repairing-gel-cream','Gel'),
('eucerin','UreaRepair 10% Body Lotion','eucerin-urearepair-10-body-lotion','Lotion'),
('aestura','Atobarrier 365 Body Lotion','aestura-atobarrier-365-body-lotion','Lotion'),
('purito','Mighty Bamboo Panthenol Cream','purito-mighty-bamboo-panthenol-cream','Cream'),
('ducray','Kelual DS Soothing Cream','ducray-kelual-ds-soothing-cream','Cream'),
('uriage','Eau Thermale Water Cream','uriage-eau-thermale-water-cream','Cream'),
('svr','Sensifine AR Cream','svr-sensifine-ar-cream','Cream'),
('avene','Thermal Spring Water','avene-thermal-spring-water','Facial Mist'),
('la-roche-posay','Anthelios UVMune 400 Invisible Fluid SPF50+','la-roche-posay-anthelios-uvmune-400-invisible-fluid-spf50-plus','Sunscreen'),
('aestura','Atobarrier 365 Hydro Essence','aestura-atobarrier-365-hydro-essence','Essence'),
('pyunkang-yul','Calming Moisture Barrier Cream','pyunkang-yul-calming-moisture-barrier-cream','Cream'),
('avene','Cicalfate+ Remodeling Scar Gel','avene-cicalfate-plus-remodeling-scar-gel','Gel'),
('bioderma','Sebium Foaming Gel','bioderma-sebium-foaming-gel','Cleanser'),
('uriage','Xemose C8+ Nourishing Face Care','uriage-xemose-c8-plus-nourishing-face-care','Cream'),
('etude','SoonJung 10-Free Moist Emulsion','etude-soonjung-10-free-moist-emulsion','Lotion'),
('simple','Micellar Cleansing Water Hydrate+','simple-micellar-cleansing-water-hydrate-plus','Cleanser'),
('simple','Replenishing Rich Moisturiser','simple-replenishing-rich-moisturiser','Cream'),
('eucerin','Oil Control Facial Sun Cream SPF50+','eucerin-oil-control-facial-sun-cream-spf50-plus','Sunscreen'),
('eucerin','Oil Control Dry Touch Body Sun Cream','eucerin-oil-control-dry-touch-body-sun-cream','Sunscreen'),
('eucerin','Oil Control Daily Face Serum SPF50+','eucerin-oil-control-daily-face-serum-spf50-plus','Sunscreen'),
('avene','Hydrance Rich Hydrating Cream','avene-hydrance-rich-hydrating-cream','Cream'),
('avene','Hydrance SPF30 Hydrating Cream','avene-hydrance-spf30-hydrating-cream','Sunscreen'),
('la-roche-posay','Lipikar AP+Max Triple-Action Balm','la-roche-posay-lipikar-ap-plusmax-triple-action-balm','Balm'),
('la-roche-posay','Toleriane Dermallergo Hydrating Serum','la-roche-posay-toleriane-dermallergo-hydrating-serum','Serum'),
('avene','XeraCalm AD Lipid-Replenishing Balm','avene-xeracalm-ad-lipid-replenishing-balm','Balm');
DO $$ BEGIN
 IF EXISTS (SELECT 1 FROM candidate_products_03 c LEFT JOIN public.brands b ON b.slug=c.brand_slug WHERE b.id IS NULL) THEN RAISE EXCEPTION 'Missing candidate brand'; END IF;
 IF EXISTS (SELECT 1 FROM candidate_products_03 c JOIN public.products p ON p.slug=c.slug JOIN public.brands b ON b.id=p.brand_id WHERE b.slug<>c.brand_slug OR p.name<>c.name) THEN RAISE EXCEPTION 'Existing product slug conflicts with candidate'; END IF;
END $$;
INSERT INTO public.products (brand_id,name,slug,category,published)
SELECT b.id,c.name,c.slug,c.category,false FROM candidate_products_03 c JOIN public.brands b ON b.slug=c.brand_slug ON CONFLICT (slug) DO NOTHING;
SELECT count(*) AS candidate_products_present FROM candidate_products_03 c JOIN public.products p ON p.slug=c.slug;
COMMIT;
