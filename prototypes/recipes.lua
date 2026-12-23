local function generate_void_icons(fluid_icons)
    local icons = fluid_icons
    if not icons then return end

    icons = table.deepcopy(icons)
    table.insert(icons, 1, {
        icon = "__core__/graphics/filter-blacklist.png",
        icon_size = 101,
    })
    return icons
end

data:extend{
{
    type = "recipe",
    name = "muriatic-solution-separation",
    icon = "__Muria-Graphics__/graphics/icons/muriatic-solution-separation.png",
    enabled = false,
    energy_required = 2,
    subgroup = "muria-acidworking",
    order = "a",
    ingredients = {
        {type = "fluid", name = "muriatic-solution",   amount = 50},
    },
    results = {
        {type = "fluid", name = "chlorine", amount = 75},
        {type = "fluid", name = "hydronium", amount = 20},
        {type = "item", name = "cotunnite", amount = 1}
    },
    allow_productivity = true,
    categories = {"chemistry","acidworking"},
    auto_recycle = false,
    crafting_machine_tint =
    {
        primary = {r = 0, g = 1, b = 0, a = 1.000},
        secondary = {r = 0, g = 1, b = 0, a = 1.000},
        tertiary = {r = 0, g = 1, b = 0, a = 1.000},
        quaternary = {r = 0, g = 1, b = 0, a = 1.000}
    }
},
{
    type = "recipe",
    name = "hydronium-destruction",
    icon = "__Muria-Graphics__/graphics/icons/hydronium-destruction.png",
    enabled = false,
    energy_required = 1,
    subgroup = "muria-acidworking",
    order = "b",
    ingredients = {
        {type = "fluid", name = "hydronium",   amount = 10},
    },
    results = {
        {type = "fluid", name = "oxygen", amount = 40},
        {type = "fluid", name = "hydrogen", amount = 120}
    },
    allow_productivity = true,
    categories = {"chemistry", "acidworking"},
    auto_recycle = false,
    
    crafting_machine_tint =
    {
        primary = {r = 0.98, g = 0.93, b = 0.93, a = 1.000},
        secondary = {r = 0.98, g = 0.93, b = 0.93, a = 1.000},
        tertiary = {r = 0.98, g = 0.93, b = 0.93, a = 1.000},
        quaternary = {r = 0.98, g = 0.93, b = 0.93, a = 1.000},
    }
},
{
    type = "recipe",
    name = "hydrogen-chloride",
    icon = "__Muria-Graphics__/graphics/icons/hydrogen-chloride.png",
    enabled = false,
    subgroup = "muria-acidworking",
    order = "f",
    energy_required = 2,
    ingredients = {
        {type = "fluid", name = "chlorine",   amount = 50},
        {type = "fluid", name = "hydrogen",   amount = 50},
        {type = "item", name = "copper-plate",   amount = 1},
    },
    results = {
        {type = "fluid", name = "hydrogen-chloride", amount = 50},
    },
    allow_productivity = true,
    categories = {"acidworking"},
    auto_recycle = false,
    
},
{
    type = "recipe",
    name = "molten-lead",
    icon = "__Muria-Graphics__/graphics/icons/molten-lead.png",
    enabled = false,
    subgroup = "muria-leadworking",
    order = "d",
    energy_required = 16,
    ingredients = {
        {type = "item", name = "lead",   amount = 10},
        {type = "fluid", name = "hydrogen",   amount = 100},
    },
    results = {
        {type = "fluid", name = "molten-lead", amount = 100},
    },
    allow_productivity = true,
    categories = {"leadworking"},
    auto_recycle = false,
    
},
{
    type = "recipe",
    name = "casting-lead",
    icon = "__Muria-Graphics__/graphics/icons/casting-lead-plate.png",
    enabled = false,
    subgroup = "muria-leadworking",
    order = "e",
    energy_required = 6.4,
    ingredients = {
        {type = "fluid", name = "molten-lead",   amount = 10},
        {type = "fluid", name = "hydrogen-chloride",   amount = 20},
    },
    results = {
        {type = "item", name = "lead-plate", amount = 1},
    },
    allow_productivity = true,
    categories = {"leadworking"},
    auto_recycle = false,
    
},
{
    type = "recipe",
    name = "muria-lead-plate",
    localised_name = {"item-name.lead-plate"},
    icon = "__Muria-Graphics__/graphics/icons/lead-plate.png",
    enabled = false,
    energy_required = 6.4,
    ingredients = {
        {type = "item", name = "lead",   amount = 2},
    },
    results = {
        {type = "item", name = "lead-plate", amount = 1},
    },
    allow_productivity = true,
    categories = {"smelting"},
    auto_recycle = false,
    
},
{
    type = "recipe",
    name = "lead-pellets",
    icon = "__Muria-Graphics__/graphics/icons/lead-pellets-1.png",
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item", name = "lead-plate",   amount = 2},
        {type = "fluid", name = "hydrogen",   amount = 20},
    },
    results = {
        {type = "item", name = "lead-pellets", amount = 5},
    },
    allow_productivity = true,
    categories = {"leadworking"},
    auto_recycle = true,
    
},
{
    type = "recipe",
    name = "heavy-shotgun-shell",
    icon = "__Muria-Graphics__/graphics/icons/heavy-shotgun-shell.png",
    enabled = false,
    energy_required = 10,
    ingredients = {
        {type = "item", name = "piercing-shotgun-shell",   amount = 1},
        {type = "item", name = "lead-pellets",   amount = 5},
        {type = "item", name = "iron-plate",   amount = 3},
    },
    results = {
        {type = "item", name = "heavy-shotgun-shell", amount = 1},
    },
    allow_productivity = true,
    categories = {"crafting"},
    auto_recycle = true,
},
{
    type = "recipe",
    name = "explosive-shotgun-shell",
    icon = "__Muria-Graphics__/graphics/icons/explosive-shotgun-shell.png",
    enabled = false,
    energy_required = 4,
    ingredients = {
        {type = "item", name = "shotgun-shell",   amount = 1},
        {type = "item", name = "carbon",   amount = 5},
        {type = "fluid", name = "chlorine",   amount = 5},
    },
    results = {
        {type = "item", name = "explosive-shotgun-shell", amount = 1},
    },
    allow_productivity = true,
    categories = {"crafting-with-fluid"},
    auto_recycle = true,
},
{
    type = "recipe",
    name = "toxic-rounds-magazine",
    icon = "__Muria-Graphics__/graphics/icons/toxic-rounds-magazine.png",
    enabled = false,
    energy_required = 10,
    ingredients = {
        {type = "item", name = "piercing-rounds-magazine",   amount = 1},
        {type = "item", name = "lead-plate",   amount = 2},
        {type = "fluid", name = "hydrogen-chloride",   amount = 20},
    },
    results = {
        {type = "item", name = "toxic-rounds-magazine", amount = 1},
    },
    allow_productivity = true,
    categories = {"acidworking"},
    auto_recycle = true,
    
},
{
    type = "recipe",
    name = "inert-acidworking-science-pack",
    icon = "__Muria-Graphics__/graphics/icons/inert-acidworking-science-pack.png",
    enabled = false,
    energy_required = 10,
    ingredients = {
        {type = "item", name = "heavy-shotgun-shell",   amount = 2},
        {type = "item", name = "eschatotaxite-paste",   amount = 5},
        {type = "fluid", name = "sulfuric-acid",   amount = 25},
        {type = "fluid", name = "hydrogen-chloride",   amount = 25},
    },
    results = {
        {type = "item", name = "inert-acidworking-science-pack", amount = 5},
    },
    allow_productivity = true,
    categories = {"acidworking"},
    auto_recycle = false,
    emissions_multiplier = 2,
    surface_conditions = {{property = "atmospheric-acidity", min = 100, max = 100}},    
},
{
    type = "recipe",
    name = "acidworking-science-pack-activation",
    icon = "__Muria-Graphics__/graphics/icons/acidworking-science-pack-activation.png",
    enabled = false,
    subgroup = "science-pack",
    order = "l-1",
    energy_required = 1,
    ingredients = {
        {type = "item", name = "inert-acidworking-science-pack",   amount = 1},
        {type = "fluid", name = "hydrogen-chloride",   amount = 2},
    },
    results = {
        {type = "item", name = "acidworking-science-pack", amount = 1, ignored_by_stats = 1, ignored_by_productivity = 1},
    },
    allow_productivity = false,
    allow_quality=false,
    categories = {"chemistry"},
    auto_recycle = false,
    
    emissions_multiplier = 3,    
},
{
    type = "recipe",
    name = "corroded-flask-recovery",
    icon = "__Muria-Graphics__/graphics/icons/corroded-flask-recovery.png",
    subgroup = "muria-acidworking",
    order = "z-3",
    enabled = false,
    energy_required = 2,
    ingredients = {
        {type = "item", name = "corroded-flask",   amount = 10},
        {type = "item", name = "calcite",   amount = 1},
    },
    results = {
        {type = "fluid", name = "chlorine", amount = 10},
    },
    allow_productivity = true,
    categories = {"chemistry"},
    auto_recycle = false,
    
},
{
    type = "recipe",
    name = "acidophile-lichen-cultivation",
    icon = "__Muria-Graphics__/graphics/icons/acidophile-lichen-cultivation.png",
    enabled = false,
    energy_required = 2,
    subgroup = "muria-acidworking",
    order = "d-a",
    ingredients = {
        {type = "item", name = "acidophile-lichen",   amount = 2},
        {type = "fluid", name = "chlorine",   amount = 5},
        {type = "item", name = "chloride-salts",   amount = 2},
    },
    results = {
        {type = "item", name = "acidophile-lichen", amount = 4, reset_freshness_on_craft = true,},
        {type = "item", name = "chloride-salts", amount_min = 1, amount_max = 2, ignored_by_stats = 2, ignored_by_productivity = 2},
    },
    allow_productivity = true,
    categories = {"organic", "biovat-processes"},
    auto_recycle = false,
    
},
{
    type = "recipe",
    name = "nutrients-from-acidophile-lichen",
    icon = "__Muria-Graphics__/graphics/icons/nutrients-from-acidophile-lichen.png",
    enabled = false,
    subgroup = "muria-agriculture",
    order = "c-a",
    energy_required = 2,
    ingredients = {
        {type = "item", name = "acidophile-lichen",   amount = 1},
    },
    results = {
        {type = "item", name = "nutrients", amount = 5, percent_spoiled=0.5, always_fresh = true,},
    },
    allow_productivity = true,
    categories = {"organic","biovat-processes"},
    auto_recycle = false,
},
{
    type = "recipe",
    name = "nutrients-from-eschatotaxite-sprout",
    icon = "__Muria-Graphics__/graphics/icons/nutrients-from-eschatotaxite-sprout.png",
    enabled = false,
    subgroup = "muria-agriculture",
    order = "c-b",
    energy_required = 2,
    ingredients = {
        {type = "item", name = "eschatotaxite-sprout",   amount = 5},
    },
    results = {
        {type = "item", name = "nutrients", amount = 25},
    },
    allow_productivity = true,
    categories = {"organic", "crafting", "biovat-processes"},
    auto_recycle = false,
    
},
{
    type = "recipe",
    name = "eschatotaxite-paste",
    icon = "__Muria-Graphics__/graphics/icons/eschatotaxite-paste.png",
    enabled = false,
    energy_required = 2.5,
    ingredients = {
        {type = "item", name = "eschatotaxite-sprout",   amount = 1},
        {type = "item", name = "sulfur",   amount = 2},
        {type = "fluid", name = "water",   amount = 5},
    },
    results = {
        {type = "item", name = "eschatotaxite-paste", amount = 5},
    },
    allow_productivity = true,
    categories = {"organic", "biovat-processes"},
    auto_recycle = false,    
},
{
    type = "recipe",
    name = "eschatotaxite-paste-drying",
    icon = "__Muria-Graphics__/graphics/icons/eschatotaxite-paste-drying.png",
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "item", name = "eschatotaxite-paste",   amount = 5},},
    results = {
        {type = "item", name = "dried-eschatotaxite-paste", amount = 5, ignored_by_productivity = 5},
        {type = "fluid", name = "water",   amount = 3, ignored_by_stats = 3, ignored_by_productivity = 3},
    },
    allow_productivity = false,
    allow_quality = false,
    categories = {"chemistry"},
    auto_recycle = false,    
},
{
    type = "recipe",
    name = "rehydrating-eschatotaxite-paste",
    icon = "__Muria-Graphics__/graphics/icons/rehydrating-eschatotaxite-paste.png",
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "item", name = "dried-eschatotaxite-paste",   amount = 5},
        {type = "fluid", name = "water",   amount = 20},},
    results = {
        {type = "item", name = "eschatotaxite-paste", amount = 5, ignored_by_stats = 5, ignored_by_productivity = 5},
    },
    allow_productivity = false,
    allow_quality = false,
    categories = {"chemistry"},
    auto_recycle = false,    
},
{
    type = "recipe",
    name = "chloric-fuel",
    icon = "__Muria-Graphics__/graphics/icons/chloric-fuel.png",
    enabled = false,
    energy_required = 2,
    ingredients = {
        {type = "item", name = "acidophile-lichen",   amount = 5},
        {type = "fluid", name = "chlorine",   amount = 10},
        {type = "fluid", name = "oxygen",   amount = 10},
    },
    results = {
        {type = "item", name = "chloric-fuel", amount = 5},
    },
    allow_productivity = true,
    categories = {"organic", "biovat-processes"},
    auto_recycle = false,
    
},
{
    type = "recipe",
    name = "artificial-lichen-colony",
    icon = "__Muria-Graphics__/graphics/icons/artificial-lichen-colony.png",
    enabled = false,
    energy_required = 2,
    ingredients = {
        {type = "item", name = "acidophile-lichen",   amount = 5},
        {type = "fluid", name = "hydrogen-chloride",   amount = 15},
        {type = "fluid", name = "hydrogen-fluoride",   amount = 15},
        {type = "item", name = "foundation",   amount = 10},
    },
    results = {
        {type = "item", name = "artificial-lichen-colony", amount = 10},
    },
    allow_productivity = false,
    categories = {"acidworking"},
    auto_recycle = false,
    surface_conditions = {{property = "gravity", min = 8, max = 9}},
},
{
    type = "recipe",
    name = "artificial-muriatic-soil",
    icon = "__Muria-Graphics__/graphics/icons/artificial-muriatic-soil.png",
    enabled = false,
    energy_required = 2,
    ingredients = {
        {type = "item", name = "eschatotaxite-sprout",   amount = 5},
        {type = "fluid", name = "hydrogen-chloride",   amount = 15},
        {type = "fluid", name = "hydrogen-fluoride",   amount = 15},
        {type = "item", name = "foundation",   amount = 10},
    },
    results = {
        {type = "item", name = "artificial-muriatic-soil", amount = 10},
    },
    allow_productivity = false,
    categories = {"acidworking"},
    auto_recycle = false,
    surface_conditions = {{property = "gravity", min = 9, max = 9}},
},
{
    type = "recipe",
    name = "hydrogen-chloride-from-biter-egg",
    icon = "__Muria-Graphics__/graphics/icons/hydrogen-chloride-from-biter-egg.png",
    enabled = false,
    energy_required = 2,
    subgroup = "offworld-chlorine-compounds-production",
    order = "c",
    ingredients = {
        {type = "item", name = "biter-egg",   amount = 1},
        {type = "fluid", name = "water",   amount = 20},
    },
    results = {
        {type = "fluid", name = "hydrogen-chloride", amount = 100},
    },
    allow_productivity = true,
    categories = {"organic", "biovat-processes", "chemistry"},
    auto_recycle = false,
    
},
{
    type = "recipe",
    name = "hydrogen-chloride-from-spoilage",
    icon = "__Muria-Graphics__/graphics/icons/hydrogen-chloride-from-spoilage.png",
    enabled = false,
    subgroup = "offworld-chlorine-compounds-production",
    order = "b", 
    energy_required = 2,
    ingredients = {
        {type = "item", name = "spoilage",   amount = 25},
        {type = "fluid", name = "water",   amount = 30},
    },
    results = {
        {type = "fluid", name = "hydrogen-chloride", amount = 50},
    },
    allow_productivity = true,
    categories = {"organic", "biovat-processes", "chemistry"},
    auto_recycle = false,
    surface_conditions = {{property = "atmospheric-acidity", max = 99}},
},
{
    type = "recipe",
    name = "oxyhydrogen-combustion",
    icon = "__Muria-Graphics__/graphics/icons/oxyhydrogen-combustion.png",
    enabled = false,
    energy_required = 0.5,
    subgroup = "muria-acidworking",
    order = "b-b",
    ingredients = {
        {type = "fluid", name = "oxygen",   amount = 15},
        {type = "fluid", name = "hydrogen",   amount = 15},
        {type = "item", name = "carbon",   amount = 1},
    },
    results = {
        {type = "fluid", name = "steam", amount = 500, temperature = 500},
    },
    allow_productivity = false,
    categories = {"chemistry"},
    auto_recycle = false,
    surface_conditions = {{property = "atmospheric-acidity", min = 100, max = 100}},
    crafting_machine_tint =
    {
      primary = {r = 0.409, g = 0.694, b = 0.895, a = 1.000}, 
      secondary = {r = 1.000, g = 1.000, b = 1.000, a = 1.000},
      tertiary = {r = 0.540, g = 0.520, b = 0.520, a = 1.000}, 
      quaternary = {r = 0.750, g = 0.750, b = 0.750, a = 1.000}, 
    }
},
{
    type = "recipe",
    name = "hydrogen-chloride-explosives",
    icon = "__Muria-Graphics__/graphics/icons/hydrogen-chloride-explosives.png",
    enabled = false,
    subgroup = "muria-alt-recipes",
    order = "c",
    energy_required = 6,
    ingredients = {
        {type = "fluid", name = "oxygen",   amount = 15},
        {type = "fluid", name = "hydrogen-chloride",   amount = 15},
        {type = "item", name = "carbon",   amount = 5},
    },
    results = {
        {type = "item", name = "explosives", amount = 2},
    },
    allow_productivity = true,
    categories = {"acidworking"},
    auto_recycle = false,
    
},
{
    type = "recipe",
    name = "hydrogen-chloride-lead-battery",
    icon = "__Muria-Graphics__/graphics/icons/hydrogen-chloride-lead-battery.png",
    enabled = false,
    subgroup = "muria-alt-recipes",
    order = "b",
    energy_required = 6,
    ingredients = {
        {type = "fluid", name = "hydrogen-chloride",   amount = 10},
        {type = "item", name = "iron-stick",   amount = 2},
        {type = "item", name = "lead-plate",   amount = 2},
    },
    results = {
        {type = "item", name = "battery", amount = 2},
    },
    allow_productivity = true,
    categories = {"acidworking"},
    auto_recycle = false,
    
},
{
    type = "recipe",
    name = "water-electrolysis",
    icon = "__Muria-Graphics__/graphics/icons/water-electrolysis.png",
    enabled = false,
    subgroup = "fluid-recipes",
    order = "e",
    energy_required = 4,
    ingredients = {
        {type = "fluid", name = "water",   amount = 10},
        {type = "item", name = "copper-cable",   amount = 2},
    },
    results = {
        {type = "fluid", name = "oxygen",   amount = 10},
        {type = "fluid", name = "hydrogen",   amount = 20},
        {type = "item", name = "copper-cable",   amount = 2, independent_probability = 0.9, ignored_by_stats = 2, ignored_by_productivity = 2},
    },
    allow_productivity = false,
    categories = {"chemistry"},
    auto_recycle = false,
    
    surface_conditions = {{property = "atmospheric-acidity", max = 99}},
    crafting_machine_tint =
    {
      primary = {r = 0.409, g = 0.694, b = 0.895, a = 1.000}, 
      secondary = {r = 1.000, g = 1.000, b = 1.000, a = 1.000},
      tertiary = {r = 0.540, g = 0.520, b = 0.520, a = 1.000}, 
      quaternary = {r = 0.750, g = 0.750, b = 0.750, a = 1.000}, 
    }
},
{
    type = "recipe",
    name = "crude-oil-from-eschatotaxite-paste",
    icon = "__Muria-Graphics__/graphics/icons/crude-oil-from-eschatotaxite-paste.png",
    enabled = false,
    energy_required = 2.5,
    subgroup = "muria-agriculture",
    order = "d",
    ingredients = {
        {type = "item", name = "eschatotaxite-paste",   amount = 5},
        {type = "fluid", name = "chlorine",   amount = 20},
    },
    results = {
        {type = "fluid", name = "crude-oil",   amount = 100},
    },
    allow_productivity = true,
    categories = {"oil-processing"},
    auto_recycle = false,
    crafting_machine_tint =
    {
        primary = {r = 0, g = 1, b = 0, a = 1.000},
        secondary = {r = 0, g = 1, b = 0, a = 1.000},
        tertiary = {r = 0, g = 1, b = 0, a = 1.000},
        quaternary = {r = 0, g = 1, b = 0, a = 1.000}
    }
},
{
    type = "recipe",
    name = "acidthrower-ammo",
    icon = "__Muria-Graphics__/graphics/icons/acidthrower-ammo.png",
    enabled = false,
    energy_required = 12,
    ingredients = {
        {type = "item", name = "lead-plate",   amount = 5},
        {type = "fluid", name = "hydrogen-chloride",   amount = 25},
        {type = "fluid", name = "sulfuric-acid",   amount = 25},
    },
    results = {
        {type = "item", name = "acidthrower-ammo",   amount = 1},
    },
    allow_productivity = true,
    categories = {"acidworking"},
    auto_recycle = false,
    
},
{
    type = "recipe",
    name = "acidthrower",
    icon = "__Muria-Graphics__/graphics/icons/acidthrower.png",
    enabled = false,
    energy_required = 20,
    ingredients = {
        {type = "item", name = "lead-plate",   amount = 5},
        {type = "item", name = "anti-corrosion-cladding",   amount = 5},
        {type = "item", name = "iron-gear-wheel",   amount = 15},
        {type = "item", name = "pipe",   amount = 5},
    },
    results = {
        {type = "item", name = "acidthrower",   amount = 1},
    },
    allow_productivity = true,
    surface_conditions = {{property = "atmospheric-acidity", min = 100, max = 100}},
    categories = {"acidworking"},
    auto_recycle = false,
    
},
 {
    type = "recipe",
    name = "oxygenated-copper-bacteria-cultivation",
    icon = "__Muria-Graphics__/graphics/icons/oxygenated-copper-bacteria-cultivation.png",
    categories = {"organic", "biovat-processes"},
    surface_conditions =
    {
      {
        property = "pressure",
        min = 2000,
        max = 2000
      }
    },
    subgroup = "agriculture-processes",
    order = "b[agriculture]-d[bacteria]-d[copper-bacteria-cultivation]-b",
    enabled = false,
    allow_productivity = true,
    energy_required = 4,
    ingredients =
    {
      {type = "item", name = "copper-bacteria", amount = 1},
      {type = "item", name = "bioflux", amount = 1},
      {type = "fluid", name = "oxygen",   amount = 5},
    },
    results =
    {
      {type = "item", name = "copper-bacteria", amount = 8, reset_freshness_on_craft = true,}
    },
    crafting_machine_tint =
    {
      primary = {r = 1.000, g = 0.457, b = 0.000, a = 1.000},
      secondary = {r = 1.000, g = 0.196, b = 0.000, a = 1.000}, 
    },
    show_amount_in_title = false
  },
  {
    type = "recipe",
    name = "oxygenated-iron-bacteria-cultivation",
    icon = "__Muria-Graphics__/graphics/icons/oxygenated-iron-bacteria-cultivation.png",
    categories = {"organic", "biovat-processes"},
    surface_conditions =
    {
      {
        property = "pressure",
        min = 2000,
        max = 2000
      }
    },
    subgroup = "agriculture-processes",
    order = "b[agriculture]-d[bacteria]-b[iron-bacteria-cultivation]-b",
    enabled = false,
    allow_productivity = true,
    energy_required = 4,
    ingredients =
    {
      {type = "item", name = "iron-bacteria", amount = 1},
      {type = "item", name = "bioflux", amount = 1},
      {type = "fluid", name = "oxygen",   amount = 5},
    },
    results =
    {
      {type = "item", name = "iron-bacteria", amount = 8, reset_freshness_on_craft = true,}
    },
    crafting_machine_tint =
    {
      primary = {r = 0.000, g = 0.500, b = 1.000, a = 1.000}, -- #007fffff
      secondary = {r = 0.095, g = 0.412, b = 0.822, a = 1.000}, -- #1868d1ff
    },
    show_amount_in_title = false
  },
  {
    type = "recipe",
    name = "holmium-chloride",
    icon = "__Muria-Graphics__/graphics/icons/holmium-chloride.png",
    enabled = false,
    energy_required = 10,
    ingredients = {
        {type = "fluid", name = "hydrogen-chloride",   amount = 20},
        {type = "fluid", name = "holmium-solution",   amount = 50},
    },
    results = {
        {type = "item", name = "holmium-chloride", amount = 1},
    },
    allow_productivity = true,
    categories = {"chemistry", "acidworking"},
    auto_recycle = false,
    
    surface_conditions =
    {
      {
        property = "magnetic-field",
        min = 99,
        max = 99
      }
    },
},
{
    type = "recipe",
    name = "hydrogen-chloride-oxidation",
    icon = "__Muria-Graphics__/graphics/icons/hydrogen-chloride-oxidation.png",
    enabled = false,
    subgroup = "muria-acidworking",
    order = "h", 
    energy_required = 6,
    ingredients = {
        {type = "fluid", name = "hydrogen-chloride",   amount = 20},
        {type = "fluid", name = "oxygen",   amount = 5},
        {type = "item", name = "copper-plate",   amount = 1},
    },
    results = {
        {type = "fluid", name = "chlorine", amount = 10},
        {type = "fluid", name = "water", amount = 10},
        {type = "item", name = "copper-plate",   amount = 1, independent_probability = 0.5, ignored_by_stats = 1, ignored_by_productivity = 1},
    },
    allow_productivity = false,
    categories = {"acidworking", "chemistry"},
    auto_recycle = false,
    
    surface_conditions = {{property = "atmospheric-acidity", max = 99}},
},
{
    type = "recipe",
    name = "polyvinyl-chloride",
    icon = "__Muria-Graphics__/graphics/icons/polyvinyl-chloride.png",
    enabled = false,
    subgroup = "muria-alt-recipes",
    order = "f",
    energy_required = 2,
    ingredients = {
        {type = "fluid", name = "chlorine",   amount = 10},
        {type = "fluid", name = "petroleum-gas",   amount = 20},
    },
    results = {
        {type = "item", name = "plastic-bar", amount = 2},
    },
    allow_productivity = true,
    categories = {"chemistry", "acidworking"},
    auto_recycle = false,
},
{
    type = "recipe",
    name = "hydrogenated-oil-processing",
    categories = {"oil-processing"},
    enabled = false,
    energy_required = 5,
    ingredients =
    {
      {type = "fluid", name = "hydrogen", amount = 200},
      {type = "fluid", name = "crude-oil", amount = 100}
    },
    results =
    {
      {type = "fluid", name = "heavy-oil", amount = 50},
      {type = "fluid", name = "light-oil", amount = 75},
      {type = "fluid", name = "petroleum-gas", amount = 100}
    },
    allow_productivity = true,
    icon = "__Muria-Graphics__/graphics/icons/hydrogenated-oil-processing.png",
    subgroup = "fluid-recipes",
    order = "a[oil-processing]-c[hydrogenated-oil-processing]"
  },
  {
    type = "recipe",
    name = "eschatotaxite-carbon-fiber",
    icon = "__Muria-Graphics__/graphics/icons/eschatotaxite-carbon-fiber.png",
    categories = {"organic", "biovat-processes"},
    subgroup = "muria-alt-recipes",
    order = "e",
    energy_required = 6,
    enabled = false,
    ingredients =
    {
      {type = "item", name = "eschatotaxite-paste", amount = 10},
      {type = "item", name = "yumako-mash", amount = 10},
      {type = "fluid", name = "hydrogen", amount = 10},
      {type = "item", name = "carbon", amount = 3}
    },
    results = {{type="item", name="carbon-fiber", amount=5}},
    allow_productivity = true,
    auto_recycle = false,
    surface_conditions = {{property = "pressure", min = 2000, max = 2000}},
    crafting_machine_tint =
    {
      primary = {r = 9, g = 0, b = 220, a = 1.000},
      secondary = {r = 0, g = 0, b = 0, a = 1.000},
    },
  },
   {
    type = "recipe",
    name = "eschatotaxite-low-density-structure",
    icon = "__Muria-Graphics__/graphics/icons/eschatotaxite-low-density-structure.png",
    categories = {"organic", "biovat-processes"},
    subgroup = "muria-alt-recipes",
    order = "d",
    energy_required = 20,
    enabled = false,
    ingredients =
    {
      {type = "item", name = "steel-plate", amount = 3},
      {type = "item", name = "copper-plate", amount = 15},
      {type = "fluid", name = "chlorine", amount = 20},
      {type = "item", name = "eschatotaxite-paste", amount = 10}
    },
    results = {{type="item", name="low-density-structure", amount=1}},
    allow_productivity = true,
    auto_recycle = false,
  },
  {
    type = "recipe",
    name = "kerolox-rocket-fuel",
    icon = "__Muria-Graphics__/graphics/icons/kerolox-rocket-fuel.png",
    energy_required = 10,
    enabled = false,
    categories = {"organic", "chemistry", "acidworking", "biovat-processes"},
    subgroup = "muria-alt-recipes",
    order = "a",
    ingredients =
    {
      {type="fluid", name = "light-oil", amount= 50},
      {type="fluid", name = "oxygen", amount = 20}
    },
    results = {{type="item", name="rocket-fuel", amount=1}},
    allow_productivity = true,
    auto_recycle = false,
    crafting_machine_tint =
    {
      primary = {r = 0.996, g = 0.742, b = 0.408, a = 1.000}, -- #febd68ff
      secondary = {r = 0.446, g = 0.392, b = 0.168, a = 1.000}, -- #71632aff
      tertiary = {r = 0.347, g = 0.388, b = 0.387, a = 1.000}, -- #586262ff
      quaternary = {r = 0.656, g = 0.562, b = 0.264, a = 1.000}, -- #a78f43ff
    }
  },
{
    type = "recipe",
    name = "casting-lead-pellets",
    icon = "__Muria-Graphics__/graphics/icons/casting-lead-pellets.png",
    enabled = false,
    subgroup = "muria-leadworking",
    order = "e-b",
    energy_required = 2,
    ingredients = {
        {type = "fluid", name = "molten-lead",   amount = 10},
        {type = "fluid", name = "hydrogen-chloride",   amount = 25},
    },
    results = {
        {type = "item", name = "lead-pellets", amount = 5},
    },
    allow_productivity = true,
    categories = {"leadworking"},
    auto_recycle = false,
    
},
 {
    type = "recipe",
    name = "leaded-fuel",
    enabled = false,
    icon_size = 64,
    energy_required = 10,
    ingredients =
    {
      {type = "item", name = "rocket-fuel", amount = 1},
      {type = "item", name = "lead-pellets", amount = 5},
      {type = "fluid", name = "heavy-oil", amount = 20}
    },
    results = {{type="item", name="leaded-fuel", amount=1}},
    allow_productivity = true,
    categories = {"chemistry"},
    auto_recycle = true,
    
    emissions_multiplier = 5,
    crafting_machine_tint =
    {
      primary = {r = 0.889, g = 0.628, b = 0.566, a = 1.000},
      secondary = {r = 0.803, g = 0.668, b = 0.644, a = 1.000}, 
      tertiary = {r = 0.854, g = 0.659, b = 0.576, a = 1.000},
      quaternary = {r = 1.000, g = 0.395, b = 0.127, a = 1.000},
    }
},
{
    type = "recipe",
    name = "anti-corrosion-cladding",
    enabled = false,
    icon_size = 64,
    energy_required = 10,
    ingredients =
    {
      {type = "item", name = "lead-plate", amount = 5},
      {type = "item", name = "eschatotaxite-paste", amount = 2},
      {type = "fluid", name = "hydrogen", amount = 20}
    },
    results = {{type="item", name="anti-corrosion-cladding", amount=1}},
    allow_productivity = true,
    categories = {"acidworking"},
    auto_recycle = true,
    emissions_multiplier = 5,
},
{
    type = "recipe",
    name = "casting-anti-corrosion-cladding",
    icon = "__Muria-Graphics__/graphics/icons/casting-anti-corrosion-cladding.png",
    enabled = false,
    icon_size = 64,
    energy_required = 6.4,
    ingredients =
    {
      {type = "fluid", name = "molten-lead", amount = 80},
      {type = "item", name = "eschatotaxite-paste", amount = 4},
      {type = "fluid", name = "fluorine", amount = 20}
    },
    results = {{type="item", name="anti-corrosion-cladding", amount=2}},
    allow_productivity = true,
    categories = {"leadworking"},
    auto_recycle = false,
    emissions_multiplier = 5,
},
{
    type = "recipe",
    name = "vulcanusian-air-scrubbing",
    icon = "__Muria-Graphics__/graphics/icons/vulcanusian-air-scrubbing.png",
    subgroup = "scrubbing",
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "item", name = "stone",      amount = 5},
        {type = "fluid", name = "water",      amount = 100},
    },
    results = {
        {type = "fluid", name = "water", amount = 10},
        {type = "fluid", name = "sulfuric-acid", amount = 20, independent_probability = 0.10},
        {type = "fluid", name = "hydrogen", amount = 5, independent_probability = 0.001},
        {type = "item", name = "carbon", amount = 3, independent_probability = 0.05}, 
        {type = "item", name = "sulfur", amount = 2, independent_probability = 0.02},
    },
    allow_productivity = false,
    allow_quality = false,
    categories = {"scrubbing"},
    auto_recycle = false,
    
    surface_conditions = {{property = "pressure", min = 4000, max = 4000}}
},
{
    type = "recipe",
    name = "nauvitian-air-scrubbing",
    icon = "__Muria-Graphics__/graphics/icons/nauvitian-air-scrubbing.png",
    subgroup = "scrubbing",
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "item", name = "calcite",      amount = 2},
        {type = "fluid", name = "water",      amount = 100},
    },
    results = {
        {type = "fluid", name = "water", amount = 10},
        {type = "fluid", name = "oxygen", amount = 20, independent_probability = 0.02},
        {type = "fluid", name = "hydrogen", amount = 5, independent_probability = 0.01},
        {type = "item", name = "carbon", amount = 2, independent_probability = 0.05}, 
        {type = "item", name = "sulfur", amount = 1, independent_probability = 0.01}, 
    },
    allow_productivity = false,
    allow_quality = false,
    categories = {"scrubbing"},
    auto_recycle = false,
    
    surface_conditions = {{property = "pressure", min = 1000, max = 1000}, {property = "magnetic-field", min = 90, max = 90}}
},
{
    type = "recipe",
    name = "gleban-air-scrubbing",
    icon = "__Muria-Graphics__/graphics/icons/gleban-air-scrubbing.png",
    subgroup = "scrubbing",
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "fluid", name = "sulfuric-acid",      amount = 25},
        {type = "fluid", name = "water",      amount = 100},
    },
    results = {
        {type = "fluid", name = "water", amount = 10},
        {type = "fluid", name = "oxygen", amount = 25, independent_probability = 0.05},
        {type = "fluid", name = "hydrogen", amount = 5, independent_probability = 0.01},
        {type = "item", name = "spoilage", amount = 3, independent_probability = 0.05}, 
        {type = "item", name = "yumako-seed", amount = 1, independent_probability = 0.01}, 
        {type = "item", name = "jellynut-seed", amount = 1, independent_probability = 0.01}, 
    },
    allow_productivity = false,
    allow_quality = false,
    categories = {"scrubbing"},
    auto_recycle = false,
    
    surface_conditions = {{property = "pressure", min = 2000, max = 2000}, {property = "gravity", min = 20, max = 20}}
},
{
    type = "recipe",
    name = "fulgoran-air-scrubbing",
    icon = "__Muria-Graphics__/graphics/icons/fulgoran-air-scrubbing.png",
    subgroup = "scrubbing",
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "item", name = "calcite",      amount = 5},
        {type = "fluid", name = "water",      amount = 100},
    },
    results = {
        {type = "fluid", name = "water", amount = 10},
        {type = "fluid", name = "petroleum-gas", amount = 20, independent_probability = 0.10},
        {type = "fluid", name = "chlorine", amount = 10, independent_probability = 0.05},
        {type = "item", name = "ice", amount = 3, independent_probability = 0.05}, 
        {type = "item", name = "stone", amount = 2, independent_probability = 0.03}, 
        {type = "item", name = "holmium-ore", amount = 1, independent_probability = 0.005}, 
    },
    allow_productivity = false,
    allow_quality = false,
    categories = {"scrubbing"},
    auto_recycle = false,
    
    surface_conditions = {{property = "magnetic-field", min = 99, max = 99}, {property = "pressure", min = 800, max = 800}}
},
{
    type = "recipe",
    name = "aquiloan-air-scrubbing",
    icon = "__Muria-Graphics__/graphics/icons/aquiloan-air-scrubbing.png",
    subgroup = "scrubbing",
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "item", name = "spoilage",      amount = 2},
        {type = "fluid", name = "water",      amount = 100},
    },
    results = {
        {type = "fluid", name = "water", amount = 10},
        {type = "fluid", name = "ammonia", amount = 10, independent_probability = 0.20}, 
        {type = "fluid", name = "fluorine", amount = 10, independent_probability = 0.05}, 
        {type = "item", name = "ice", amount = 2, independent_probability = 0.10},
        {type = "item", name = "lithium", amount = 1, independent_probability = 0.005}, 
    },
    allow_productivity = false,
    allow_quality = false,
    categories = {"scrubbing"},
    auto_recycle = false,
    
    surface_conditions = {{property = "pressure", min = 300, max = 300}}
},
{
    type = "recipe",
    name = "murian-air-scrubbing",
    icon = "__Muria-Graphics__/graphics/icons/murian-air-scrubbing.png",
    subgroup = "scrubbing",
    enabled = false,
    energy_required = 5,
    ingredients = {
        {type = "item", name = "eschatotaxite-sprout",      amount = 1},
        {type = "fluid", name = "water",      amount = 100},
    },
    results = {
        {type = "fluid", name = "water", amount = 10},
        {type = "fluid", name = "chlorine", amount = 10, independent_probability = 0.20}, 
        {type = "fluid", name = "hydrogen", amount = 10, independent_probability = 0.05}, 
        {type = "item", name = "acidophile-lichen", amount = 1, independent_probability = 0.01},
        {type = "item", name = "chloride-salts", amount = 1, independent_probability = 0.01}, 
    },
    allow_productivity = false,
    allow_quality = false,
    categories = {"scrubbing"},
    auto_recycle = false,
    
    surface_conditions = {{property = "atmospheric-acidity", min = 100, max = 100}},
},
{
        type = "recipe",
        name = "muria-rocket-part",
        icons = {
            { icon = "__base__/graphics/icons/rocket-part.png", icon_size = 64 },
            { icon = "__Muria-Graphics__/graphics/icons/muria.png", icon_size = 64, scale = 0.25, shift = { -8, -8 } },
        },
        energy_required = 2,
        enabled = false,
        hide_from_player_crafting = true,
        auto_recycle = false,
        categories = {"rocket-building"},
        ingredients = {
            { type = "item", name = "processing-unit", amount = 1 },
            { type = "item", name = "leaded-fuel", amount = 1 },
            { type = "item", name = "anti-corrosion-cladding", amount = 1 },
        },
        surface_conditions = {{property = "atmospheric-acidity", min = 100, max = 100}},
        results = { { type = "item", name = "rocket-part", amount = 1 } },
        allow_productivity = true,
    },
{
    type = "recipe",
    name = "chlorine-from-acidophile-lichen",
    icon = "__Muria-Graphics__/graphics/icons/chlorine-from-acidophile-lichen.png",
    enabled = false,
    subgroup = "offworld-chlorine-compounds-production",
    order = "d", 
    energy_required = 2,
    ingredients = {
        {type = "item", name = "acidophile-lichen",   amount = 1},
    },
    results = {
        {type = "fluid", name = "chlorine", amount = 5},
    },
    allow_productivity = true,
    categories = {"organic", "biovat-processes", "chemistry"},
    auto_recycle = false,
    surface_conditions = {{property = "atmospheric-acidity", max = 99}},
},
{
    type = "recipe",
    name = "chlorine-traces-from-ice",
    icon = "__Muria-Graphics__/graphics/icons/chlorine-traces-from-ice.png",
    enabled = false,
    subgroup = "offworld-chlorine-compounds-production",
    order = "e", 
    energy_required = 2,
    ingredients = {
        {type = "item", name = "ice",   amount = 10},
        {type = "item", name = "carbon",   amount = 1},
    },
    results = {
        {type = "fluid", name = "chlorine", amount = 20},
        {type = "item", name = "carbon", amount = 1, independent_probability = 0.5, ignored_by_stats = 1, ignored_by_productivity = 1},
    },
    allow_productivity = true,
    categories = {"acidworking", "chemistry"},
    auto_recycle = false,
    surface_conditions = {{property = "gravity", max = 0}, {property = "pressure", max = 0}},
},
{
    type = "recipe",
    name = "sulfur-chloride-salt-redox",
    icon = "__Muria-Graphics__/graphics/icons/sulfur-chloride-salt-redox.png",
    enabled = false,
    subgroup = "muria-acidworking",
    order = "i",
    energy_required = 4,
    ingredients = {
        {type = "item", name = "sulfur",   amount = 2},
        {type = "item", name = "chloride-salts",   amount = 2},
        {type = "fluid", name = "water",   amount = 50},
        {type = "fluid", name = "steam",   amount = 25},
    },
    results = {
        {type = "fluid", name = "sulfuric-acid",   amount = 25},
        {type = "fluid", name = "hydrogen-chloride",   amount = 50},
        {type = "item", name = "chloride-salts", amount_min = 1, amount_max = 2, ignored_by_stats = 2, ignored_by_productivity = 2},
    },
    allow_productivity = true,
    categories = {"acidworking"},
    auto_recycle = false,
},
{
    type = "recipe",
    name = "casting-pickled-iron",
    categories = {"metallurgy", "leadworking"},
    subgroup = "pickled-casting",
    order = "b[casting]-a[casting-iron]",
    icons = {
            { icon = "__space-age__/graphics/icons/casting-iron.png", icon_size = 64 },
            { icon = "__Muria-Graphics__/graphics/icons/hydrogen-chloride.png", icon_size = 64, scale = 0.25, shift = { -8, -8 } },
        },
    enabled = false,
    ingredients =
    {
      {type = "fluid", name = "molten-iron", amount = 15, fluidbox_multiplier = 10},
      {type = "fluid", name = "hydrogen-chloride",   amount = 5},
    },
    energy_required = 3.2,
    allow_decomposition = false,
    results = {{type = "item", name = "iron-plate", amount = 2}},
    allow_productivity = true,
    auto_recycle = false,
  },
  {
    type = "recipe",
    name = "casting-pickled-steel",
    categories = {"metallurgy", "leadworking"},
    subgroup = "pickled-casting",
    order = "b[casting]-c[casting-steel]",
    icons = {
            { icon = "__space-age__/graphics/icons/casting-steel.png", icon_size = 64 },
            { icon = "__Muria-Graphics__/graphics/icons/hydrogen-chloride.png", icon_size = 64, scale = 0.25, shift = { -8, -8 } },
        },
    enabled = false,
    ingredients =
    {
      {type = "fluid", name = "molten-iron", amount = 22.5, fluidbox_multiplier = 10},
      {type = "fluid", name = "hydrogen-chloride",   amount = 5},
    },
    energy_required = 3.2,
    allow_decomposition = false,
    results = {{type = "item", name = "steel-plate", amount = 1}},
    allow_productivity = true,
    auto_recycle = false,
  },
  {
    type = "recipe",
    name = "casting-pickled-copper",
    categories = {"metallurgy", "leadworking"},
    subgroup = "pickled-casting",
    order = "b[casting]-b[casting-copper]",
    icons = {
            { icon = "__space-age__/graphics/icons/casting-copper.png", icon_size = 64 },
            { icon = "__Muria-Graphics__/graphics/icons/hydrogen-chloride.png", icon_size = 64, scale = 0.25, shift = { -8, -8 } },
        },
    enabled = false,
    ingredients =
    {
      {type = "fluid", name = "molten-copper", amount = 15, fluidbox_multiplier = 10},
      {type = "fluid", name = "hydrogen-chloride",   amount = 5},
    },
    energy_required = 3.2,
    allow_decomposition = false,
    results = {{type = "item", name = "copper-plate", amount = 2}},
    allow_productivity = true,
    auto_recycle = false,
  },

  {
    type = "recipe",
    name = "casting-pickled-iron-gear-wheel",
    categories = {"metallurgy", "leadworking"},
    subgroup = "pickled-casting",
    order = "b[casting]-d[casting-iron-gear-wheel]",
    icons = {
            { icon = "__space-age__/graphics/icons/casting-iron-gear-wheel.png", icon_size = 64 },
            { icon = "__Muria-Graphics__/graphics/icons/hydrogen-chloride.png", icon_size = 64, scale = 0.25, shift = { -8, -8 } },
        },
    enabled = false,
    ingredients =
    {
      {type = "fluid", name = "molten-iron", amount = 7.5, fluidbox_multiplier = 10},
      {type = "fluid", name = "hydrogen-chloride",   amount = 5},
    },
    energy_required = 1,
    allow_decomposition = false,
    results = {{type = "item", name = "iron-gear-wheel", amount = 1}},
    allow_productivity = true,
    auto_recycle = false,
  },

  {
    type = "recipe",
    name = "casting-pickled-iron-stick",
    categories = {"metallurgy", "leadworking"},
    subgroup = "pickled-casting",
    order = "b[casting]-e[casting-iron-stick]",
 icons = {
            { icon = "__space-age__/graphics/icons/casting-iron-stick.png", icon_size = 64 },
            { icon = "__Muria-Graphics__/graphics/icons/hydrogen-chloride.png", icon_size = 64, scale = 0.25, shift = { -8, -8 } },
        },
    enabled = false,
    ingredients =
    {
      {type = "fluid", name = "molten-iron", amount = 10, fluidbox_multiplier = 10},
      {type = "fluid", name = "hydrogen-chloride",   amount = 5},
    },
    energy_required = 1,
    allow_decomposition = false,
    results = {{type = "item", name = "iron-stick", amount = 4}},
    allow_productivity = true,
    auto_recycle = false,
  },
  {
    type = "recipe",
    name = "casting-pickled-copper-cable",
    categories = {"metallurgy", "leadworking"},
    subgroup = "pickled-casting",
    order = "b[casting]-h[casting-copper-cable]",
    icons = {
            { icon = "__space-age__/graphics/icons/casting-copper-cable.png", icon_size = 64 },
            { icon = "__Muria-Graphics__/graphics/icons/hydrogen-chloride.png", icon_size = 64, scale = 0.25, shift = { -8, -8 } },
        },
    enabled = false,
    ingredients =
    {
      {type = "fluid", name = "molten-copper", amount = 3.75, fluidbox_multiplier = 5},
      {type = "fluid", name = "hydrogen-chloride",   amount = 5},
    },
    energy_required = 1,
    allow_decomposition = false,
    results = {{type = "item", name = "copper-cable", amount = 2}},
    allow_productivity = true,
    auto_recycle = false,
  },
  {
        type = "recipe",
        name = "oxygen-venting",
        enabled = false,
        hidden_in_factoriopedia = true,
        icons = generate_void_icons({{icon = "__Muria-Graphics__/graphics/icons/oxygen.png", icon_size = 64}}),
        categories = {"chemistry"},
        ingredients = {
            {type = "fluid",name = "oxygen", amount=54},
        },
        results = {},
        energy_required=0.1,
        subgroup="crylib-fluid-venting",
        hide_from_signal_gui = false
    },
    {
        type = "recipe",
        name = "chlorine-venting",
        enabled = false,
        hidden_in_factoriopedia = true,
        icons = generate_void_icons({{icon = "__Muria-Graphics__/graphics/icons/chlorine.png", icon_size = 64}}),
        categories = {"chemistry"},
        ingredients = {
            {type = "fluid",name = "chlorine", amount=54},
        },
        results = {},
        energy_required=0.1,
        subgroup="crylib-fluid-venting",
        hide_from_signal_gui = false
    },
}



  if mods["quality"] then
