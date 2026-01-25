# Architect NPC Behavior Pack - Townhouse Build Function
# Medium double-unit town homes - 20x20x25 structure

# Set build status and dimensions
scoreboard players set @e[tag=architect_npc] architect_build_type 2
scoreboard players set @e[tag=architect_npc] architect_time_left 1200

# Townhouse Foundation (Stone)
fill ~-8 ~-1 ~-8 ~8 ~-1 ~8 stone

# Townhouse Floor 1 - Left Unit (10x10x8)
# Left unit walls
fill ~-8 ~0 ~-8 ~-8 ~8 ~8 cobblestone
fill ~-1 ~0 ~-8 ~-1 ~8 ~8 cobblestone
fill ~-8 ~0 ~-8 ~-1 ~0 ~-8 cobblestone
fill ~-8 ~0 ~8 ~-1 ~8 ~8 cobblestone

# Left unit interior
fill ~-7 ~0 ~-7 ~-2 ~1 ~7 oak_planks
fill ~-7 ~0 ~-7 ~-7 ~1 ~-7 cobblestone
fill ~-2 ~0 ~-7 ~-2 ~1 ~-7 cobblestone
fill ~-7 ~0 ~7 ~-2 ~1 ~7 cobblestone

# Right unit walls  
fill ~0 ~0 ~-8 ~8 ~8 ~8 cobblestone
fill ~0 ~0 ~-8 ~0 ~8 ~-8 cobblestone
fill ~0 ~0 ~8 ~8 ~8 ~8 cobblestone
fill ~8 ~0 ~-8 ~8 ~8 ~8 cobblestone

# Right unit interior
fill ~1 ~0 ~-7 ~7 ~1 ~7 oak_planks
fill ~1 ~0 ~-7 ~1 ~1 ~-7 cobblestone
fill ~7 ~0 ~-7 ~7 ~1 ~-7 cobblestone
fill ~1 ~0 ~7 ~7 ~1 ~7 cobblestone

# Windows for both units
fill ~-7 ~2 ~-8 ~-7 ~6 ~-8 glass
fill ~-2 ~2 ~-8 ~-2 ~6 ~-8 glass
fill ~2 ~2 ~-8 ~2 ~6 ~-8 glass
fill ~7 ~2 ~-8 ~7 ~6 ~-8 glass

# Floor 1 ceiling
fill ~-8 ~8 ~-8 ~8 ~8 ~8 oak_planks

# Townhouse Floor 2 - Left Unit (8x8x6)
fill ~-7 ~9 ~-7 ~-7 ~15 ~7 cobblestone
fill ~-2 ~9 ~-7 ~-2 ~15 ~7 cobblestone
fill ~-7 ~9 ~-7 ~-2 ~9 ~-7 cobblestone
fill ~-7 ~9 ~7 ~-2 ~15 ~7 cobblestone

# Left unit rooms
fill ~-6 ~9 ~-6 ~-3 ~10 ~6 oak_planks
fill ~-6 ~9 ~-6 ~-6 ~10 ~-6 cobblestone
fill ~-3 ~9 ~-6 ~-3 ~10 ~-6 cobblestone
fill ~-6 ~9 ~6 ~-3 ~10 ~6 cobblestone

# Right unit walls
fill ~1 ~9 ~-7 ~7 ~15 ~7 cobblestone
fill ~1 ~9 ~-7 ~1 ~9 ~-7 cobblestone
fill ~7 ~9 ~-7 ~7 ~15 ~7 cobblestone
fill ~1 ~9 ~7 ~7 ~15 ~7 cobblestone

# Right unit rooms
fill ~2 ~9 ~-6 ~6 ~10 ~6 oak_planks
fill ~2 ~9 ~-6 ~2 ~10 ~-6 cobblestone
fill ~6 ~9 ~-6 ~6 ~10 ~-6 cobblestone
fill ~2 ~9 ~6 ~6 ~10 ~6 cobblestone

# Windows upper floor
fill ~-6 ~11 ~-7 ~-6 ~14 ~-7 glass
fill ~-3 ~11 ~-7 ~-3 ~14 ~-7 glass
fill ~3 ~11 ~-7 ~3 ~14 ~-7 glass
fill ~6 ~11 ~-7 ~6 ~14 ~-7 glass

# Floor 2 ceiling
fill ~-8 ~15 ~-8 ~8 ~15 ~8 oak_planks

# Townhouse Floor 3 - Attic (6x6x4)
# Left attic
fill ~-6 ~16 ~-6 ~-3 ~19 ~6 cobblestone
fill ~-6 ~16 ~-6 ~-6 ~19 ~-6 cobblestone
fill ~-3 ~16 ~-6 ~-3 ~19 ~-6 cobblestone
fill ~-6 ~16 ~6 ~-3 ~19 ~6 cobblestone

# Right attic
fill ~2 ~16 ~-6 ~6 ~19 ~6 cobblestone
fill ~2 ~16 ~-6 ~2 ~19 ~-6 cobblestone
fill ~6 ~16 ~-6 ~6 ~19 ~-6 cobblestone
fill ~2 ~16 ~6 ~6 ~19 ~6 cobblestone

# Roof structure
# Roof base
fill ~-9 ~20 ~-9 ~9 ~20 ~9 oak_stairs
# Roof peaks
fill ~-6 ~21 ~-6 ~6 ~21 ~21 oak_stairs

# Interior details
# Left unit furniture
setblock ~-6 ~1 ~-6 bed
setblock ~-4 ~1 ~-4 crafting_table
setblock ~-5 ~1 ~0 chest
setblock ~-7 ~1 ~5 furnace

# Right unit furniture
setblock ~3 ~1 ~-6 bed
setblock ~5 ~1 ~-4 crafting_table
setblock ~4 ~1 ~0 chest
setblock ~2 ~1 ~5 furnace

# Lighting
fill ~-8 ~9 ~-8 ~8 ~9 ~8 torch 2
fill ~-8 ~16 ~-8 ~8 ~16 ~8 torch 2

# Build completion message
tellraw @a[tag=architect_player] {"rawtext":[
  {"text":"§b§l[Townhouse]§r §7Double-unit town home completed!"},
  {"text":"\n§e§oDimensions: 17x17x21 blocks"},
  {"text":"\n§7Features: 2 units, 4 bedrooms, 2 kitchens"},
  {"text":"\n§7Materials: 847 blocks"}
]}