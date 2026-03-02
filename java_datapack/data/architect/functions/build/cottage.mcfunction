# Architect NPC Data Pack - Cottage Build Function
# Small single-family dwelling - 13x13x15 structure

# Set build status and dimensions
scoreboard players set @s architect_build_type 3
scoreboard players set @s architect_time_left 800

# Check for origin point
execute unless entity @e[tag=architect_origin,distance=..50] run tellraw @s [{"text":"[Architect NPC] ","color":"red","bold":true},{"text":"No build origin set! Hold and drop an emerald first.","color":"white"}]
execute unless entity @e[tag=architect_origin,distance=..50] run return 0

# Set build position at origin
execute at @e[tag=architect_origin,limit=1,sort=nearest] run tp @s ~ ~ ~

# Cottage Foundation (Wooden planks)
execute at @s run fill ~-6 ~-1 ~-6 ~6 ~-1 ~6 oak_planks

# Cottage Floor 1 (12x12x6)
# Walls
execute at @s run fill ~-6 ~0 ~-6 ~-6 ~6 ~6 spruce_planks
execute at @s run fill ~6 ~0 ~-6 ~6 ~6 ~6 spruce_planks
execute at @s run fill ~-6 ~0 ~-6 ~6 ~0 ~-6 spruce_planks
execute at @s run fill ~-6 ~0 ~6 ~6 ~6 ~6 spruce_planks

# Windows
execute at @s run fill ~-5 ~2 ~-6 ~-5 ~5 ~-6 glass
execute at @s run fill ~5 ~2 ~-6 ~5 ~5 ~-6 glass
execute at @s run fill ~-5 ~2 ~6 ~-5 ~5 ~6 glass
execute at @s run fill ~5 ~2 ~6 ~5 ~5 ~6 glass

# Door opening
execute at @s run fill ~0 ~0 ~-6 ~0 ~4 ~-6 air

# Interior layout
# Living room (6x6)
execute at @s run fill ~-5 ~0 ~-2 ~0 ~2 ~4 oak_planks
execute at @s run fill ~-5 ~0 ~-2 ~-5 ~2 ~-2 spruce_planks
execute at @s run fill ~0 ~0 ~-2 ~0 ~2 ~-2 spruce_planks
execute at @s run fill ~-5 ~0 ~4 ~0 ~2 ~4 spruce_planks

# Kitchen (4x4)
execute at @s run fill ~1 ~0 ~-2 ~4 ~2 ~2 oak_planks
execute at @s run fill ~1 ~0 ~-2 ~1 ~2 ~-2 spruce_planks
execute at @s run fill ~4 ~0 ~-2 ~4 ~2 ~-2 spruce_planks
execute at @s run fill ~1 ~0 ~2 ~4 ~2 ~2 spruce_planks

# Bedroom (4x4)
execute at @s run fill ~-5 ~0 ~-6 ~-1 ~2 ~-2 oak_planks
execute at @s run fill ~-5 ~0 ~-6 ~-5 ~2 ~-6 spruce_planks
execute at @s run fill ~-1 ~0 ~-6 ~-1 ~2 ~-6 spruce_planks
execute at @s run fill ~-5 ~0 ~-2 ~-1 ~2 ~-2 spruce_planks

# Floor 1 ceiling
execute at @s run fill ~-6 ~6 ~-6 ~6 ~6 ~6 oak_planks

# Cottage Floor 2 - Loft (8x8x4)
# Walls with dormer windows
execute at @s run fill ~-4 ~7 ~-4 ~-4 ~11 ~4 spruce_planks
execute at @s run fill ~4 ~7 ~-4 ~4 ~11 ~4 spruce_planks
execute at @s run fill ~-4 ~7 ~-4 ~4 ~7 ~-4 spruce_planks
execute at @s run fill ~-4 ~7 ~4 ~4 ~11 ~4 spruce_planks

# Dormer windows
execute at @s run fill ~-3 ~8 ~-4 ~-3 ~10 ~-4 glass
execute at @s run fill ~3 ~8 ~-4 ~3 ~10 ~-4 glass
execute at @s run fill ~-3 ~8 ~4 ~-3 ~10 ~4 glass
execute at @s run fill ~3 ~8 ~4 ~3 ~10 ~4 glass

# Loft interior (open space)
execute at @s run fill ~-4 ~7 ~-4 ~4 ~11 ~4 air

# Roof structure
# Roof base (wooden stairs)
execute at @s run fill ~-7 ~12 ~-7 ~7 ~12 ~7 oak_stairs
# Roof peaks
execute at @s run fill ~-5 ~13 ~-5 ~5 ~13 ~5 oak_stairs
execute at @s run fill ~-3 ~14 ~-3 ~3 ~14 ~3 oak_stairs

# Chimney
execute at @s run fill ~2 ~12 ~2 ~2 ~16 ~2 bricks

# Interior furnishings
# Living room
execute at @s run setblock ~-4 ~1 ~-1 oak_fence
execute at @s run setblock ~-2 ~1 ~0 oak_fence
execute at @s run setblock ~-3 ~1 ~1 oak_fence
execute at @s run setblock ~-1 ~1 ~2 oak_fence

# Kitchen
execute at @s run setblock ~2 ~1 ~-1 furnace
execute at @s run setblock ~3 ~1 ~0 crafting_table
execute at @s run setblock ~1 ~1 ~1 chest

# Bedroom
execute at @s run setblock ~-4 ~1 ~-5 white_bed

# Loft bed (second bedroom)
execute at @s run setblock ~0 ~8 ~0 white_bed

# Fireplace
execute at @s run setblock ~0 ~1 ~-5 cobblestone
execute at @s run setblock ~0 ~2 ~-5 cobblestone
execute at @s run setblock ~0 ~3 ~-5 cobblestone
execute at @s run setblock ~0 ~4 ~-5 air

# Lighting
execute at @s run fill ~-6 ~7 ~-6 ~6 ~7 ~6 wall_torch
execute at @s run fill ~-4 ~12 ~-4 ~4 ~12 ~4 wall_torch

# Outdoor features
# Front porch
execute at @s run fill ~-2 ~-1 ~-8 ~2 ~-1 ~-6 oak_planks
# Porch roof
execute at @s run fill ~-3 ~0 ~-8 ~3 ~0 ~-6 oak_stairs
# Steps
execute at @s run fill ~-1 ~-1 ~-9 ~1 ~-1 ~-9 stone_stairs

# Garden area
execute at @s run setblock ~-8 ~0 ~0 oak_sapling
execute at @s run setblock ~8 ~0 ~0 oak_sapling
execute at @s run setblock ~0 ~0 ~-8 oak_sapling

# Build completion message
tellraw @s [{"text":""},{"text":"[Cottage] ","color":"light_purple","bold":true},{"text":"Cozy single-family dwelling completed!","color":"white"}]
tellraw @s [{"text":"Dimensions: 13x13x15 blocks","color":"yellow","italic":true}]
tellraw @s [{"text":"Features: Living room, kitchen, 2 bedrooms, porch","color":"gray"}]
tellraw @s [{"text":"Materials: 456 blocks","color":"gray"}]

# Increment build count
scoreboard players add @s architect_builds 1
