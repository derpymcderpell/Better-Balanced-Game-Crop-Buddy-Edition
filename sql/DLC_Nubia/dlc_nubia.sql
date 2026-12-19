--==============================================================
--******            C I V I L I Z A T I O N S              ******
--==============================================================

--==================
-- Nubia
--==================
-- no extra Nubia ranged production and experience cut to 25% (from %50)
--UPDATE ModifierArguments SET Value='0' WHERE ModifierId='TRAIT_ANCIENT_RANGED_UNIT_PRODUCTION' and Name='Amount';
--UPDATE ModifierArguments SET Value='0' WHERE ModifierId='TRAIT_CLASSICAL_RANGED_UNIT_PRODUCTION' and Name='Amount';
--UPDATE ModifierArguments SET Value='0' WHERE ModifierId='TRAIT_MEDIEVAL_RANGED_UNIT_PRODUCTION' and Name='Amount';
--UPDATE ModifierArguments SET Value='0' WHERE ModifierId='TRAIT_RENAISSANCE_RANGED_UNIT_PRODUCTION' and Name='Amount';
--UPDATE ModifierArguments SET Value='0' WHERE ModifierId='TRAIT_INDUSTRIAL_RANGED_UNIT_PRODUCTION' and Name='Amount';
--UPDATE ModifierArguments SET Value='0' WHERE ModifierId='TRAIT_MODERN_RANGED_UNIT_PRODUCTION' and Name='Amount';
--UPDATE ModifierArguments SET Value='0' WHERE ModifierId='TRAIT_ATOMIC_RANGED_UNIT_PRODUCTION' and Name='Amount';
--UPDATE ModifierArguments SET Value='0' WHERE ModifierId='TRAIT_INFORMATION_RANGED_UNIT_PRODUCTION' and Name='Amount';
--UPDATE ModifierArguments SET Value='25' WHERE ModifierId='TRAIT_RANGED_EXPERIENCE_MODIFIER' and Name='Amount';

-- 15/06/23 Nubia also gets xp bonus for naval ranged units
INSERT INTO TypeTags (Type, Tag) VALUES
    ('ABILITY_NUBIA_RANGED_EXPERIENCE_MODIFIER', 'CLASS_NAVAL_RANGED');

-- 24/08/26 Bonus production for Nubian ranged units for naval ranged too
INSERT INTO Modifiers(ModifierId, ModifierType) VALUES
    ('BBG_TRAIT_ANCIENT_RANGED_UNIT_PRODUCTION_NAVAL', 'MODIFIER_PLAYER_CITIES_ADJUST_UNIT_TAG_ERA_PRODUCTION'),
    ('BBG_TRAIT_CLASSICAL_RANGED_UNIT_PRODUCTION_NAVAL', 'MODIFIER_PLAYER_CITIES_ADJUST_UNIT_TAG_ERA_PRODUCTION'),
    ('BBG_TRAIT_MEDIEVAL_RANGED_UNIT_PRODUCTION_NAVAL', 'MODIFIER_PLAYER_CITIES_ADJUST_UNIT_TAG_ERA_PRODUCTION'),
    ('BBG_TRAIT_RENAISSANCE_RANGED_UNIT_PRODUCTION_NAVAL', 'MODIFIER_PLAYER_CITIES_ADJUST_UNIT_TAG_ERA_PRODUCTION'),
    ('BBG_TRAIT_INDUSTRIAL_RANGED_UNIT_PRODUCTION_NAVAL', 'MODIFIER_PLAYER_CITIES_ADJUST_UNIT_TAG_ERA_PRODUCTION'),
    ('BBG_TRAIT_MODERN_RANGED_UNIT_PRODUCTION_NAVAL', 'MODIFIER_PLAYER_CITIES_ADJUST_UNIT_TAG_ERA_PRODUCTION'),
    ('BBG_TRAIT_ATOMIC_RANGED_UNIT_PRODUCTION_NAVAL', 'MODIFIER_PLAYER_CITIES_ADJUST_UNIT_TAG_ERA_PRODUCTION'),
    ('BBG_TRAIT_INFORMATION_RANGED_UNIT_PRODUCTION_NAVAL', 'MODIFIER_PLAYER_CITIES_ADJUST_UNIT_TAG_ERA_PRODUCTION');

