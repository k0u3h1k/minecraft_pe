# Architect NPC Behavior Pack - Skyscraper Build Function
# Modern tall apartment building - 20x20x50 structure

# Set build status and dimensions
scoreboard players set @e[tag=architect_npc] architect_build_type 5
scoreboard players set @e[tag=architect_npc] architect_time_left 2400

# Skyscraper Foundation (Reinforced concrete)
fill ~-8 ~-1 ~-8 ~8 ~-1 ~8 concrete

# Skyscraper Base Floor (Floor 1 - 18x18x6)
# Foundation and lower walls
fill ~-8 ~0 ~-8 ~8 ~0 ~8 concrete
fill ~-8 ~1 ~-8 ~-8 ~8 ~8 concrete
fill ~8 ~1 ~-8 ~8 ~8 ~8 concrete
fill ~-8 ~1 ~-8 ~8 ~1 ~-8 concrete
fill ~-8 ~1 ~8 ~8 ~8 ~8 concrete

# Glass windows throughout
fill ~-7 ~2 ~-8 ~-7 ~7 ~-8 glass
fill ~7 ~2 ~-8 ~7 ~7 ~-8 glass
fill ~-7 ~2 ~8 ~-7 ~7 ~8 glass
fill ~7 ~2 ~8 ~7 ~7 ~8 glass

# Lobby interior
fill ~-6 ~1 ~-6 ~6 ~5 ~6 oak_planks
# Reception desk
setblock ~0 ~2 ~-6 stone_slab
# Elevator shaft
fill ~-2 ~1 ~-2 ~2 ~5 ~2 air
# Stairwell
fill ~-7 ~1 ~-6 ~-8 ~5 ~6 air

# Floor 1 ceiling
fill ~-8 ~8 ~-8 ~8 ~8 ~8 concrete

# Skyscraper Floors 2-10 (Standard apartment floors - 15x15x4 each)
# Repeat floor pattern 9 times (floors 2-10)
# Floor 2
fill ~-6 ~9 ~-6 ~6 ~9 ~6 concrete
fill ~-6 ~10 ~-6 ~-6 ~13 ~6 concrete
fill ~6 ~10 ~-6 ~6 ~13 ~6 concrete
fill ~-6 ~10 ~-6 ~6 ~10 ~-6 concrete
fill ~-6 ~10 ~6 ~6 ~13 ~6 concrete

# Apartment units (3 per floor)
# Unit A
fill ~-5 ~10 ~-5 ~-1 ~12 ~1 oak_planks
# Unit B  
fill ~-5 ~10 ~-2 ~-1 ~12 ~2 oak_planks
# Unit C
fill ~1 ~10 ~-5 ~5 ~12 ~1 oak_planks

# Floor 2 ceiling
fill ~-6 ~13 ~-6 ~6 ~13 ~6 concrete

# Repeat for floors 3-10 with slight variations
# Floor 3 (similar to floor 2)
fill ~-6 ~14 ~-6 ~6 ~14 ~6 concrete
fill ~-6 ~15 ~-6 ~-6 ~18 ~6 concrete
fill ~6 ~15 ~-6 ~6 ~18 ~6 concrete
fill ~-6 ~15 ~-6 ~6 ~15 ~-6 concrete
fill ~-6 ~15 ~6 ~6 ~18 ~6 concrete

# Units with different layouts
fill ~-5 ~15 ~-5 ~-1 ~17 ~1 oak_planks
fill ~1 ~15 ~-5 ~5 ~17 ~1 oak_planks
fill ~-3 ~15 ~2 ~3 ~17 ~5 oak_planks

fill ~-6 ~18 ~-6 ~6 ~18 ~6 concrete

# Continue pattern for floors 4-10...
# Floor 4
fill ~-6 ~19 ~-6 ~6 ~19 ~6 concrete
fill ~-6 ~20 ~-6 ~-6 ~23 ~6 concrete
fill ~6 ~20 ~-6 ~6 ~23 ~6 concrete
fill ~-6 ~20 ~-6 ~6 ~20 ~-6 concrete
fill ~-6 ~20 ~6 ~6 ~23 ~6 concrete
fill ~-5 ~20 ~-5 ~-1 ~22 ~1 oak_planks
fill ~1 ~20 ~-5 ~5 ~22 ~1 oak_planks
fill ~-3 ~20 ~2 ~3 ~22 ~5 oak_planks
fill ~-6 ~23 ~-6 ~6 ~23 ~6 concrete

