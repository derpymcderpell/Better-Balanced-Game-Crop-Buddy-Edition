INSERT INTO RequirementSets(RequirementSetId , RequirementSetType) VALUES
    ('BBG_PLAYER_IS_GANDHI', 'REQUIREMENTSET_TEST_ANY');
INSERT INTO RequirementSetRequirements(RequirementSetId , RequirementId) VALUES
    ('BBG_PLAYER_IS_GANDHI', 'BBG_PLAYER_IS_GANDHI_REQUIREMENT');
INSERT INTO Requirements(RequirementId , RequirementType) VALUES
    ('BBG_PLAYER_IS_GANDHI_REQUIREMENT' , 'REQUIREMENT_PLAYER_LEADER_TYPE_MATCHES');
INSERT INTO RequirementArguments(RequirementId , Name, Value) VALUES
    ('BBG_PLAYER_IS_GANDHI_REQUIREMENT' , 'LeaderType', 'LEADER_GANDHI');

-- Stepwell Unique Improvement gets +1 base Faith and +1 Food moved from Professional Sports to Feudalism
UPDATE Improvement_YieldChanges SET YieldChange=1 WHERE ImprovementType='IMPROVEMENT_STEPWELL' AND YieldType='YIELD_FAITH'; 
UPDATE Improvement_BonusYieldChanges SET PrereqCivic='CIVIC_FEUDALISM' WHERE Id='20';
-- Stepwells get +1 food per adajacent farm | November 28, 2026: 1 faith from farms
INSERT INTO Adjacency_YieldChanges (ID, Description, YieldType, YieldChange, TilesRequired, AdjacentImprovement) VALUES
    ('BBG_STEPWELL_FOOD', 'Placeholder', 'YIELD_FOOD', 1, 1, 'IMPROVEMENT_FARM'),
    ('BBG_STEPWELL_FAITH', 'Placeholder', 'YIELD_FAITH', 1, 1, 'IMPROVEMENT_FARM');
INSERT INTO Improvement_Adjacencies (ImprovementType, YieldChangeId) VALUES
    ('IMPROVEMENT_STEPWELL', 'BBG_STEPWELL_FOOD'),
    ('IMPROVEMENT_STEPWELL', 'BBG_STEPWELL_FAITH');
INSERT INTO ExcludedAdjacencies(TraitType, YieldChangeId)
   SELECT TraitType, 'BBG_STEPWELL_FAITH' FROM CivilizationTraits WHERE CivilizationType != 'CIVILIZATION_INDIA' GROUP BY CivilizationType;
INSERT INTO ExcludedAdjacencies(TraitType, YieldChangeId) VALUES
	('TRAIT_LEADER_ARTHASHASTRA', 'BBG_STEPWELL_FAITH');

-- +1 gold to farms adj to stepwell
INSERT INTO Requirements (RequirementId, RequirementType) VALUES
    ('BBG_REQUIRES_PLOT_ADJACENT_TO_STEPWELL', 'REQUIREMENT_PLOT_ADJACENT_IMPROVEMENT_TYPE_MATCHES');
INSERT INTO RequirementArguments (RequirementId, Name, Value) VALUES
    ('BBG_REQUIRES_PLOT_ADJACENT_TO_STEPWELL', 'ImprovementType', 'IMPROVEMENT_STEPWELL');
INSERT INTO RequirementSets(RequirementSetId , RequirementSetType) VALUES
	('BBG_GANDHI_STEPWELL_ADJACENT', 'REQUIREMENTSET_TEST_ALL');
INSERT INTO RequirementSetRequirements(RequirementSetId , RequirementId) VALUES
	('BBG_GANDHI_STEPWELL_ADJACENT', 'BBG_REQUIRES_PLOT_ADJACENT_TO_STEPWELL'),
	('BBG_GANDHI_STEPWELL_ADJACENT', 'BBG_PLAYER_IS_GANDHI_REQUIREMENT');
INSERT INTO Modifiers(ModifierId, ModifierType, RunOnce, Permanent, SubjectRequirementSetId) VALUES
    ('BBG_FARM_GOLD_STEPWELL', 'MODIFIER_SINGLE_PLOT_ADJUST_PLOT_YIELDS', 0, 0, 'BBG_GANDHI_STEPWELL_ADJACENT');
