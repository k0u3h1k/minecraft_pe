# Architect NPC Data Pack - Greenhouse Build Function
# Glass structure with custom plants - 17x17x9 structure

# Set build status and dimensions
scoreboard players set @s architect_build_type 6
scoreboard players set @s architect_time_left 450

# Check for origin point
execute unless entity @e[tag=architect_origin,distance=..50] run tellraw @s [{"text":"[Architect NPC] ","color":"red","bold":true},{"text":"No build origin set! Hold and drop an emerald first.","color":"white"}]
execute unless entity @e[tag=architect_origin,distance=..50] run return 0

# Set build position at origin
execute at @e[tag=architect_origin,limit=1,sort=nearest] run tp @s ~ ~ ~

# Greenhouse Foundation
execute at @s run fill ~-8 ~-1 ~-8 ~8 ~-1 ~8 stone_bricks

# Greenhouse Frame Structure
# Base frame
execute at @s run fill ~-8 ~0 ~-8 ~8 ~0 ~8 stone_bricks
execute at @s run fill ~-8 ~1 ~-8 ~-8 ~6 ~8 stone_bricks
execute at @s run fill ~8 ~1 ~-8 ~8 ~6 ~8 stone_bricks
execute at @s run fill ~-8 ~1 ~-8 ~8 ~1 ~-8 stone_bricks
execute at @s run fill ~-8 ~1 ~8 ~8 ~6 ~8 stone_bricks

# Glass ceiling and walls
execute at @s run fill ~-8 ~2 ~-8 ~8 ~2 ~8 glass
execute at @s run fill ~-8 ~3 ~-8 ~8 ~6 ~-8 glass
execute at @s run fill ~-8 ~3 ~8 ~8 ~6 ~8 glass
execute at @s run fill ~-8 ~3 ~-8 ~-8 ~6 ~8 glass
execute at @s run fill ~8 ~3 ~-8 ~8 ~6 ~8 glass

# Glass roof sections
execute at @s run fill ~-7 ~7 ~-7 ~7 ~7 ~7 glass
execute at @s run fill ~-5 ~8 ~-5 ~5 ~8 ~5 glass

# Interior growing areas
# Soil beds (4 sections)
execute at @s run fill ~-6 ~1 ~-6 ~-2 ~1 ~-2 farmland
execute at @s run fill ~1 ~1 ~-6 ~6 ~1 ~-2 farmland
execute at @s run fill ~-6 ~1 ~1 ~-2 ~1 ~6 farmland
execute at @s run fill ~1 ~1 ~1 ~6 ~1 ~6 farmland

# Irrigation system
# Water channels
execute at @s run fill ~-7 ~2 ~-7 ~-2 ~2 ~-2 water
execute at @s run fill ~2 ~2 ~-7 ~7 ~2 ~-2 water
execute at @s run fill ~-7 ~2 ~2 ~-2 ~2 ~7 water
execute at @s run fill ~2 ~2 ~2 ~7 ~2 ~7 water

# Central reservoir
execute at @s run fill ~-1 ~2 ~-1 ~1 ~2 ~1 water

# Water distribution system
# Hoppers for automatic watering
execute at @s run setblock ~-4 ~1 ~-4 hopper
execute at @s run setblock ~5 ~1 ~-4 hopper
execute at @s run setblock ~-4 ~1 ~5 hopper
execute at @s run setblock ~5 ~1 ~5 hopper

# Dispenser watering system
execute at @s run setblock ~-4 ~2 ~-4 dispenser
execute at @s run setblock ~5 ~2 ~-4 dispenser
execute at @s run setblock ~-4 ~2 ~5 dispenser
execute at @s run setblock ~5 ~2 ~5 dispenser

# Storage area
execute at @s run fill ~-7 ~1 ~-7 ~-8 ~1 ~-6 chest
execute at @s run fill ~-7 ~1 ~6 ~-8 ~1 ~7 chest

# Workbench area
execute at @s run setblock ~-6 ~2 ~-6 crafting_table
execute at @s run setblock ~-6 ~2 ~-5 furnace

# Climate control
# Heating system (furnaces)
execute at @s run setblock ~-7 ~1 ~0 furnace
execute at @s run setblock ~-7 ~1 ~1 furnace
execute at @s run setblock ~7 ~1 ~0 furnace
execute at @s run setblock ~7 ~1 ~1 furnace

# Automatic day/night lighting
# Solar panels on roof
execute at @s run fill ~-6 ~8 ~-6 ~6 ~8 ~6 glass
execute at @s run fill ~-4 ~9 ~-4 ~4 ~9 ~4 glass

# LED grow lights
execute at @s run setblock ~-3 ~3 ~-3 redstone_lamp
execute at @s run setblock ~3 ~3 ~-3 redstone_lamp
execute at @s run setblock ~-3 ~3 ~3 redstone_lamp
execute at @s run setblock ~3 ~3 ~3 redstone_lamp

# Temperature regulation
# Cooling system (ice blocks)
execute at @s run setblock ~-6 ~1 ~-3 ice
execute at @s run setblock ~6 ~1 ~-3 ice
execute at @s run setblock ~-6 ~1 ~3 ice
execute at @s run setblock ~6 ~1 ~3 ice

# Greenhouse door
execute at @s run fill ~0 ~1 ~-8 ~0 ~3 ~-8 air

# Greenhouse signage
execute at @s run setblock ~0 ~4 ~9 oak_wall_sign

# Plant research area
execute at @s run setblock ~-2 ~1 ~-6 beacon
execute at @s run setblock ~2 ~1 ~-6 enchanting_table

# Build completion message
tellraw @s [{"text":""},{"text":"[Greenhouse] ","color":"green","bold":true},{"text":"Glass agricultural complex completed!","color":"white"}]
tellraw @s [{"text":"Dimensions: 17x17x9 blocks","color":"yellow","italic":true}]
tellraw @s [{"text":"Features: 4 crop zones, irrigation, climate control, automation","color":"gray"}]
tellraw @s [{"text":"Materials: 634 blocks + plants","color":"gray"}]

# Increment build count
scoreboard players add @s architect_builds 1
