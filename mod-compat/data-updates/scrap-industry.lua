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
-- prevents the insulated copper cable and rubber from doing the same, at least by default.

-- No mercy means that even basic intermediates can fail and produce scrap. This option actually is
-- not recommended by the author!
local mercy_mode = not settings.startup["scrap-industry-no-mercy"].value


-- Makes all the outlets drop copper scrap, sinc ethe use insulated copper cable.
ScrapIndustry.items[ID.item.insulated_cable] = {
    scrap = "copper-scrap", scale = ScrapIndustry.COMMON, failrate = 0.02
}

-- Makes rubber, a chemical product, not degrade into its constituent components.
ScrapIndustry.recipes[ID.recipe.synthetic_rubber] = { ignore = true }

if mercy_mode then
    -- Makes none of the insulated cable recipes produce any kind scrap.
    ScrapIndustry.recipes[ID.recipe.elastomer_cable]  = { ignore = true }
    ScrapIndustry.recipes[ID.recipe.rubber_cable]     = { ignore = true }
    ScrapIndustry.recipes[ID.recipe.plastic_cable]    = { ignore = true }
    if MOD.basic_chemistry then
        ScrapIndustry.recipes[ID.recipe.syn_bar_cable] = { ignore = true }
    end
else
    -- Allows copper scrap from insulated cable, but removes plastic bits from the plastic
    -- variant, for the sake of consistency with the rest of the recipes.
    ScrapIndustry.recipes[ID.recipe.plastic_cable] = {
        fake_ingredients = {{ type = "item", name = "copper-cable", amount = 2 }}
    }
end

---------------------------------------------------------------------------------------------------
-- END NOTES
---------------------------------------------------------------------------------------------------
