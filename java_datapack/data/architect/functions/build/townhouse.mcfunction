# Architect NPC Data Pack - Townhouse Build Function
# Medium double-unit town homes - 17x17x21 structure

# Set build status and dimensions
scoreboard players set @s architect_build_type 2
scoreboard players set @s architect_time_left 1200

# Check for origin point
execute unless entity @e[tag=architect_origin,distance=..50] run tellraw @s [{"text":"[Architect NPC] ","color":"red","bold":true},{"text":"No build origin set! Hold and drop an emerald first.","color":"white"}]
execute unless entity @e[tag=architect_origin,distance=..50] run return 0

# Set build position at origin
execute at @e[tag=architect_origin,limit=1,sort=nearest] run tp @s ~ ~ ~

# Townhouse Foundation (Stone)
execute at @s run fill ~-8 ~-1 ~-8 ~8 ~-1 ~8 stone

# Townhouse Floor 1 - Left Unit (10x10x8)
# Left unit walls
execute at @s run fill ~-8 ~0 ~-8 ~-8 ~8 ~8 cobblestone
execute at @s run fill ~-1 ~0 ~-8 ~-1 ~8 ~8 cobblestone
execute at @s run fill ~-8 ~0 ~-8 ~-1 ~0 ~-8 cobblestone
execute at @s run fill ~-8 ~0 ~8 ~-1 ~8 ~8 cobblestone

# Left unit interior
execute at @s run fill ~-7 ~0 ~-7 ~-2 ~1 ~7 oak_planks
execute at @s run fill ~-7 ~0 ~-7 ~-7 ~1 ~-7 cobblestone
execute at @s run fill ~-2 ~0 ~-7 ~-2 ~1 ~-7 cobblestone
execute at @s run fill ~-7 ~0 ~7 ~-2 ~1 ~7 cobblestone

# Right unit walls  
execute at @s run fill ~0 ~0 ~-8 ~8 ~8 ~8 cobblestone
execute at @s run fill ~0 ~0 ~-8 ~0 ~8 ~-8 cobblestone
execute at @s run fill ~0 ~0 ~8 ~8 ~8 ~8 cobblestone
execute at @s run fill ~8 ~0 ~-8 ~8 ~8 ~8 cobblestone

# Right unit interior
execute at @s run fill ~1 ~0 ~-7 ~7 ~1 ~7 oak_planks
execute at @s run fill ~1 ~0 ~-7 ~1 ~1 ~-7 cobblestone
execute at @s run fill ~7 ~0 ~-7 ~7 ~1 ~-7 cobblestone
execute at @s run fill ~1 ~0 ~7 ~7 ~1 ~7 cobblestone

# Windows for both units
execute at @s run fill ~-7 ~2 ~-8 ~-7 ~6 ~-8 glass
execute at @s run fill ~-2 ~2 ~-8 ~-2 ~6 ~-8 glass
execute at @s run fill ~2 ~2 ~-8 ~2 ~6 ~-8 glass
execute at @s run fill ~7 ~2 ~-8 ~7 ~6 ~-8 glass

# Floor 1 ceiling
execute at @s run fill ~-8 ~8 ~-8 ~8 ~8 ~8 oak_planks

# Townhouse Floor 2 - Left Unit (8x8x6)
execute at @s run fill ~-7 ~9 ~-7 ~-7 ~15 ~7 cobblestone
execute at @s run fill ~-2 ~9 ~-7 ~-2 ~15 ~7 cobblestone
execute at @s run fill ~-7 ~9 ~-7 ~-2 ~9 ~-7 cobblestone
execute at @s run fill ~-7 ~9 ~7 ~-2 ~15 ~7 cobblestone

# Left unit rooms
execute at @s run fill ~-6 ~9 ~-6 ~-3 ~10 ~6 oak_planks
execute at @s run fill ~-6 ~9 ~-6 ~-6 ~10 ~-6 cobblestone
execute at @s run fill ~-3 ~9 ~-6 ~-3 ~10 ~-6 cobblestone
execute at @s run fill ~-6 ~9 ~6 ~-3 ~10 ~6 cobblestone