INSERT INTO ModifierArguments (ModifierId, Name, Value) VALUES
    ('BBG_TRAIT_ANCIENT_RANGED_UNIT_PRODUCTION_NAVAL', 'Amount', 30),
    ('BBG_TRAIT_CLASSICAL_RANGED_UNIT_PRODUCTION_NAVAL', 'Amount', 30),
    ('BBG_TRAIT_MEDIEVAL_RANGED_UNIT_PRODUCTION_NAVAL', 'Amount', 30),
    ('BBG_TRAIT_RENAISSANCE_RANGED_UNIT_PRODUCTION_NAVAL', 'Amount', 30),
    ('BBG_TRAIT_INDUSTRIAL_RANGED_UNIT_PRODUCTION_NAVAL', 'Amount', 30),
    ('BBG_TRAIT_MODERN_RANGED_UNIT_PRODUCTION_NAVAL', 'Amount', 30),
    ('BBG_TRAIT_ATOMIC_RANGED_UNIT_PRODUCTION_NAVAL', 'Amount', 30),
    ('BBG_TRAIT_INFORMATION_RANGED_UNIT_PRODUCTION_NAVAL', 'Amount', 30);

INSERT INTO ModifierArguments (ModifierId, Name, Value) VALUES
    ('BBG_TRAIT_ANCIENT_RANGED_UNIT_PRODUCTION_NAVAL', 'EraType', 'ERA_ANCIENT'),
    ('BBG_TRAIT_CLASSICAL_RANGED_UNIT_PRODUCTION_NAVAL', 'EraType', 'ERA_CLASSICAL'),
    ('BBG_TRAIT_MEDIEVAL_RANGED_UNIT_PRODUCTION_NAVAL', 'EraType', 'ERA_MEDIEVAL'),
    ('BBG_TRAIT_RENAISSANCE_RANGED_UNIT_PRODUCTION_NAVAL', 'EraType', 'ERA_RENAISSANCE'),
    ('BBG_TRAIT_INDUSTRIAL_RANGED_UNIT_PRODUCTION_NAVAL', 'EraType', 'ERA_INDUSTRIAL'),
    ('BBG_TRAIT_MODERN_RANGED_UNIT_PRODUCTION_NAVAL', 'EraType', 'ERA_MODERN'),
    ('BBG_TRAIT_ATOMIC_RANGED_UNIT_PRODUCTION_NAVAL', 'EraType', 'ERA_ATOMIC'),
    ('BBG_TRAIT_INFORMATION_RANGED_UNIT_PRODUCTION_NAVAL', 'EraType', 'ERA_INFORMATION');

INSERT INTO ModifierArguments (ModifierId, Name, Value) VALUES
    ('BBG_TRAIT_ANCIENT_RANGED_UNIT_PRODUCTION_NAVAL', 'UnitPromotionClass', 'PROMOTION_CLASS_NAVAL_RANGED'),
    ('BBG_TRAIT_CLASSICAL_RANGED_UNIT_PRODUCTION_NAVAL', 'UnitPromotionClass', 'PROMOTION_CLASS_NAVAL_RANGED'),
    ('BBG_TRAIT_MEDIEVAL_RANGED_UNIT_PRODUCTION_NAVAL', 'UnitPromotionClass', 'PROMOTION_CLASS_NAVAL_RANGED'),
    ('BBG_TRAIT_RENAISSANCE_RANGED_UNIT_PRODUCTION_NAVAL', 'UnitPromotionClass', 'PROMOTION_CLASS_NAVAL_RANGED'),
    ('BBG_TRAIT_INDUSTRIAL_RANGED_UNIT_PRODUCTION_NAVAL', 'UnitPromotionClass', 'PROMOTION_CLASS_NAVAL_RANGED'),
    ('BBG_TRAIT_MODERN_RANGED_UNIT_PRODUCTION_NAVAL', 'UnitPromotionClass', 'PROMOTION_CLASS_NAVAL_RANGED'),
    ('BBG_TRAIT_ATOMIC_RANGED_UNIT_PRODUCTION_NAVAL', 'UnitPromotionClass', 'PROMOTION_CLASS_NAVAL_RANGED'),
    ('BBG_TRAIT_INFORMATION_RANGED_UNIT_PRODUCTION_NAVAL', 'UnitPromotionClass', 'PROMOTION_CLASS_NAVAL_RANGED');