INSERT INTO ModifierArguments(ModifierId, Name, Value) VALUES
    ('BBG_FARM_GOLD_STEPWELL', 'Amount', '1'),
    ('BBG_FARM_GOLD_STEPWELL', 'YieldType', 'YIELD_GOLD');
INSERT INTO ImprovementModifiers(ImprovementType, ModifierID) VALUES
    ('IMPROVEMENT_FARM', 'BBG_FARM_GOLD_STEPWELL');

DELETE FROM ImprovementModifiers WHERE ModifierId='STEPWELL_FARMADJACENCY_FOOD';

-- -- 14/07/26 Indian Stepwells get +1 production and +1 Faith per adjacent holy site
-- -- 23/07/26 removed
-- INSERT INTO Improvement_YieldChanges (ImprovementType, YieldType, YieldChange) VALUES
--     ('IMPROVEMENT_STEPWELL', 'YIELD_PRODUCTION', 0);
-- INSERT INTO Adjacency_YieldChanges (ID, Description, YieldType, YieldChange, TilesRequired, AdjacentDistrict) VALUES
--     ('BBG_STEPWELL_FAITH', 'Placeholder', 'YIELD_FAITH', 1, 1, 'DISTRICT_HOLY_SITE'),
--     ('BBG_STEPWELL_PRODUCTION', 'Placeholder', 'YIELD_PRODUCTION', 1, 1, 'DISTRICT_HOLY_SITE');
-- INSERT INTO Improvement_Adjacencies (ImprovementType, YieldChangeId) VALUES
--     ('IMPROVEMENT_STEPWELL', 'BBG_STEPWELL_FAITH'),
--     ('IMPROVEMENT_STEPWELL', 'BBG_STEPWELL_PRODUCTION');
-- DELETE FROM ImprovementModifiers WHERE ModifierId='STEPWELL_HOLYSITEADJACENCY_FAITH';

-- -- 14/07/26 Indian Stepwells gives +1 adjacency to holy site
-- INSERT INTO Adjacency_YieldChanges (ID, Description, YieldType, YieldChange, TilesRequired, AdjacentImprovement) VALUES
--     ('BBG_STEPWELL_DISTRICT_FAITH', 'LOC_BBG_STEPWELL_DISTRICT_FAITH', 'YIELD_FAITH', 1, 1, 'IMPROVEMENT_STEPWELL');
-- INSERT INTO District_Adjacencies (DistrictType, YieldChangeId) VALUES
--     ('DISTRICT_HOLY_SITE', 'BBG_STEPWELL_DISTRICT_FAITH');

-- 25/06/25 Amenity per different religion changed to 1 amenity if city following India's religion
DELETE FROM TraitModifiers WHERE ModifierId='TRAIT_AMENITIES_FOR_MIN_FOLLOWERS';
INSERT INTO Modifiers (ModifierId, ModifierType, SubjectRequirementSetId) VALUES
    ('BBG_INDIA_AMENITY_RELIGION', 'MODIFIER_PLAYER_CITIES_ADJUST_AMENITIES_FROM_RELIGION', 'CITY_FOLLOWS_RELIGION_REQUIREMENTS');
INSERT INTO ModifierArguments (ModifierId, Name, Value) VALUES
    ('BBG_INDIA_AMENITY_RELIGION', 'Amount', 1);
INSERT INTO TraitModifiers (TraitType, ModifierId) VALUES
    ('TRAIT_CIVILIZATION_DHARMA', 'BBG_INDIA_AMENITY_RELIGION');
INSERT INTO Types (Type, Kind) VALUES
    ('MODIFIER_PLAYER_CITIES_ADJUST_AMENITIES_FROM_RELIGION', 'KIND_MODIFIER');
INSERT INTO DynamicModifiers (ModifierType, CollectionType, EffectType) VALUES
    ('MODIFIER_PLAYER_CITIES_ADJUST_AMENITIES_FROM_RELIGION', 'COLLECTION_PLAYER_CITIES', 'EFFECT_ADJUST_CITY_AMENITIES_FROM_RELIGION');


-- ==================
-- India (Gandhi)
-- ==================
-- Extra belief when founding a Religion
INSERT INTO Modifiers (ModifierId, ModifierType, SubjectRequirementSetId) VALUES
    ('EXTRA_BELIEF_MODIFIER', 'MODIFIER_PLAYER_ADD_BELIEF', 'HAS_A_RELIGION_BBG');
