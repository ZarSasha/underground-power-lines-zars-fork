---------------------------------------------------------------------------------------------------
--  ┏┓┏┓┳┳┓┏┓┏┓┏┳┓┳┳┓┳┓ ┳┏┳┓┓┏
--  ┃ ┃┃┃┃┃┃┃┣┫ ┃ ┃┣┫┃┃ ┃ ┃ ┗┫
--  ┗┛┗┛┛ ┗┣┛┛┗ ┻ ┻┻┛┻┗┛┻ ┻ ┗┛
---------------------------------------------------------------------------------------------------
local MOD  = require "shared.mod"
if not MOD.scrap_industry then return end
local ID   = require "shared.names"
--local FPL  = require "functions.prototypes-local"
--local FPD  = require "functions.prototypes-database"
---------------------------------------------------------------------------------------------------
-- SCRAPPY INDUSTRY
---------------------------------------------------------------------------------------------------
-- Scrappy Industry causes recipes for final products and generally the more advanced intermediates
-- to sometimes fail and also sometimes produce scrap. This adaptation makes all of the electric
-- outlets have a chance of producing copper scrap, just like their vanilla counterparts, but
-- prevents the insulated copper cable and rubber from doing the same, at least if mercy mode is
-- enabled (default).

local mercy_mode = not settings.startup["scrap-industry-no-mercy"].value

ScrapIndustry.items[ID.item.insulated_cable] = {
    scrap = "copper-scrap", scale = ScrapIndustry.COMMON, failrate = 0.02
}

if mercy_mode then
    ScrapIndustry.recipes[ID.recipe.synthetic_rubber] = { ignore = true }
    ScrapIndustry.recipes[ID.recipe.elastomer_cable]  = { ignore = true }
    ScrapIndustry.recipes[ID.recipe.rubber_cable]     = { ignore = true }
    ScrapIndustry.recipes[ID.recipe.plastic_cable]    = { ignore = true }
    if MOD.basic_chemistry then
        ScrapIndustry.recipes[ID.recipe.syn_bar_cable]    = { ignore = true }
    end
end

---------------------------------------------------------------------------------------------------
-- END NOTES
---------------------------------------------------------------------------------------------------

-- For some reason, the failure rates and fractions of scrap production are not exactly the same as
-- those of the electic poles. Don't know why.
