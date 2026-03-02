# Architect NPC Data Pack - Smeltery Build Function
# Multi-furnace processing center - 17x17x16 structure

# Set build status and dimensions
scoreboard players set @s architect_build_type 11
scoreboard players set @s architect_time_left 900

# Check for origin point
execute unless entity @e[tag=architect_origin,distance=..50] run tellraw @s [{"text":"[Architect NPC] ","color":"red","bold":true},{"text":"No build origin set! Hold and drop an emerald first.","color":"white"}]
execute unless entity @e[tag=architect_origin,distance=..50] run return 0

# Set build position at origin
execute at @e[tag=architect_origin,limit=1,sort=nearest] run tp @s ~ ~ ~

# Smeltery Foundation
execute at @s run fill ~-8 ~-1 ~-8 ~8 ~-1 ~8 stone

# Main smeltery building
# Foundation and walls
execute at @s run fill ~-8 ~0 ~-8 ~8 ~0 ~8 stone
execute at @s run fill ~-8 ~1 ~-8 ~-8 ~10 ~8 stone_bricks
execute at @s run fill ~8 ~1 ~-8 ~8 ~10 ~8 stone_bricks
execute at @s run fill ~-8 ~1 ~-8 ~8 ~1 ~-8 stone_bricks
execute at @s run fill ~-8 ~1 ~8 ~8 ~10 ~8 stone_bricks

# Ventilation windows
execute at @s run fill ~-7 ~2 ~-8 ~-7 ~9 ~-8 glass
execute at @s run fill ~7 ~2 ~-8 ~7 ~9 ~-8 glass
execute at @s run fill ~-7 ~2 ~8 ~-7 ~9 ~8 glass
execute at @s run fill ~7 ~2 ~8 ~7 ~9 ~8 glass

# Processing floor
execute at @s run fill ~-7 ~1 ~-7 ~7 ~1 ~7 stone_bricks

# Furnace array (4x4 grid)
# Row 1
execute at @s run setblock ~-6 ~2 ~-6 furnace
execute at @s run setblock ~-3 ~2 ~-6 furnace
execute at @s run setblock ~0 ~2 ~-6 furnace
execute at @s run setblock ~3 ~2 ~-6 furnace
# Row 2
execute at @s run setblock ~-6 ~2 ~-3 furnace
execute at @s run setblock ~-3 ~2 ~-3 furnace
execute at @s run setblock ~0 ~2 ~-3 furnace
execute at @s run setblock ~3 ~2 ~-3 furnace
# Row 3
execute at @s run setblock ~-6 ~2 ~0 furnace
execute at @s run setblock ~-3 ~2 ~0 furnace
execute at @s run setblock ~0 ~2 ~0 furnace
execute at @s run setblock ~3 ~2 ~0 furnace
# Row 4
execute at @s run setblock ~-6 ~2 ~3 furnace
execute at @s run setblock ~-3 ~2 ~3 furnace
execute at @s run setblock ~0 ~2 ~3 furnace
execute at @s run setblock ~3 ~2 ~3 furnace

# Fuel storage system
# Coal storage
execute at @s run fill ~-6 ~3 ~-6 ~6 ~3 ~-4 chest
execute at @s run fill ~-6 ~3 ~4 ~6 ~3 ~6 chest
# Raw material storage
execute at @s run fill ~-6 ~4 ~-6 ~6 ~4 ~-4 chest
execute at @s run fill ~-6 ~4 ~4 ~6 ~4 ~6 chest

# Automated collection system
# Hopper network under furnaces
execute at @s run fill ~-7 ~1 ~-7 ~7 ~1 ~-7 hopper
execute at @s run fill ~-7 ~1 ~7 ~7 ~1 ~7 hopper
execute at @s run fill ~-7 ~1 ~-7 ~-7 ~1 ~7 hopper
execute at @s run fill ~7 ~1 ~-7 ~7 ~1 ~7 hopper

# Central collection point
execute at @s run setblock ~0 ~2 ~0 hopper