INSERT INTO TraitModifiers (TraitType, ModifierId) VALUES
    ('TRAIT_CIVILIZATION_TA_SETI', 'BBG_TRAIT_ANCIENT_RANGED_UNIT_PRODUCTION_NAVAL'),
    ('TRAIT_CIVILIZATION_TA_SETI', 'BBG_TRAIT_CLASSICAL_RANGED_UNIT_PRODUCTION_NAVAL'),
    ('TRAIT_CIVILIZATION_TA_SETI', 'BBG_TRAIT_MEDIEVAL_RANGED_UNIT_PRODUCTION_NAVAL'),
    ('TRAIT_CIVILIZATION_TA_SETI', 'BBG_TRAIT_RENAISSANCE_RANGED_UNIT_PRODUCTION_NAVAL'),
    ('TRAIT_CIVILIZATION_TA_SETI', 'BBG_TRAIT_INDUSTRIAL_RANGED_UNIT_PRODUCTION_NAVAL'),
    ('TRAIT_CIVILIZATION_TA_SETI', 'BBG_TRAIT_MODERN_RANGED_UNIT_PRODUCTION_NAVAL'),
    ('TRAIT_CIVILIZATION_TA_SETI', 'BBG_TRAIT_ATOMIC_RANGED_UNIT_PRODUCTION_NAVAL'),
    ('TRAIT_CIVILIZATION_TA_SETI', 'BBG_TRAIT_INFORMATION_RANGED_UNIT_PRODUCTION_NAVAL');

-- 30/11/24 Ancient unit gets -5 agaisnt city center, see Base/Units.sql
INSERT INTO TypeTags (Type, Tag) VALUES
    ('UNIT_NUBIAN_PITATI', 'CLASS_MALUS_CITY_CENTER');

--==============================================================
--******                START BIASES                      ******
--==============================================================
DELETE FROM StartBiasTerrains WHERE CivilizationType='CIVILIZATION_NUBIA' AND TerrainType='TERRAIN_DESERT_HILLS';
DELETE FROM StartBiasTerrains WHERE CivilizationType='CIVILIZATION_NUBIA' AND TerrainType='TERRAIN_DESERT';
--UPDATE StartBiasTerrains SET Tier=2 WHERE CivilizationType='CIVILIZATION_NUBIA' AND TerrainType='TERRAIN_DESERT_HILLS';
--UPDATE StartBiasTerrains SET Tier=2 WHERE CivilizationType='CIVILIZATION_NUBIA' AND TerrainType='TERRAIN_DESERT';
-- 04/10/22 from T4 to T2
INSERT OR IGNORE INTO StartBiasTerrains (CivilizationType , TerrainType , Tier)
    VALUES
    ('CIVILIZATION_NUBIA', 'TERRAIN_PLAINS', 2),
    ('CIVILIZATION_NUBIA', 'TERRAIN_PLAINS_HILLS', 2);


--==============================================================
--******                     PYRAMIDS                     ******
--==============================================================

-- Nubian Pyramid can also be built on flat plains
INSERT OR IGNORE INTO Improvement_ValidTerrains (ImprovementType, TerrainType)
    VALUES
    ('IMPROVEMENT_PYRAMID' , 'TERRAIN_PLAINS'),
    ('IMPROVEMENT_PYRAMID' , 'TERRAIN_GRASS');

-- December 19, 2026: Can built on hills at feudalism but -1 prod
INSERT INTO Modifiers (ModifierId, ModifierType, SubjectRequirementSetId)
    SELECT 'BBG_NUBIA_' || TerrainType || '_PYRAMID', 'MODIFIER_PLAYER_CITIES_ADJUST_IMPROVEMENT_VALID_TERRAIN', 'BBG_UTILS_PLAYER_HAS_CIVIC_FEUDALISM_REQSET' FROM Terrains WHERE Hills=1 AND TerrainType!='TERRAIN_DESERT_HILLS';
INSERT INTO ModifierArguments (ModifierId, Name, Value)
    SELECT 'BBG_NUBIA_' || TerrainType || '_PYRAMID', 'ImprovementType', 'IMPROVEMENT_PYRAMID' FROM Terrains WHERE Hills=1 AND TerrainType!='TERRAIN_DESERT_HILLS' UNION
    SELECT 'BBG_NUBIA_' || TerrainType || '_PYRAMID', 'TerrainType', TerrainType FROM Terrains WHERE Hills=1 AND TerrainType!='TERRAIN_DESERT_HILLS';
