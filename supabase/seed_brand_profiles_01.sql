-- Draft descriptive metadata; does not change publication status.
BEGIN;
UPDATE public.brands b SET country=COALESCE(b.country,v.country),website_url=COALESCE(b.website_url,v.url),description=COALESCE(NULLIF(b.description,''),v.description) FROM (VALUES
('avene','France','https://www.aveneusa.com/','Skincare brand associated with thermal spring water.'),
('la-roche-posay','France','https://www.laroche-posay.us/','Skincare ranges including cleansers, moisturizers and sun protection.'),
('bioderma','France','https://www.bioderma.com/','Skincare ranges including micellar cleansers and moisturizers.'),
('curel','Japan','https://www.kao.com/','Kao skincare brand; regional ranges differ.'),
('vanicream','United States','https://www.vanicream.com/','Personal care and skincare products.'),
('cerave',NULL,NULL,'Cleansers, moisturizers and other skincare products.'),
('cetaphil',NULL,NULL,'Cleansers and moisturizers.'),
('eucerin',NULL,NULL,'Face and body skincare.'),
('uriage',NULL,NULL,'Face and body skincare.'),
('svr',NULL,NULL,'Skincare and sun protection.'),
('a-derma',NULL,NULL,'Face and body skincare.'),
('ducray',NULL,NULL,'Skin, scalp and hair care.'),
('mustela',NULL,NULL,'Family skincare.'),
('physiogel',NULL,NULL,'Cleansers and moisturizers.'),
('sebamed',NULL,NULL,'Personal cleansing and skincare.'),
('qv',NULL,NULL,'Cleansers and moisturizers.'),
('aveeno',NULL,NULL,'Face and body skincare.'),
('vichy',NULL,NULL,'Skincare and personal care.'),
('hada-labo',NULL,NULL,'Facial skincare.'),
('minon',NULL,NULL,'Personal cleansing and skincare.'),
('ihada',NULL,NULL,'Facial skincare.'),
('freeplus',NULL,NULL,'Facial skincare.'),
('etude',NULL,NULL,'Cosmetics and skincare.'),
('illiyoon',NULL,NULL,'Face and body skincare.'),
('aestura',NULL,NULL,'Facial and body skincare.'),
('purito',NULL,NULL,'Facial skincare.'),
('pyunkang-yul',NULL,NULL,'Facial and body skincare.'),
('bepanthen',NULL,NULL,'Skin care ranges that vary by market.'),
('simple',NULL,NULL,'Facial cleansing and moisturizing products.'),
('the-ordinary',NULL,NULL,'Ingredient-focused skincare ranges.')
) AS v(slug,country,url,description) WHERE b.slug=v.slug;
COMMIT;
SELECT count(*) AS brands_with_descriptions FROM public.brands WHERE description IS NOT NULL AND description<>'';
