# Architect NPC Behavior Pack - Enchanting Room Build Function
# Multi-table enchanting chamber - 20x20x12 structure

# Set build status and dimensions
scoreboard players set @e[tag=architect_npc] architect_build_type 16
scoreboard players set @e[tag=architect_npc] architect_time_left 700

# Enchanting Room Foundation
fill ~-8 ~-1 ~-8 ~8 ~-1 ~8 stone

# Main enchanting chamber
# Foundation and walls
fill ~-8 ~0 ~-8 ~8 ~0 ~8 stone
fill ~-8 ~1 ~-8 ~-8 ~8 ~8 quartz_block
fill ~8 ~1 ~-8 ~8 ~8 ~8 quartz_block
fill ~-8 ~1 ~-8 ~8 ~1 ~-8 quartz_block
fill ~-8 ~1 ~8 ~8 ~8 ~8 quartz_block

# Magical atmosphere
# Ambient lighting
fill ~-7 ~2 ~-7 ~7 ~2 ~7 glowstone

# Floor design
# Magical circle pattern
fill ~-6 ~1 ~-6 ~6 ~1 ~6 stone
fill ~-4 ~1 ~-4 ~4 ~1 ~4 quartz_block
fill ~-2 ~1 ~-2 ~2 ~1 ~2 glowstone
fill ~-1 ~1 ~-1 ~1 ~1 ~1 diamond_block

# Enchanting table arrangement (3x3 grid)
# Row 1
setblock ~-6 ~2 ~-6 enchanting_table
setblock ~0 ~2 ~-6 enchanting_table
setblock ~6 ~2 ~-6 enchanting_table
# Row 2
setblock ~-6 ~2 ~0 enchanting_table
setblock ~0 ~2 ~0 enchanting_table
setblock ~6 ~2 ~0 enchanting_table
# Row 3
setblock ~-6 ~2 ~6 enchanting_table
setblock ~0 ~2 ~6 enchanting_table
setblock ~6 ~2 ~6 enchanting_table

# Bookshelf library
# Surrounding bookshelves
fill ~-7 ~3 ~-7 ~-7 ~7 ~7 bookshelf
fill ~7 ~3 ~-7 ~7 ~7 ~7 bookshelf
fill ~-7 ~3 ~-7 ~7 ~3 ~-7 bookshelf
fill ~-7 ~3 ~7 ~7 ~7 ~7 bookshelf

# Bookshelf interior
fill ~-6 ~3 ~-6 ~6 ~6 ~6 bookshelf

# Magical artifacts storage
# Artifact pedestals
setblock ~-4 ~2 ~-4 stone_slab
setblock ~4 ~2 ~-4 stone_slab
setblock ~-4 ~2 ~4 stone_slab
setblock ~4 ~2 ~4 stone_slab
setblock ~0 ~2 ~-8 stone_slab
setblock ~0 ~2 ~8 stone_slab
setblock ~-8 ~2 ~0 stone_slab
setblock ~8 ~2 ~0 stone_slab

# Artifact items
setblock ~-4 ~3 ~-4 lapis_lazuli
setblock ~4 ~3 ~-4 diamond
setblock ~-4 ~3 ~4 emerald
setblock ~4 ~3 ~4 gold_ingot
setblock ~0 ~3 ~-8 beacon
setblock ~0 ~3 ~8 enchanting_table
setblock ~-8 ~3 ~0 obsidian
setblock ~8 ~3 ~0 obsidian

# Magical research area
# Central research table
fill ~-3 ~1 ~-3 ~3 ~1 ~3 quartz_block
setblock ~0 ~2 ~0 crafting_table
setblock ~-2 ~2 ~0 chest
setblock ~2 ~2 ~0 chest
setblock ~0 ~2 ~-2 furnace
setblock ~0 ~2 ~2 brewing_stand

# Research equipment
setblock ~-3 ~3 ~0 comparator
setblock ~3 ~3 ~0 comparator
setblock ~0 ~3 ~-3 comparator
setblock ~0 ~3 ~3 comparator

# Magical observatory
# Observatory dome
fill ~-5 ~9 ~-5 ~5 ~9 ~5 glass
fill ~-4 ~10 ~-4 ~4 ~10 ~4 glass
fill ~-3 ~11 ~-3 ~3 ~11 ~3 glass

# Observatory equipment
setblock ~0 ~12 ~0 telescope
setblock ~-2 ~10 ~0 redstone_lamp
setblock ~2 ~10 ~0 redstone_lamp
setblock ~0 ~10 ~-2 redstone_lamp
setblock ~0 ~10 ~2 redstone_lamp