INSERT INTO TraitModifiers (TraitType, ModifierId)
    SELECT 'TRAIT_CIVILIZATION_TA_SETI', 'BBG_NUBIA_' || TerrainType || '_PYRAMID' FROM Terrains WHERE Hills=1 AND TerrainType!='TERRAIN_DESERT_HILLS';

INSERT OR IGNORE INTO Requirements (RequirementId, RequirementType) VALUES
    ('BBG_REQUIRES_PLOT_HAS_PYRAMID', 'REQUIREMENT_PLOT_IMPROVEMENT_TYPE_MATCHES');
INSERT OR IGNORE INTO RequirementArguments (RequirementId, Name, Value) VALUES
    ('BBG_REQUIRES_PLOT_HAS_PYRAMID', 'ImprovementType', 'IMPROVEMENT_PYRAMID');

INSERT OR IGNORE INTO Requirements (RequirementId, RequirementType)
    SELECT 'BBG_REQUIRES_PLOT_HAS_' || TerrainType, 'REQUIREMENT_PLOT_TERRAIN_TYPE_MATCHES' FROM Terrains WHERE Hills=1 AND TerrainType!='TERRAIN_DESERT_HILLS';
INSERT OR IGNORE INTO RequirementArguments (RequirementId, Name, Value)
    SELECT 'BBG_REQUIRES_PLOT_HAS_' || TerrainType, 'TerrainType', TerrainType FROM Terrains WHERE Hills=1 AND TerrainType!='TERRAIN_DESERT_HILLS';
INSERT INTO RequirementSets (RequirementSetId, RequirementSetType)
    SELECT 'BBG_PLOT_HAS_PYRAMID_' || TerrainType || '_REQSET', 'REQUIREMENTSET_TEST_ALL' FROM Terrains WHERE Hills=1 AND TerrainType!='TERRAIN_DESERT_HILLS';
INSERT INTO RequirementSetRequirements (RequirementSetId, RequirementId)
    SELECT 'BBG_PLOT_HAS_PYRAMID_' || TerrainType || '_REQSET', 'BBG_REQUIRES_PLOT_HAS_' || TerrainType FROM Terrains WHERE Hills=1 AND TerrainType!='TERRAIN_DESERT_HILLS' UNION
    SELECT 'BBG_PLOT_HAS_PYRAMID_' || TerrainType || '_REQSET', 'BBG_REQUIRES_PLOT_HAS_PYRAMID' FROM Terrains WHERE Hills=1 AND TerrainType!='TERRAIN_DESERT_HILLS';

INSERT INTO Modifiers (ModifierId, ModifierType, SubjectRequirementSetId)
	SELECT 'BBG_PYRAMID_HILL_PROD_MALUS_' || TerrainType, 'MODIFIER_PLAYER_ADJUST_PLOT_YIELD', 'BBG_PLOT_HAS_PYRAMID_' || TerrainType || '_REQSET' FROM Terrains WHERE Hills=1 AND TerrainType!='TERRAIN_DESERT_HILLS';
INSERT INTO ModifierArguments (ModifierId, Name, Value)
    SELECT 'BBG_PYRAMID_HILL_PROD_MALUS_' || TerrainType, 'Amount', -1 FROM Terrains WHERE Hills=1 AND TerrainType!='TERRAIN_DESERT_HILLS' UNION
    SELECT 'BBG_PYRAMID_HILL_PROD_MALUS_' || TerrainType, 'YieldType', 'YIELD_PRODUCTION' FROM Terrains WHERE Hills=1 AND TerrainType!='TERRAIN_DESERT_HILLS';
INSERT INTO TraitModifiers (TraitType, ModifierId)
	SELECT 'TRAIT_CIVILIZATION_TA_SETI', 'BBG_PYRAMID_HILL_PROD_MALUS_' || TerrainType FROM Terrains WHERE Hills=1 AND TerrainType!='TERRAIN_DESERT_HILLS';

-- 05/09/2021 Pyramid moved to craftsmanship
UPDATE Improvements SET PrereqTech=NULL, PrereqCivic='CIVIC_CRAFTSMANSHIP' WHERE ImprovementType='IMPROVEMENT_PYRAMID';

