local weapon_shooting_speed_3_icon = "__base__/graphics/technology/weapon-shooting-speed-3.png"

data:extend {
  {
    type = "technology",
    name = "planet-discovery-muria",
    icons = PlanetsLib.technology_icon_planet("__Muria-Graphics__/graphics/technology/planet-discovery-muria.png", 256, 0.85),
    icon_size = 256,
    essential = true,
    effects =
    {
      {
        type = "unlock-space-location",
        space_location = "muria",
        use_icon_overlay_constant = true
      },
      {
        type = "unlock-recipe",
        recipe = "muriatic-solution-separation"
      },
      {
        type = "unlock-recipe",
        recipe = "hydronium-destruction"
      },
      {
        type = "unlock-recipe",
        recipe = "oxyhydrogen-combustion"
      },
      {
        type = "unlock-recipe",
        recipe = "steam-condensation"
      },
      {
        type = "unlock-recipe",
        recipe = "hydrogen-venting"
      },
      {
        type = "unlock-recipe",
        recipe = "oxygen-venting"
      },
      {
        type = "unlock-recipe",
        recipe = "chlorine-venting"
      },
    },
    prerequisites = { "space-platform-thruster", "military-3"},
    unit =
    {
      count = 1000,
      ingredients =
      {
        { "automation-science-pack",      1 },
        { "logistic-science-pack",        1 },
        { "military-science-pack",           1 },
        { "chemical-science-pack",        1 },
        { "space-science-pack",           1 },
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "lichen-cultivation",
    icon = "__Muria-Graphics__/graphics/technology/lichen-cultivation.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "fungicultural-tower"
      },
      {
        type = "unlock-recipe",
        recipe = "acidophile-lichen-cultivation"
      },
      {
        type = "unlock-recipe",
        recipe = "nutrients-from-acidophile-lichen"
      },
      {
        type = "unlock-recipe",
        recipe = "chloric-fuel"
      },
      {
        type = "unlock-recipe",
        recipe = "biovat"
      },
      {
        type = "unlock-recipe",
        recipe = "nutrients-from-spoilage"
      },
    },
    prerequisites = { "planet-discovery-muria" },
    research_trigger =
    {
      type = "mine-entity",
      entities = {"chloride-salt-deposit"}
    }
  },
  {
    type = "technology",
    name = "eschatotaxite-farming",
    icon = "__Muria-Graphics__/graphics/technology/eschatotaxite-farming.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "fungicultural-tower"
      },
      {
        type = "unlock-recipe",
        recipe = "eschatotaxite-paste"
      },
      {
        type = "unlock-recipe",
        recipe = "nutrients-from-eschatotaxite-sprout"
      },
      {
        type = "unlock-recipe",
        recipe = "biovat"
      },
      {
        type = "unlock-recipe",
        recipe = "burnt-spoilage"
      },
      {
        type = "unlock-recipe",
        recipe = "nutrients-from-spoilage"
      },
    },
    prerequisites = { "planet-discovery-muria" },
    research_trigger =
    {
      type = "mine-entity",
      entities = {"eschatotaxite"}
    }
  },
   {
    type = "technology",
    name = "murian-oil-processing",
    icon = "__Muria-Graphics__/graphics/technology/murian-oil-processing.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "crude-oil-from-eschatotaxite-paste"
      },
      {
        type = "unlock-recipe",
        recipe = "hydrogenated-oil-processing"
      },
      {
        type = "unlock-recipe",
        recipe = "kerolox-rocket-fuel"
      },
      {
        type = "unlock-recipe",
        recipe = "polyvinyl-chloride"
      },
      {
        type = "unlock-recipe",
        recipe = "solid-fuel-from-hydrogen"
      },
      {
        type = "unlock-recipe",
        recipe = "coal-synthesis"
      },
    },
    prerequisites = { "eschatotaxite-farming" },
    research_trigger =
    {
      type = "craft-item",
      item = "eschatotaxite-paste",
      count = 50
    }
  },
   {
    type = "technology",
    name = "lead-processing",
    icon = "__Muria-Graphics__/graphics/technology/lead-processing.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "muria-lead-plate"
      },
    },
    prerequisites = { "eschatotaxite-farming", "lichen-cultivation"},
    research_trigger =
    {
      type = "craft-item",
      item = "cotunnite",
      count = 20
    }
  },
  {
    type = "technology",
    name = "acidworking",
    icon = "__Muria-Graphics__/graphics/technology/acidworking.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "acidworking-plant"
      },
      {
        type = "unlock-recipe",
        recipe = "hydrogen-chloride"
      },
    },
    prerequisites = { "lead-processing", "eschatotaxite-farming"},
    research_trigger =
    {
      type = "craft-item",
      item = "chloric-fuel",
      count = 20
    }
  },
     {
    type = "technology",
    name = "advanced-lead-processing",
    icon = "__Muria-Graphics__/graphics/technology/advanced-lead-processing.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "smelting-plant"
      },
      {
        type = "unlock-recipe",
        recipe = "lead-pellets"
      },
      {
        type = "unlock-recipe",
        recipe = "molten-lead"
      },
      {
        type = "unlock-recipe",
        recipe = "casting-lead"
      },
      {
        type = "unlock-recipe",
        recipe = "casting-lead-pellets"
      },
      {
        type = "unlock-recipe",
        recipe = "heavy-shotgun-shell"
      },
      {
        type = "unlock-recipe",
        recipe = "leaded-fuel"
      },
    },
    prerequisites = { "lead-processing", "murian-oil-processing"},
    research_trigger =
    {
      type = "craft-item",
      item = "lead-plate",
      count = 50
    }
  },
  {
    type = "technology",
    name = "acidworking-science-pack",
    icon = "__Muria-Graphics__/graphics/technology/acidworking-science-pack.png",
    icon_size = 256,
    essential = true,    
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "inert-acidworking-science-pack"
      },
      {
        type = "unlock-recipe",
        recipe = "acidworking-science-pack-activation"
      },
      {
        type = "unlock-recipe",
        recipe = "anti-corrosion-cladding"
      },
      {
        type = "unlock-recipe",
        recipe = "muria-rocket-part"
      },
    },
    prerequisites = { "advanced-lead-processing", "acidworking"},
    research_trigger =
    {
      type = "craft-item",
      item = "heavy-shotgun-shell",
      count = 20
    }
  },
  {
    type = "technology",
    name = "offworld-chlorine-compounds-production",
    icon = "__Muria-Graphics__/graphics/technology/offworld-chlorine-compounds-production.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "hydrogen-chloride-from-spoilage"
      },
      {
        type = "unlock-recipe",
        recipe = "chlorine-from-acidophile-lichen"
      },
      {
        type = "unlock-recipe",
        recipe = "chlorine-traces-from-ice"
      },
      {
        type = "unlock-recipe",
        recipe = "water-electrolysis"
      },
      {
        type = "unlock-recipe",
        recipe = "corroded-flask-recovery"
      },
    },
    prerequisites = { "acidworking-science-pack", "vaterite-processing"},
    unit =
    {
      count = 500,
      ingredients =
      {
        { "chemical-science-pack",        1 },
        { "space-science-pack",           1 },
        { "acidworking-science-pack",     1 },
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "hydrogen-chloride-from-biter-egg",
    icon = "__Muria-Graphics__/graphics/technology/hydrogen-chloride-from-biter-egg.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "hydrogen-chloride-from-biter-egg"
      },
    },
    prerequisites = { "offworld-chlorine-compounds-production", "biter-egg-handling"},
    unit =
    {
      count = 100,
      ingredients =
      {
        { "acidworking-science-pack",     1 },
        { "agricultural-science-pack",     1 },
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "eschatotaxite-paste-drying",
    icon = "__Muria-Graphics__/graphics/technology/eschatotaxite-paste-drying.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "eschatotaxite-paste-drying"
      },
      {
        type = "unlock-recipe",
        recipe = "rehydrating-eschatotaxite-paste"
      },
    },
    prerequisites = { "acidworking-science-pack"},
    unit =
    {
      count = 500,
      ingredients =
      {
        { "automation-science-pack",      1 },
        { "logistic-science-pack",        1 },
        { "chemical-science-pack",        1 },
        { "production-science-pack",      1 },
        { "utility-science-pack",         1 },
        { "space-science-pack",           1 },
        { "acidworking-science-pack",     1 },
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "advanced-paste-applications",
    icon = "__Muria-Graphics__/graphics/technology/advanced-paste-applications.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "eschatotaxite-low-density-structure"
      },
      {
        type = "unlock-recipe",
        recipe = "eschatotaxite-carbon-fiber"
      },
    },
    prerequisites = { "offworld-chlorine-compounds-production", "carbon-fiber", "eschatotaxite-paste-drying"},
    unit =
    {
      count = 750,
      ingredients =
      {
        { "automation-science-pack",      1 },
        { "logistic-science-pack",        1 },
        { "chemical-science-pack",        1 },
        { "production-science-pack",      1 },
        { "utility-science-pack",         1 },
        { "space-science-pack",           1 },
        { "agricultural-science-pack",     1 },
        { "acidworking-science-pack",     1 },
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "toxic-rounds-magazine",
    icon = "__Muria-Graphics__/graphics/technology/toxic-rounds-magazine.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "toxic-rounds-magazine"
      },
    },
    prerequisites = { "offworld-chlorine-compounds-production"},
    unit =
    {
      count = 1000,
      ingredients =
      {
        { "automation-science-pack",      1 },
        { "logistic-science-pack",        1 },
        { "chemical-science-pack",        1 },
        { "military-science-pack",      1 },
        { "utility-science-pack",         1 },
        { "space-science-pack",           1 },
        { "acidworking-science-pack",     1 },
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "hydrogen-chloride-explosives",
    icon = "__Muria-Graphics__/graphics/technology/hydrogen-chloride-explosives.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "hydrogen-chloride-explosives"
      },
    },
    prerequisites = { "offworld-chlorine-compounds-production"},
    unit =
    {
      count = 500,
      ingredients =
      {
        { "automation-science-pack",      1 },
        { "logistic-science-pack",        1 },
        { "chemical-science-pack",        1 },
        { "military-science-pack",      1 },
        { "utility-science-pack",         1 },
        { "space-science-pack",           1 },
        { "acidworking-science-pack",     1 },
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "hydrogen-chloride-lead-battery",
    icon = "__Muria-Graphics__/graphics/technology/hydrogen-chloride-lead-battery.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "hydrogen-chloride-lead-battery"
      },
    },
    prerequisites = { "offworld-chlorine-compounds-production"},
    unit =
    {
      count = 500,
      ingredients =
      {
        { "automation-science-pack",      1 },
        { "logistic-science-pack",        1 },
        { "chemical-science-pack",        1 },
        { "production-science-pack",      1 },
        { "space-science-pack",           1 },
        { "acidworking-science-pack",     1 },
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "acid-weaponization",
    icon = "__Muria-Graphics__/graphics/technology/acid-weaponization.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "acidthrower-turret"
      },
      {
        type = "unlock-recipe",
        recipe = "acidthrower"
      },
      {
        type = "unlock-recipe",
        recipe = "acidthrower-ammo"
      },
    },
    prerequisites = { "offworld-chlorine-compounds-production"},
    unit =
    {
      count = 1500,
      ingredients =
      {
        { "automation-science-pack",      1 },
        { "logistic-science-pack",        1 },
        { "chemical-science-pack",        1 },
        { "military-science-pack",      1 },
        { "utility-science-pack",         1 },
        { "space-science-pack",           1 },
        { "acidworking-science-pack",     1 },
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "weapon-shooting-speed-7",
    icons = util.technology_icon_constant_speed(weapon_shooting_speed_3_icon),
    effects =
    {
      {
        type = "gun-speed",
        ammo_category = "bullet",
        modifier = 0.25
      },
      {
        type = "gun-speed",
        ammo_category = "shotgun-shell",
        modifier = 0.20
      },
      {
        type = "gun-speed",
        ammo_category = "cannon-shell",
        modifier = 1.35
      },
      {
        type = "gun-speed",
        ammo_category = "rocket",
        modifier = 0.65
      },
      {
      type = "gun-speed", 
      ammo_category = "explosive-shotgun-shell", 
      modifier = 0.2
      }
    },
    prerequisites = {"weapon-shooting-speed-6", "acidworking-science-pack"},
    unit =
    {
      count = 2500,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"chemical-science-pack", 1},
        {"military-science-pack", 1},
        {"utility-science-pack", 1},
        { "space-science-pack",           1 },
        { "acidworking-science-pack",     1 },
      },
      time = 60
    },
    upgrade = true
  },
  {
    type = "technology",
    name = "weapon-shooting-speed-8",
    icons = util.technology_icon_constant_speed(weapon_shooting_speed_3_icon),
    effects =
    {
      {
        type = "gun-speed",
        ammo_category = "bullet",
        modifier = 0.25
      },
      {
        type = "gun-speed",
        ammo_category = "shotgun-shell",
        modifier = 0.20
      },
      {
        type = "gun-speed",
        ammo_category = "cannon-shell",
        modifier = 1.35
      },
      {
        type = "gun-speed",
        ammo_category = "rocket",
        modifier = 0.65
      },
      {
      type = "gun-speed", 
      ammo_category = "explosive-shotgun-shell", 
      modifier = 0.2
      }
    },
    prerequisites = {"weapon-shooting-speed-7"},
    unit =
    {
      count = 5000,
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"chemical-science-pack", 1},
        {"military-science-pack", 1},
        {"utility-science-pack", 1},
        { "space-science-pack",           1 },
        { "acidworking-science-pack",     1 },
      },
      time = 60
    },
    upgrade = true
  },
  {
    type = "technology",
    name = "refined-acid-weaponry",
    icons = util.technology_icon_constant_damage("__Muria-Graphics__/graphics/technology/acid-weaponization.png"),
    effects =
    {
      {
        type = "ammo-damage",
        ammo_category = "acidthrower",
        modifier = 0.2
      },
      {
        type = "turret-attack",
        turret_id = "acidthrower-turret",
        modifier = 0.2
      }
    },
    prerequisites = {"acid-weaponization"},
    unit =
    {
      count_formula = "2^(L-1)*1000",
      ingredients =
      {
        {"automation-science-pack", 1},
        {"logistic-science-pack", 1},
        {"chemical-science-pack", 1},
        {"military-science-pack", 1},
        {"utility-science-pack", 1},
        {"space-science-pack", 1},
        { "acidworking-science-pack",     1 },
      },
      time = 60
    },
    max_level = "infinite",
    upgrade = true
  },
  {
    type = "technology",
    name = "hydronium-destruction-productivity",
    icons = util.technology_icon_constant_recipe_productivity("__Muria-Graphics__/graphics/technology/hydronium-destruction-productivity.png"),

    effects =
    {
      {
        type = "change-recipe-productivity",
        recipe = "hydronium-destruction",
        change = 0.1
      },
    },
    prerequisites = { "acidworking-science-pack" },
    unit =
    {
      count_formula = "1.5^L*1000",      
      ingredients =
      {
        { "automation-science-pack",               1 },
        { "logistic-science-pack",                 1 },
        { "chemical-science-pack",                 1 },
        { "production-science-pack",               1 },
        { "space-science-pack",                    1 },
        { "acidworking-science-pack", 1 }
      },
      time = 60
    },
    max_level = "infinite",
    upgrade = true
  },
  {
    type = "technology",
    name = "explosives-productivity",
    icons = util.technology_icon_constant_recipe_productivity("__base__/graphics/technology/explosives.png"),

    effects =
    {
      {
        type = "change-recipe-productivity",
        recipe = "explosives",
        change = 0.1
      },
      {
        type = "change-recipe-productivity",
        recipe = "hydrogen-chloride-explosives",
        change = 0.1
      },
    },
    PlanetsLib_recipe_productivity_effects = {
            purge_other_effects = false,
            effects = {
                {
                    type = "item",
                    name = "explosives",
                    change = 0.1
                },
            }
        },
    prerequisites = { "hydrogen-chloride-explosives" },
    unit =
    {
      count_formula = "1.5^L*1000",
      ingredients =
      {
        { "automation-science-pack",               1 },
        { "logistic-science-pack",                 1 },
        { "chemical-science-pack",                 1 },
        { "military-science-pack",              1 },
        { "production-science-pack",               1 },
        { "utility-science-pack",                  1 },
        { "space-science-pack",                    1 },
        { "acidworking-science-pack", 1 }
      },
      time = 60
    },
    max_level = "infinite",
    upgrade = true
  },
  {
    type = "technology",
    name = "battery-productivity",
    icons = util.technology_icon_constant_recipe_productivity("__base__/graphics/technology/battery.png"),

    effects =
    {
      {
        type = "change-recipe-productivity",
        recipe = "battery",
        change = 0.1
      },
      {
        type = "change-recipe-productivity",
        recipe = "hydrogen-chloride-lead-battery",
        change = 0.1
      },
    },
    PlanetsLib_recipe_productivity_effects = {
            purge_other_effects = false,
            effects = {
                {
                    type = "item",
                    name = "battery",
                    change = 0.1
                },
            }
        },
    prerequisites = { "hydrogen-chloride-lead-battery", "electromagnetic-science-pack" },
    unit =
    {
      count_formula = "1.5^L*1000",
      ingredients =
      {
        { "automation-science-pack",               1 },
        { "logistic-science-pack",                 1 },
        { "chemical-science-pack",                 1 },
        { "production-science-pack",               1 },
        { "utility-science-pack",                  1 },
        { "space-science-pack",                    1 },
        { "electromagnetic-science-pack",              1 },
        { "acidworking-science-pack", 1 }
      },
      time = 60
    },
    max_level = "infinite",
    upgrade = true
  },
  {
    type = "technology",
    name = "oxygenated-bacteria-cultivation",
    icon = "__Muria-Graphics__/graphics/technology/oxygenated-bacteria-cultivation.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "oxygenated-copper-bacteria-cultivation"
      },
      {
        type = "unlock-recipe",
        recipe = "oxygenated-iron-bacteria-cultivation"
      }
    },
    prerequisites = {"offworld-chlorine-compounds-production", "agricultural-science-pack"},
    unit =
    {
      count = 750,
      ingredients =
      {
        { "automation-science-pack",      1 },
        { "logistic-science-pack",        1 },
        { "chemical-science-pack",        1 },
        { "utility-science-pack",         1 },
        { "space-science-pack",           1 },
        { "agricultural-science-pack",     1 },
        { "acidworking-science-pack",     1 },
      },
      time = 60
    }
  },
    {
    type = "technology",
    name = "murian-soil",
    icon = "__Muria-Graphics__/graphics/technology/murian-soil.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "artificial-muriatic-soil"
      },
      {
        type = "unlock-recipe",
        recipe = "artificial-lichen-colony"
      },
    },
    prerequisites = {"foundation", "offworld-chlorine-compounds-production"},
    unit =
    {
      count = 1000,
      ingredients =
      {
        { "automation-science-pack",      1 },
        { "logistic-science-pack",        1 },
        { "chemical-science-pack",        1 },
        { "production-science-pack",        1 },
        { "utility-science-pack",         1 },
        { "space-science-pack",           1 },
        { "cryogenic-science-pack",     1 },
        { "acidworking-science-pack",     1 },
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "holmium-chloride",
    icon = "__Muria-Graphics__/graphics/technology/holmium-chloride.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "holmium-chloride"
      },
    },
    prerequisites = {"murian-soil"},
    unit =
    {
      count = 1000,
      ingredients =
      {
        { "automation-science-pack",      1 },
        { "logistic-science-pack",        1 },
        { "chemical-science-pack",        1 },
        { "production-science-pack",        1 },
        { "utility-science-pack",         1 },
        { "space-science-pack",           1 },
        { "electromagnetic-science-pack",     1 },
        { "acidworking-science-pack",     1 },
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "shotgun-turret",
    icon = "__Muria-Graphics__/graphics/technology/shotgun-turret.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "shotgun-turret"
      }
    },
    prerequisites = {"acidworking-science-pack"},
    unit =
    {
      count = 1000,
      ingredients =
      {
        { "automation-science-pack",      1 },
        { "logistic-science-pack",        1 },
        { "chemical-science-pack",        1 },
        { "military-science-pack",      1 },
        { "utility-science-pack",         1 },
        { "space-science-pack",           1 },
        { "acidworking-science-pack",     1 },
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "explosive-shotgun-shell",
    icon = "__Muria-Graphics__/graphics/technology/explosive-shotgun-shell.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "explosive-shotgun-shell"
      }
    },
    prerequisites = { "shotgun-turret", "offworld-chlorine-compounds-production", "explosive-rocketry"},
    unit =
    {
      count = 1000,
      ingredients =
      {
        { "automation-science-pack",      1 },
        { "logistic-science-pack",        1 },
        { "chemical-science-pack",        1 },
        { "military-science-pack",      1 },
        { "utility-science-pack",         1 },
        { "space-science-pack",           1 },
        { "acidworking-science-pack",     1 },
      },
      time = 30
    }
  },
  {
    type = "technology",
    name = "air-scrubbing",
    icon = "__Muria-Graphics__/graphics/technology/air-scrubbing.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "scrubber"
      },
      {
        type = "unlock-recipe",
        recipe = "murian-air-scrubbing",
      },
      {
        type = "unlock-recipe",
        recipe = "nauvitian-air-scrubbing"
      },
      {
        type = "unlock-recipe",
        recipe = "gleban-air-scrubbing",
      },
      {
        type = "unlock-recipe",
        recipe = "vulcanusian-air-scrubbing"
      },
      {
        type = "unlock-recipe",
        recipe = "fulgoran-air-scrubbing",
      },
      {
        type = "unlock-recipe",
        recipe = "aquiloan-air-scrubbing",
      },
    },
    prerequisites = {"offworld-chlorine-compounds-production", "cryogenic-science-pack"},
    unit =
    {
      count = 2000,
      ingredients =
      {
        { "automation-science-pack",      1 },
        { "logistic-science-pack",        1 },
        { "chemical-science-pack",        1 },
        { "production-science-pack",        1 },
        { "utility-science-pack",         1 },
        { "space-science-pack",           1 },
        { "electromagnetic-science-pack",     1 },
        { "metallurgic-science-pack",     1 },
        { "agricultural-science-pack",     1 },
        { "cryogenic-science-pack",     1 },
        { "acidworking-science-pack",     1 },
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "advanced-acid-processing",
    icon = "__Muria-Graphics__/graphics/technology/advanced-acid-processing.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "hydrogen-chloride-oxidation"
      },
      {
        type = "unlock-recipe",
        recipe = "sulfur-chloride-salt-redox"
      },
    },
    prerequisites = { "offworld-chlorine-compounds-production", "production-science-pack", "utility-science-pack"},
    unit =
    {
      count = 750,
      ingredients =
      {
        { "automation-science-pack",      1 },
        { "logistic-science-pack",        1 },
        { "chemical-science-pack",        1 },
        { "production-science-pack",        1 },
        { "utility-science-pack",         1 },
        { "space-science-pack",           1 },
        { "acidworking-science-pack",     1 },
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "lead-robots",
    icon = "__Muria-Graphics__/graphics/technology/lead-robots.png",
    icon_size = 256,
    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "lead-construction-robot"
      },
      {
        type = "unlock-recipe",
        recipe = "lead-logistic-robot"
      },
    },
    prerequisites = { "acidworking-science-pack", "construction-robotics", "logistic-robotics", "production-science-pack", "utility-science-pack"},
    unit =
    {
      count = 1000,
      ingredients =
      {
        { "automation-science-pack",      1 },
        { "logistic-science-pack",        1 },
        { "chemical-science-pack",        1 },
        { "production-science-pack",        1 },
        { "utility-science-pack",         1 },
        { "space-science-pack",           1 },
        { "acidworking-science-pack",     1 },
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "pickled-casting",
    icon = "__Muria-Graphics__/graphics/technology/pickled-casting.png",
    icon_size = 256,
    effects =
    {
       {
        type = "unlock-recipe",
        recipe = "casting-pickled-iron"
      },
      {
        type = "unlock-recipe",
        recipe = "casting-pickled-steel"
      },
      {
        type = "unlock-recipe",
        recipe = "casting-pickled-copper"
      },
      {
        type = "unlock-recipe",
        recipe = "casting-pickled-iron-gear-wheel"
      },
      {
        type = "unlock-recipe",
        recipe = "casting-pickled-iron-stick"
      },
      {
        type = "unlock-recipe",
        recipe = "casting-pickled-copper-cable"
      },
    },
    prerequisites = { "advanced-acid-processing", "metallurgic-science-pack", "production-science-pack",},
    unit =
    {
      count = 1000,
      ingredients =
      {
        { "automation-science-pack",      1 },
        { "logistic-science-pack",        1 },
        { "chemical-science-pack",        1 },
        { "production-science-pack",        1 },
        { "space-science-pack",           1 },
        { "acidworking-science-pack",     1 },
        { "metallurgic-science-pack",     1 },
      },
      time = 60
    }
  },
  {
    type = "technology",
    name = "casting-anti-corrosion-cladding",
    icon = "__Muria-Graphics__/graphics/technology/casting-anti-corrosion-cladding.png",
    icon_size = 256,
    effects =
    {
       {
        type = "unlock-recipe",
        recipe = "casting-anti-corrosion-cladding"
      },
    },
    prerequisites = { "advanced-acid-processing", "fluorite-processing", "metallurgic-science-pack"},
    unit =
    {
      count = 1000,
      ingredients =
      {
        { "automation-science-pack",      1 },
        { "logistic-science-pack",        1 },
        { "chemical-science-pack",        1 },
        { "production-science-pack",        1 },
        { "space-science-pack",           1 },
        { "acidworking-science-pack",     1 },
        { "metallurgic-science-pack",     1 },
        { "agricultural-science-pack",     1 },
      },
      time = 60
    }
  },
}

