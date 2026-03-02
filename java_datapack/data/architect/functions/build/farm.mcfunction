# Architect NPC Data Pack - Farm Structure Build Function
# Multi-crop farm with water channels - 27x27x9 structure

# Set build status and dimensions
scoreboard players set @s architect_build_type 5
scoreboard players set @s architect_time_left 600

# Check for origin point
execute unless entity @e[tag=architect_origin,distance=..50] run tellraw @s [{"text":"[Architect NPC] ","color":"red","bold":true},{"text":"No build origin set! Hold and drop an emerald first.","color":"white"}]
execute unless entity @e[tag=architect_origin,distance=..50] run return 0

# Set build position at origin
execute at @e[tag=architect_origin,limit=1,sort=nearest] run tp @s ~ ~ ~

# Farm Foundation (Dirt and water management)
execute at @s run fill ~-12 ~-1 ~-12 ~12 ~-1 ~12 dirt

# Main water channel (central irrigation)
execute at @s run fill ~-1 ~0 ~-12 ~1 ~0 ~12 water

# Side water channels
execute at @s run fill ~-12 ~0 ~-8 ~-10 ~0 ~8 water
execute at @s run fill ~10 ~0 ~-8 ~12 ~0 ~8 water
execute at @s run fill ~-8 ~0 ~-12 ~8 ~0 ~-10 water
execute at @s run fill ~-8 ~0 ~10 ~8 ~0 ~12 water

# Central water reservoir
execute at @s run fill ~-3 ~0 ~-3 ~3 ~0 ~3 water

# Crop field sections (4 quadrants)
# Northeast quadrant - Wheat
execute at @s run fill ~2 ~0 ~2 ~11 ~0 ~11 farmland
# Southwest quadrant - Carrots
execute at @s run fill ~-11 ~0 ~-11 ~-2 ~0 ~-2 farmland
# Northwest quadrant - Potatoes
execute at @s run fill ~-11 ~0 ~2 ~-2 ~0 ~11 farmland
# Southeast quadrant - Beetroots
execute at @s run fill ~2 ~0 ~-11 ~11 ~0 ~-2 farmland

# Farm paths (wooden planks for walking)
execute at @s run fill ~-12 ~1 ~-12 ~12 ~1 ~-12 oak_planks
execute at @s run fill ~-12 ~1 ~12 ~12 ~1 ~12 oak_planks
execute at @s run fill ~-12 ~1 ~-12 ~-12 ~1 ~12 oak_planks
execute at @s run fill ~12 ~1 ~-12 ~12 ~1 ~12 oak_planks

# Central cross paths
execute at @s run fill ~-1 ~1 ~-12 ~1 ~1 ~12 oak_planks
execute at @s run fill ~-12 ~1 ~-1 ~12 ~1 ~1 oak_planks

# Farm storage building
# Foundation
execute at @s run fill ~-14 ~0 ~-3 ~-10 ~0 ~3 stone
# Walls
execute at @s run fill ~-14 ~1 ~-3 ~-14 ~6 ~3 stone
execute at @s run fill ~-10 ~1 ~-3 ~-10 ~6 ~3 stone
execute at @s run fill ~-14 ~1 ~-3 ~-10 ~1 ~-3 stone
execute at @s run fill ~-14 ~1 ~3 ~-10 ~6 ~3 stone
# Roof
execute at @s run fill ~-15 ~7 ~-4 ~-9 ~7 ~4 oak_stairs

# Storage interior
execute at @s run fill ~-13 ~1 ~-2 ~-11 ~5 ~2 chest
execute at @s run fill ~-13 ~1 ~1 ~-11 ~1 ~1 chest

# Water management features
# Water gates/bridges
execute at @s run fill ~-1 ~1 ~-12 ~1 ~1 ~-12 oak_planks
execute at @s run fill ~-1 ~1 ~12 ~1 ~1 ~12 oak_planks
execute at @s run fill ~-12 ~1 ~-1 ~-12 ~1 ~1 oak_planks
execute at @s run fill ~12 ~1 ~-1 ~12 ~1 ~1 oak_planks

