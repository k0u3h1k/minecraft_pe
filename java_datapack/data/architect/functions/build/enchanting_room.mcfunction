# Architect NPC Data Pack - Enchanting Room Build Function
# Multi-table enchanting chamber - 17x17x13 structure

# Set build status and dimensions
scoreboard players set @s architect_build_type 18
scoreboard players set @s architect_time_left 700

# Check for origin point
execute unless entity @e[tag=architect_origin,distance=..50] run tellraw @s [{"text":"[Architect NPC] ","color":"red","bold":true},{"text":"No build origin set! Hold and drop an emerald first.","color":"white"}]
execute unless entity @e[tag=architect_origin,distance=..50] run return 0

# Set build position at origin
execute at @e[tag=architect_origin,limit=1,sort=nearest] run tp @s ~ ~ ~

# Enchanting Room Foundation
execute at @s run fill ~-8 ~-1 ~-8 ~8 ~-1 ~8 stone

# Main enchanting chamber
# Foundation and walls
execute at @s run fill ~-8 ~0 ~-8 ~8 ~0 ~8 stone
execute at @s run fill ~-8 ~1 ~-8 ~-8 ~8 ~8 quartz_block
execute at @s run fill ~8 ~1 ~-8 ~8 ~8 ~8 quartz_block
execute at @s run fill ~-8 ~1 ~-8 ~8 ~1 ~-8 quartz_block
execute at @s run fill ~-8 ~1 ~8 ~8 ~8 ~8 quartz_block

# Magical atmosphere
# Ambient lighting
execute at @s run fill ~-7 ~2 ~-7 ~7 ~2 ~7 glowstone

# Floor design
# Magical circle pattern
execute at @s run fill ~-6 ~1 ~-6 ~6 ~1 ~6 stone
execute at @s run fill ~-4 ~1 ~-4 ~4 ~1 ~4 quartz_block
execute at @s run fill ~-2 ~1 ~-2 ~2 ~1 ~2 glowstone
execute at @s run fill ~-1 ~1 ~-1 ~1 ~1 ~1 diamond_block

# Enchanting table arrangement (3x3 grid)
# Row 1
execute at @s run setblock ~-6 ~2 ~-6 enchanting_table
execute at @s run setblock ~0 ~2 ~-6 enchanting_table
execute at @s run setblock ~6 ~2 ~-6 enchanting_table
# Row 2
execute at @s run setblock ~-6 ~2 ~0 enchanting_table
execute at @s run setblock ~0 ~2 ~0 enchanting_table
execute at @s run setblock ~6 ~2 ~0 enchanting_table
# Row 3
execute at @s run setblock ~-6 ~2 ~6 enchanting_table
execute at @s run setblock ~0 ~2 ~6 enchanting_table
execute at @s run setblock ~6 ~2 ~6 enchanting_table

# Bookshelf library
# Surrounding bookshelves
execute at @s run fill ~-7 ~3 ~-7 ~-7 ~7 ~7 bookshelf
execute at @s run fill ~7 ~3 ~-7 ~7 ~7 ~7 bookshelf
execute at @s run fill ~-7 ~3 ~-7 ~7 ~3 ~-7 bookshelf
execute at @s run fill ~-7 ~3 ~7 ~7 ~7 ~7 bookshelf

# Bookshelf interior
execute at @s run fill ~-6 ~3 ~-6 ~6 ~6 ~6 bookshelf

# Magical artifacts storage
# Artifact pedestals
execute at @s run setblock ~-4 ~2 ~-4 stone_slab
execute at @s run setblock ~4 ~2 ~-4 stone_slab
execute at @s run setblock ~-4 ~2 ~4 stone_slab
execute at @s run setblock ~4 ~2 ~4 stone_slab
execute at @s run setblock ~0 ~2 ~-8 stone_slab
execute at @s run setblock ~0 ~2 ~8 stone_slab
execute at @s run setblock ~-8 ~2 ~0 stone_slab
execute at @s run setblock ~8 ~2 ~0 stone_slab

# Artifact items
execute at @s run setblock ~-4 ~3 ~-4 lapis_block
execute at @s run setblock ~4 ~3 ~-4 diamond_block
execute at @s run setblock ~-4 ~3 ~4 emerald_block
execute at @s run setblock ~4 ~3 ~4 gold_block
execute at @s run setblock ~0 ~3 ~-8 beacon
execute at @s run setblock ~0 ~3 ~8 enchanting_table
execute at @s run setblock ~-8 ~3 ~0 obsidian
execute at @s run setblock ~8 ~3 ~0 obsidian

# Magical research area
# Central research table
execute at @s run fill ~-3 ~1 ~-3 ~3 ~1 ~3 quartz_block
execute at @s run setblock ~0 ~2 ~0 crafting_table
execute at @s run setblock ~-2 ~2 ~0 chest
execute at @s run setblock ~2 ~2 ~0 chest
execute at @s run setblock ~0 ~2 ~-2 furnace
execute at @s run setblock ~0 ~2 ~2 brewing_stand

# Research equipment
execute at @s run setblock ~-3 ~3 ~0 comparator
execute at @s run setblock ~3 ~3 ~0 comparator
execute at @s run setblock ~0 ~3 ~-3 comparator
execute at @s run setblock ~0 ~3 ~3 comparator

# Magical observatory
# Observatory dome
execute at @s run fill ~-5 ~9 ~-5 ~5 ~9 ~5 glass
execute at @s run fill ~-4 ~10 ~-4 ~4 ~10 ~4 glass
execute at @s run fill ~-3 ~11 ~-3 ~3 ~11 ~3 glass

