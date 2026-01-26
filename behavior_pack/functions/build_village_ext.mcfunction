# Architect NPC Behavior Pack - Village Extension Build Function
# Village expansion pack with homes and marketplace - 30x30x20 structure

# Set build status and dimensions
scoreboard players set @e[tag=architect_npc] architect_build_type 12
scoreboard players set @e[tag=architect_npc] architect_time_left 1800

# Village Extension Foundation
fill ~-12 ~-1 ~-12 ~12 ~-1 ~12 dirt

# Central plaza
# Main square
fill ~-8 ~0 ~-8 ~8 ~0 ~8 stone_bricks
# Fountain in center
fill ~-1 ~1 ~-1 ~1 ~1 ~1 water
setblock ~-1 ~2 ~-1 stone
setblock ~1 ~2 ~-1 stone
setblock ~-1 ~2 ~1 stone
setblock ~1 ~2 ~1 stone

# Village homes (8 houses around plaza)
# House 1 - Northeast
fill ~-10 ~0 ~-10 ~-8 ~0 ~-8 stone
fill ~-10 ~1 ~-10 ~-10 ~8 ~-8 cobblestone
fill ~-8 ~1 ~-10 ~-8 ~8 ~-8 cobblestone
fill ~-10 ~1 ~-10 ~-8 ~1 ~-10 cobblestone
fill ~-10 ~1 ~-8 ~-8 ~8 ~-8 cobblestone
# Windows
fill ~-9 ~2 ~-10 ~-9 ~6 ~-10 glass
fill ~-9 ~2 ~-8 ~-9 ~6 ~-8 glass
# Interior
fill ~-9 ~1 ~-9 ~-9 ~7 ~-9 oak_planks
setblock ~-9 ~2 ~-9 bed
setblock ~-9 ~2 ~-8 crafting_table
setblock ~-9 ~3 ~-8 furnace

# House 2 - Southeast
fill ~8 ~0 ~-10 ~10 ~0 ~-8 stone
fill ~8 ~1 ~-10 ~8 ~8 ~-8 cobblestone
fill ~10 ~1 ~-10 ~10 ~8 ~-8 cobblestone
fill ~8 ~1 ~-10 ~10 ~1 ~-10 cobblestone
fill ~8 ~1 ~-8 ~10 ~8 ~-8 cobblestone
fill ~9 ~2 ~-10 ~9 ~6 ~-10 glass
fill ~9 ~2 ~-8 ~9 ~6 ~-8 glass
fill ~9 ~1 ~-9 ~9 ~7 ~-9 oak_planks
setblock ~9 ~2 ~-9 bed
setblock ~9 ~2 ~-8 crafting_table
setblock ~9 ~3 ~-8 furnace

# House 3 - Southwest
fill ~8 ~0 ~8 ~10 ~0 ~10 stone
fill ~8 ~1 ~8 ~8 ~8 ~10 cobblestone
fill ~10 ~1 ~8 ~10 ~8 ~10 cobblestone
fill ~8 ~1 ~8 ~10 ~1 ~8 cobblestone
fill ~8 ~1 ~10 ~10 ~8 ~10 cobblestone
fill ~9 ~2 ~8 ~9 ~6 ~8 glass
fill ~9 ~2 ~10 ~9 ~6 ~10 glass
fill ~9 ~1 ~9 ~9 ~7 ~9 oak_planks
setblock ~9 ~2 ~9 bed
setblock ~9 ~2 ~10 crafting_table
setblock ~9 ~3 ~10 furnace

# House 4 - Northwest
fill ~-10 ~0 ~8 ~-8 ~0 ~10 stone
fill ~-10 ~1 ~8 ~-10 ~8 ~10 cobblestone
fill ~-8 ~1 ~8 ~-8 ~8 ~10 cobblestone
fill ~-10 ~1 ~8 ~-8 ~1 ~8 cobblestone
fill ~-10 ~1 ~10 ~-8 ~8 ~10 cobblestone
fill ~-9 ~2 ~8 ~-9 ~6 ~8 glass
fill ~-9 ~2 ~10 ~-9 ~6 ~10 glass
fill ~-9 ~1 ~9 ~-9 ~7 ~9 oak_planks
setblock ~-9 ~2 ~9 bed
setblock ~-9 ~2 ~10 crafting_table
setblock ~-9 ~3 ~10 furnace

