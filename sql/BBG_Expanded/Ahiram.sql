-- ========================================================================
-- =                              AHIRAM                                  =
-- ========================================================================

INSERT INTO Modifiers (ModifierId, ModifierType) VALUES
    ('BBG_AHIRAM_TRADEROUTE_LUXURY_PROD', 'MODIFIER_PLAYER_CITIES_TRADE_ROUTE_YIELD_PER_LOCAL_LUXURY_RESOURCE_FOR_INTERNATIONAL'),
    ('BBG_AHIRAM_TRADEROUTE_LUXURY_GOLD', 'MODIFIER_PLAYER_CITIES_TRADE_ROUTE_YIELD_PER_LOCAL_LUXURY_RESOURCE_FOR_INTERNATIONAL');

INSERT INTO ModifierArguments (ModifierId, Name, Value) VALUES
    ('BBG_AHIRAM_TRADEROUTE_LUXURY_PROD', 'YieldType', 'YIELD_PRODUCTION'),
    ('BBG_AHIRAM_TRADEROUTE_LUXURY_PROD', 'Amount', 0.5),
    ('BBG_AHIRAM_TRADEROUTE_LUXURY_GOLD', 'YieldType', 'YIELD_GOLD'),
    ('BBG_AHIRAM_TRADEROUTE_LUXURY_GOLD', 'Amount', 2);

INSERT INTO TraitModifiers (TraitType, ModifierId) VALUES
    ('TRAIT_LEADER_LIME_PHOE_AHIRAM_MERCHANT_PRINCES', 'BBG_AHIRAM_TRADEROUTE_LUXURY_PROD'),
    ('TRAIT_LEADER_LIME_PHOE_AHIRAM_MERCHANT_PRINCES', 'BBG_AHIRAM_TRADEROUTE_LUXURY_GOLD');


-- ==========================================================
-- =                      ROYAL TOMB                        =
-- ==========================================================

-- 19/08/25 Bonus Science moved from Merchants to Admirals, base science reduced to +0
-- DELETE FROM TraitModifiers WHERE ModifierId='MOD_LIME_ATTACH_TOMB_SCIENCE_BUFF';
UPDATE Modifiers SET SubjectRequirementSetId='UNIT_IS_ADMIRAL' WHERE ModifierId='MOD_LIME_ATTACH_TOMB_SCIENCE_BUFF';
--UPDATE ModifierArguments SET YieldType='YIELD_GOLD' WHERE ModifierId='MOD_LIME_TOMB_SCIENCE_BUFF';
UPDATE Building_YieldChanges SET YieldChange=3 WHERE YieldType='YIELD_SCIENCE' AND BuildingType='LEADER_BUILDING_LIME_PHOE_AHIRAM_TOMB';

-- December 14, 2026: +3 merchants from harbour and harbour buildings if city has royal tomb
INSERT INTO RequirementSets (RequirementSetId, RequirementSetType)
    SELECT 'BBG_CITY_HAS_ROYAL_TOMB_AND_' || BuildingType, 'REQUIREMENTSET_TEST_ALL' FROM Buildings WHERE PrereqDistrict='DISTRICT_HARBOR';
INSERT INTO RequirementSetRequirements (RequirementSetId, RequirementId)
    SELECT 'BBG_CITY_HAS_ROYAL_TOMB_AND_' || BuildingType, 'BBG_UTILS_CITY_HAS_LEADER_BUILDING_LIME_PHOE_AHIRAM_TOMB_REQUIREMENT' FROM Buildings WHERE PrereqDistrict='DISTRICT_HARBOR' UNION
    SELECT 'BBG_CITY_HAS_ROYAL_TOMB_AND_' || BuildingType, 'BBG_UTILS_CITY_HAS_' || BuildingType || '_REQUIREMENT' FROM Buildings WHERE PrereqDistrict='DISTRICT_HARBOR';
INSERT INTO Modifiers (ModifierId, ModifierType, SubjectRequirementSetId)
    SELECT 'BBG_AHIRAM_GREAT_MERCHANT_POINT_GIVER_FROM_ROYAL_TOMB_AND_' || BuildingType, 'MODIFIER_PLAYER_CITIES_ATTACH_MODIFIER', 'BBG_CITY_HAS_ROYAL_TOMB_AND_' || BuildingType FROM Buildings WHERE PrereqDistrict='DISTRICT_HARBOR' UNION
    SELECT 'BBG_AHIRAM_GREAT_MERCHANT_POINT_FROM_ROYAL_TOMB_AND_' || BuildingType, 'MODIFIER_SINGLE_CITY_ADJUST_GREAT_PERSON_POINT', NULL || BuildingType FROM Buildings WHERE PrereqDistrict='DISTRICT_HARBOR';
INSERT INTO ModifierArguments (ModifierId, Name, Value)
    SELECT 'BBG_AHIRAM_GREAT_MERCHANT_POINT_GIVER_FROM_ROYAL_TOMB_AND_' || BuildingType, 'ModifierId', 'BBG_AHIRAM_GREAT_MERCHANT_POINT_FROM_ROYAL_TOMB_AND_' || BuildingType FROM Buildings WHERE PrereqDistrict='DISTRICT_HARBOR' UNION
    SELECT 'BBG_AHIRAM_GREAT_MERCHANT_POINT_FROM_ROYAL_TOMB_AND_' || BuildingType, 'GreatPersonClassType', 'GREAT_PERSON_CLASS_MERCHANT' FROM Buildings WHERE PrereqDistrict='DISTRICT_HARBOR' UNION
    SELECT 'BBG_AHIRAM_GREAT_MERCHANT_POINT_FROM_ROYAL_TOMB_AND_' || BuildingType, 'Amount', 3 FROM Buildings WHERE PrereqDistrict='DISTRICT_HARBOR';
INSERT INTO TraitModifiers (TraitType, ModifierId)
    SELECT 'TRAIT_LEADER_LIME_PHOE_AHIRAM_MERCHANT_PRINCES', 'BBG_AHIRAM_GREAT_MERCHANT_POINT_GIVER_FROM_ROYAL_TOMB_AND_' || BuildingType FROM Buildings WHERE PrereqDistrict='DISTRICT_HARBOR';

UPDATE Buildings SET Maintenance=0 WHERE BuildingType='LEADER_BUILDING_LIME_PHOE_AHIRAM_TOMB';

DELETE FROM Building_YieldDistrictCopies WHERE BuildingType='LEADER_BUILDING_LIME_PHOE_AHIRAM_TOMB';
