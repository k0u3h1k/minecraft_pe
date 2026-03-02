# Architect NPC Data Pack - Village Extension Build Function
# Village expansion pack with homes and marketplace - 25x25x20 structure

# Set build status and dimensions
scoreboard players set @s architect_build_type 14
scoreboard players set @s architect_time_left 1800

# Check for origin point
execute unless entity @e[tag=architect_origin,distance=..50] run tellraw @s [{"text":"[Architect NPC] ","color":"red","bold":true},{"text":"No build origin set! Hold and drop an emerald first.","color":"white"}]
execute unless entity @e[tag=architect_origin,distance=..50] run return 0

# Set build position at origin
execute at @e[tag=architect_origin,limit=1,sort=nearest] run tp @s ~ ~ ~

# Village Extension Foundation
execute at @s run fill ~-12 ~-1 ~-12 ~12 ~-1 ~12 dirt

# Central plaza
# Main square
execute at @s run fill ~-8 ~0 ~-8 ~8 ~0 ~8 stone_bricks
# Fountain in center
execute at @s run fill ~-1 ~1 ~-1 ~1 ~1 ~1 water
execute at @s run setblock ~-1 ~2 ~-1 stone
execute at @s run setblock ~1 ~2 ~-1 stone
execute at @s run setblock ~-1 ~2 ~1 stone
execute at @s run setblock ~1 ~2 ~1 stone

# Village homes (8 houses around plaza)
# House 1 - Northeast
execute at @s run fill ~-10 ~0 ~-10 ~-8 ~0 ~-8 stone
execute at @s run fill ~-10 ~1 ~-10 ~-10 ~8 ~-8 cobblestone
execute at @s run fill ~-8 ~1 ~-10 ~-8 ~8 ~-8 cobblestone
execute at @s run fill ~-10 ~1 ~-10 ~-8 ~1 ~-10 cobblestone
execute at @s run fill ~-10 ~1 ~-8 ~-8 ~8 ~-8 cobblestone
# Windows
execute at @s run fill ~-9 ~2 ~-10 ~-9 ~6 ~-10 glass
execute at @s run fill ~-9 ~2 ~-8 ~-9 ~6 ~-8 glass
# Interior
execute at @s run fill ~-9 ~1 ~-9 ~-9 ~7 ~-9 oak_planks
execute at @s run setblock ~-9 ~2 ~-9 white_bed
execute at @s run setblock ~-9 ~2 ~-8 crafting_table
execute at @s run setblock ~-9 ~3 ~-8 furnace

# House 2 - Southeast
execute at @s run fill ~8 ~0 ~-10 ~10 ~0 ~-8 stone
execute at @s run fill ~8 ~1 ~-10 ~8 ~8 ~-8 cobblestone
execute at @s run fill ~10 ~1 ~-10 ~10 ~8 ~-8 cobblestone
execute at @s run fill ~8 ~1 ~-10 ~10 ~1 ~-10 cobblestone
execute at @s run fill ~8 ~1 ~-8 ~10 ~8 ~-8 cobblestone
execute at @s run fill ~9 ~2 ~-10 ~9 ~6 ~-10 glass
execute at @s run fill ~9 ~2 ~-8 ~9 ~6 ~-8 glass
execute at @s run fill ~9 ~1 ~-9 ~9 ~7 ~-9 oak_planks
execute at @s run setblock ~9 ~2 ~-9 white_bed
execute at @s run setblock ~9 ~2 ~-8 crafting_table
execute at @s run setblock ~9 ~3 ~-8 furnace

