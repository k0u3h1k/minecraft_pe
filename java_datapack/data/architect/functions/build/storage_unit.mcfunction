# Architect NPC Data Pack - Storage Unit Build Function
# Efficient item storage with sorting system - 13x13x12 structure

# Set build status and dimensions
scoreboard players set @s architect_build_type 12
scoreboard players set @s architect_time_left 750

# Check for origin point
execute unless entity @e[tag=architect_origin,distance=..50] run tellraw @s [{"text":"[Architect NPC] ","color":"red","bold":true},{"text":"No build origin set! Hold and drop an emerald first.","color":"white"}]
execute unless entity @e[tag=architect_origin,distance=..50] run return 0

# Set build position at origin
execute at @e[tag=architect_origin,limit=1,sort=nearest] run tp @s ~ ~ ~

# Storage Unit Foundation
execute at @s run fill ~-6 ~-1 ~-6 ~6 ~-1 ~6 stone

# Main storage building
# Foundation and walls
execute at @s run fill ~-6 ~0 ~-6 ~6 ~0 ~6 stone
execute at @s run fill ~-6 ~1 ~-6 ~-6 ~8 ~6 iron_block
execute at @s run fill ~6 ~1 ~-6 ~6 ~8 ~6 iron_block
execute at @s run fill ~-6 ~1 ~-6 ~6 ~1 ~-6 iron_block
execute at @s run fill ~-6 ~1 ~6 ~6 ~8 ~6 iron_block

# Storage chamber (Floor 1)
execute at @s run fill ~-5 ~1 ~-5 ~5 ~1 ~5 stone

# Chest storage system (5x5 grid = 25 chests)
# Row 1
execute at @s run setblock ~-4 ~2 ~-4 chest
execute at @s run setblock ~-2 ~2 ~-4 chest
execute at @s run setblock ~0 ~2 ~-4 chest
execute at @s run setblock ~2 ~2 ~-4 chest
execute at @s run setblock ~4 ~2 ~-4 chest
# Row 2
execute at @s run setblock ~-4 ~2 ~-2 chest
execute at @s run setblock ~-2 ~2 ~-2 chest
execute at @s run setblock ~0 ~2 ~-2 chest
execute at @s run setblock ~2 ~2 ~-2 chest
execute at @s run setblock ~4 ~2 ~-2 chest
# Row 3
execute at @s run setblock ~-4 ~2 ~0 chest
execute at @s run setblock ~-2 ~2 ~0 chest
execute at @s run setblock ~0 ~2 ~0 chest
execute at @s run setblock ~2 ~2 ~0 chest
execute at @s run setblock ~4 ~2 ~0 chest
# Row 4
execute at @s run setblock ~-4 ~2 ~2 chest
execute at @s run setblock ~-2 ~2 ~2 chest
execute at @s run setblock ~0 ~2 ~2 chest
execute at @s run setblock ~2 ~2 ~2 chest
execute at @s run setblock ~4 ~2 ~2 chest
# Row 5
execute at @s run setblock ~-4 ~2 ~4 chest
execute at @s run setblock ~-2 ~2 ~4 chest
execute at @s run setblock ~0 ~2 ~4 chest
execute at @s run setblock ~2 ~2 ~4 chest
execute at @s run setblock ~4 ~2 ~4 chest

# Hopper collection system
# Collection hoppers under chest grid
execute at @s run fill ~-5 ~1 ~-5 ~5 ~1 ~-5 hopper
execute at @s run fill ~-5 ~1 ~-3 ~5 ~1 ~-3 hopper
execute at @s run fill ~-5 ~1 ~-1 ~5 ~1 ~-1 hopper
execute at @s run fill ~-5 ~1 ~1 ~5 ~1 ~1 hopper
execute at @s run fill ~-5 ~1 ~3 ~5 ~1 ~3 hopper
execute at @s run fill ~-5 ~1 ~5 ~5 ~1 ~5 hopper

# Central sorting system
# Dropper array for item sorting
# Row 1
execute at @s run setblock ~-4 ~3 ~-4 dropper
execute at @s run setblock ~-2 ~3 ~-4 dropper
execute at @s run setblock ~0 ~3 ~-4 dropper
execute at @s run setblock ~2 ~3 ~-4 dropper
execute at @s run setblock ~4 ~3 ~-4 dropper
# Row 2  
execute at @s run setblock ~-4 ~3 ~-2 dropper
execute at @s run setblock ~-2 ~3 ~-2 dropper
execute at @s run setblock ~0 ~3 ~-2 dropper
execute at @s run setblock ~2 ~3 ~-2 dropper
execute at @s run setblock ~4 ~3 ~-2 dropper
# Row 3
execute at @s run setblock ~-4 ~3 ~0 dropper
execute at @s run setblock ~-2 ~3 ~0 dropper
execute at @s run setblock ~0 ~3 ~0 dropper
execute at @s run setblock ~2 ~3 ~0 dropper
execute at @s run setblock ~4 ~3 ~0 dropper
# Row 4
execute at @s run setblock ~-4 ~3 ~2 dropper
execute at @s run setblock ~-2 ~3 ~2 dropper
execute at @s run setblock ~0 ~3 ~2 dropper
execute at @s run setblock ~2 ~3 ~2 dropper
execute at @s run setblock ~4 ~3 ~2 dropper
# Row 5
execute at @s run setblock ~-4 ~3 ~4 dropper
execute at @s run setblock ~-2 ~3 ~4 dropper
execute at @s run setblock ~0 ~3 ~4 dropper
execute at @s run setblock ~2 ~3 ~4 dropper
execute at @s run setblock ~4 ~3 ~4 dropper