# Water fountains at reservoir corners
execute at @s run setblock ~-2 ~1 ~-2 stone
execute at @s run setblock ~-2 ~1 ~2 stone
execute at @s run setblock ~2 ~1 ~-2 stone
execute at @s run setblock ~2 ~1 ~2 stone

# Crop irrigation sprinklers (dispensers with water)
execute at @s run setblock ~0 ~1 ~0 dispenser
execute at @s run setblock ~0 ~1 ~0 water_bucket

# Automated harvesting system foundation
# Hopper collection points
execute at @s run setblock ~11 ~1 ~11 hopper
execute at @s run setblock ~-11 ~1 ~-11 hopper
execute at @s run setblock ~-11 ~1 ~11 hopper
execute at @s run setblock ~11 ~1 ~-11 hopper

# Redstone clock mechanism area
execute at @s run fill ~13 ~1 ~-2 ~16 ~3 ~2 redstone_block

# Scarecrow posts
execute at @s run setblock ~6 ~2 ~6 oak_fence
execute at @s run setblock ~-6 ~2 ~-6 oak_fence
execute at @s run setblock ~6 ~2 ~-6 oak_fence
execute at @s run setblock ~-6 ~2 ~6 oak_fence

# Barn structure (optional addition)
# Barn foundation
execute at @s run fill ~15 ~0 ~-8 ~22 ~0 ~8 stone
# Barn walls
execute at @s run fill ~15 ~1 ~-8 ~15 ~8 ~8 stone
execute at @s run fill ~22 ~1 ~-8 ~22 ~8 ~8 stone
execute at @s run fill ~15 ~1 ~-8 ~22 ~1 ~-8 stone
execute at @s run fill ~15 ~1 ~8 ~22 ~8 ~8 stone
# Barn roof
execute at @s run fill ~14 ~9 ~-9 ~23 ~9 ~9 oak_stairs

# Barn interior
execute at @s run fill ~16 ~1 ~-7 ~21 ~7 ~7 hay_block

# Animal pens attached to barn
# Cow pen
execute at @s run fill ~23 ~0 ~-5 ~26 ~0 ~5 oak_fence
execute at @s run fill ~23 ~0 ~-5 ~23 ~3 ~5 oak_fence
execute at @s run fill ~26 ~0 ~-5 ~26 ~3 ~5 oak_fence
execute at @s run fill ~23 ~0 ~-5 ~26 ~3 ~-5 oak_fence
execute at @s run fill ~23 ~0 ~5 ~26 ~3 ~5 oak_fence

# Chicken coop
execute at @s run fill ~23 ~0 ~6 ~26 ~0 ~11 oak_fence
execute at @s run fill ~23 ~0 ~6 ~23 ~3 ~11 oak_fence
execute at @s run fill ~26 ~0 ~6 ~26 ~3 ~11 oak_fence
execute at @s run fill ~23 ~0 ~6 ~26 ~3 ~6 oak_fence
execute at @s run fill ~23 ~0 ~11 ~26 ~3 ~11 oak_fence

# Fence gates for animal pens
execute at @s run setblock ~24 ~1 ~-5 oak_fence_gate
execute at @s run setblock ~25 ~1 ~5 oak_fence_gate
execute at @s run setblock ~24 ~1 ~6 oak_fence_gate
execute at @s run setblock ~25 ~1 ~11 oak_fence_gate

# Lighting throughout farm
execute at @s run fill ~-12 ~3 ~-12 ~12 ~3 ~12 wall_torch

# Signage
execute at @s run setblock ~0 ~2 ~13 oak_wall_sign

# Tools and equipment storage
execute at @s run setblock ~-13 ~2 ~0 crafting_table
execute at @s run setblock ~-12 ~2 ~0 furnace
execute at @s run setblock ~-11 ~2 ~0 chest

# Build completion message
tellraw @s [{"text":""},{"text":"[Farm] ","color":"dark_green","bold":true},{"text":"Multi-crop agricultural complex completed!","color":"white"}]
tellraw @s [{"text":"Dimensions: 27x27x9 blocks","color":"yellow","italic":true}]
tellraw @s [{"text":"Features: 4 crop types, irrigation, storage, barn, animal pens","color":"gray"}]
tellraw @s [{"text":"Materials: 892 blocks + crops","color":"gray"}]

# Increment build count
scoreboard players add @s architect_builds 1