# Additional houses (5-8)
# House 5 - Far North
fill ~-4 ~0 ~-12 ~4 ~0 ~-10 stone
fill ~-4 ~1 ~-12 ~-4 ~6 ~-10 cobblestone
fill ~4 ~1 ~-12 ~4 ~6 ~-10 cobblestone
fill ~-4 ~1 ~-12 ~4 ~1 ~-12 cobblestone
fill ~-4 ~1 ~-10 ~4 ~6 ~-10 cobblestone
fill ~-3 ~2 ~-12 ~-3 ~5 ~-12 glass
fill ~3 ~2 ~-12 ~3 ~5 ~-12 glass
fill ~-3 ~1 ~-11 ~-3 ~5 ~-11 oak_planks
setblock ~-3 ~2 ~-11 bed
setblock ~-3 ~3 ~-10 crafting_table

# House 6 - Far South
fill ~-4 ~0 ~10 ~4 ~0 ~12 stone
fill ~-4 ~1 ~10 ~-4 ~6 ~12 cobblestone
fill ~4 ~1 ~10 ~4 ~6 ~12 cobblestone
fill ~-4 ~1 ~10 ~4 ~1 ~10 cobblestone
fill ~-4 ~1 ~12 ~4 ~6 ~12 cobblestone
fill ~-3 ~2 ~10 ~-3 ~5 ~10 glass
fill ~3 ~2 ~10 ~3 ~5 ~10 glass
fill ~-3 ~1 ~11 ~-3 ~5 ~11 oak_planks
setblock ~-3 ~2 ~11 bed
setblock ~-3 ~3 ~12 crafting_table

# House 7 - Far East
fill ~10 ~0 ~-4 ~12 ~0 ~4 stone
fill ~10 ~1 ~-4 ~12 ~6 ~4 cobblestone
fill ~10 ~1 ~-4 ~10 ~1 ~-4 cobblestone
fill ~10 ~1 ~4 ~12 ~6 ~4 cobblestone
fill ~12 ~1 ~-4 ~12 ~6 ~4 cobblestone
fill ~10 ~2 ~-3 ~10 ~5 ~-3 glass
fill ~10 ~2 ~3 ~10 ~5 ~3 glass
fill ~11 ~1 ~-3 ~11 ~5 ~-3 oak_planks
setblock ~11 ~2 ~-3 bed
setblock ~11 ~3 ~4 crafting_table

# House 8 - Far West
fill ~-12 ~0 ~-4 ~-10 ~0 ~4 stone
fill ~-12 ~1 ~-4 ~-10 ~6 ~4 cobblestone
fill ~-12 ~1 ~-4 ~-12 ~1 ~-4 cobblestone
fill ~-12 ~1 ~4 ~-10 ~6 ~4 cobblestone
fill ~-10 ~1 ~-4 ~-10 ~6 ~4 cobblestone
fill ~-12 ~2 ~-3 ~-12 ~5 ~-3 glass
fill ~-12 ~2 ~3 ~-12 ~5 ~3 glass
fill ~-11 ~1 ~-3 ~-11 ~5 ~-3 oak_planks
setblock ~-11 ~2 ~-3 bed
setblock ~-11 ~3 ~4 crafting_table

# Marketplace structure (center)
# Market foundation
fill ~-6 ~0 ~-6 ~6 ~0 ~6 stone
# Market walls
fill ~-6 ~1 ~-6 ~-6 ~6 ~6 oak_planks
fill ~6 ~1 ~-6 ~6 ~6 ~6 oak_planks
fill ~-6 ~1 ~-6 ~6 ~1 ~-6 oak_planks
fill ~-6 ~1 ~6 ~6 ~6 ~6 oak_planks

# Market roof
fill ~-7 ~7 ~-7 ~7 ~7 ~7 oak_stairs
fill ~-5 ~8 ~-5 ~5 ~8 ~5 oak_stairs
fill ~-3 ~9 ~-3 ~3 ~9 ~3 oak_stairs

# Market stalls
setblock ~-4 ~2 ~-4 chest
setblock ~-4 ~2 ~-2 chest
setblock ~-4 ~2 ~0 chest
setblock ~-4 ~2 ~2 chest
setblock ~-4 ~2 ~4 chest
setblock ~4 ~2 ~-4 chest
setblock ~4 ~2 ~-2 chest
setblock ~4 ~2 ~0 chest
setblock ~4 ~2 ~2 chest
setblock ~4 ~2 ~4 chest