data:extend{ 
  {
    type = "recipe",
    name = "lead-refining",
    subgroup = "muria-leadworking",
    order = "b-1",
    enabled = false,
    icon = "__Muria-Graphics__/graphics/icons/lead-refining.png",
    icon_size = 64,
    energy_required = 2,
    ingredients = {
        {type = "item", name = "lead",   amount = 2},
        {type = "item", name = "calcite", amount = 1, quality_change = 1},
        {type = "fluid", name = "hydrogen-chloride", amount = 100},
        {type = "fluid", name = "sulfuric-acid",   amount = 100},
    },
    results = {
        {type = "item", name = "lead", amount = 1, ignored_by_productivity = 1, ignored_by_stats = 1, quality_change = -1, affected_by_quality  = false, shared_probability = { min = 0, max = 0.25 }},
        {type = "item", name = "lead", amount = 1, ignored_by_productivity = 1, ignored_by_stats = 1, affected_by_quality  = false, shared_probability = { min = 0.25, max = 0.5 }},
        {type = "item", name = "lead", amount = 1, ignored_by_productivity = 1, ignored_by_stats = 1, quality_change = 1, affected_by_quality  = false, shared_probability = { min = 0.5, max = 0.99 }},
        {type = "item", name = "lead", amount = 1, ignored_by_productivity = 1, ignored_by_stats = 1, quality_change = 2, affected_by_quality  = false, shared_probability = { min = 0.99, max = 1 }},
    },
    allow_productivity = false,
    categories = {"acidworking"},
    auto_recycle = false,
},
{
    type = "recipe",
    name = "advanced-acidworking-science-pack-activation",
    icon = "__Muria-Graphics__/graphics/icons/advanced-acidworking-science-pack-activation.png",
    enabled = false,
    subgroup = "science-pack",
    order = "l-2",
    energy_required = 4,
    ingredients = {
        {type = "item", name = "inert-acidworking-science-pack",   amount = 1},
        {type = "item", name = "acidophile-lichen", quality_change = 1,   amount = 1},
        {type = "fluid", name = "hydrogen-fluoride",   amount = 5},
    },
    results = {
        {type = "item", name = "acidworking-science-pack", amount = 1, quality_change = 1, affected_by_quality  = false, ignored_by_stats = 1, ignored_by_productivity = 1},
    },
    allow_productivity = false,
    allow_quality=false,
    categories = {"acidworking"},
    auto_recycle = false,
    emissions_multiplier = 5,    
},
}
end