local function add_tech_prerequisites(tech_name, prerequisites)
  local tech = data.raw.technology[tech_name]
  tech.prerequisites = tech.prerequisites or {}
  for _, prereq in ipairs(tech.prerequisites) do
    if prereq == prerequisites then
      return
    end
  end
  table.insert(tech.prerequisites, prerequisites)
end


local function add_science_pack(tech_name, science_pack)
  local tech = data.raw.technology[tech_name]
  -- If `tech.unit` doesn't exist then it is a trigger tech rather than a science tech, cannot modify it in this way
  if tech.unit then
    tech.unit.ingredients = tech.unit.ingredients or {}
    table.insert(tech.unit.ingredients, science_pack)
  else
    log("Muria: Unable to add science to tech `" .. tech_name .. "` due to it being a trigger technology, skipped.")
  end
end
local function add_tech_effect(tech_name, effect)
  local tech = data.raw.technology[tech_name]
  tech.effects = tech.effects or {}
  table.insert(tech.effects, effect)
end

if not mods["Paracelsin"] then
add_tech_prerequisites("planet-discovery-aquilo", "explosive-shotgun-shell")
add_science_pack("planet-discovery-aquilo", { "acidworking-science-pack", 1 })
end

if settings.startup["muria-muriatic-promethium"].value then
add_science_pack("promethium-science-pack", { "acidworking-science-pack", 1 })
add_science_pack("research-productivity", { "acidworking-science-pack", 1 })
end
if settings.startup["muria-muriatic-implementation"].value then
add_science_pack("foundation", { "acidworking-science-pack", 1 })
end

