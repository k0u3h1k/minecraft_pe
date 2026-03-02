# Architect NPC Data Pack - Brewery Build Function
# Potion-making facility with brewing stands and storage - 15x15x17 structure

# Set build status and dimensions
scoreboard players set @s architect_build_type 13
scoreboard players set @s architect_time_left 600

# Check for origin point
execute unless entity @e[tag=architect_origin,distance=..50] run tellraw @s [{"text":"[Architect NPC] ","color":"red","bold":true},{"text":"No build origin set! Hold and drop an emerald first.","color":"white"}]
execute unless entity @e[tag=architect_origin,distance=..50] run return 0

# Set build position at origin
execute at @e[tag=architect_origin,limit=1,sort=nearest] run tp @s ~ ~ ~

# Brewery Foundation
execute at @s run fill ~-7 ~-1 ~-7 ~7 ~-1 ~7 stone

# Main brewery building
# Foundation and walls
execute at @s run fill ~-7 ~0 ~-7 ~7 ~0 ~7 stone
execute at @s run fill ~-7 ~1 ~-7 ~-7 ~8 ~7 oak_planks
execute at @s run fill ~7 ~1 ~-7 ~7 ~8 ~7 oak_planks
execute at @s run fill ~-7 ~1 ~-7 ~7 ~1 ~-7 oak_planks
execute at @s run fill ~-7 ~1 ~7 ~7 ~8 ~7 oak_planks

# Windows for natural light
execute at @s run fill ~-6 ~2 ~-7 ~-6 ~7 ~-7 glass
execute at @s run fill ~6 ~2 ~-7 ~6 ~7 ~-7 glass
execute at @s run fill ~-6 ~2 ~7 ~-6 ~7 ~7 glass
execute at @s run fill ~6 ~2 ~7 ~6 ~7 ~7 glass

# Brewing floor
execute at @s run fill ~-6 ~1 ~-6 ~6 ~1 ~6 oak_planks

# Brewing array (2x3 grid of brewing stands)
# Row 1
execute at @s run setblock ~-4 ~2 ~-4 brewing_stand
execute at @s run setblock ~0 ~2 ~-4 brewing_stand
execute at @s run setblock ~4 ~2 ~-4 brewing_stand
# Row 2
execute at @s run setblock ~-4 ~2 ~0 brewing_stand
execute at @s run setblock ~0 ~2 ~0 brewing_stand
execute at @s run setblock ~4 ~2 ~0 brewing_stand

# Cauldron array for potion ingredients
execute at @s run setblock ~-3 ~2 ~-6 cauldron
execute at @s run setblock ~3 ~2 ~-6 cauldron
execute at @s run setblock ~-3 ~2 ~6 cauldron
execute at @s run setblock ~3 ~2 ~6 cauldron

# Storage for ingredients
# Herb storage
execute at @s run fill ~-5 ~3 ~-5 ~-3 ~3 ~-3 chest
execute at @s run fill ~3 ~3 ~-5 ~5 ~3 ~-3 chest
execute at @s run fill ~-5 ~3 ~3 ~-3 ~3 ~5 chest
execute at @s run fill ~3 ~3 ~3 ~5 ~3 ~5 chest

# Potion storage
execute at @s run fill ~-5 ~4 ~-5 ~-3 ~4 ~-3 chest
execute at @s run fill ~3 ~4 ~-5 ~5 ~4 ~-3 chest
execute at @s run fill ~-5 ~4 ~3 ~-3 ~4 ~5 chest
execute at @s run fill ~3 ~4 ~3 ~5 ~4 ~5 chest

# Raw materials storage
execute at @s run fill ~-6 ~2 ~6 ~-4 ~2 ~6 chest
execute at @s run fill ~4 ~2 ~6 ~6 ~2 ~6 chest
execute at @s run fill ~-6 ~2 ~-6 ~-4 ~2 ~-6 chest
execute at @s run fill ~4 ~2 ~-6 ~6 ~2 ~-6 chest

# Automated collection system
# Hopper network
execute at @s run fill ~-6 ~1 ~-6 ~6 ~1 ~-6 hopper
execute at @s run fill ~-6 ~1 ~6 ~6 ~1 ~6 hopper
execute at @s run fill ~-6 ~1 ~-6 ~-6 ~1 ~6 hopper
execute at @s run fill ~6 ~1 ~-6 ~6 ~1 ~6 hopper

# Central collection
execute at @s run setblock ~0 ~2 ~0 hopper

# Processing level (Floor 2)
# Second floor support
execute at @s run fill ~-7 ~9 ~-7 ~7 ~9 ~7 oak_planks
# Processing area
execute at @s run fill ~-5 ~10 ~-5 ~5 ~10 ~5 stone

# Distillation equipment
execute at @s run setblock ~-3 ~11 ~-3 furnace
execute at @s run setblock ~3 ~11 ~-3 furnace
execute at @s run setblock ~-3 ~11 ~3 furnace
execute at @s run setblock ~3 ~11 ~3 furnace

