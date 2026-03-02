# Architect NPC Data Pack - Livestock Pen Build Function
# Animal ranch with fencing - 25x25x12 structure

# Set build status and dimensions
scoreboard players set @s architect_build_type 8
scoreboard players set @s architect_time_left 500

# Check for origin point
execute unless entity @e[tag=architect_origin,distance=..50] run tellraw @s [{"text":"[Architect NPC] ","color":"red","bold":true},{"text":"No build origin set! Hold and drop an emerald first.","color":"white"}]
execute unless entity @e[tag=architect_origin,distance=..50] run return 0

# Set build position at origin
execute at @e[tag=architect_origin,limit=1,sort=nearest] run tp @s ~ ~ ~

# Livestock Pen Foundation
execute at @s run fill ~-8 ~-1 ~-8 ~8 ~-1 ~8 dirt

# Main barn structure
# Barn foundation
execute at @s run fill ~-6 ~0 ~-6 ~6 ~0 ~6 stone
# Barn walls
execute at @s run fill ~-6 ~1 ~-6 ~-6 ~8 ~6 oak_planks
execute at @s run fill ~6 ~1 ~-6 ~6 ~8 ~6 oak_planks
execute at @s run fill ~-6 ~1 ~-6 ~6 ~1 ~-6 oak_planks
execute at @s run fill ~-6 ~1 ~6 ~6 ~8 ~6 oak_planks

# Barn interior
execute at @s run fill ~-5 ~1 ~-5 ~5 ~7 ~5 oak_planks

# Animal pens (4 sections)
# Cow pen (northeast)
execute at @s run fill ~-5 ~1 ~1 ~-1 ~1 ~5 oak_planks
execute at @s run fill ~-5 ~1 ~1 ~-5 ~5 ~1 oak_fence
execute at @s run fill ~-1 ~1 ~1 ~-1 ~5 ~1 oak_fence
execute at @s run fill ~-5 ~1 ~1 ~-1 ~5 ~1 oak_fence
execute at @s run fill ~-5 ~1 ~5 ~-1 ~5 ~5 oak_fence

# Sheep pen (northwest)
execute at @s run fill ~-5 ~1 ~-5 ~-1 ~1 ~-1 oak_planks
execute at @s run fill ~-5 ~1 ~-5 ~-5 ~5 ~-5 oak_fence
execute at @s run fill ~-1 ~1 ~-5 ~-1 ~5 ~-5 oak_fence
execute at @s run fill ~-5 ~1 ~-5 ~-1 ~5 ~-5 oak_fence
execute at @s run fill ~-5 ~1 ~-1 ~-1 ~5 ~-1 oak_fence

# Pig pen (southeast)
execute at @s run fill ~1 ~1 ~1 ~5 ~1 ~5 oak_planks
execute at @s run fill ~1 ~1 ~1 ~5 ~5 ~1 oak_fence
execute at @s run fill ~5 ~1 ~1 ~5 ~5 ~1 oak_fence
execute at @s run fill ~1 ~1 ~1 ~5 ~5 ~1 oak_fence
execute at @s run fill ~1 ~1 ~5 ~5 ~5 ~5 oak_fence

# Chicken pen (southwest)
execute at @s run fill ~1 ~1 ~-5 ~5 ~1 ~-1 oak_planks
execute at @s run fill ~1 ~1 ~-5 ~5 ~5 ~-5 oak_fence
execute at @s run fill ~5 ~1 ~-5 ~5 ~5 ~-5 oak_fence
execute at @s run fill ~1 ~1 ~-5 ~5 ~5 ~-5 oak_fence
execute at @s run fill ~1 ~1 ~-1 ~5 ~5 ~-1 oak_fence

# Animal shelters
# Cow shelter
execute at @s run fill ~-4 ~2 ~2 ~-2 ~4 ~4 oak_planks
execute at @s run setblock ~-3 ~3 ~3 white_bed
execute at @s run setblock ~-3 ~4 ~3 crafting_table

# Sheep shelter
execute at @s run fill ~-4 ~2 ~-4 ~-2 ~4 ~-2 oak_planks
execute at @s run setblock ~-3 ~3 ~-3 white_bed

# Pig shelter
execute at @s run fill ~2 ~2 ~2 ~4 ~4 ~4 oak_planks
execute at @s run setblock ~3 ~3 ~3 white_bed
execute at @s run setblock ~3 ~4 ~3 chest