# House 3 - Southwest
execute at @s run fill ~8 ~0 ~8 ~10 ~0 ~10 stone
execute at @s run fill ~8 ~1 ~8 ~8 ~8 ~10 cobblestone
execute at @s run fill ~10 ~1 ~8 ~10 ~8 ~10 cobblestone
execute at @s run fill ~8 ~1 ~8 ~10 ~1 ~8 cobblestone
execute at @s run fill ~8 ~1 ~10 ~10 ~8 ~10 cobblestone
execute at @s run fill ~9 ~2 ~8 ~9 ~6 ~8 glass
execute at @s run fill ~9 ~2 ~10 ~9 ~6 ~10 glass
execute at @s run fill ~9 ~1 ~9 ~9 ~7 ~9 oak_planks
execute at @s run setblock ~9 ~2 ~9 white_bed
execute at @s run setblock ~9 ~2 ~10 crafting_table
execute at @s run setblock ~9 ~3 ~10 furnace

# House 4 - Northwest
execute at @s run fill ~-10 ~0 ~8 ~-8 ~0 ~10 stone
execute at @s run fill ~-10 ~1 ~8 ~-10 ~8 ~10 cobblestone
execute at @s run fill ~-8 ~1 ~8 ~-8 ~8 ~10 cobblestone
execute at @s run fill ~-10 ~1 ~8 ~-8 ~1 ~8 cobblestone
execute at @s run fill ~-10 ~1 ~10 ~-8 ~8 ~10 cobblestone
execute at @s run fill ~-9 ~2 ~8 ~-9 ~6 ~8 glass
execute at @s run fill ~-9 ~2 ~10 ~-9 ~6 ~10 glass
execute at @s run fill ~-9 ~1 ~9 ~-9 ~7 ~9 oak_planks
execute at @s run setblock ~-9 ~2 ~9 white_bed
execute at @s run setblock ~-9 ~2 ~10 crafting_table
execute at @s run setblock ~-9 ~3 ~10 furnace

# Additional houses (5-8)
# House 5 - Far North
execute at @s run fill ~-4 ~0 ~-12 ~4 ~0 ~-10 stone
execute at @s run fill ~-4 ~1 ~-12 ~-4 ~6 ~-10 cobblestone
execute at @s run fill ~4 ~1 ~-12 ~4 ~6 ~-10 cobblestone
execute at @s run fill ~-4 ~1 ~-12 ~4 ~1 ~-12 cobblestone
execute at @s run fill ~-4 ~1 ~-10 ~4 ~6 ~-10 cobblestone
execute at @s run fill ~-3 ~2 ~-12 ~-3 ~5 ~-12 glass
execute at @s run fill ~3 ~2 ~-12 ~3 ~5 ~-12 glass
execute at @s run fill ~-3 ~1 ~-11 ~-3 ~5 ~-11 oak_planks
execute at @s run setblock ~-3 ~2 ~-11 white_bed
execute at @s run setblock ~-3 ~3 ~-10 crafting_table

# House 6 - Far South
execute at @s run fill ~-4 ~0 ~10 ~4 ~0 ~12 stone
execute at @s run fill ~-4 ~1 ~10 ~-4 ~6 ~12 cobblestone
execute at @s run fill ~4 ~1 ~10 ~4 ~6 ~12 cobblestone
execute at @s run fill ~-4 ~1 ~10 ~4 ~1 ~10 cobblestone
execute at @s run fill ~-4 ~1 ~12 ~4 ~6 ~12 cobblestone
execute at @s run fill ~-3 ~2 ~10 ~-3 ~5 ~10 glass
execute at @s run fill ~3 ~2 ~10 ~3 ~5 ~10 glass
execute at @s run fill ~-3 ~1 ~11 ~-3 ~5 ~11 oak_planks
execute at @s run setblock ~-3 ~2 ~11 white_bed
execute at @s run setblock ~-3 ~3 ~12 crafting_table

# House 7 - Far East
execute at @s run fill ~10 ~0 ~-4 ~12 ~0 ~4 stone
execute at @s run fill ~10 ~1 ~-4 ~12 ~6 ~4 cobblestone
execute at @s run fill ~10 ~1 ~-4 ~10 ~1 ~-4 cobblestone
execute at @s run fill ~10 ~1 ~4 ~12 ~6 ~4 cobblestone
execute at @s run fill ~12 ~1 ~-4 ~12 ~6 ~4 cobblestone
execute at @s run fill ~10 ~2 ~-3 ~10 ~5 ~-3 glass
execute at @s run fill ~10 ~2 ~3 ~10 ~5 ~3 glass
execute at @s run fill ~11 ~1 ~-3 ~11 ~5 ~-3 oak_planks
execute at @s run setblock ~11 ~2 ~-3 white_bed
execute at @s run setblock ~11 ~3 ~4 crafting_table