# Observatory equipment
execute at @s run setblock ~-2 ~10 ~0 redstone_lamp
execute at @s run setblock ~2 ~10 ~0 redstone_lamp
execute at @s run setblock ~0 ~10 ~-2 redstone_lamp
execute at @s run setblock ~0 ~10 ~2 redstone_lamp

# Magical circle activation
# Central summoning circle
execute at @s run fill ~-8 ~3 ~-8 ~8 ~3 ~8 stone
execute at @s run fill ~-6 ~4 ~-6 ~6 ~4 ~6 quartz_block
execute at @s run fill ~-4 ~5 ~-4 ~4 ~5 ~4 glowstone
execute at @s run fill ~-2 ~6 ~-2 ~2 ~6 ~6 diamond_block

# Enchanting power amplifiers
# Corner amplifiers
execute at @s run setblock ~-6 ~7 ~-6 beacon
execute at @s run setblock ~6 ~7 ~-6 beacon
execute at @s run setblock ~-6 ~7 ~6 beacon
execute at @s run setblock ~6 ~7 ~6 beacon

# Power conduits
execute at @s run fill ~-6 ~8 ~-6 ~6 ~8 ~-6 redstone_lamp
execute at @s run fill ~-6 ~8 ~6 ~6 ~8 ~6 redstone_lamp
execute at @s run fill ~-6 ~8 ~-6 ~-6 ~8 ~6 redstone_lamp
execute at @s run fill ~6 ~8 ~-6 ~6 ~8 ~6 redstone_lamp

# Potion brewing station
execute at @s run setblock ~-6 ~3 ~8 cauldron
execute at @s run setblock ~0 ~3 ~8 cauldron
execute at @s run setblock ~6 ~3 ~8 cauldron

# Magical storage vault
# Vault foundation
execute at @s run fill ~-3 ~1 ~-10 ~3 ~1 ~-6 stone
# Vault walls
execute at @s run fill ~-3 ~2 ~-10 ~-3 ~6 ~-6 stone
execute at @s run fill ~3 ~2 ~-10 ~3 ~6 ~-6 stone
execute at @s run fill ~-3 ~2 ~-10 ~3 ~2 ~-10 stone
execute at @s run fill ~-3 ~2 ~-6 ~3 ~6 ~-6 stone

# Vault interior
execute at @s run fill ~-2 ~2 ~-9 ~2 ~5 ~-7 quartz_block
execute at @s run setblock ~-1 ~3 ~-8 chest
execute at @s run setblock ~1 ~3 ~-8 chest
execute at @s run setblock ~-1 ~3 ~-7 chest
execute at @s run setblock ~1 ~3 ~-7 chest

# Magical protection
# Protective barriers
execute at @s run setblock ~0 ~2 ~-11 obsidian
execute at @s run setblock ~-1 ~2 ~-11 obsidian
execute at @s run setblock ~1 ~2 ~-11 obsidian
execute at @s run setblock ~-2 ~2 ~-11 obsidian
execute at @s run setblock ~2 ~2 ~-11 obsidian

# Magical roof structure
execute at @s run fill ~-9 ~9 ~-9 ~9 ~9 ~9 stone_bricks_stairs
execute at @s run fill ~-7 ~10 ~-7 ~7 ~10 ~7 stone_bricks_stairs
execute at @s run fill ~-5 ~11 ~-5 ~5 ~11 ~5 stone_bricks_stairs

# Magical skylights
execute at @s run fill ~-3 ~12 ~-3 ~3 ~12 ~3 glass
execute at @s run fill ~-1 ~13 ~-1 ~1 ~13 ~1 glass

# Floating magical particles (using redstone lamps)
execute at @s run setblock ~-4 ~7 ~-4 redstone_lamp
execute at @s run setblock ~4 ~7 ~-4 redstone_lamp
execute at @s run setblock ~-4 ~7 ~4 redstone_lamp
execute at @s run setblock ~4 ~7 ~4 redstone_lamp
execute at @s run setblock ~0 ~7 ~0 redstone_lamp

# Magical sigils
# Power indicators
execute at @s run setblock ~-7 ~5 ~-7 gold_block
execute at @s run setblock ~7 ~5 ~-7 gold_block
execute at @s run setblock ~-7 ~5 ~7 gold_block
execute at @s run setblock ~7 ~5 ~7 gold_block

# Enchanting room lighting
execute at @s run fill ~-8 ~4 ~-8 ~8 ~4 ~8 wall_torch
execute at @s run fill ~-8 ~8 ~-8 ~8 ~8 ~8 wall_torch
execute at @s run fill ~-8 ~12 ~-8 ~8 ~12 ~8 glowstone

# Magical signage
execute at @s run setblock ~0 ~9 ~9 oak_wall_sign

# Build completion message
tellraw @s [{"text":""},{"text":"[Enchanting Room] ","color":"dark_purple","bold":true},{"text":"Multi-table enchanting chamber completed!","color":"white"}]
tellraw @s [{"text":"Dimensions: 17x17x13 blocks","color":"yellow","italic":true}]
tellraw @s [{"text":"Features: 9 enchanting tables, library, observatory, research lab","color":"gray"}]
tellraw @s [{"text":"Materials: 1,089 blocks + magical artifacts","color":"gray"}]

# Increment build count
scoreboard players add @s architect_builds 1