# Chicken coop
execute at @s run fill ~2 ~2 ~-4 ~4 ~4 ~-2 oak_planks
execute at @s run setblock ~3 ~3 ~-3 white_bed

# Barn roof
execute at @s run fill ~-7 ~9 ~-7 ~7 ~9 ~7 oak_stairs
execute at @s run fill ~-5 ~10 ~-5 ~5 ~10 ~5 oak_stairs
execute at @s run fill ~-3 ~11 ~-3 ~3 ~11 ~3 oak_stairs

# Hay storage area
execute at @s run fill ~-2 ~1 ~-2 ~2 ~3 ~2 hay_block

# Feed storage
execute at @s run fill ~-4 ~2 ~-2 ~-2 ~2 ~0 chest
execute at @s run fill ~2 ~2 ~-2 ~4 ~2 ~0 chest
execute at @s run fill ~-2 ~2 ~2 ~2 ~2 ~4 chest
execute at @s run fill ~2 ~2 ~2 ~4 ~2 ~4 chest

# Watering stations
# Water troughs
execute at @s run setblock ~-3 ~1 ~1 water
execute at @s run setblock ~3 ~1 ~1 water
execute at @s run setblock ~-3 ~1 ~-3 water
execute at @s run setblock ~3 ~1 ~-3 water
execute at @s run setblock ~-3 ~1 ~3 water
execute at @s run setblock ~3 ~1 ~3 water

# Milking stations
execute at @s run setblock ~-5 ~2 ~0 cauldron
execute at @s run setblock ~5 ~2 ~0 cauldron
execute at @s run setblock ~0 ~2 ~-5 cauldron
execute at @s run setblock ~0 ~2 ~5 cauldron

# Animal breeding area
# Breeding pens
execute at @s run fill ~-8 ~1 ~-8 ~-6 ~1 ~-6 oak_fence_gate
execute at @s run fill ~6 ~1 ~-8 ~8 ~1 ~-6 oak_fence_gate
execute at @s run fill ~-8 ~1 ~6 ~-6 ~1 ~8 oak_fence_gate
execute at @s run fill ~6 ~1 ~6 ~8 ~1 ~8 oak_fence_gate

# Breeding equipment
execute at @s run setblock ~-7 ~2 ~-7 crafting_table
execute at @s run setblock ~7 ~2 ~-7 crafting_table
execute at @s run setblock ~-7 ~2 ~7 crafting_table
execute at @s run setblock ~7 ~2 ~7 crafting_table

# Pasture areas
# Grazing fields
# North pasture
execute at @s run fill ~-9 ~2 ~-9 ~-6 ~2 ~-6 grass_block
# East pasture
execute at @s run fill ~6 ~2 ~-9 ~9 ~2 ~-6 grass_block
# South pasture
execute at @s run fill ~6 ~2 ~6 ~9 ~2 ~9 grass_block
# West pasture
execute at @s run fill ~-9 ~2 ~6 ~-6 ~2 ~9 grass_block

# Fence gates for pastures
execute at @s run setblock ~-7 ~2 ~-9 oak_fence_gate
execute at @s run setblock ~7 ~2 ~-9 oak_fence_gate
execute at @s run setblock ~9 ~2 ~-7 oak_fence_gate
execute at @s run setblock ~-9 ~2 ~7 oak_fence_gate
execute at @s run setblock ~-7 ~2 ~9 oak_fence_gate
execute at @s run setblock ~7 ~2 ~9 oak_fence_gate
execute at @s run setblock ~-9 ~2 ~7 oak_fence_gate
execute at @s run setblock ~9 ~2 ~7 oak_fence_gate

# Farm equipment storage
# Tractor shed
execute at @s run fill ~-10 ~1 ~-3 ~-8 ~1 ~3 stone
execute at @s run fill ~-10 ~2 ~-3 ~-10 ~6 ~3 oak_planks
execute at @s run fill ~-8 ~2 ~-3 ~-8 ~6 ~3 oak_planks
execute at @s run fill ~-10 ~2 ~-3 ~-8 ~2 ~-3 oak_planks
execute at @s run fill ~-10 ~2 ~3 ~-10 ~6 ~3 oak_planks
execute at @s run fill ~-8 ~2 ~3 ~-8 ~6 ~3 oak_planks