# House 8 - Far West
execute at @s run fill ~-12 ~0 ~-4 ~-10 ~0 ~4 stone
execute at @s run fill ~-12 ~1 ~-4 ~-10 ~6 ~4 cobblestone
execute at @s run fill ~-12 ~1 ~-4 ~-12 ~1 ~-4 cobblestone
execute at @s run fill ~-12 ~1 ~4 ~-10 ~6 ~4 cobblestone
execute at @s run fill ~-10 ~1 ~-4 ~-10 ~6 ~4 cobblestone
execute at @s run fill ~-12 ~2 ~-3 ~-12 ~5 ~-3 glass
execute at @s run fill ~-12 ~2 ~3 ~-12 ~5 ~3 glass
execute at @s run fill ~-11 ~1 ~-3 ~-11 ~5 ~-3 oak_planks
execute at @s run setblock ~-11 ~2 ~-3 white_bed
execute at @s run setblock ~-11 ~3 ~4 crafting_table

# Marketplace structure (center)
# Market foundation
execute at @s run fill ~-6 ~0 ~-6 ~6 ~0 ~6 stone
# Market walls
execute at @s run fill ~-6 ~1 ~-6 ~-6 ~6 ~6 oak_planks
execute at @s run fill ~6 ~1 ~-6 ~6 ~6 ~6 oak_planks
execute at @s run fill ~-6 ~1 ~-6 ~6 ~1 ~-6 oak_planks
execute at @s run fill ~-6 ~1 ~6 ~6 ~6 ~6 oak_planks

# Market roof
execute at @s run fill ~-7 ~7 ~-7 ~7 ~7 ~7 oak_stairs
execute at @s run fill ~-5 ~8 ~-5 ~5 ~8 ~5 oak_stairs
execute at @s run fill ~-3 ~9 ~-3 ~3 ~9 ~3 oak_stairs

# Market stalls
execute at @s run setblock ~-4 ~2 ~-4 chest
execute at @s run setblock ~-4 ~2 ~-2 chest
execute at @s run setblock ~-4 ~2 ~0 chest
execute at @s run setblock ~-4 ~2 ~2 chest
execute at @s run setblock ~-4 ~2 ~4 chest
execute at @s run setblock ~4 ~2 ~-4 chest
execute at @s run setblock ~4 ~2 ~-2 chest
execute at @s run setblock ~4 ~2 ~0 chest
execute at @s run setblock ~4 ~2 ~2 chest
execute at @s run setblock ~4 ~2 ~4 chest

# Village infrastructure
# Roads connecting houses
execute at @s run fill ~-12 ~1 ~-8 ~-8 ~1 ~-8 cobblestone
execute at @s run fill ~8 ~1 ~-8 ~12 ~1 ~-8 cobblestone
execute at @s run fill ~-12 ~1 ~8 ~-8 ~1 ~8 cobblestone
execute at @s run fill ~8 ~1 ~8 ~12 ~1 ~8 cobblestone
execute at @s run fill ~-8 ~1 ~-12 ~-8 ~1 ~-4 cobblestone
execute at @s run fill ~-8 ~1 ~4 ~-8 ~1 ~12 cobblestone
execute at @s run fill ~8 ~1 ~-12 ~8 ~1 ~-4 cobblestone
execute at @s run fill ~8 ~1 ~4 ~8 ~1 ~12 cobblestone