# Magical circle activation
# Central summoning circle
fill ~-8 ~3 ~-8 ~8 ~3 ~8 stone
fill ~-6 ~4 ~-6 ~6 ~4 ~6 quartz_block
fill ~-4 ~5 ~-4 ~4 ~5 ~4 glowstone
fill ~-2 ~6 ~-2 ~2 ~6 ~6 diamond_block

# Enchanting power amplifiers
# Corner amplifiers
setblock ~-6 ~7 ~-6 beacon
setblock ~6 ~7 ~-6 beacon
setblock ~-6 ~7 ~6 beacon
setblock ~6 ~7 ~6 beacon

# Power conduits
fill ~-6 ~8 ~-6 ~6 ~8 ~-6 redstone_lamp
fill ~-6 ~8 ~6 ~6 ~8 ~6 redstone_lamp
fill ~-6 ~8 ~-6 ~-6 ~8 ~6 redstone_lamp
fill ~6 ~8 ~-6 ~6 ~8 ~6 redstone_lamp

# Magical experiments area
# Experiment tables
setblock ~-8 ~2 ~-3 experiment_table
setblock ~-8 ~2 ~0 experiment_table
setblock ~-8 ~2 ~3 experiment_table
setblock ~8 ~2 ~-3 experiment_table
setblock ~8 ~2 ~0 experiment_table
setblock ~8 ~2 ~3 experiment_table

# Potion brewing station
setblock ~-6 ~3 ~8 cauldron
setblock ~0 ~3 ~8 cauldron
setblock ~6 ~3 ~8 cauldron

# Magical storage vault
# Vault foundation
fill ~-3 ~1 ~-10 ~3 ~1 ~-6 stone
# Vault walls
fill ~-3 ~2 ~-10 ~-3 ~6 ~-6 stone
fill ~3 ~2 ~-10 ~3 ~6 ~-6 stone
fill ~-3 ~2 ~-10 ~3 ~2 ~-10 stone
fill ~-3 ~2 ~-6 ~3 ~6 ~-6 stone

# Vault interior
fill ~-2 ~2 ~-9 ~2 ~5 ~-7 quartz_block
setblock ~-1 ~3 ~-8 chest
setblock ~1 ~3 ~-8 chest
setblock ~-1 ~3 ~-7 chest
setblock ~1 ~3 ~-7 chest

# Magical protection
# Protective barriers
setblock ~0 ~2 ~-11 obsidian
setblock ~-1 ~2 ~-11 obsidian
setblock ~1 ~2 ~-11 obsidian
setblock ~-2 ~2 ~-11 obsidian
setblock ~2 ~2 ~-11 obsidian

# Magical roof structure
fill ~-9 ~9 ~-9 ~9 ~9 ~9 stone_stairs
fill ~-7 ~10 ~-7 ~7 ~10 ~7 stone_stairs
fill ~-5 ~11 ~-5 ~5 ~11 ~5 stone_stairs

# Magical skylights
fill ~-3 ~12 ~-3 ~3 ~12 ~3 glass
fill ~-1 ~13 ~-1 ~1 ~13 ~1 glass

# Magical ambient effects
# Floating magical particles (using redstone lamps)
setblock ~-4 ~7 ~-4 redstone_lamp
setblock ~4 ~7 ~-4 redstone_lamp
setblock ~-4 ~7 ~4 redstone_lamp
setblock ~4 ~7 ~4 redstone_lamp
setblock ~0 ~7 ~0 redstone_lamp

# Magical sigils
# Power indicators
setblock ~-7 ~5 ~-7 gold_block
setblock ~7 ~5 ~-7 gold_block
setblock ~-7 ~5 ~7 gold_block
setblock ~7 ~5 ~7 gold_block

# Enchanting room lighting
fill ~-8 ~4 ~-8 ~8 ~4 ~8 torch 2
fill ~-8 ~8 ~-8 ~8 ~8 ~8 torch 2
fill ~-8 ~12 ~-8 ~8 ~12 ~8 glowstone

# Magical signage
setblock ~0 ~9 ~9 wall_sign
setblock ~0 ~9 ~9 "Enchanting Chamber - 9 Table Array"

# Build completion message
tellraw @a[tag=architect_player] {"rawtext":[
  {"text":"§5§l[Enchanting Room]§r §7Multi-table enchanting chamber completed!"},
  {"text":"\n§e§oDimensions: 17x17x13 blocks"},
  {"text":"\n§7Features: 9 enchanting tables, library, observatory, research lab"},
  {"text":"\n§7Materials: 1,089 blocks + magical artifacts"}
]}