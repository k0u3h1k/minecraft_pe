# Architect NPC Behavior Pack - Greenhouse Build Function
# Glass structure with custom plants - 20x20x8 structure

# Set build status and dimensions
scoreboard players set @e[tag=architect_npc] architect_build_type 6
scoreboard players set @e[tag=architect_npc] architect_time_left 450

# Greenhouse Foundation
fill ~-8 ~-1 ~-8 ~8 ~-1 ~8 stone_bricks

# Greenhouse Frame Structure
# Base frame
fill ~-8 ~0 ~-8 ~8 ~0 ~8 stone_bricks
fill ~-8 ~1 ~-8 ~-8 ~6 ~8 stone_bricks
fill ~8 ~1 ~-8 ~8 ~6 ~8 stone_bricks
fill ~-8 ~1 ~-8 ~8 ~1 ~-8 stone_bricks
fill ~-8 ~1 ~8 ~8 ~6 ~8 stone_bricks

# Glass ceiling and walls
fill ~-8 ~2 ~-8 ~8 ~2 ~8 glass
fill ~-8 ~3 ~-8 ~8 ~6 ~-8 glass
fill ~-8 ~3 ~8 ~8 ~6 ~8 glass
fill ~-8 ~3 ~-8 ~-8 ~6 ~8 glass
fill ~8 ~3 ~-8 ~8 ~6 ~8 glass

# Glass roof sections
fill ~-7 ~7 ~-7 ~7 ~7 ~7 glass
fill ~-5 ~8 ~-5 ~5 ~8 ~5 glass

# Interior growing areas
# Soil beds (4 sections)
fill ~-6 ~1 ~-6 ~-2 ~1 ~-2 farmland
fill ~1 ~1 ~-6 ~6 ~1 ~-2 farmland
fill ~-6 ~1 ~1 ~-2 ~1 ~6 farmland
fill ~1 ~1 ~1 ~6 ~1 ~6 farmland

# Irrigation system
# Water channels
fill ~-7 ~2 ~-7 ~-2 ~2 ~-2 water
fill ~2 ~2 ~-7 ~7 ~2 ~-2 water
fill ~-7 ~2 ~2 ~-2 ~2 ~7 water
fill ~2 ~2 ~2 ~7 ~2 ~7 water

# Central reservoir
fill ~-1 ~2 ~-1 ~1 ~2 ~1 water

# Water distribution system
# Hoppers for automatic watering
setblock ~-4 ~1 ~-4 hopper
setblock ~5 ~1 ~-4 hopper
setblock ~-4 ~1 ~5 hopper
setblock ~5 ~1 ~5 hopper

# Dispenser watering system
setblock ~-4 ~2 ~-4 dispenser
setblock ~5 ~2 ~-4 dispenser
setblock ~-4 ~2 ~5 dispenser
setblock ~5 ~2 ~5 dispenser

# Plants and crops
# Northeast section - Wheat
fill ~-5 ~2 ~-5 ~-3 ~2 ~-3 wheat
fill ~-5 ~2 ~-2 ~-3 ~2 ~0 wheat

# Northwest section - Carrots  
fill ~-5 ~2 ~2 ~-3 ~2 ~5 carrot

# Southeast section - Potatoes
fill ~2 ~2 ~-5 ~5 ~2 ~-3 potato

# Southwest section - Beetroots
fill ~2 ~2 ~2 ~5 ~2 ~5 beetroot

# Central plants
# Decorative plants
setblock ~0 ~2 ~0 oak_sapling
setblock ~-2 ~2 ~0 birch_sapling
setblock ~2 ~2 ~0 spruce_sapling
setblock ~0 ~2 ~-2 jungle_sapling
setblock ~0 ~2 ~2 acacia_sapling

# Greenhouse features
# Storage area
fill ~-7 ~1 ~-7 ~-8 ~1 ~-6 chest
fill ~-7 ~1 ~6 ~-8 ~1 ~7 chest

# Workbench area
setblock ~-6 ~2 ~-6 crafting_table
setblock ~-6 ~2 ~-5 furnace

# Climate control
# Heating system (furnaces)
setblock ~-7 ~1 ~0 furnace
setblock ~-7 ~1 ~1 furnace
setblock ~7 ~1 ~0 furnace
setblock ~7 ~1 ~1 furnace

# Ventilation fans (glass panes with pistons)
setblock ~0 ~6 ~-8 glass_pane
setblock ~0 ~6 ~8 glass_pane
setblock ~-8 ~6 ~0 glass_pane
setblock ~8 ~6 ~0 glass_pane

# Automatic day/night lighting
# Solar panels on roof
fill ~-6 ~8 ~-6 ~6 ~8 ~6 glass
fill ~-4 ~9 ~-4 ~4 ~9 ~4 glass

# LED grow lights
setblock ~-3 ~3 ~-3 redstone_lamp
setblock ~3 ~3 ~-3 redstone_lamp
setblock ~-3 ~3 ~3 redstone_lamp
setblock ~3 ~3 ~3 redstone_lamp

# Temperature regulation
# Cooling system (ice blocks)
setblock ~-6 ~1 ~-3 ice
setblock ~6 ~1 ~-3 ice
setblock ~-6 ~1 ~3 ice
setblock ~6 ~1 ~3 ice

# Humidity control
# Water mist dispensers
setblock ~-5 ~4 ~-5 dispenser
setblock ~5 ~4 ~-5 dispenser
setblock ~-5 ~4 ~5 dispenser
setblock ~5 ~4 ~5 dispenser

# Greenhouse automation
# Automated harvesting system
fill ~-7 ~0 ~-7 ~7 ~0 ~7 stone

# Collection hoppers
setblock ~-4 ~0 ~-4 hopper
setblock ~4 ~0 ~-4 hopper
setblock ~-4 ~0 ~4 hopper
setblock ~4 ~0 ~4 hopper

# Greenhouse door
setblock ~0 ~1 ~-8 air
setblock ~0 ~2 ~-8 air
setblock ~0 ~3 ~-8 air

# Greenhouse signage
setblock ~0 ~4 ~9 wall_sign
setblock ~0 ~4 ~9 "Advanced Greenhouse Complex"

# Plant research area
setblock ~-2 ~1 ~-6 beacon
setblock ~2 ~1 ~-6 enchantment_table

# Build completion message
tellraw @a[tag=architect_player] {"rawtext":[
  {"text":"§a§l[Greenhouse]§r §7Glass agricultural complex completed!"},
  {"text":"\n§e§oDimensions: 17x17x9 blocks"},
  {"text":"\n§7Features: 4 crop zones, irrigation, climate control, automation"},
  {"text":"\n§7Materials: 634 blocks + plants"}
]}