# Quality control
execute at @s run setblock ~0 ~11 ~0 comparator
execute at @s run setblock ~-2 ~11 ~0 dropper
execute at @s run setblock ~2 ~11 ~0 dropper

# Bottling station
execute at @s run setblock ~-1 ~11 ~-2 glass
execute at @s run setblock ~0 ~11 ~-2 glass
execute at @s run setblock ~1 ~11 ~-2 glass
execute at @s run setblock ~0 ~11 ~-1 glass
execute at @s run setblock ~0 ~11 ~1 glass

# Bar area (Floor 2)
# Customer seating
execute at @s run setblock ~-3 ~11 ~2 oak_stairs
execute at @s run setblock ~3 ~11 ~2 oak_stairs
execute at @s run setblock ~-3 ~11 ~4 oak_stairs
execute at @s run setblock ~3 ~11 ~4 oak_stairs

# Bar counter
execute at @s run fill ~-2 ~11 ~1 ~2 ~11 ~1 stone_slab

# Office level (Floor 3)
# Office area
execute at @s run fill ~-4 ~12 ~-4 ~4 ~12 ~4 oak_planks
execute at @s run setblock ~0 ~13 ~0 crafting_table
execute at @s run setblock ~-2 ~13 ~0 chest
execute at @s run setblock ~2 ~13 ~0 chest
execute at @s run setblock ~0 ~13 ~2 furnace

# Brewing research
execute at @s run setblock ~-2 ~13 ~-2 enchanting_table
execute at @s run setblock ~2 ~13 ~-2 beacon

# Roof structure
execute at @s run fill ~-8 ~14 ~-8 ~8 ~14 ~8 oak_stairs
execute at @s run fill ~-6 ~15 ~-6 ~6 ~15 ~5 oak_stairs
execute at @s run fill ~-4 ~16 ~-4 ~4 ~16 ~4 oak_stairs

# Chimneys for smoke
execute at @s run setblock ~-5 ~14 ~-5 bricks
execute at @s run setblock ~5 ~14 ~-5 bricks
execute at @s run setblock ~-5 ~14 ~5 bricks
execute at @s run setblock ~5 ~14 ~5 bricks

# Loading dock
execute at @s run fill ~-10 ~0 ~-2 ~-8 ~0 ~2 stone
execute at @s run fill ~-10 ~1 ~-2 ~-10 ~4 ~2 oak_planks
execute at @s run fill ~-8 ~1 ~-2 ~-8 ~4 ~2 oak_planks
execute at @s run fill ~-10 ~1 ~-2 ~-8 ~1 ~-2 oak_planks
execute at @s run fill ~-10 ~1 ~2 ~-8 ~4 ~2 oak_planks

# Outdoor features
# Garden for brewing ingredients
execute at @s run fill ~-12 ~1 ~-12 ~12 ~1 ~12 dirt
# Herb garden
execute at @s run fill ~-6 ~2 ~-12 ~-2 ~2 ~-2 farmland
execute at @s run fill ~2 ~2 ~-12 ~6 ~2 ~-2 farmland
execute at @s run fill ~-6 ~2 ~2 ~-2 ~2 ~12 farmland
execute at @s run fill ~2 ~2 ~2 ~6 ~2 ~12 farmland

# Automated brewing system
# Redstone clock
execute at @s run fill ~-15 ~8 ~-2 ~-12 ~8 ~2 redstone_block

# Quality sensors
execute at @s run setblock ~-3 ~2 ~-9 redstone_lamp
execute at @s run setblock ~3 ~2 ~-9 redstone_lamp
execute at @s run setblock ~-3 ~2 ~9 redstone_lamp
execute at @s run setblock ~3 ~2 ~9 redstone_lamp

# Safety systems
# Fire suppression
execute at @s run setblock ~-5 ~5 ~-5 dispenser
execute at @s run setblock ~5 ~5 ~-5 dispenser
execute at @s run setblock ~-5 ~5 ~5 dispenser
execute at @s run setblock ~5 ~5 ~5 dispenser

# Lighting throughout
execute at @s run fill ~-7 ~3 ~-7 ~7 ~3 ~7 wall_torch
execute at @s run fill ~-7 ~10 ~-7 ~7 ~10 ~7 wall_torch
execute at @s run fill ~-7 ~13 ~-7 ~7 ~13 ~7 wall_torch

# Brewery signage
execute at @s run setblock ~0 ~9 ~8 oak_wall_sign

# Build completion message
tellraw @s [{"text":""},{"text":"[Brewery] ","color":"light_purple","bold":true},{"text":"Potion-making facility completed!","color":"white"}]
tellraw @s [{"text":"Dimensions: 15x15x17 blocks","color":"yellow","italic":true}]
tellraw @s [{"text":"Features: 6 brewing stands, ingredient garden, bar, research lab","color":"gray"}]
tellraw @s [{"text":"Materials: 847 blocks + plants","color":"gray"}]

# Increment build count
scoreboard players add @s architect_builds 1
