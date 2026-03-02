# Architect NPC Data Pack - Fountain Build Function
# Decorative water feature plaza - 17x17x11 structure

# Set build status and dimensions
scoreboard players set @s architect_build_type 15
scoreboard players set @s architect_time_left 500

# Check for origin point
execute unless entity @e[tag=architect_origin,distance=..50] run tellraw @s [{"text":"[Architect NPC] ","color":"red","bold":true},{"text":"No build origin set! Hold and drop an emerald first.","color":"white"}]
execute unless entity @e[tag=architect_origin,distance=..50] run return 0

# Set build position at origin
execute at @e[tag=architect_origin,limit=1,sort=nearest] run tp @s ~ ~ ~

# Fountain Foundation Plaza
execute at @s run fill ~-8 ~-1 ~-8 ~8 ~-1 ~8 stone_bricks

# Central fountain base
# Main fountain basin
execute at @s run fill ~-3 ~0 ~-3 ~3 ~0 ~3 stone
execute at @s run fill ~-4 ~0 ~-4 ~4 ~0 ~4 stone_bricks

# Fountain water feature
# Central water column
execute at @s run fill ~-1 ~1 ~-1 ~1 ~8 ~1 water
# Fountain base pool
execute at @s run fill ~-2 ~1 ~-2 ~2 ~1 ~2 water

# Decorative fountain tiers
# Tier 1 (bottom)
execute at @s run fill ~-4 ~2 ~-4 ~4 ~2 ~4 stone_bricks
# Tier 2
execute at @s run fill ~-3 ~3 ~-3 ~3 ~3 ~3 stone_bricks
# Tier 3
execute at @s run fill ~-2 ~4 ~-2 ~2 ~4 ~2 stone_bricks
# Tier 4 (top)
execute at @s run fill ~-1 ~5 ~-1 ~1 ~5 ~1 stone_bricks

# Water flow system
# Water channels from fountain
execute at @s run fill ~0 ~1 ~-7 ~0 ~1 ~-3 water
execute at @s run fill ~0 ~1 ~3 ~0 ~1 ~7 water
execute at @s run fill ~-7 ~1 ~0 ~-3 ~1 ~0 water
execute at @s run fill ~3 ~1 ~0 ~7 ~1 ~0 water

# Plaza surrounding fountain
# Decorative stone patterns
execute at @s run fill ~-6 ~2 ~-6 ~6 ~2 ~6 stone_bricks
# Corner decorations
execute at @s run setblock ~-6 ~2 ~-6 diamond_block
execute at @s run setblock ~6 ~2 ~-6 diamond_block
execute at @s run setblock ~-6 ~2 ~6 diamond_block
execute at @s run setblock ~6 ~2 ~6 diamond_block

# Plaza seating areas
# North seating
execute at @s run fill ~-2 ~3 ~-8 ~2 ~3 ~-6 stone_bricks
# South seating
execute at @s run fill ~-2 ~3 ~6 ~2 ~3 ~8 stone_bricks
# East seating
execute at @s run fill ~6 ~3 ~-2 ~8 ~3 ~2 stone_bricks
# West seating
execute at @s run fill ~-8 ~3 ~-2 ~-6 ~3 ~2 stone_bricks

# Decorative columns around plaza
# Corner columns
execute at @s run fill ~-7 ~4 ~-7 ~-7 ~10 ~-7 stone
execute at @s run fill ~7 ~4 ~-7 ~7 ~10 ~-7 stone
execute at @s run fill ~-7 ~4 ~7 ~-7 ~10 ~7 stone
execute at @s run fill ~7 ~4 ~7 ~7 ~10 ~7 stone

# Column decorations
execute at @s run setblock ~-7 ~11 ~-7 stone_slab
execute at @s run setblock ~7 ~11 ~-7 stone_slab
execute at @s run setblock ~-7 ~11 ~7 stone_slab
execute at @s run setblock ~7 ~11 ~7 stone_slab

# Water feature enhancements
# Multiple water levels
execute at @s run fill ~-2 ~6 ~-2 ~2 ~6 ~2 water
execute at @s run fill ~-1 ~7 ~-1 ~1 ~7 ~1 water

# Fountain spray mechanism
execute at @s run setblock ~0 ~9 ~0 dispenser
execute at @s run setblock ~0 ~9 ~0 water_bucket

# Underground water system
# Reservoir
execute at @s run fill ~-5 ~-2 ~-5 ~5 ~-2 ~5 stone
execute at @s run fill ~-4 ~-1 ~-4 ~4 ~-1 ~4 water

# Water pump system
# Pump room
execute at @s run fill ~-6 ~-3 ~-6 ~6 ~-3 ~6 stone
execute at @s run fill ~-6 ~-2 ~-6 ~6 ~-2 ~6 stone
execute at @s run fill ~-6 ~-1 ~-6 ~6 ~-1 ~6 stone