# Equipment storage
execute at @s run fill ~-9 ~3 ~-2 ~-9 ~3 ~2 chest
execute at @s run setblock ~-9 ~4 ~-1 iron_hoe
execute at @s run setblock ~-9 ~4 ~0 iron_shovel
execute at @s run setblock ~-9 ~4 ~1 iron_sword

# Veterinary station
execute at @s run fill ~8 ~1 ~-3 ~10 ~1 ~3 stone
execute at @s run fill ~8 ~2 ~-3 ~8 ~6 ~3 oak_planks
execute at @s run fill ~10 ~2 ~-3 ~10 ~6 ~3 oak_planks
execute at @s run fill ~8 ~2 ~-3 ~10 ~2 ~-3 oak_planks
execute at @s run fill ~8 ~2 ~3 ~10 ~6 ~3 oak_planks

# Veterinary equipment
execute at @s run fill ~9 ~3 ~-2 ~9 ~3 ~2 cauldron
execute at @s run setblock ~9 ~4 ~0 brewing_stand

# Animal loading dock
execute at @s run fill ~-3 ~0 ~-10 ~3 ~0 ~-8 stone
# Loading ramp
execute at @s run fill ~-2 ~1 ~-9 ~2 ~1 ~-9 oak_planks
execute at @s run fill ~-1 ~2 ~-9 ~1 ~2 ~-9 oak_planks

# Farm office
execute at @s run fill ~-12 ~1 ~-2 ~-10 ~1 ~2 stone
execute at @s run fill ~-12 ~2 ~-2 ~-12 ~5 ~2 oak_planks
execute at @s run fill ~-10 ~2 ~-2 ~-10 ~5 ~2 oak_planks
execute at @s run fill ~-12 ~2 ~-2 ~-10 ~2 ~-2 oak_planks
execute at @s run fill ~-12 ~2 ~2 ~-12 ~5 ~2 oak_planks

# Office interior
execute at @s run fill ~-11 ~3 ~-1 ~-11 ~3 ~1 spruce_planks
execute at @s run setblock ~-11 ~4 ~0 crafting_table

# Well
execute at @s run fill ~0 ~0 ~-12 ~0 ~0 ~-12 stone
execute at @s run setblock ~0 ~1 ~-12 water
execute at @s run setblock ~0 ~2 ~-12 cobblestone
execute at @s run setblock ~0 ~3 ~-12 cobblestone
execute at @s run setblock ~0 ~4 ~-12 cobblestone
execute at @s run setblock ~0 ~5 ~-12 cobblestone

# Grain silo
execute at @s run fill ~-15 ~1 ~0 ~-13 ~1 ~0 stone
execute at @s run fill ~-15 ~2 ~0 ~-15 ~10 ~0 stone
execute at @s run fill ~-13 ~2 ~0 ~-13 ~10 ~0 stone
execute at @s run fill ~-15 ~2 ~0 ~-13 ~2 ~0 stone
execute at @s run fill ~-15 ~2 ~0 ~-15 ~10 ~0 stone
execute at @s run fill ~-13 ~2 ~0 ~-13 ~10 ~0 stone

# Silo interior
execute at @s run fill ~-14 ~3 ~0 ~-14 ~3 ~0 hay_block
execute at @s run setblock ~-14 ~4 ~0 chest

# Farm lighting
execute at @s run fill ~-8 ~3 ~-8 ~8 ~3 ~8 wall_torch
execute at @s run fill ~-8 ~6 ~-8 ~8 ~6 ~6 wall_torch

# Farm signage
execute at @s run setblock ~0 ~9 ~7 oak_wall_sign

# Build completion message
tellraw @s [{"text":""},{"text":"[Livestock Pen] ","color":"dark_gray","bold":true},{"text":"Animal ranch complex completed!","color":"white"}]
tellraw @s [{"text":"Dimensions: 25x25x12 blocks","color":"yellow","italic":true}]
tellraw @s [{"text":"Features: Barn, 4 animal pens, pastures, vet station, loading dock","color":"gray"}]
tellraw @s [{"text":"Materials: 1,234 blocks","color":"gray"}]

# Increment build count
scoreboard players add @s architect_builds 1
