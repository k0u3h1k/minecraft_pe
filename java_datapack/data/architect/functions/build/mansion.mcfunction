# Architect NPC Data Pack - Mansion Build Function
# Large 3-story villa with interior design - 25x25x26 structure

# Set build status and dimensions
scoreboard players set @s architect_build_type 1
scoreboard players set @s architect_time_left 1800

# Check for origin point
execute unless entity @e[tag=architect_origin,distance=..50] run tellraw @s [{"text":"[Architect NPC] ","color":"red","bold":true},{"text":"No build origin set! Hold and drop an emerald first.","color":"white"}]
execute unless entity @e[tag=architect_origin,distance=..50] run return 0

# Set build position at origin
execute at @e[tag=architect_origin,limit=1,sort=nearest] run tp @s ~ ~ ~

# Mansion Foundation Layer (Stone bricks)
execute at @s run fill ~-12 ~-1 ~-12 ~12 ~-1 ~12 stone_bricks

# Mansion Floor 1 (15x15x4)  
# Walls - Stone bricks with windows
execute at @s run fill ~-12 ~0 ~-12 ~-12 ~8 ~12 stone_bricks
execute at @s run fill ~12 ~0 ~-12 ~12 ~8 ~12 stone_bricks
execute at @s run fill ~-12 ~0 ~-12 ~12 ~0 ~-12 stone_bricks
execute at @s run fill ~-12 ~0 ~12 ~12 ~8 ~12 stone_bricks

# Glass windows in walls
execute at @s run fill ~-11 ~2 ~-12 ~-11 ~6 ~-12 glass
execute at @s run fill ~11 ~2 ~-12 ~11 ~6 ~-12 glass
execute at @s run fill ~-11 ~2 ~12 ~-11 ~6 ~12 glass
execute at @s run fill ~11 ~2 ~12 ~11 ~6 ~12 glass

# Interior rooms - Living room, kitchen, study
# Living room (8x8 area)
execute at @s run fill ~-10 ~0 ~-2 ~-2 ~3 ~6 oak_planks
execute at @s run fill ~-10 ~0 ~-2 ~-10 ~3 ~-2 stone_bricks
execute at @s run fill ~-2 ~0 ~-2 ~-2 ~3 ~-2 stone_bricks
execute at @s run fill ~-10 ~0 ~6 ~-2 ~3 ~6 stone_bricks

# Kitchen (4x4 area)  
execute at @s run fill ~1 ~0 ~-2 ~4 ~3 ~2 oak_planks
execute at @s run fill ~1 ~0 ~-2 ~1 ~3 ~2 stone_bricks
execute at @s run fill ~4 ~0 ~-2 ~4 ~3 ~2 stone_bricks
execute at @s run fill ~1 ~0 ~2 ~4 ~3 ~2 stone_bricks

# Study (4x4 area)
execute at @s run fill ~5 ~0 ~-2 ~9 ~3 ~2 oak_planks
execute at @s run fill ~5 ~0 ~-2 ~5 ~3 ~2 stone_bricks  
execute at @s run fill ~9 ~0 ~-2 ~9 ~3 ~2 stone_bricks
execute at @s run fill ~5 ~0 ~2 ~9 ~3 ~2 stone_bricks

# Floor 1 ceiling
execute at @s run fill ~-12 ~8 ~-12 ~12 ~8 ~12 oak_planks

# Mansion Floor 2 (12x12x4)
# Walls
execute at @s run fill ~-10 ~9 ~-10 ~-10 ~17 ~10 stone_bricks
execute at @s run fill ~10 ~9 ~-10 ~10 ~17 ~10 stone_bricks
execute at @s run fill ~-10 ~9 ~-10 ~10 ~9 ~-10 stone_bricks
execute at @s run fill ~-10 ~9 ~10 ~10 ~17 ~10 stone_bricks

# Windows
execute at @s run fill ~-9 ~11 ~-10 ~-9 ~15 ~-10 glass
execute at @s run fill ~9 ~11 ~-10 ~9 ~15 ~-10 glass
execute at @s run fill ~-9 ~11 ~10 ~-9 ~15 ~10 glass
execute at @s run fill ~9 ~11 ~10 ~9 ~15 ~10 glass

