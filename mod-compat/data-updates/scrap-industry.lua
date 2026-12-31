---------------------------------------------------------------------------------------------------
--  ┏┓┏┓┳┳┓┏┓┏┓┏┳┓┳┳┓┳┓ ┳┏┳┓┓┏
--  ┃ ┃┃┃┃┃┃┃┣┫ ┃ ┃┣┫┃┃ ┃ ┃ ┗┫
--  ┗┛┗┛┛ ┗┣┛┛┗ ┻ ┻┻┛┻┗┛┻ ┻ ┗┛
---------------------------------------------------------------------------------------------------
local MOD  = require "shared.mod"
if not MOD.scrappy_industry then return end
local ID   = require "shared.names"
--local FPL  = require "functions.prototypes-local"
--local FPD  = require "functions.prototypes-database"
---------------------------------------------------------------------------------------------------
-- SCRAPPY INDUSTRY
---------------------------------------------------------------------------------------------------
-- Scrappy Industry causes recipes for final products as well as most of the later intermediates to
-- sometimes fail and also sometimes produce scrap. This adaptation makes all the electric outlets
-- produce copper scrap, just like their vanilla counterparts, but prevents the insulated copper
-- cable and rubber from doing the same.

-- Makes any recipes containing the insulated copper cable (that would be the electric outlets)
-- produce an amount of copper scrap similar to those containing copper cable from the base game.
-- Whatever insulating material went into its production, will be lost.
ScrapIndustry.items[ID.item.insulated_cable] = {
    scrap = "copper-scrap", scale = ScrapIndustry.COMMON, failrate = 0.02
}

-- Makes all the recipes for insulated copper cable not produce any scrap.
do
    ScrapIndustry.recipes[ID.recipe.synthetic_rubber] = { ignore = true }
    ScrapIndustry.recipes[ID.recipe.elastomer_cable]  = { ignore = true }
    ScrapIndustry.recipes[ID.recipe.rubber_cable]     = { ignore = true }
    ScrapIndustry.recipes[ID.recipe.plastic_cable]    = { ignore = true }
end
if MOD.basic_chemistry then
    ScrapIndustry.recipes[ID.recipe.syn_bar_cable]    = { ignore = true }
end

---------------------------------------------------------------------------------------------------
-- END NOTES
---------------------------------------------------------------------------------------------------