INSERT INTO TraitModifiers (TraitType, ModifierId) VALUES
    ('TRAIT_LEADER_SATYAGRAHA', 'EXTRA_BELIEF_MODIFIER');
INSERT INTO RequirementSets (RequirementSetId, RequirementSetType) VALUES
    ('HAS_A_RELIGION_BBG', 'REQUIREMENTSET_TEST_ALL');
INSERT INTO RequirementSetRequirements (RequirementSetId, RequirementId) VALUES
    ('HAS_A_RELIGION_BBG', 'REQUIRES_FOUNDED_RELIGION_BBG');
INSERT INTO Requirements (RequirementId, RequirementType, Inverse) VALUES
    ('REQUIRES_FOUNDED_RELIGION_BBG', 'REQUIREMENT_FOUNDED_NO_RELIGION', 1);


-- +1 movement to builders
-- INSERT INTO TraitModifiers (TraitType, ModifierId) VALUES
--     ('TRAIT_LEADER_SATYAGRAHA', 'GANDHI_FAST_BUILDERS');
-- INSERT INTO Modifiers (ModifierId, ModifierType, SubjectRequirementSetId) VALUES
--     ('GANDHI_FAST_BUILDERS', 'MODIFIER_PLAYER_UNITS_ADJUST_MOVEMENT', 'UNIT_IS_BUILDER');
-- INSERT INTO ModifierArguments (ModifierId, Name, Value) VALUES
--     ('GANDHI_FAST_BUILDERS', 'Amount', '1');
-- -- -- +1 movement to settlers
-- -- -- 04/07/24 Cities need to have HS
-- INSERT INTO TraitModifiers (TraitType, ModifierId) VALUES
--     ('TRAIT_LEADER_SATYAGRAHA', 'BBG_GANDHI_FAST_SETTLERS_GIVER');
-- INSERT INTO Modifiers (ModifierId, ModifierType, SubjectRequirementSetId) VALUES
--     ('BBG_GANDHI_FAST_SETTLERS_GIVER', 'MODIFIER_PLAYER_UNITS_ADJUST_MOVEMENT', 'UNIT_IS_SETTLER');
-- INSERT INTO ModifierArguments (ModifierId, Name, Value) VALUES
--     ('BBG_GANDHI_FAST_SETTLERS_GIVER', 'Amount', '1');
-- INSERT INTO RequirementSetRequirements (RequirementSetId, RequirementId) VALUES
--     ('UNIT_IS_SETTLER', 'REQUIREMENT_UNIT_IS_SETTLER');
-- INSERT INTO RequirementSets (RequirementSetId, RequirementSetType) VALUES
--     ('UNIT_IS_SETTLER', 'REQUIREMENTSET_TEST_ALL');
-- INSERT INTO Requirements (RequirementId, RequirementType) VALUES
--     ('REQUIREMENT_UNIT_IS_SETTLER', 'REQUIREMENT_UNIT_TYPE_MATCHES');
-- INSERT INTO RequirementArguments (RequirementId, Name, Value) VALUES
--     ('REQUIREMENT_UNIT_IS_SETTLER', 'UnitType', 'UNIT_SETTLER');

-- 05/07/24 Gandhi movement settler/builder delayed to cities with hs
INSERT INTO Types (Type, Kind) VALUES
    ('BBG_ABILITY_GANDHI_SETTLER_BUILDER_MOVEMENT', 'KIND_ABILITY');
INSERT INTO TypeTags (Type, Tag) VALUES
    ('BBG_ABILITY_GANDHI_SETTLER_BUILDER_MOVEMENT', 'CLASS_BUILDER'),
    ('BBG_ABILITY_GANDHI_SETTLER_BUILDER_MOVEMENT', 'CLASS_SETTLER');
INSERT INTO UnitAbilities (UnitAbilityType, Name, Description, Inactive) VALUES
    ('BBG_ABILITY_GANDHI_SETTLER_BUILDER_MOVEMENT', 'LOC_BBG_ABILITY_GANDHI_SETTLER_BUILDER_MOVEMENT_NAME', 'LOC_BBG_ABILITY_GANDHI_SETTLER_BUILDER_MOVEMENT_DESC', 1);