-- 01/12/24 Nubia gets +40% production on districts when a Pyramid is in the city (from 20%, doubled when adjacent to city center) 
-- Pyramid can be placed on any flat tiles, limited to one per city and non adjacent to another pyramid
-- Nubian district gets standard adjacency from nubian pyramid
-- Base Nubian Pyramid is +2 food/2 faith
-- Encampment and Aerodrome give +1 production to Pyramid, Diplo Quarter and Gov Plaza give +1 culture/2 gold, city center +1 food (from +2)

-- Nubia gets +40% production on districts when a Pyramid is in the city (from 20%, doubled when adjacent to city center) 
-- Nubian Pyramid double district bonus even if not adjacent to city center
/*UPDATE Modifiers SET SubjectRequirementSetId=NULL WHERE ModifierId='TRAIT_PYRAMID_DISTRICT_PRODUCTION_MODIFIER';
UPDATE Modifiers SET ModifierType='MODIFIER_SINGLE_CITY_ADJUST_DISTRICT_PRODUCTION_MODIFIER' WHERE ModifierId='TRAIT_PYRAMID_DISTRICT_PRODUCTION_MODIFIER';
UPDATE ModifierArguments SET Value=20 WHERE ModifierId='TRAIT_PYRAMID_DISTRICT_PRODUCTION_MODIFIER' AND Name='Amount';*/
--DELETE FROM TraitModifiers WHERE ModifierId='TRAIT_LEADER_KANDAKE_OF_MEROE';
/*INSERT INTO ImprovementModifiers (ImprovementType, ModifierID) VALUES
    ('IMPROVEMENT_PYRAMID', 'TRAIT_PYRAMID_DISTRICT_PRODUCTION_MODIFIER');*/

-- November 29, 2026: Fix pyramid prod: removed above BBG code (does mean needs next to city centre again)

-- Pyramid can be placed on any flat tiles, limited to one per city and non adjacent to another pyramid
UPDATE Improvements SET OnePerCity=0, SameAdjacentValid=0 WHERE ImprovementType='IMPROVEMENT_PYRAMID';

UPDATE Improvements SET PrereqCivic='CIVIC_CRAFTSMANSHIP' WHERE ImprovementType='IMPROVEMENT_PYRAMID';

INSERT OR IGNORE INTO ExcludedAdjacencies (TraitType , YieldChangeId) VALUES
    ('TRAIT_CIVILIZATION_TA_SETI' , 'Government_Culture'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'Government_Science'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'Government_Faith'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'Government_Production'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'Government_Gold'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'River_Gold'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'Harbor_Gold'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'District_Gold'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'Mountains_Science1'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'Mountains_Science2'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'Mountains_Science3'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'Mountains_Science4'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'Mountains_Science5'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'Geothermal_Science'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'Jungle_Science'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'District_Science'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'SeaResource_Gold'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'Harbor_City_Gold'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'Wonder_Culture'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'District_Culture'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'NaturalWonder_Faith'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'Mountain_Faith1'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'Mountain_Faith2'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'Mountain_Faith3'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'Mountain_Faith4'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'Mountain_Faith5'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'Forest_Faith'),
    ('TRAIT_CIVILIZATION_TA_SETI' , 'District_Faith');


-- 01/12/24 removed
-- Base Nubian Pyramid is +2 food/2 faith
--UPDATE Improvements SET OnePerCity=1, SameAdjacentValid=0 WHERE ImprovementType='IMPROVEMENT_PYRAMID';

-- Nubian district gets standard adjacency from nubian pyramid
/*INSERT INTO Adjacency_YieldChanges (ID, Description, YieldType, YieldChange, TilesRequired, AdjacentImprovement) VALUES
    ('BBG_PYRAMID_DISTRICT_SCIENCE', 'LOC_BBG_PYRAMID_DISTRICT_SCIENCE_DESC', 'YIELD_SCIENCE', 3, 1, 'IMPROVEMENT_PYRAMID'),
    ('BBG_PYRAMID_DISTRICT_PRODUCTION', 'LOC_BBG_PYRAMID_DISTRICT_PRODUCTION_DESC', 'YIELD_PRODUCTION', 2, 1, 'IMPROVEMENT_PYRAMID'),
    ('BBG_PYRAMID_DISTRICT_CULTURE', 'LOC_BBG_PYRAMID_DISTRICT_CULTURE_DESC', 'YIELD_CULTURE', 3, 1, 'IMPROVEMENT_PYRAMID'),
    ('BBG_PYRAMID_DISTRICT_FAITH', 'LOC_BBG_PYRAMID_DISTRICT_FAITH_DESC', 'YIELD_FAITH', 2, 1, 'IMPROVEMENT_PYRAMID'),
    ('BBG_PYRAMID_DISTRICT_GOLD', 'LOC_BBG_PYRAMID_DISTRICT_GOLD_DESC', 'YIELD_GOLD', 4, 1, 'IMPROVEMENT_PYRAMID');*/