add_tech_effect("plastic-bar-productivity",
  { type = "change-recipe-productivity", recipe = "polyvinyl-chloride", change = 0.1 })
add_tech_effect("rocket-fuel-productivity",
  { type = "change-recipe-productivity", recipe = "kerolox-rocket-fuel", change = 0.1 })

add_tech_effect("physical-projectile-damage-1",{type = "turret-attack", turret_id = "shotgun-turret", modifier = 0.1})
add_tech_effect("physical-projectile-damage-2",{type = "turret-attack", turret_id = "shotgun-turret", modifier = 0.1})
add_tech_effect("physical-projectile-damage-3",{type = "turret-attack", turret_id = "shotgun-turret", modifier = 0.1})
add_tech_effect("physical-projectile-damage-4",{type = "turret-attack", turret_id = "shotgun-turret", modifier = 0.1})
add_tech_effect("physical-projectile-damage-5",{type = "turret-attack", turret_id = "shotgun-turret", modifier = 0.1})
add_tech_effect("physical-projectile-damage-6",{type = "turret-attack", turret_id = "shotgun-turret", modifier = 0.1})
add_tech_effect("physical-projectile-damage-7",{type = "turret-attack", turret_id = "shotgun-turret", modifier = 0.1})

add_tech_effect("stronger-explosives-3",{type = "ammo-damage", ammo_category = "explosive-shotgun-shell", modifier = 0.4})
add_tech_effect("stronger-explosives-4",{type = "ammo-damage", ammo_category = "explosive-shotgun-shell", modifier = 0.4})
add_tech_effect("stronger-explosives-5",{type = "ammo-damage", ammo_category = "explosive-shotgun-shell", modifier = 0.4})
add_tech_effect("stronger-explosives-6",{type = "ammo-damage", ammo_category = "explosive-shotgun-shell", modifier = 0.4})
add_tech_effect("stronger-explosives-7",{type = "ammo-damage", ammo_category = "explosive-shotgun-shell", modifier = 0.4})