INSERT INTO UnitAbilityModifiers (UnitAbilityType, ModifierId) VALUES
    ('BBG_ABILITY_GANDHI_SETTLER_BUILDER_MOVEMENT', 'BBG_ABILITY_GANDHI_SETTLER_BUILDER_MOVEMENT_MODIFIER');
INSERT INTO Modifiers (ModifierId, ModifierType, Permanent, SubjectRequirementSetId) VALUES
    ('BBG_ABILITY_GANDHI_SETTLER_BUILDER_MOVEMENT_GIVER', 'MODIFIER_SINGLE_CITY_GRANT_ABILITY_FOR_TRAINED_UNITS', 0, 'BBG_PLAYER_IS_GANDHI'),
    ('BBG_ABILITY_GANDHI_SETTLER_BUILDER_MOVEMENT_MODIFIER', 'MODIFIER_PLAYER_UNIT_ADJUST_MOVEMENT', 1, NULL);
INSERT INTO ModifierArguments (ModifierId, Name, Value) VALUES
    ('BBG_ABILITY_GANDHI_SETTLER_BUILDER_MOVEMENT_GIVER', 'AbilityType', 'BBG_ABILITY_GANDHI_SETTLER_BUILDER_MOVEMENT'),
    ('BBG_ABILITY_GANDHI_SETTLER_BUILDER_MOVEMENT_MODIFIER', 'Amount', 1);
INSERT INTO DistrictModifiers (DistrictType, ModifierId) VALUES
    ('DISTRICT_HOLY_SITE', 'BBG_ABILITY_GANDHI_SETTLER_BUILDER_MOVEMENT_GIVER');


-- 15/12/22 Gandhi faith per city following religion
-- 02/11/23 Removed
-- INSERT INTO Modifiers (ModifierId, ModifierType) VALUES
--  ('BBG_TRAIT_FAITH_PER_CITY_FOLLOWING_RELIGION', 'MODIFIER_PLAYER_RELIGION_ADD_PLAYER_BELIEF_YIELD');
-- INSERT INTO ModifierArguments (ModifierId, Name, Value) VALUES
--  ('BBG_TRAIT_FAITH_PER_CITY_FOLLOWING_RELIGION', 'BeliefYieldType', 'BELIEF_YIELD_PER_CITY'),
--  ('BBG_TRAIT_FAITH_PER_CITY_FOLLOWING_RELIGION', 'YieldType', 'YIELD_FAITH'),
--  ('BBG_TRAIT_FAITH_PER_CITY_FOLLOWING_RELIGION', 'Amount', '1'),
--  ('BBG_TRAIT_FAITH_PER_CITY_FOLLOWING_RELIGION', 'PerXItems', '1');
-- INSERT INTO TraitModifiers (TraitType, ModifierId) VALUES
--  ('TRAIT_LEADER_SATYAGRAHA', 'BBG_TRAIT_FAITH_PER_CITY_FOLLOWING_RELIGION');

-- 10/03/2024 nerf gandhi war weariness to 50%
UPDATE ModifierArguments SET Value=50 WHERE ModifierId='TRAIT_INCREASE_ENEMY_WAR_WEARINESS' AND Name='Amount';

-- November 28, 2026: Remove faith from founders
DELETE FROM TraitModifiers WHERE ModifierId='TRAIT_FAITH_PEACEFUL_FOUNDERS';

-- Novemeber 28, 2026: Enemies receive 50% more war weariness in Gandhi's territory
INSERT INTO Modifiers (ModifierId, ModifierType) VALUES
    ('BBG_GANDHI_WAR_DOMESTIC_WEARINESS', 'MODIFIER_PLAYER_ADJUST_WAR_WEARINESS');
INSERT INTO ModifierArguments (ModifierId, Name, Value) VALUES
    ('BBG_GANDHI_WAR_DOMESTIC_WEARINESS', 'Amount', 50),
    ('BBG_GANDHI_WAR_DOMESTIC_WEARINESS', 'Enemy', 1),
    ('BBG_GANDHI_WAR_DOMESTIC_WEARINESS', 'Domestic', 0);
INSERT INTO TraitModifiers (TraitType, ModifierId) VALUES
    ('TRAIT_LEADER_SATYAGRAHA', 'BBG_GANDHI_WAR_DOMESTIC_WEARINESS');

