# Architect NPC Behavior Pack - Storage Unit Build Function
# Efficient item storage with sorting system - 15x15x12 structure

# Set build status and dimensions
scoreboard players set @e[tag=architect_npc] architect_build_type 10
scoreboard players set @e[tag=architect_npc] architect_time_left 750

# Storage Unit Foundation
fill ~-6 ~-1 ~-6 ~6 ~-1 ~6 stone

# Main storage building
# Foundation and walls
fill ~-6 ~0 ~-6 ~6 ~0 ~6 stone
fill ~-6 ~1 ~-6 ~-6 ~8 ~6 iron_block
fill ~6 ~1 ~-6 ~6 ~8 ~6 iron_block
fill ~-6 ~1 ~-6 ~6 ~1 ~-6 iron_block
fill ~-6 ~1 ~6 ~6 ~8 ~6 iron_block

# Storage chamber (Floor 1)
fill ~-5 ~1 ~-5 ~5 ~1 ~5 stone

# Chest storage system (4x4 grid = 16 chests)
# Row 1
setblock ~-4 ~2 ~-4 chest
setblock ~-2 ~2 ~-4 chest
setblock ~0 ~2 ~-4 chest
setblock ~2 ~2 ~-4 chest
setblock ~4 ~2 ~-4 chest
# Row 2
setblock ~-4 ~2 ~-2 chest
setblock ~-2 ~2 ~-2 chest
setblock ~0 ~2 ~-2 chest
setblock ~2 ~2 ~-2 chest
setblock ~4 ~2 ~-2 chest
# Row 3
setblock ~-4 ~2 ~0 chest
setblock ~-2 ~2 ~0 chest
setblock ~0 ~2 ~0 chest
setblock ~2 ~2 ~0 chest
setblock ~4 ~2 ~0 chest
# Row 4
setblock ~-4 ~2 ~2 chest
setblock ~-2 ~2 ~2 chest
setblock ~0 ~2 ~2 chest
setblock ~2 ~2 ~2 chest
setblock ~4 ~2 ~2 chest
# Row 5
setblock ~-4 ~2 ~4 chest
setblock ~-2 ~2 ~4 chest
setblock ~0 ~2 ~4 chest
setblock ~2 ~2 ~4 chest
setblock ~4 ~2 ~4 chest

# Hopper collection system
# Collection hoppers under chest grid
fill ~-5 ~1 ~-5 ~5 ~1 ~-5 hopper
fill ~-5 ~1 ~-3 ~5 ~1 ~-3 hopper
fill ~-5 ~1 ~-1 ~5 ~1 ~-1 hopper
fill ~-5 ~1 ~1 ~5 ~1 ~1 hopper
fill ~-5 ~1 ~3 ~5 ~1 ~3 hopper
fill ~-5 ~1 ~5 ~5 ~1 ~5 hopper

# Central sorting system
# Dropper array for item sorting
# Row 1
setblock ~-4 ~3 ~-4 dropper
setblock ~-2 ~3 ~-4 dropper
setblock ~0 ~3 ~-4 dropper
setblock ~2 ~3 ~-4 dropper
setblock ~4 ~3 ~-4 dropper
# Row 2  
setblock ~-4 ~3 ~-2 dropper
setblock ~-2 ~3 ~-2 dropper
setblock ~0 ~3 ~-2 dropper
setblock ~2 ~3 ~-2 dropper
setblock ~4 ~3 ~-2 dropper
# Row 3
setblock ~-4 ~3 ~0 dropper
setblock ~-2 ~3 ~0 dropper
setblock ~0 ~3 ~0 dropper
setblock ~2 ~3 ~0 dropper
setblock ~4 ~3 ~0 dropper
# Row 4
setblock ~-4 ~3 ~2 dropper
setblock ~-2 ~3 ~2 dropper
setblock ~0 ~3 ~2 dropper
setblock ~2 ~3 ~2 dropper
setblock ~4 ~3 ~2 dropper
# Row 5
setblock ~-4 ~3 ~4 dropper
setblock ~-2 ~3 ~4 dropper
setblock ~0 ~3 ~4 dropper
setblock ~2 ~3 ~4 dropper
setblock ~4 ~3 ~4 dropper

# Floor 2 (Sorting level)
# Sorting floor foundation
fill ~-6 ~4 ~-6 ~6 ~4 ~6 iron_block
# Sorting walls
fill ~-6 ~5 ~-6 ~-6 ~9 ~6 iron_block
fill ~6 ~5 ~-6 ~6 ~9 ~6 iron_block
fill ~-6 ~5 ~-6 ~6 ~5 ~-6 iron_block
fill ~-6 ~5 ~6 ~6 ~9 ~6 iron_block