--INSERT INTO District_Adjacencies (DistrictType, YieldChangeId) VALUES
    --('DISTRICT_CAMPUS', 'BBG_PYRAMID_DISTRICT_SCIENCE'),
    --('DISTRICT_INDUSTRIAL_ZONE', 'BBG_PYRAMID_DISTRICT_PRODUCTION'),
    --('DISTRICT_THEATER', 'BBG_PYRAMID_DISTRICT_CULTURE'),
    --('DISTRICT_HOLY_SITE', 'BBG_PYRAMID_DISTRICT_FAITH'),
    --('DISTRICT_COMMERCIAL_HUB', 'BBG_PYRAMID_DISTRICT_GOLD'),
    --('DISTRICT_HARBOR', 'BBG_PYRAMID_DISTRICT_GOLD');

UPDATE Adjacency_YieldChanges SET YieldChange=3 WHERE ID='Pyramid_CampusAdjacency';
UPDATE Adjacency_YieldChanges SET YieldChange=3 WHERE ID='Pyramid_TheaterAdjacency';
UPDATE Adjacency_YieldChanges SET YieldChange=2 WHERE ID='Pyramid_IndustrialZoneAdjacency';
UPDATE Adjacency_YieldChanges SET YieldChange=2 WHERE ID='Pyramid_HolySiteAdjacency';
UPDATE Adjacency_YieldChanges SET YieldChange=4 WHERE ID='Pyramid_CommercialHubAdjacency';
UPDATE Adjacency_YieldChanges SET YieldChange=4 WHERE ID='Pyramid_HarborAdjacency';

-- Encampment and Aerodrome give +1 production to Pyramid, and Gov Plaza give +1 culture/2 gold
INSERT INTO Adjacency_YieldChanges (ID, Description, YieldType, YieldChange, TilesRequired, AdjacentDistrict) VALUES
    ('BBG_PYRAMID_GOV_CULTURE', 'Placeholder', 'YIELD_CULTURE', 2, 1, 'DISTRICT_GOVERNMENT'),
    ('BBG_PYRAMID_GOV_GOLD', 'Placeholder', 'YIELD_GOLD', 3, 1, 'DISTRICT_GOVERNMENT'),
    ('BBG_PYRAMID_GOV_SCIENCE', 'Placeholder', 'YIELD_SCIENCE', 1, 1, 'DISTRICT_GOVERNMENT'),
    ('BBG_PYRAMID_AQUEDUCT_FOOD', 'Placeholder', 'YIELD_FOOD', 1, 1, 'DISTRICT_AQUEDUCT'),
    ('BBG_PYRAMID_ENCAMPMENT_PROD', 'Placeholder', 'YIELD_PRODUCTION', 2, 1, 'DISTRICT_ENCAMPMENT'),
    ('BBG_PYRAMID_AERODROME_PROD', 'Placeholder', 'YIELD_PRODUCTION', 2, 1, 'DISTRICT_AERODROME');
INSERT INTO Improvement_Adjacencies (ImprovementType, YieldChangeId) VALUES
    ('IMPROVEMENT_PYRAMID', 'BBG_PYRAMID_GOV_CULTURE'),
    ('IMPROVEMENT_PYRAMID', 'BBG_PYRAMID_GOV_GOLD'),
    ('IMPROVEMENT_PYRAMID', 'BBG_PYRAMID_GOV_SCIENCE'),
    ('IMPROVEMENT_PYRAMID', 'BBG_PYRAMID_AQUEDUCT_FOOD'),
    ('IMPROVEMENT_PYRAMID', 'BBG_PYRAMID_ENCAMPMENT_PROD'),
    ('IMPROVEMENT_PYRAMID', 'BBG_PYRAMID_AERODROME_PROD');