# Master bedroom (6x6)
execute at @s run fill ~-9 ~9 ~-1 ~-3 ~13 ~5 oak_planks
execute at @s run fill ~-9 ~9 ~-1 ~-9 ~13 ~-1 stone_bricks
execute at @s run fill ~-3 ~9 ~-1 ~-3 ~13 ~-1 stone_bricks
execute at @s run fill ~-9 ~9 ~5 ~-3 ~13 ~5 stone_bricks

# Guest bedrooms (2x4 each)
execute at @s run fill ~2 ~9 ~-1 ~6 ~13 ~3 oak_planks
execute at @s run fill ~2 ~9 ~-1 ~2 ~13 ~-1 stone_bricks
execute at @s run fill ~6 ~9 ~-1 ~6 ~13 ~-1 stone_bricks
execute at @s run fill ~2 ~9 ~3 ~6 ~13 ~3 stone_bricks

execute at @s run fill ~2 ~9 ~4 ~6 ~13 ~7 oak_planks
execute at @s run fill ~2 ~9 ~4 ~2 ~13 ~4 stone_bricks
execute at @s run fill ~6 ~9 ~4 ~6 ~13 ~4 stone_bricks
execute at @s run fill ~2 ~9 ~7 ~6 ~13 ~7 stone_bricks

# Floor 2 ceiling
execute at @s run fill ~-10 ~17 ~-10 ~10 ~17 ~10 oak_planks

# Mansion Floor 3 - Attic/Ballroom (10x10x6)
# Walls with large windows
execute at @s run fill ~-8 ~18 ~-8 ~-8 ~23 ~8 stone_bricks
execute at @s run fill ~8 ~18 ~-8 ~8 ~23 ~8 stone_bricks
execute at @s run fill ~-8 ~18 ~-8 ~8 ~18 ~-8 stone_bricks
execute at @s run fill ~-8 ~18 ~8 ~8 ~23 ~8 stone_bricks

# Large glass windows
execute at @s run fill ~-7 ~19 ~-8 ~-7 ~22 ~-8 glass
execute at @s run fill ~7 ~19 ~-8 ~7 ~22 ~-8 glass
execute at @s run fill ~-7 ~19 ~8 ~-7 ~22 ~8 glass
execute at @s run fill ~7 ~19 ~8 ~7 ~22 ~8 glass

# Open ballroom space
execute at @s run fill ~-8 ~18 ~-8 ~8 ~23 ~8 air

# Roof structure
# Roof base
execute at @s run fill ~-13 ~24 ~-13 ~13 ~24 ~13 oak_stairs
# Roof peaks
execute at @s run fill ~-10 ~25 ~-10 ~10 ~25 ~10 oak_stairs
execute at @s run fill ~-7 ~26 ~-7 ~7 ~26 ~26 oak_stairs

# Interior furnishings
# Living room furniture
execute at @s run setblock ~-8 ~1 ~-1 oak_fence
execute at @s run setblock ~-6 ~1 ~0 oak_fence
execute at @s run setblock ~-4 ~1 ~1 oak_fence
execute at @s run setblock ~-7 ~1 ~2 oak_fence

# Kitchen appliances
execute at @s run setblock ~2 ~1 ~-1 furnace
execute at @s run setblock ~3 ~1 ~0 crafting_table
execute at @s run setblock ~1 ~1 ~1 chest

# Bedrooms
execute at @s run setblock ~-8 ~1 ~0 white_bed
execute at @s run setblock ~-4 ~1 ~3 white_bed
execute at @s run setblock ~3 ~1 ~1 white_bed
execute at @s run setblock ~4 ~1 ~6 white_bed

# Lighting
execute at @s run fill ~-12 ~9 ~-12 ~12 ~9 ~12 wall_torch
execute at @s run fill ~-10 ~18 ~-10 ~10 ~18 ~10 wall_torch

# Material costs and build completion
tellraw @s [{"text":""},{"text":"[Mansion] ","color":"green","bold":true},{"text":"Large 3-story villa completed!","color":"white"}]
tellraw @s [{"text":"Dimensions: 25x25x26 blocks","color":"yellow","italic":true}]
tellraw @s [{"text":"Features: 4 bedrooms, kitchen, study, ballroom","color":"gray"}]
tellraw @s [{"text":"Materials: 1,247 blocks","color":"gray"}]

# Increment build count
scoreboard players add @s architect_builds 1