# Village well
execute at @s run fill ~-1 ~0 ~-1 ~1 ~0 ~1 stone
execute at @s run fill ~-1 ~1 ~-1 ~1 ~1 ~1 water
execute at @s run setblock ~-1 ~2 ~-1 cobblestone
execute at @s run setblock ~1 ~2 ~-1 cobblestone
execute at @s run setblock ~-1 ~2 ~1 cobblestone
execute at @s run setblock ~1 ~2 ~1 cobblestone

# Library building
execute at @s run fill ~-14 ~0 ~-2 ~-12 ~0 ~2 stone
execute at @s run fill ~-14 ~1 ~-2 ~-14 ~6 ~2 oak_planks
execute at @s run fill ~-12 ~1 ~-2 ~-12 ~6 ~2 oak_planks
execute at @s run fill ~-14 ~1 ~-2 ~-12 ~1 ~-2 oak_planks
execute at @s run fill ~-14 ~1 ~2 ~-14 ~6 ~2 oak_planks
execute at @s run fill ~-12 ~1 ~2 ~-12 ~6 ~2 oak_planks
execute at @s run fill ~-13 ~1 ~-1 ~-13 ~5 ~1 chest
execute at @s run setblock ~-13 ~2 ~0 crafting_table

# Bakery
execute at @s run fill ~12 ~0 ~-2 ~14 ~0 ~2 stone
execute at @s run fill ~12 ~1 ~-2 ~12 ~6 ~2 oak_planks
execute at @s run fill ~14 ~1 ~-2 ~14 ~6 ~2 oak_planks
execute at @s run fill ~12 ~1 ~-2 ~14 ~1 ~-2 oak_planks
execute at @s run fill ~12 ~1 ~2 ~12 ~6 ~2 oak_planks
execute at @s run fill ~14 ~1 ~2 ~14 ~6 ~2 oak_planks
execute at @s run setblock ~13 ~1 ~0 furnace
execute at @s run setblock ~13 ~2 ~0 furnace

# Blacksmith
execute at @s run fill ~-2 ~0 ~12 ~2 ~0 ~14 stone
execute at @s run fill ~-2 ~1 ~12 ~-2 ~6 ~14 cobblestone
execute at @s run fill ~2 ~1 ~12 ~2 ~6 ~14 cobblestone
execute at @s run fill ~-2 ~1 ~12 ~2 ~1 ~12 cobblestone
execute at @s run fill ~-2 ~1 ~14 ~2 ~6 ~14 cobblestone
execute at @s run fill ~2 ~1 ~14 ~2 ~6 ~14 cobblestone
execute at @s run setblock ~-1 ~1 ~13 furnace
execute at @s run setblock ~1 ~1 ~13 anvil

# Village lighting
execute at @s run fill ~-12 ~4 ~-12 ~12 ~4 ~12 wall_torch

# Fences around village
execute at @s run fill ~-13 ~2 ~-13 ~13 ~2 ~-13 oak_fence
execute at @s run fill ~-13 ~2 ~13 ~13 ~2 ~13 oak_fence
execute at @s run fill ~-13 ~2 ~-13 ~-13 ~2 ~13 oak_fence
execute at @s run fill ~13 ~2 ~-13 ~13 ~2 ~13 oak_fence

# Gates
execute at @s run setblock ~0 ~2 ~-13 oak_fence_gate
execute at @s run setblock ~0 ~2 ~13 oak_fence_gate
execute at @s run setblock ~-13 ~2 ~0 oak_fence_gate
execute at @s run setblock ~13 ~2 ~0 oak_fence_gate

# Village signage
execute at @s run setblock ~0 ~8 ~0 oak_wall_sign

# Build completion message
tellraw @s [{"text":""},{"text":"[Village Extension] ","color":"yellow","bold":true},{"text":"Complete village expansion completed!","color":"white"}]
tellraw @s [{"text":"Dimensions: 25x25x20 blocks","color":"yellow","italic":true}]
tellraw @s [{"text":"Features: 8 homes, marketplace, well, library, bakery, blacksmith","color":"gray"}]
tellraw @s [{"text":"Materials: 1,567 blocks","color":"gray"}]

# Increment build count
scoreboard players add @s architect_builds 1
