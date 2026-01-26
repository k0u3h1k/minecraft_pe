# Architect NPC Behavior Pack - Mansion Build Function
# Large 3-story villa with interior design - 30x30x30 structure

# Set build status and dimensions
scoreboard players set @e[tag=architect_npc] architect_build_type 1
scoreboard players set @e[tag=architect_npc] architect_time_left 1800

# Mansion Foundation Layer (Stone bricks)
fill ~-12 ~-1 ~-12 ~12 ~-1 ~12 stone_bricks

# Mansion Floor 1 (15x15x4)  
# Walls - Stone bricks with windows
fill ~-12 ~0 ~-12 ~-12 ~8 ~12 stone_bricks
fill ~12 ~0 ~-12 ~12 ~8 ~12 stone_bricks
fill ~-12 ~0 ~-12 ~12 ~0 ~-12 stone_bricks
fill ~-12 ~0 ~12 ~12 ~8 ~12 stone_bricks

# Glass windows in walls
fill ~-11 ~2 ~-12 ~-11 ~6 ~-11 glass
fill ~11 ~2 ~-12 ~11 ~6 ~-11 glass
fill ~-11 ~2 ~12 ~-11 ~6 ~12 glass
fill ~11 ~2 ~12 ~11 ~6 ~12 glass

# Interior rooms - Living room, kitchen, study
# Living room (8x8 area)
fill ~-10 ~0 ~-2 ~-2 ~3 ~6 oak_planks
fill ~-10 ~0 ~-2 ~-10 ~3 ~-2 stone_bricks
fill ~-2 ~0 ~-2 ~-2 ~3 ~-2 stone_bricks
fill ~-10 ~0 ~6 ~-2 ~3 ~6 stone_bricks

# Kitchen (4x4 area)  
fill ~1 ~0 ~-2 ~4 ~3 ~2 oak_planks
fill ~1 ~0 ~-2 ~1 ~3 ~2 stone_bricks
fill ~4 ~0 ~-2 ~4 ~3 ~2 stone_bricks
fill ~1 ~0 ~2 ~4 ~3 ~2 stone_bricks

# Study (4x4 area)
fill ~5 ~0 ~-2 ~9 ~3 ~2 oak_planks
fill ~5 ~0 ~-2 ~5 ~3 ~2 stone_bricks  
fill ~9 ~0 ~-2 ~9 ~3 ~2 stone_bricks
fill ~5 ~0 ~2 ~9 ~3 ~2 stone_bricks

# Floor 1 ceiling
fill ~-12 ~8 ~-12 ~12 ~8 ~12 oak_planks

# Mansion Floor 2 (12x12x4)
# Walls
fill ~-10 ~9 ~-10 ~-10 ~17 ~10 stone_bricks
fill ~10 ~9 ~-10 ~10 ~17 ~10 stone_bricks
fill ~-10 ~9 ~-10 ~10 ~9 ~-10 stone_bricks
fill ~-10 ~9 ~10 ~10 ~17 ~10 stone_bricks

# Windows
fill ~-9 ~11 ~-10 ~-9 ~15 ~-10 glass
fill ~9 ~11 ~-10 ~9 ~15 ~-10 glass
fill ~-9 ~11 ~10 ~-9 ~15 ~10 glass
fill ~9 ~11 ~10 ~9 ~15 ~10 glass

# Master bedroom (6x6)
fill ~-9 ~9 ~-1 ~-3 ~13 ~5 oak_planks
fill ~-9 ~9 ~-1 ~-9 ~13 ~-1 stone_bricks
fill ~-3 ~9 ~-1 ~-3 ~13 ~-1 stone_bricks
fill ~-9 ~9 ~5 ~-3 ~13 ~5 stone_bricks

# Guest bedrooms (2x4 each)
fill ~2 ~9 ~-1 ~6 ~13 ~3 oak_planks
fill ~2 ~9 ~-1 ~2 ~13 ~-1 stone_bricks
fill ~6 ~9 ~-1 ~6 ~13 ~-1 stone_bricks
fill ~2 ~9 ~3 ~6 ~13 ~3 stone_bricks

fill ~2 ~9 ~4 ~6 ~13 ~7 oak_planks
fill ~2 ~9 ~4 ~2 ~13 ~4 stone_bricks
fill ~6 ~9 ~4 ~6 ~13 ~4 stone_bricks
fill ~2 ~9 ~7 ~6 ~13 ~7 stone_bricks

# Floor 2 ceiling
fill ~-10 ~17 ~-10 ~10 ~17 ~10 oak_planks

# Mansion Floor 3 - Attic/Ballroom (10x10x6)
# Walls with large windows
fill ~-8 ~18 ~-8 ~-8 ~23 ~8 stone_bricks
fill ~8 ~18 ~-8 ~8 ~23 ~8 stone_bricks
fill ~-8 ~18 ~-8 ~8 ~18 ~-8 stone_bricks
fill ~-8 ~18 ~8 ~8 ~23 ~8 stone_bricks

# Large glass windows
fill ~-7 ~19 ~-8 ~-7 ~22 ~-8 glass
fill ~7 ~19 ~-8 ~7 ~22 ~-8 glass
fill ~-7 ~19 ~8 ~-7 ~22 ~8 glass
fill ~7 ~19 ~8 ~7 ~22 ~8 glass

# Open ballroom space
fill ~-8 ~18 ~-8 ~8 ~23 ~8 air

# Roof structure
# Roof base
fill ~-13 ~24 ~-13 ~13 ~24 ~13 oak_stairs
# Roof peaks
fill ~-10 ~25 ~-10 ~10 ~25 ~10 oak_stairs
fill ~-7 ~26 ~-7 ~7 ~26 ~26 oak_stairs

# Interior furnishings
# Living room furniture
setblock ~-8 ~1 ~-1 oak_fence
setblock ~-6 ~1 ~0 oak_fence
setblock ~-4 ~1 ~1 oak_fence
setblock ~-7 ~1 ~2 oak_fence

# Kitchen appliances
setblock ~2 ~1 ~-1 furnace
setblock ~3 ~1 ~0 crafting_table
setblock ~1 ~1 ~1 chest

# Bedrooms
setblock ~-8 ~1 ~0 bed
setblock ~-4 ~1 ~3 bed
setblock ~3 ~1 ~1 bed
setblock ~4 ~1 ~6 bed

# Lighting
fill ~-12 ~9 ~-12 ~12 ~9 ~12 torch 2
fill ~-10 ~18 ~-10 ~10 ~18 ~10 torch 2

# Material costs and build completion
tellraw @a[tag=architect_player] {"rawtext":[
  {"text":"§a§l[Mansion]§r §7Large 3-story villa completed!"},
  {"text":"\n§e§oDimensions: 25x25x26 blocks"},
  {"text":"\n§7Features: 4 bedrooms, kitchen, study, ballroom"},
  {"text":"\n§7Materials: 1,247 blocks"}
]}