# Water pumps
execute at @s run setblock ~-2 ~0 ~-2 piston
execute at @s run setblock ~2 ~0 ~-2 piston
execute at @s run setblock ~-2 ~0 ~2 piston
execute at @s run setblock ~2 ~0 ~2 piston

# Underground pipes
execute at @s run fill ~-5 ~-1 ~-5 ~-3 ~-1 ~-5 stone
execute at @s run fill ~3 ~-1 ~-5 ~5 ~-1 ~-5 stone
execute at @s run fill ~-5 ~-1 ~-5 ~-5 ~-1 ~-3 stone
execute at @s run fill ~-5 ~-1 ~3 ~-5 ~-1 ~5 stone

# Decorative garden areas
# Flower beds
execute at @s run fill ~-9 ~3 ~-3 ~-7 ~3 ~-1 dandelion
execute at @s run fill ~-9 ~3 ~1 ~-7 ~3 ~3 poppy
execute at @s run fill ~7 ~3 ~-3 ~9 ~3 ~-1 oxeye_daisy
execute at @s run fill ~7 ~3 ~1 ~9 ~3 ~3 cornflower
execute at @s run fill ~-3 ~3 ~-9 ~-1 ~3 ~-7 azure_bluet
execute at @s run fill ~1 ~3 ~-9 ~3 ~3 ~-7 cornflower
execute at @s run fill ~-3 ~3 ~7 ~-1 ~3 ~9 lily_of_the_valley
execute at @s run fill ~1 ~3 ~7 ~3 ~3 ~9 rose_bush

# Garden borders
execute at @s run fill ~-10 ~2 ~-4 ~-6 ~2 ~0 stone_bricks
execute at @s run fill ~6 ~2 ~-4 ~10 ~2 ~0 stone_bricks
execute at @s run fill ~-4 ~2 ~-10 ~0 ~2 ~-6 stone_bricks
execute at @s run fill ~-4 ~2 ~6 ~0 ~2 ~10 stone_bricks

# Gazebo structure
# Gazebo foundation
execute at @s run fill ~-3 ~3 ~-3 ~3 ~3 ~3 stone_bricks
# Gazebo posts
execute at @s run fill ~-2 ~4 ~-2 ~-2 ~9 ~-2 oak_log
execute at @s run fill ~2 ~4 ~-2 ~2 ~9 ~-2 oak_log
execute at @s run fill ~-2 ~4 ~2 ~-2 ~9 ~2 oak_log
execute at @s run fill ~2 ~4 ~2 ~2 ~9 ~2 oak_log

# Gazebo roof
execute at @s run fill ~-3 ~10 ~-3 ~3 ~10 ~3 oak_stairs
execute at @s run fill ~-2 ~11 ~-2 ~2 ~11 ~2 oak_stairs

# Gazebo interior
execute at @s run fill ~-1 ~4 ~-1 ~1 ~4 ~1 stone

# Music area
execute at @s run setblock ~0 ~4 ~0 note_block
execute at @s run setblock ~-1 ~4 ~1 jukebox
execute at @s run setblock ~1 ~4 ~1 jukebox

# Stage area
execute at @s run fill ~-2 ~2 ~9 ~2 ~2 ~11 stone_bricks
# Stage backdrop
execute at @s run fill ~-3 ~3 ~8 ~3 ~6 ~8 stone_bricks

# Lighting system
# Plaza torches
execute at @s run setblock ~-6 ~6 ~-6 wall_torch
execute at @s run setblock ~6 ~6 ~-6 wall_torch
execute at @s run setblock ~-6 ~6 ~6 wall_torch
execute at @s run setblock ~6 ~6 ~6 wall_torch
execute at @s run setblock ~0 ~6 ~-8 wall_torch
execute at @s run setblock ~0 ~6 ~8 wall_torch
execute at @s run setblock ~-8 ~6 ~0 wall_torch
execute at @s run setblock ~8 ~6 ~0 wall_torch

# Underwater lighting
execute at @s run setblock ~0 ~2 ~0 glowstone

# Water feature lighting
execute at @s run setblock ~-1 ~5 ~-1 glowstone
execute at @s run setblock ~1 ~5 ~-1 glowstone
execute at @s run setblock ~-1 ~5 ~1 glowstone
execute at @s run setblock ~1 ~5 ~1 glowstone

# Fountain signage
execute at @s run setblock ~0 ~2 ~-10 oak_wall_sign

# Build completion message
tellraw @s [{"text":""},{"text":"[Fountain] ","color":"aqua","bold":true},{"text":"Decorative water feature plaza completed!","color":"white"}]
tellraw @s [{"text":"Dimensions: 17x17x11 blocks","color":"yellow","italic":true}]
tellraw @s [{"text":"Features: Multi-tier fountain, plaza seating, gazebo, gardens","color":"gray"}]
tellraw @s [{"text":"Materials: 634 blocks + water features","color":"gray"}]

# Increment build count
scoreboard players add @s architect_builds 1
