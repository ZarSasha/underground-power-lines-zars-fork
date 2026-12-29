---------------------------------------------------------------------------------------------------
--  ┏┓┏┓┳┳┓┏┓┏┓┏┳┓┳┳┓┳┓ ┳┏┳┓┓┏
--  ┃ ┃┃┃┃┃┃┃┣┫ ┃ ┃┣┫┃┃ ┃ ┃ ┗┫
--  ┗┛┗┛┛ ┗┣┛┛┗ ┻ ┻┻┛┻┗┛┻ ┻ ┗┛
---------------------------------------------------------------------------------------------------
local MOD  = require "shared.mod"
if MOD.SPACE_AGE or not MOD.bz_natural_gas_2 then return end
local ID   = require "shared.names"
local FPD  = require "functions.prototypes-database"
---------------------------------------------------------------------------------------------------
-- NATURAL GAS
---------------------------------------------------------------------------------------------------
-- Natural Gas (by Morganni) is an unofficial patch to the mod of the same name by Brevven. It does
-- not have support for Space Age. It provides bakelite, an early alternative to plastic. This
-- adaptation creates a new recipe for insulated copper cable that takes advantage of it. Unlocks
-- with the relevant tech.

--- RECIPE ---

local bakelite_cable = {
    type = "recipe",
    name = ID.recipe.bakelite_cable,
    icons = {
        { icon = "__"..MOD.name.."__/graphics/icons/insulated-cable.png",
            icon_size =  64, scale = 0.500, shift = { 0, 0} },
        { icon = "__bzgas2__/graphics/icons/bakelite.png",
            icon_size = 128, scale = 0.250, shift = {-8,-8} }
    },
    categories = { "crafting" },
    --subgroup = "",
    order = "a[basic-intermediates]-c[insulated-copper-cable-0-bakelite]",
    enabled = false,
    energy_required = 0.5,
    ingredients = {
        { type = "item", name = "copper-cable",          amount = 2 },
        { type = "item", name = "bakelite",              amount = 1 }
    },
    results = {
        { type = "item", name = ID.item.insulated_cable, amount = 2 }
    },
    allow_productivity = true,
    auto_recycle = true
}

data:extend({bakelite_cable})

--- TECH ---

FPD.AddRecipeUnlock("bakelite", ID.recipe.bakelite_cable)

---------------------------------------------------------------------------------------------------
-- END NOTES
---------------------------------------------------------------------------------------------------