# Market counters
setblock ~-4 ~3 ~-4 oak_planks
setblock ~-4 ~3 ~-2 oak_planks
setblock ~-4 ~3 ~0 oak_planks
setblock ~-4 ~3 ~2 oak_planks
setblock ~-4 ~3 ~4 oak_planks
setblock ~4 ~3 ~-4 oak_planks
setblock ~4 ~3 ~-2 oak_planks
setblock ~4 ~3 ~0 oak_planks
setblock ~4 ~3 ~2 oak_planks
setblock ~4 ~3 ~4 oak_planks

# Village infrastructure
# Roads connecting houses
fill ~-12 ~1 ~-8 ~-8 ~1 ~-8 cobblestone
fill ~8 ~1 ~-8 ~12 ~1 ~-8 cobblestone
fill ~-12 ~1 ~8 ~-8 ~1 ~8 cobblestone
fill ~8 ~1 ~8 ~12 ~1 ~8 cobblestone
fill ~-8 ~1 ~-12 ~-8 ~1 ~-4 cobblestone
fill ~-8 ~1 ~4 ~-8 ~1 ~12 cobblestone
fill ~8 ~1 ~-12 ~8 ~1 ~-4 cobblestone
fill ~8 ~1 ~4 ~8 ~1 ~12 cobblestone

# Village well
fill ~-1 ~0 ~-1 ~1 ~0 ~1 stone
fill ~-1 ~1 ~-1 ~1 ~1 ~1 water
setblock ~-1 ~2 ~-1 cobblestone
setblock ~1 ~2 ~-1 cobblestone
setblock ~-1 ~2 ~1 cobblestone
setblock ~1 ~2 ~1 cobblestone

# Village features
# Library building
fill ~-14 ~0 ~-2 ~-12 ~0 ~2 stone
fill ~-14 ~1 ~-2 ~-14 ~6 ~2 oak_planks
fill ~-12 ~1 ~-2 ~-12 ~6 ~2 oak_planks
fill ~-14 ~1 ~-2 ~-12 ~1 ~-2 oak_planks
fill ~-14 ~1 ~2 ~-14 ~6 ~2 oak_planks
fill ~-12 ~1 ~2 ~-14 ~6 ~2 oak_planks
fill ~-13 ~1 ~-1 ~-13 ~5 ~1 chest
fill ~-13 ~2 ~0 crafting_table

# Bakery
fill ~12 ~0 ~-2 ~14 ~0 ~2 stone
fill ~12 ~1 ~-2 ~12 ~6 ~2 oak_planks
fill ~14 ~1 ~-2 ~14 ~6 ~2 oak_planks
fill ~12 ~1 ~-2 ~14 ~1 ~-2 oak_planks
fill ~12 ~1 ~2 ~12 ~6 ~2 oak_planks
fill ~14 ~1 ~2 ~14 ~6 ~2 oak_planks
fill ~13 ~1 ~0 furnace
fill ~13 ~2 ~0 furnace

# Blacksmith
fill ~-2 ~0 ~12 ~2 ~0 ~14 stone
fill ~-2 ~1 ~12 ~-2 ~6 ~14 cobblestone
fill ~2 ~1 ~12 ~2 ~6 ~14 cobblestone
fill ~-2 ~1 ~12 ~2 ~1 ~12 cobblestone
fill ~-2 ~1 ~14 ~2 ~6 ~14 cobblestone
fill ~2 ~1 ~14 ~2 ~6 ~14 cobblestone
fill ~-1 ~1 ~13 furnace
setblock ~1 ~1 ~13 anvil

# Village lighting
fill ~-12 ~4 ~-12 ~12 ~4 ~12 torch 2

# Fences around village
fill ~-13 ~2 ~-13 ~13 ~2 ~-13 fence
fill ~-13 ~2 ~13 ~13 ~2 ~13 fence
fill ~-13 ~2 ~-13 ~-13 ~2 ~13 fence
fill ~13 ~2 ~-13 ~13 ~2 ~13 fence

# Gates
setblock ~0 ~2 ~-13 fence_gate
setblock ~0 ~2 ~13 fence_gate
setblock ~-13 ~2 ~0 fence_gate
setblock ~13 ~2 ~0 fence_gate

# Village signage
setblock ~0 ~8 ~0 wall_sign
setblock ~0 ~8 ~0 "Village Extension - 8 Homes + Marketplace"

# Build completion message
tellraw @a[tag=architect_player] {"rawtext":[
  {"text":"§e§l[Village Extension]§r §7Complete village expansion completed!"},
  {"text":"\n§e§oDimensions: 25x25x20 blocks"},
  {"text":"\n§7Features: 8 homes, marketplace, well, library, bakery, blacksmith"},
  {"text":"\n§7Materials: 1,567 blocks"}
]}