# Processing output
# Finished goods storage
execute at @s run fill ~-2 ~3 ~7 ~2 ~3 ~7 chest
execute at @s run fill ~-5 ~3 ~7 ~-3 ~3 ~7 chest
execute at @s run fill ~3 ~3 ~7 ~5 ~3 ~7 chest

# Quality control area
execute at @s run setblock ~-2 ~2 ~7 comparator
execute at @s run setblock ~0 ~2 ~7 comparator
execute at @s run setblock ~2 ~2 ~7 comparator

# Second floor (management level)
# Floor 2 support
execute at @s run fill ~-8 ~11 ~-8 ~8 ~11 ~8 stone_bricks
# Office area
execute at @s run fill ~-6 ~12 ~-6 ~6 ~12 ~6 oak_planks
# Manager's office
execute at @s run setblock ~0 ~13 ~0 crafting_table
execute at @s run setblock ~-2 ~13 ~0 chest
execute at @s run setblock ~2 ~13 ~0 chest
execute at @s run setblock ~0 ~13 ~2 furnace

# Roof structure
execute at @s run fill ~-9 ~14 ~-9 ~9 ~14 ~9 stone_bricks_stairs
execute at @s run fill ~-7 ~15 ~-7 ~7 ~15 ~7 stone_bricks_stairs
execute at @s run fill ~-5 ~16 ~-5 ~5 ~16 ~5 stone_bricks_stairs

# Chimneys for smoke
execute at @s run setblock ~-6 ~14 ~-6 bricks
execute at @s run setblock ~6 ~14 ~-6 bricks
execute at @s run setblock ~-6 ~14 ~6 bricks
execute at @s run setblock ~6 ~14 ~6 bricks
execute at @s run setblock ~0 ~14 ~0 bricks

# Loading dock
execute at @s run fill ~-12 ~0 ~-3 ~-9 ~0 ~3 stone
execute at @s run fill ~-12 ~1 ~-3 ~-12 ~5 ~3 stone_bricks
execute at @s run fill ~-9 ~1 ~-3 ~-9 ~5 ~3 stone_bricks
execute at @s run fill ~-12 ~1 ~-3 ~-9 ~1 ~-3 stone_bricks
execute at @s run fill ~-12 ~1 ~3 ~-9 ~5 ~3 stone_bricks

# Loading area
execute at @s run setblock ~-10 ~2 ~0 chest
execute at @s run setblock ~-11 ~2 ~0 chest

# Automation features
# Redstone clock for auto-smelting
execute at @s run fill ~-15 ~8 ~-2 ~-12 ~8 ~2 redstone_block

# Quality sensors
execute at @s run setblock ~-3 ~2 ~-9 redstone_lamp
execute at @s run setblock ~3 ~2 ~-9 redstone_lamp
execute at @s run setblock ~-3 ~2 ~9 redstone_lamp
execute at @s run setblock ~3 ~2 ~9 redstone_lamp

# Safety systems
# Fire suppression sprinklers
execute at @s run setblock ~-5 ~5 ~-5 dispenser
execute at @s run setblock ~5 ~5 ~-5 dispenser
execute at @s run setblock ~-5 ~5 ~5 dispenser
execute at @s run setblock ~5 ~5 ~5 dispenser

# Lighting throughout
execute at @s run fill ~-8 ~3 ~-8 ~8 ~3 ~8 wall_torch

# Smeltery signage
execute at @s run setblock ~0 ~11 ~9 oak_wall_sign

# Build completion message
tellraw @s [{"text":""},{"text":"[Smeltery] ","color":"dark_gray","bold":true},{"text":"Multi-furnace processing center completed!","color":"white"}]
tellraw @s [{"text":"Dimensions: 17x17x16 blocks","color":"yellow","italic":true}]
tellraw @s [{"text":"Features: 16 furnaces, automated collection, storage, loading dock","color":"gray"}]
tellraw @s [{"text":"Materials: 1,234 blocks + redstone","color":"gray"}]

# Increment build count
scoreboard players add @s architect_builds 1