-- November 28, 2026: Can faith-buy civilian and support units with faith in cities with a worship building; discount of 30%
INSERT OR IGNORE INTO Modifiers (ModifierId, ModifierType, SubjectRequirementSetId)
    SELECT 'BBG_GANDHI_PURCHASE_LANDCIVILIAN_WITH_' || BuildingType, 'MODIFIER_CITY_ENABLE_UNIT_FAITH_PURCHASE', 'BBG_UTILS_CITY_HAS_' || BuildingType FROM Buildings WHERE PrereqDistrict='DISTRICT_HOLY_SITE' AND EnabledByReligion=1; 

INSERT OR IGNORE INTO ModifierArguments (ModifierId, Name, Value)
	SELECT 'BBG_GANDHI_PURCHASE_LANDCIVILIAN_WITH_' || BuildingType, 'Tag', 'CLASS_LANDCIVILIAN' FROM Buildings WHERE PrereqDistrict='DISTRICT_HOLY_SITE' AND EnabledByReligion=1 UNION
	SELECT 'BBG_GANDHI_PURCHASE_LANDCIVILIAN_WITH_' || BuildingType, 'Tag', 'CLASS_SUPPORT' FROM Buildings WHERE PrereqDistrict='DISTRICT_HOLY_SITE' AND EnabledByReligion=1;

INSERT OR IGNORE INTO TraitModifiers (TraitType, ModifierId)
	SELECT 'TRAIT_LEADER_SATYAGRAHA', 'BBG_GANDHI_PURCHASE_LANDCIVILIAN_WITH_' || BuildingType FROM Buildings WHERE PrereqDistrict='DISTRICT_HOLY_SITE' AND EnabledByReligion=1;

-- discount 30% on faith buying units with worship building
INSERT OR IGNORE INTO Modifiers (ModifierId, ModifierType, SubjectRequirementSetId) SELECT
	'BBG_GANDHI_PURCHASE_SUPPORT_WITH_WORSHIP_' || UnitType || '_CHEAPER', 'MODIFIER_SINGLE_CITY_ADJUST_UNIT_PURCHASE_COST', 'BBG_PLAYER_IS_GANDHI' FROM Units;
INSERT OR IGNORE INTO ModifierArguments (ModifierId, Name, Value)
	SELECT 'BBG_GANDHI_PURCHASE_SUPPORT_WITH_WORSHIP_' || UnitType || '_CHEAPER', 'Amount', 30 FROM Units UNION
	SELECT 'BBG_GANDHI_PURCHASE_SUPPORT_WITH_WORSHIP_' || UnitType || '_CHEAPER', 'UnitType', UnitType FROM Units;
INSERT OR IGNORE INTO BuildingModifiers(BuildingType, ModifierId)
	SELECT 'BUILDING_CATHEDRAL', 'BBG_GANDHI_PURCHASE_SUPPORT_WITH_WORSHIP_' || UnitType || '_CHEAPER' FROM Units UNION
	SELECT 'BUILDING_GURDWARA', 'BBG_GANDHI_PURCHASE_SUPPORT_WITH_WORSHIP_' || UnitType || '_CHEAPER' FROM Units UNION
	SELECT 'BUILDING_MEETING_HOUSE', 'BBG_GANDHI_PURCHASE_SUPPORT_WITH_WORSHIP_' || UnitType || '_CHEAPER' FROM Units UNION
	SELECT 'BUILDING_MOSQUE', 'BBG_GANDHI_PURCHASE_SUPPORT_WITH_WORSHIP_' || UnitType || '_CHEAPER' FROM Units UNION
	SELECT 'BUILDING_PAGODA', 'BBG_GANDHI_PURCHASE_SUPPORT_WITH_WORSHIP_' || UnitType || '_CHEAPER' FROM Units UNION
	SELECT 'BUILDING_SYNAGOGUE', 'BBG_GANDHI_PURCHASE_SUPPORT_WITH_WORSHIP_' || UnitType || '_CHEAPER' FROM Units UNION
	SELECT 'BUILDING_WAT', 'BBG_GANDHI_PURCHASE_SUPPORT_WITH_WORSHIP_' || UnitType || '_CHEAPER' FROM Units UNION
	SELECT 'BUILDING_STUPA', 'BBG_GANDHI_PURCHASE_SUPPORT_WITH_WORSHIP_' || UnitType || '_CHEAPER' FROM Units UNION
	SELECT 'BUILDING_DAR_E_MEHR', 'BBG_GANDHI_PURCHASE_SUPPORT_WITH_WORSHIP_' || UnitType || '_CHEAPER' FROM Units;