add_tech_effect("weapon-shooting-speed-1",{type = "gun-speed", ammo_category = "explosive-shotgun-shell", modifier = 0.1})
add_tech_effect("weapon-shooting-speed-2",{type = "gun-speed", ammo_category = "explosive-shotgun-shell", modifier = 0.2})
add_tech_effect("weapon-shooting-speed-3",{type = "gun-speed", ammo_category = "explosive-shotgun-shell", modifier = 0.2})
add_tech_effect("weapon-shooting-speed-4",{type = "gun-speed", ammo_category = "explosive-shotgun-shell", modifier = 0.3})
add_tech_effect("weapon-shooting-speed-5",{type = "gun-speed", ammo_category = "explosive-shotgun-shell", modifier = 0.4})
add_tech_effect("weapon-shooting-speed-6",{type = "gun-speed", ammo_category = "explosive-shotgun-shell", modifier = 0.4})
if mods["quality"] then
  data:extend {{
    type = "technology",
    name = "advanced-acidworking-science-pack-activation",
    icon = "__Muria-Graphics__/graphics/technology/advanced-acidworking-science-pack-activation.png",
    icon_size = 256,

    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "advanced-acidworking-science-pack-activation"
      }, 
    },
    prerequisites = {"fluorite-processing"},
    unit =
    {
      count = 2000,
      ingredients =
      {
        { "automation-science-pack",               1 },
        { "logistic-science-pack",                 1 },
        { "chemical-science-pack",                 1 },
        { "production-science-pack",               1 },
        { "utility-science-pack",                  1 },
        { "space-science-pack",                    1 },
        { "acidworking-science-pack", 1 },
        { "agricultural-science-pack", 1 }
      },
      time = 60
    }
  }}
if settings.startup["paracelsin-muria-aqua-regia"] == nil or not settings.startup["paracelsin-muria-aqua-regia"].value then
data:extend {{
    type = "technology",
    name = "lead-refining",
    icon = "__Muria-Graphics__/graphics/technology/quality-lead.png",
    icon_size = 256,

    effects =
    {
      {
        type = "unlock-recipe",
        recipe = "lead-refining"
      }, 
    },
    prerequisites = {"advanced-acid-processing", "cryogenic-science-pack"},
    unit =
    {
      count = 1500,
      ingredients =
      {
        { "automation-science-pack",               1 },
        { "logistic-science-pack",                 1 },
        { "chemical-science-pack",                 1 },
        { "production-science-pack",               1 },
        { "utility-science-pack",                  1 },
        { "space-science-pack",                    1 },
        { "acidworking-science-pack", 1 },
        { "cryogenic-science-pack", 1 }
      },
      time = 60
    }
  }}
end
end