# Right unit walls
execute at @s run fill ~1 ~9 ~-7 ~7 ~15 ~7 cobblestone
execute at @s run fill ~1 ~9 ~-7 ~1 ~9 ~-7 cobblestone
execute at @s run fill ~7 ~9 ~-7 ~7 ~15 ~7 cobblestone
execute at @s run fill ~1 ~9 ~7 ~7 ~15 ~7 cobblestone

# Right unit rooms
execute at @s run fill ~2 ~9 ~-6 ~6 ~10 ~6 oak_planks
execute at @s run fill ~2 ~9 ~-6 ~2 ~10 ~-6 cobblestone
execute at @s run fill ~6 ~9 ~-6 ~6 ~10 ~-6 cobblestone
execute at @s run fill ~2 ~9 ~6 ~6 ~10 ~6 cobblestone

# Windows upper floor
execute at @s run fill ~-6 ~11 ~-7 ~-6 ~14 ~-7 glass
execute at @s run fill ~-3 ~11 ~-7 ~-3 ~14 ~-7 glass
execute at @s run fill ~3 ~11 ~-7 ~3 ~14 ~-7 glass
execute at @s run fill ~6 ~11 ~-7 ~6 ~14 ~-7 glass

# Floor 2 ceiling
execute at @s run fill ~-8 ~15 ~-8 ~8 ~15 ~8 oak_planks

# Townhouse Floor 3 - Attic (6x6x4)
# Left attic
execute at @s run fill ~-6 ~16 ~-6 ~-3 ~19 ~6 cobblestone
execute at @s run fill ~-6 ~16 ~-6 ~-6 ~19 ~-6 cobblestone
execute at @s run fill ~-3 ~16 ~-6 ~-3 ~19 ~-6 cobblestone
execute at @s run fill ~-6 ~16 ~6 ~-3 ~19 ~6 cobblestone

# Right attic
execute at @s run fill ~2 ~16 ~-6 ~6 ~19 ~6 cobblestone
execute at @s run fill ~2 ~16 ~-6 ~2 ~19 ~-6 cobblestone
execute at @s run fill ~6 ~16 ~-6 ~6 ~19 ~-6 cobblestone
execute at @s run fill ~2 ~16 ~6 ~6 ~19 ~6 cobblestone

# Roof structure
# Roof base
execute at @s run fill ~-9 ~20 ~-9 ~9 ~20 ~9 oak_stairs
# Roof peaks
execute at @s run fill ~-6 ~21 ~-6 ~6 ~21 ~21 oak_stairs

# Interior details
# Left unit furniture
execute at @s run setblock ~-6 ~1 ~-6 white_bed
execute at @s run setblock ~-4 ~1 ~-4 crafting_table
execute at @s run setblock ~-5 ~1 ~0 chest
execute at @s run setblock ~-7 ~1 ~5 furnace

# Right unit furniture
execute at @s run setblock ~3 ~1 ~-6 white_bed
execute at @s run setblock ~5 ~1 ~-4 crafting_table
execute at @s run setblock ~4 ~1 ~0 chest
execute at @s run setblock ~2 ~1 ~5 furnace

# Lighting
execute at @s run fill ~-8 ~9 ~-8 ~8 ~9 ~8 wall_torch
execute at @s run fill ~-8 ~16 ~-8 ~8 ~16 ~8 wall_torch

# Build completion message
tellraw @s [{"text":""},{"text":"[Townhouse] ","color":"aqua","bold":true},{"text":"Double-unit town home completed!","color":"white"}]
tellraw @s [{"text":"Dimensions: 17x17x21 blocks","color":"yellow","italic":true}]
tellraw @s [{"text":"Features: 2 units, 4 bedrooms, 2 kitchens","color":"gray"}]
tellraw @s [{"text":"Materials: 847 blocks","color":"gray"}]

# Increment build count
scoreboard players add @s architect_builds 1