-- November 28, 2026: Stepwells can be built on hills
INSERT OR IGNORE INTO Improvement_ValidTerrains (ImprovementType, TerrainType) VALUES
	('IMPROVEMENT_STEPWELL', 'TERRAIN_GRASS_HILLS'),
	('IMPROVEMENT_STEPWELL', 'TERRAIN_PLAINS_HILLS'),
	('IMPROVEMENT_STEPWELL', 'TERRAIN_DESERT_HILLS'),
	('IMPROVEMENT_STEPWELL', 'TERRAIN_TUNDRA_HILLS'),
	('IMPROVEMENT_STEPWELL', 'TERRAIN_SNOW_HILLS');

-- November 28, 2026: Stepwells gain faith at Theology and Reformed Church for Gandhi
INSERT INTO RequirementSets(RequirementSetId, RequirementSetType) VALUES
    --('BBG_GANDHI_HAS_THEOLOGY', 'REQUIREMENTSET_TEST_ALL'),
    ('BBG_GANDHI_HAS_REFORMED_CHURCH', 'REQUIREMENTSET_TEST_ALL');
INSERT INTO RequirementSetRequirements(RequirementSetId, RequirementId) VALUES
    --('BBG_GANDHI_HAS_THEOLOGY', 'BBG_UTILS_PLAYER_HAS_CIVIC_THEOLOGY_REQUIREMENT'),
    --('BBG_GANDHI_HAS_THEOLOGY', 'BBG_PLAYER_IS_GANDHI_REQUIREMENT'),
    ('BBG_GANDHI_HAS_REFORMED_CHURCH', 'BBG_UTILS_PLAYER_HAS_CIVIC_REFORMED_CHURCH_REQUIREMENT'),
    ('BBG_GANDHI_HAS_REFORMED_CHURCH', 'BBG_PLAYER_IS_GANDHI_REQUIREMENT');
INSERT INTO Modifiers (ModifierId, ModifierType, SubjectRequirementSetId) VALUES
    --('BBG_GANDHI_FAITH_STEPWELL_THEOLOGY', 'MODIFIER_SINGLE_PLOT_ADJUST_PLOT_YIELDS', 'BBG_GANDHI_HAS_THEOLOGY'),
    ('BBG_GANDHI_FAITH_STEPWELL_REFORMED_CHURCH', 'MODIFIER_SINGLE_PLOT_ADJUST_PLOT_YIELDS', 'BBG_GANDHI_HAS_REFORMED_CHURCH');
INSERT INTO ModifierArguments (ModifierId, Name, Value) VALUES
    --('BBG_GANDHI_FAITH_STEPWELL_THEOLOGY', 'YieldType', 'YIELD_FAITH'),
    --('BBG_GANDHI_FAITH_STEPWELL_THEOLOGY', 'Amount', 1),
    ('BBG_GANDHI_FAITH_STEPWELL_REFORMED_CHURCH', 'YieldType', 'YIELD_FAITH'),
    ('BBG_GANDHI_FAITH_STEPWELL_REFORMED_CHURCH', 'Amount', 1);
INSERT INTO ImprovementModifiers (ImprovementType , ModifierId) VALUES
    --('IMPROVEMENT_STEPWELL', 'BBG_GANDHI_FAITH_STEPWELL_THEOLOGY'),
    ('IMPROVEMENT_STEPWELL', 'BBG_GANDHI_FAITH_STEPWELL_REFORMED_CHURCH');

-- 19/12/23 Varus cost 5 horse
UPDATE Units SET StrategicResource='RESOURCE_HORSES' WHERE UnitType='UNIT_INDIAN_VARU';
INSERT INTO Units_XP2 (UnitType, ResourceCost) VALUES
    ('UNIT_INDIAN_VARU', 10);

-- 04/07/26 varu (-3cs near them instead of -5cs), 60prod -> 55
UPDATE Units SET Cost=110 WHERE UnitType='UNIT_INDIAN_VARU';
UPDATE ModifierArguments SET Value='-3' WHERE ModifierId='VARU_NEGATIVE_COMBAT_MODIFIER' AND Name='Amount';