# Floor 2 (Sorting level)
# Sorting floor foundation
execute at @s run fill ~-6 ~4 ~-6 ~6 ~4 ~6 iron_block
# Sorting walls
execute at @s run fill ~-6 ~5 ~-6 ~-6 ~9 ~6 iron_block
execute at @s run fill ~6 ~5 ~-6 ~6 ~9 ~6 iron_block
execute at @s run fill ~-6 ~5 ~-6 ~6 ~5 ~-6 iron_block
execute at @s run fill ~-6 ~5 ~6 ~6 ~9 ~6 iron_block

# Automated sorting system
# Item filter hoppers
execute at @s run setblock ~-4 ~6 ~-4 hopper
execute at @s run setblock ~-4 ~6 ~-2 hopper
execute at @s run setblock ~-4 ~6 ~0 hopper
execute at @s run setblock ~-2 ~6 ~-4 hopper
execute at @s run setblock ~-2 ~6 ~-2 hopper
execute at @s run setblock ~-2 ~6 ~0 hopper
execute at @s run setblock ~0 ~6 ~-4 hopper
execute at @s run setblock ~0 ~6 ~-2 hopper
execute at @s run setblock ~0 ~6 ~0 hopper
execute at @s run setblock ~2 ~6 ~-4 hopper
execute at @s run setblock ~2 ~6 ~-2 hopper
execute at @s run setblock ~2 ~6 ~0 hopper
execute at @s run setblock ~4 ~6 ~-4 hopper
execute at @s run setblock ~4 ~6 ~-2 hopper
execute at @s run setblock ~4 ~6 ~0 hopper

# Sorting mechanism control
# Redstone clock
execute at @s run fill ~-8 ~6 ~-8 ~-6 ~6 ~-6 redstone_block
# Comparator logic
execute at @s run setblock ~-7 ~6 ~-7 comparator
execute at @s run setblock ~-7 ~6 ~-5 comparator

# Control room (Floor 3)
# Office area
execute at @s run fill ~-4 ~10 ~-4 ~4 ~10 ~4 stone
execute at @s run setblock ~0 ~11 ~0 crafting_table
execute at @s run setblock ~-2 ~11 ~0 chest
execute at @s run setblock ~2 ~11 ~0 chest
execute at @s run setblock ~0 ~11 ~2 furnace

# Loading dock
execute at @s run fill ~7 ~0 ~-3 ~12 ~0 ~3 stone
execute at @s run fill ~7 ~1 ~-3 ~7 ~6 ~3 iron_block
execute at @s run fill ~12 ~1 ~-3 ~12 ~6 ~3 iron_block
execute at @s run fill ~7 ~1 ~-3 ~12 ~1 ~-3 iron_block
execute at @s run fill ~7 ~1 ~3 ~12 ~6 ~3 iron_block

# Loading area
execute at @s run setblock ~8 ~2 ~0 chest
execute at @s run setblock ~9 ~2 ~0 chest
execute at @s run setblock ~10 ~2 ~0 chest
execute at @s run setblock ~11 ~2 ~0 chest

# Item input system
execute at @s run setblock ~6 ~1 ~0 hopper
execute at @s run setblock ~7 ~2 ~-1 dropper
execute at @s run setblock ~7 ~2 ~0 dropper
execute at @s run setblock ~7 ~2 ~1 dropper

# Output system
execute at @s run fill ~13 ~2 ~-1 ~15 ~2 ~1 stone
execute at @s run setblock ~14 ~3 ~0 chest

# Storage automation
execute at @s run fill ~-6 ~7 ~-6 ~6 ~7 ~-6 repeater
execute at @s run fill ~-6 ~7 ~6 ~6 ~7 ~6 repeater
execute at @s run fill ~-6 ~7 ~-6 ~-6 ~7 ~6 repeater
execute at @s run fill ~6 ~7 ~-6 ~6 ~7 ~6 repeater

# Status indicators
execute at @s run setblock ~-5 ~8 ~-5 redstone_lamp
execute at @s run setblock ~5 ~8 ~-5 redstone_lamp
execute at @s run setblock ~-5 ~8 ~5 redstone_lamp
execute at @s run setblock ~5 ~8 ~5 redstone_lamp

# Access control
execute at @s run setblock ~0 ~2 ~6 iron_door
execute at @s run setblock ~0 ~3 ~6 iron_door

# Lighting system
execute at @s run fill ~-6 ~3 ~-6 ~6 ~3 ~6 wall_torch
execute at @s run fill ~-6 ~7 ~-6 ~6 ~7 ~6 wall_torch
execute at @s run fill ~-6 ~11 ~-6 ~6 ~11 ~6 wall_torch

# Storage unit signage
execute at @s run setblock ~0 ~9 ~7 oak_wall_sign

# Build completion message
tellraw @s [{"text":""},{"text":"[Storage Unit] ","color":"gray","bold":true},{"text":"Efficient item storage system completed!","color":"white"}]
tellraw @s [{"text":"Dimensions: 13x13x12 blocks","color":"yellow","italic":true}]
tellraw @s [{"text":"Features: 25 chests, automated sorting, 125 total slots","color":"gray"}]
tellraw @s [{"text":"Materials: 892 blocks + redstone","color":"gray"}]

# Increment build count
scoreboard players add @s architect_builds 1