# Floors 5-9 (standard repeat)
execute as @e[tag=architect_npc,tag=building_active] at @s run function architect:build_standard_floors

# Penthouse Floor (Floor 11 - 12x12x8)
fill ~-5 ~39 ~-5 ~5 ~39 ~5 concrete
fill ~-5 ~40 ~-5 ~-5 ~47 ~5 concrete
fill ~5 ~40 ~-5 ~5 ~47 ~5 concrete
fill ~-5 ~40 ~-5 ~5 ~40 ~-5 concrete
fill ~-5 ~40 ~5 ~5 ~47 ~5 concrete

# Large penthouse windows
fill ~-4 ~41 ~-5 ~-4 ~46 ~-5 glass
fill ~4 ~41 ~-5 ~4 ~46 ~-5 glass
fill ~-4 ~41 ~5 ~-4 ~46 ~5 glass
fill ~4 ~41 ~5 ~4 ~46 ~5 glass

# Penthouse interior
fill ~-4 ~40 ~-4 ~4 ~46 ~4 oak_planks
setblock ~0 ~41 ~0 bed
setblock ~-2 ~41 ~-2 crafting_table
setblock ~2 ~41 ~-2 chest
setblock ~-2 ~41 ~2 furnace

# Penthouse ceiling
fill ~-5 ~47 ~-5 ~5 ~47 ~5 concrete

# Rooftop Features
# Rooftop garden
fill ~-6 ~48 ~-6 ~6 ~48 ~6 grass
# Rooftop building (mechanical room)
fill ~-3 ~49 ~-3 ~3 ~49 ~3 concrete
fill ~-3 ~50 ~-3 ~-3 ~52 ~3 concrete
fill ~3 ~50 ~-3 ~3 ~52 ~3 concrete
fill ~-3 ~50 ~-3 ~3 ~50 ~-3 concrete
fill ~-3 ~50 ~3 ~3 ~52 ~3 concrete
# Rooftop helipad
fill ~-8 ~48 ~-8 ~8 ~48 ~8 concrete

# Building utilities
# Elevator shafts (multiple)
fill ~-7 ~1 ~-7 ~-5 ~47 ~-5 air
fill ~5 ~1 ~-7 ~7 ~47 ~-5 air
fill ~-7 ~1 ~5 ~-5 ~47 ~7 air
fill ~5 ~1 ~5 ~7 ~47 ~7 air

# Fire escapes
fill ~-9 ~1 ~-8 ~-8 ~47 ~8 ladder
fill ~8 ~1 ~-8 ~9 ~47 ~8 ladder

# Building lighting
fill ~-8 ~3 ~-8 ~8 ~3 ~8 torch 2
fill ~-8 ~9 ~-8 ~8 ~9 ~8 torch 2
fill ~-8 ~15 ~-8 ~8 ~15 ~8 torch 2
fill ~-8 ~21 ~-8 ~8 ~21 ~8 torch 2
fill ~-8 ~27 ~-8 ~8 ~27 ~8 torch 2
fill ~-8 ~33 ~-8 ~8 ~33 ~8 torch 2
fill ~-8 ~39 ~-8 ~8 ~39 ~8 torch 2
fill ~-8 ~45 ~-8 ~8 ~45 ~8 torch 2

# Building signage
setblock ~0 ~8 ~9 wall_sign
setblock ~0 ~8 ~9 "Modern Apartments - Floors 1-11"

# Parking garage (basement)
fill ~-10 ~-2 ~-10 ~10 ~-2 ~10 concrete
fill ~-10 ~-3 ~-10 ~10 ~-3 ~10 concrete
fill ~-10 ~-4 ~-10 ~10 ~-4 ~10 concrete

# Parking spaces
fill ~-9 ~-3 ~-9 ~-7 ~-3 ~-7 concrete
fill ~-5 ~-3 ~-9 ~-3 ~-3 ~-7 concrete
fill ~-1 ~-3 ~-9 ~1 ~-3 ~-7 concrete

# Build completion message
tellraw @a[tag=architect_player] {"rawtext":[
  {"text":"§3§l[Skyscraper]§r §7Modern apartment building completed!"},
  {"text":"\n§e§oDimensions: 18x18x48 blocks"},
  {"text":"\n§7Features: 11 floors, 30+ apartments, lobby, penthouse, rooftop"},
  {"text":"\n§7Materials: 2,847 blocks"}
]}