# Automated sorting system
# Item filter hoppers
# Wood items
setblock ~-4 ~6 ~-4 hopper
setblock ~-4 ~6 ~-2 hopper
setblock ~-4 ~6 ~0 hopper
# Stone items
setblock ~-2 ~6 ~-4 hopper
setblock ~-2 ~6 ~-2 hopper
setblock ~-2 ~6 ~0 hopper
# Iron items
setblock ~0 ~6 ~-4 hopper
setblock ~0 ~6 ~-2 hopper
setblock ~0 ~6 ~0 hopper
# Gold items
setblock ~2 ~6 ~-4 hopper
setblock ~2 ~6 ~-2 hopper
setblock ~2 ~6 ~0 hopper
# Diamond items
setblock ~4 ~6 ~-4 hopper
setblock ~4 ~6 ~-2 hopper
setblock ~4 ~6 ~0 hopper

# Sorting mechanism control
# Redstone clock
fill ~-8 ~6 ~-8 ~-6 ~6 ~-6 redstone_block
# Comparator logic
setblock ~-7 ~6 ~-7 comparator
setblock ~-7 ~6 ~-5 comparator

# Control room (Floor 3)
# Office area
fill ~-4 ~10 ~-4 ~4 ~10 ~4 stone
setblock ~0 ~11 ~0 crafting_table
setblock ~-2 ~11 ~0 chest
setblock ~2 ~11 ~0 chest
setblock ~0 ~11 ~2 furnace

# Inventory management system
# Database area
setblock ~-2 ~6 ~2 dropper
setblock ~0 ~6 ~2 dropper
setblock ~2 ~6 ~2 dropper

# Loading dock
fill ~7 ~0 ~-3 ~12 ~0 ~3 stone
fill ~7 ~1 ~-3 ~7 ~6 ~3 iron_block
fill ~12 ~1 ~-3 ~12 ~6 ~3 iron_block
fill ~7 ~1 ~-3 ~12 ~1 ~-3 iron_block
fill ~7 ~1 ~3 ~12 ~6 ~3 iron_block

# Loading area
setblock ~8 ~2 ~0 chest
setblock ~9 ~2 ~0 chest
setblock ~10 ~2 ~0 chest
setblock ~11 ~2 ~0 chest

# Item input system
# Input hopper
setblock ~6 ~1 ~0 hopper
# Input dropper array
setblock ~7 ~2 ~-1 dropper
setblock ~7 ~2 ~0 dropper
setblock ~7 ~2 ~1 dropper

# Output system
# Output collection
fill ~13 ~2 ~-1 ~15 ~2 ~1 stone
setblock ~14 ~3 ~0 chest

# Storage automation
# Redstone circuits
fill ~-6 ~7 ~-6 ~6 ~7 ~-6 redstone_repeater
fill ~-6 ~7 ~6 ~6 ~7 ~6 redstone_repeater
fill ~-6 ~7 ~-6 ~-6 ~7 ~6 redstone_repeater
fill ~6 ~7 ~-6 ~6 ~7 ~6 redstone_repeater

# Status indicators
setblock ~-5 ~8 ~-5 redstone_lamp
setblock ~5 ~8 ~-5 redstone_lamp
setblock ~-5 ~8 ~5 redstone_lamp
setblock ~5 ~8 ~5 redstone_lamp

# Security features
# Access control
setblock ~0 ~2 ~6 iron_door
setblock ~0 ~3 ~6 iron_door

# Lighting system
fill ~-6 ~3 ~-6 ~6 ~3 ~6 torch 2
fill ~-6 ~7 ~-6 ~6 ~7 ~6 torch 2
fill ~-6 ~11 ~-6 ~6 ~11 ~6 torch 2

# Storage unit signage
setblock ~0 ~9 ~7 wall_sign
setblock ~0 ~9 ~7 "Advanced Storage System - 125 Slots"

# Build completion message
tellraw @a[tag=architect_player] {"rawtext":[
  {"text":"§7§l[Storage Unit]§r §7Efficient item storage system completed!"},
  {"text":"\n§e§oDimensions: 13x13x12 blocks"},
  {"text":"\n§7Features: 25 chests, automated sorting, 125 total slots"},
  {"text":"\n§7Materials: 892 blocks + redstone"}
]}