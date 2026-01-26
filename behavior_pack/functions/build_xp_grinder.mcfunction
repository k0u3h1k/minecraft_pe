# Architect NPC Behavior Pack - XP Grinder Build Function
# Fall-damage mob farm with collection system - 25x25x30 structure

# Set build status and dimensions
scoreboard players set @e[tag=architect_npc] architect_build_type 8
scoreboard players set @e[tag=architect_npc] architect_time_left 1200

# XP Grinder Foundation Platform
fill ~-10 ~-1 ~-10 ~10 ~-1 ~10 stone

# Main drop shaft (central)
fill ~-1 ~0 ~-1 ~1 ~25 ~1 air

# Spawn platform (surrounding area)
# Stone platform at spawn height
fill ~-12 ~5 ~-12 ~12 ~5 ~12 stone
# Lava moat around spawn platform
fill ~-13 ~4 ~-13 ~13 ~4 ~13 lava

# Drop shaft walls
# Four support pillars
fill ~-2 ~0 ~-2 ~-2 ~25 ~-2 cobblestone
fill ~2 ~0 ~-2 ~2 ~25 ~-2 cobblestone
fill ~-2 ~0 ~2 ~-2 ~25 ~2 cobblestone
fill ~2 ~0 ~2 ~2 ~25 ~2 cobblestone

# Water flow system
# Water streams down drop shaft
fill ~-1 ~1 ~-1 ~1 ~24 ~1 water

# Collection area at bottom
# Water collection pool
fill ~-3 ~0 ~-3 ~3 ~0 ~3 water
# Collection funnel
fill ~-4 ~0 ~-4 ~4 ~0 ~4 stone
fill ~-3 ~1 ~-3 ~3 ~1 ~3 stone_slab

# Hopper collection system
# Central hopper
setblock ~0 ~1 ~0 hopper
# Ring of hoppers around collection pool
setblock ~-3 ~1 ~-3 hopper
setblock ~0 ~1 ~-3 hopper
setblock ~3 ~1 ~-3 hopper
setblock ~3 ~1 ~0 hopper
setblock ~3 ~1 ~3 hopper
setblock ~0 ~1 ~3 hopper
setblock ~-3 ~1 ~3 hopper
setblock ~-3 ~1 ~0 hopper

# Collection chest system
# Central chest
setblock ~0 ~2 ~0 chest
# Side storage chests
setblock ~-5 ~2 ~0 chest
setblock ~5 ~2 ~0 chest
setblock ~0 ~2 ~-5 chest
setblock ~0 ~2 ~5 chest

# Spawning platform improvements
# Enhanced spawn platform
fill ~-10 ~6 ~-10 ~10 ~6 ~10 stone_bricks
# Lighting around spawn platform
fill ~-11 ~7 ~-11 ~11 ~7 ~11 torch 2

# Mob spawning enhancement
# Darkened ceiling for spawns
fill ~-12 ~10 ~-12 ~12 ~10 ~12 stone
# Spawn platforms
fill ~-8 ~8 ~-8 ~8 ~8 ~8 stone
# Barrier walls
fill ~-9 ~7 ~-9 ~-9 ~15 ~-9 cobblestone
fill ~9 ~7 ~-9 ~9 ~15 ~-9 cobblestone
fill ~-9 ~7 ~-9 ~9 ~7 ~-9 cobblestone
fill ~-9 ~7 ~9 ~9 ~15 ~9 cobblestone

# Redstone clock system
# Clock mechanism area
fill ~-15 ~8 ~-2 ~-12 ~12 ~2 redstone_block
# Clock timing circuit
fill ~-14 ~8 ~-1 ~-13 ~8 ~1 redstone_repeater
fill ~-16 ~8 ~-1 ~-15 ~8 ~1 redstone_repeater

# Water flow control
# Water sources at top
setblock ~-1 ~26 ~-1 water
setblock ~1 ~26 ~-1 water
setblock ~-1 ~26 ~1 water
setblock ~1 ~26 ~1 water

# Collection area improvements
# XP collection pool enhancements
setblock ~-2 ~0 ~-2 stone_slab
setblock ~2 ~0 ~-2 stone_slab
setblock ~-2 ~0 ~2 stone_slab
setblock ~2 ~0 ~2 stone_slab

# Lava generators for increased spawns
setblock ~-12 ~5 ~-12 lava
setblock ~12 ~5 ~-12 lava
setblock ~-12 ~5 ~12 lava
setblock ~12 ~5 ~12 lava

# Monster spawning optimizations
# Spawn room with dark ceiling
fill ~-8 ~9 ~-8 ~8 ~9 ~8 cobblestone
# Lighting controls
fill ~-7 ~10 ~-7 ~7 ~10 ~7 torch 0

# Collection system automation
# Item transport system
fill ~-6 ~2 ~-6 ~6 ~2 ~6 stone

# Storage room
fill ~-4 ~3 ~-4 ~4 ~3 ~4 chest
fill ~-4 ~4 ~-4 ~4 ~4 ~4 chest
fill ~-4 ~5 ~-4 ~4 ~5 ~4 chest

# Processing area
setblock ~-2 ~6 ~-2 crafting_table
setblock ~2 ~6 ~-2 furnace
setblock ~-2 ~6 ~2 brewing_stand

# Maintenance access
# Ladder for maintenance
fill ~-3 ~0 ~-3 ~-3 ~25 ~-3 ladder

# Safety features
# Fence around perimeter
fill ~-11 ~6 ~-11 ~11 ~6 ~11 fence
# Gates for access
setblock ~0 ~6 ~-11 fence_gate
setblock ~0 ~6 ~11 fence_gate

# Performance monitoring
# XP collection counter
setblock ~0 ~3 ~-2 comparator

# Grinder signage
setblock ~0 ~11 ~-13 wall_sign
setblock ~0 ~11 ~-13 "XP Grinder - High Efficiency"

# Build completion message
tellraw @a[tag=architect_player] {"rawtext":[
  {"text":"§c§l[XP Grinder]§r §7Fall-damage mob farm completed!"},
  {"text":"\n§e§oDimensions: 25x25x26 blocks"},
  {"text":"\n§7Features: 25-block drop, automated collection, 8-hopper system"},
  {"text":"\n§7Materials: 1,156 blocks + redstone"}
]}