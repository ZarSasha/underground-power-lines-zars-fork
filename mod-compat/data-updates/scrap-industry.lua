---------------------------------------------------------------------------------------------------
--  ┏┓┏┓┳┳┓┏┓┏┓┏┳┓┳┳┓┳┓ ┳┏┳┓┓┏
--  ┃ ┃┃┃┃┃┃┃┣┫ ┃ ┃┣┫┃┃ ┃ ┃ ┗┫
--  ┗┛┗┛┛ ┗┣┛┛┗ ┻ ┻┻┛┻┗┛┻ ┻ ┗┛
---------------------------------------------------------------------------------------------------
local MOD  = require "shared.mod"
if not MOD.scrap_industry then return end
local ID   = require "shared.names"
---------------------------------------------------------------------------------------------------
-- SCRAPPY INDUSTRY
---------------------------------------------------------------------------------------------------
-- Scrappy Industry makes recipes for final products and many intermediates sometimes fail and also
-- sometimes produce scrap. This adaptation does several things: 1) It gives all of the electric
-- outlet recipes a chance of producing copper scrap, just like their vanilla counterparts; 2) it
-- allows the recipes for insulated copper cable to fail and produce copper scrap, but only if
-- "no mercy" mode is selected in the settings (the insulating material is lost, even plastic);
-- 3) it prevents the recipe for rubber from ever failing or producing any scrap.

-- No mercy means that even basic intermediates like iron sticks, gears and copper cables can both
-- fail and produce scrap.
local mercy_mode = not settings.startup["scrap-industry-no-mercy"].value

-- Makes all the outlets drop copper scrap, since they use insulated copper cable. The insulating
-- material is just lost if the process fails.
ScrapIndustry.items[ID.item.insulated_cable] = {
    scrap = "copper-scrap", scale = ScrapIndustry.COMMON, failrate = 0.02
}

-- Ensures that the recipe for rubber, a chemical product, neither fails nor produces any scrap.
ScrapIndustry.recipes[ID.recipe.synthetic_rubber] = { ignore = true }

if mercy_mode then
    -- Mercy: Ensures that none of the insulated cable recipes fail or produce any kind of scrap.
    ScrapIndustry.recipes[ID.recipe.elastomer_cable] = { ignore = true }
    ScrapIndustry.recipes[ID.recipe.rubber_cable]    = { ignore = true }
    ScrapIndustry.recipes[ID.recipe.plastic_cable]   = { ignore = true }
    if MOD.basic_chemistry then
        ScrapIndustry.recipes[ID.recipe.syn_bar_cable] = { ignore = true }
    end
else
    -- No mercy: Allows copper scrap from the recipe for insulated cable, but still removes plastic
    -- bits from the plastic variant, for the sake of consistency with the rest of the recipes.
    ScrapIndustry.recipes[ID.recipe.plastic_cable] = {
        fake_ingredients = {{ type = "item", name = "copper-cable", amount = 2 }}
    }
end

---------------------------------------------------------------------------------------------------
-- END NOTES
---------------------------------------------------------------------------------------------------
