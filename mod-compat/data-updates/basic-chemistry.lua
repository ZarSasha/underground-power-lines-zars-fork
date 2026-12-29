---------------------------------------------------------------------------------------------------
--  ┏┓┏┓┳┳┓┏┓┏┓┏┳┓┳┳┓┳┓ ┳┏┳┓┓┏
--  ┃ ┃┃┃┃┃┃┃┣┫ ┃ ┃┣┫┃┃ ┃ ┃ ┗┫
--  ┗┛┗┛┛ ┗┣┛┛┗ ┻ ┻┻┛┻┗┛┻ ┻ ┗┛
---------------------------------------------------------------------------------------------------
local MOD  = require "shared.mod"
if not MOD.basic_chemistry then return end
local ID   = require "shared.names"
local FPD  = require "functions.prototypes-database"
---------------------------------------------------------------------------------------------------
-- BASIC CHEMISTRY
---------------------------------------------------------------------------------------------------
-- Basic Chemistry adds provides crude plastic early on. This adaptation creates a new recipe for
-- insulated copper cable that takes advantage of it. Unlocks with the relevant tech.

--- RECIPE ---

do
    local icon_variant = settings.startup["bc-synthetic-plate-icon"].value
    local synthetic_bar_cable = {
        type = "recipe",
        name = ID.recipe.syn_bar_cable,
        icons = {
            { icon = "__"..MOD.name.."__/graphics/icons/insulated-cable.png",
                icon_size = 64, scale = 0.500, shift = { 0, 0} },
            { icon = "__basic-chemistry__/graphics/icons/synthetic-"..icon_variant..".png",
                icon_size = 64, scale = 0.250, shift = {-8,-8} }
        },
        categories = { "crafting" },
        --subgroup = "",
        order = "a[basic-intermediates]-c[insulated-copper-cable-0-synthetic-bar]",
        enabled = false,
        energy_required = 0.5,
        ingredients = {
            { type = "item", name = "copper-cable",          amount = 2 },
            { type = "item", name = "bc-synthetic-plate",    amount = 1 }
        },
        results = {
            { type = "item", name = ID.item.insulated_cable, amount = 2 }
        },
        allow_productivity = true,
        auto_recycle = true
    }
    data:extend({synthetic_bar_cable})
end

--- TECH ---

FPD.AddRecipeUnlock("bc-basic-chemistry", ID.recipe.syn_bar_cable)

---------------------------------------------------------------------------------------------------
-- END NOTES
---------------------------------------------------------------------------------------------------
