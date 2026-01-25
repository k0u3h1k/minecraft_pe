# Architect NPC Behavior Pack - Cottage Build Function
# Small single-family dwelling - 15x15x20 structure

# Set build status and dimensions
scoreboard players set @e[tag=architect_npc] architect_build_type 3
scoreboard players set @e[tag=architect_npc] architect_time_left 800

# Cottage Foundation (Wooden planks)
fill ~-6 ~-1 ~-6 ~6 ~-1 ~6 oak_planks

# Cottage Floor 1 (12x12x6)
# Walls
fill ~-6 ~0 ~-6 ~-6 ~6 ~6 spruce_planks
fill ~6 ~0 ~-6 ~6 ~6 ~6 spruce_planks
fill ~-6 ~0 ~-6 ~6 ~0 ~-6 spruce_planks
fill ~-6 ~0 ~6 ~6 ~6 ~6 spruce_planks

# Windows
fill ~-5 ~2 ~-6 ~-5 ~5 ~-6 glass
fill ~5 ~2 ~-6 ~5 ~5 ~-6 glass
fill ~-5 ~2 ~6 ~-5 ~5 ~6 glass
fill ~5 ~2 ~6 ~5 ~5 ~6 glass

# Door opening
fill ~0 ~0 ~-6 ~0 ~4 ~-6 air

# Interior layout
# Living room (6x6)
fill ~-5 ~0 ~-2 ~0 ~2 ~4 oak_planks
fill ~-5 ~0 ~-2 ~-5 ~2 ~-2 spruce_planks
fill ~0 ~0 ~-2 ~0 ~2 ~-2 spruce_planks
fill ~-5 ~0 ~4 ~0 ~2 ~4 spruce_planks

# Kitchen (4x4)
fill ~1 ~0 ~-2 ~4 ~2 ~2 oak_planks
fill ~1 ~0 ~-2 ~1 ~2 ~-2 spruce_planks
fill ~4 ~0 ~-2 ~4 ~2 ~-2 spruce_planks
fill ~1 ~0 ~2 ~4 ~2 ~2 spruce_planks

# Bedroom (4x4)
fill ~-5 ~0 ~-6 ~-1 ~2 ~-2 oak_planks
fill ~-5 ~0 ~-6 ~-5 ~2 ~-6 spruce_planks
fill ~-1 ~0 ~-6 ~-1 ~2 ~-6 spruce_planks
fill ~-5 ~0 ~-2 ~-1 ~2 ~-2 spruce_planks

# Floor 1 ceiling
fill ~-6 ~6 ~-6 ~6 ~6 ~6 oak_planks

# Cottage Floor 2 - Loft (8x8x4)
# Walls with dormer windows
fill ~-4 ~7 ~-4 ~-4 ~11 ~4 spruce_planks
fill ~4 ~7 ~-4 ~4 ~11 ~4 spruce_planks
fill ~-4 ~7 ~-4 ~4 ~7 ~-4 spruce_planks
fill ~-4 ~7 ~4 ~4 ~11 ~4 spruce_planks

# Dormer windows
fill ~-3 ~8 ~-4 ~-3 ~10 ~-4 glass
fill ~3 ~8 ~-4 ~3 ~10 ~-4 glass
fill ~-3 ~8 ~4 ~-3 ~10 ~4 glass
fill ~3 ~8 ~4 ~3 ~10 ~4 glass

# Loft interior (open space)
fill ~-4 ~7 ~-4 ~4 ~11 ~4 air

# Roof structure
# Roof base (wooden stairs)
fill ~-7 ~12 ~-7 ~7 ~12 ~7 oak_stairs
# Roof peaks
fill ~-5 ~13 ~-5 ~5 ~13 ~5 oak_stairs
fill ~-3 ~14 ~-3 ~3 ~14 ~3 oak_stairs

# Chimney
fill ~2 ~12 ~2 ~2 ~16 ~2 brick

# Interior furnishings
# Living room
setblock ~-4 ~1 ~-1 oak_fence
setblock ~-2 ~1 ~0 oak_fence
setblock ~-3 ~1 ~1 oak_fence
setblock ~-1 ~1 ~2 oak_fence

# Kitchen
setblock ~2 ~1 ~-1 furnace
setblock ~3 ~1 ~0 crafting_table
setblock ~1 ~1 ~1 chest

# Bedroom
setblock ~-4 ~1 ~-5 bed

# Loft bed (second bedroom)
setblock ~0 ~8 ~0 bed

# Fireplace
setblock ~0 ~1 ~-5 cobblestone
setblock ~0 ~2 ~-5 cobblestone
setblock ~0 ~3 ~-5 cobblestone
setblock ~0 ~4 ~-5 air

# Lighting
fill ~-6 ~7 ~-6 ~6 ~7 ~6 torch 2
fill ~-4 ~12 ~-4 ~4 ~12 ~4 torch 2

# Outdoor features
# Front porch
fill ~-2 ~-1 ~-8 ~2 ~-1 ~-6 oak_planks
# Porch roof
fill ~-3 ~0 ~-8 ~3 ~0 ~-6 oak_stairs
# Steps
fill ~-1 ~-1 ~-9 ~1 ~-1 ~-9 stone_stairs

# Garden area
setblock ~-8 ~0 ~0 oak_sapling
setblock ~8 ~0 ~0 oak_sapling
setblock ~0 ~0 ~-8 oak_sapling

# Build completion message
tellraw @a[tag=architect_player] {"rawtext":[
  {"text":"§d§l[Cottage]§r §7Cozy single-family dwelling completed!"},
  {"text":"\n§e§oDimensions: 13x13x15 blocks"},
  {"text":"\n§7Features: Living room, kitchen, 2 bedrooms, porch"},
  {"text":"\n§7Materials: 456 blocks"}
]}