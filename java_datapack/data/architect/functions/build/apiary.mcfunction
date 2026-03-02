# Architect NPC Data Pack - Apiary Build Function  
# Bee farm system with automated honey collection - 15x15x14 structure

# Set build status and dimensions
scoreboard players set @s architect_build_type 7
scoreboard players set @s architect_time_left 400

# Check for origin point
execute unless entity @e[tag=architect_origin,distance=..50] run tellraw @s [{"text":"[Architect NPC] ","color":"red","bold":true},{"text":"No build origin set! Hold and drop an emerald first.","color":"white"}]
execute unless entity @e[tag=architect_origin,distance=..50] run return 0

# Set build position at origin
execute at @e[tag=architect_origin,limit=1,sort=nearest] run tp @s ~ ~ ~

# Apiary Foundation
execute at @s run fill ~-6 ~-1 ~-6 ~6 ~-1 ~6 stone

# Main apiary building
# Foundation and walls
execute at @s run fill ~-6 ~0 ~-6 ~6 ~0 ~6 stone
execute at @s run fill ~-6 ~1 ~-6 ~-6 ~6 ~6 spruce_planks
execute at @s run fill ~6 ~1 ~-6 ~6 ~6 ~6 spruce_planks
execute at @s run fill ~-6 ~1 ~-6 ~6 ~1 ~-6 spruce_planks
execute at @s run fill ~-6 ~1 ~6 ~6 ~6 ~6 spruce_planks

# Windows for ventilation
execute at @s run fill ~-5 ~2 ~-6 ~-5 ~5 ~-6 glass
execute at @s run fill ~5 ~2 ~-6 ~5 ~5 ~-6 glass
execute at @s run fill ~-5 ~2 ~6 ~-5 ~5 ~6 glass
execute at @s run fill ~5 ~2 ~6 ~5 ~5 ~6 glass

# Processing room interior
execute at @s run fill ~-5 ~1 ~-5 ~5 ~5 ~5 oak_planks

# Honey extraction equipment
execute at @s run setblock ~-3 ~2 ~-3 crafting_table
execute at @s run setblock ~3 ~2 ~-3 furnace
execute at @s run setblock ~0 ~2 ~-3 chest
execute at @s run setblock ~-3 ~2 ~0 brewing_stand
execute at @s run setblock ~3 ~2 ~0 cauldron

# Storage for bee products
execute at @s run fill ~-4 ~3 ~3 ~-2 ~3 ~4 chest
execute at @s run fill ~2 ~3 ~3 ~4 ~3 ~4 chest

# Floor 1 ceiling
execute at @s run fill ~-6 ~6 ~-6 ~6 ~6 ~6 spruce_planks

# Honey processing floor (Floor 2)
# Upper floor for equipment
execute at @s run fill ~-5 ~7 ~-5 ~5 ~7 ~5 spruce_planks
execute at @s run fill ~-5 ~8 ~-5 ~-5 ~10 ~5 spruce_planks
execute at @s run fill ~5 ~8 ~-5 ~5 ~10 ~5 spruce_planks
execute at @s run fill ~-5 ~8 ~-5 ~5 ~8 ~-5 spruce_planks
execute at @s run fill ~-5 ~8 ~5 ~5 ~10 ~5 spruce_planks

# Equipment room
execute at @s run fill ~-4 ~8 ~-4 ~4 ~9 ~4 oak_planks

# Automation equipment
execute at @s run setblock ~-2 ~9 ~-2 dropper
execute at @s run setblock ~2 ~9 ~-2 dropper
execute at @s run setblock ~-2 ~9 ~2 dropper
execute at @s run setblock ~2 ~9 ~2 dropper

# Bee hive collection system
# Central collection hub
execute at @s run fill ~0 ~8 ~-1 ~0 ~8 ~1 hopper

# Beehive placement areas (8 beehives)
# North side
execute at @s run setblock ~-4 ~2 ~-6 bee_nest
execute at @s run setblock ~4 ~2 ~-6 bee_nest
# East side
execute at @s run setblock ~6 ~2 ~-4 bee_nest
execute at @s run setblock ~6 ~2 ~4 bee_nest
# South side
execute at @s run setblock ~4 ~2 ~6 bee_nest
execute at @s run setblock ~-4 ~2 ~6 bee_nest
# West side
execute at @s run setblock ~-6 ~2 ~4 bee_nest
execute at @s run setblock ~-6 ~2 ~-4 bee_nest

# Automated honey collection system
# Collection hoppers under beehives
execute at @s run setblock ~-4 ~1 ~-6 hopper
execute at @s run setblock ~4 ~1 ~-6 hopper
execute at @s run setblock ~6 ~1 ~-4 hopper
execute at @s run setblock ~6 ~1 ~4 hopper
execute at @s run setblock ~4 ~1 ~6 hopper
execute at @s run setblock ~-4 ~1 ~6 hopper
execute at @s run setblock ~-6 ~1 ~4 hopper
execute at @s run setblock ~-6 ~1 ~-4 hopper

# Central collection system
execute at @s run fill ~-2 ~0 ~-2 ~2 ~0 ~2 stone
execute at @s run setblock ~0 ~1 ~0 hopper

# Flower gardens for bee food
# North garden
execute at @s run fill ~-8 ~1 ~-8 ~8 ~1 ~-6 dandelion
execute at @s run fill ~-8 ~1 ~-5 ~8 ~1 ~-3 poppy
# South garden  
execute at @s run fill ~-8 ~1 ~3 ~8 ~1 ~5 oxeye_daisy
execute at @s run fill ~-8 ~1 ~6 ~8 ~1 ~8 cornflower

# East garden
execute at @s run fill ~6 ~1 ~-8 ~8 ~1 ~8 sunflower
execute at @s run fill ~3 ~1 ~-8 ~5 ~1 ~8 azure_bluet

# West garden
execute at @s run fill ~-8 ~1 ~-8 ~-6 ~1 ~8 lilac
execute at @s run fill ~-5 ~1 ~-8 ~-3 ~1 ~8 rose_bush

# Protective fence around apiary
# North fence
execute at @s run fill ~-7 ~1 ~-7 ~7 ~1 ~-7 oak_fence
# South fence
execute at @s run fill ~-7 ~1 ~7 ~7 ~1 ~7 oak_fence
# East fence
execute at @s run fill ~7 ~1 ~-7 ~7 ~1 ~7 oak_fence
# West fence
execute at @s run fill ~-7 ~1 ~-7 ~-7 ~1 ~7 oak_fence

# Fence gates
execute at @s run setblock ~0 ~1 ~-7 oak_fence_gate
execute at @s run setblock ~0 ~1 ~7 oak_fence_gate
execute at @s run setblock ~7 ~1 ~0 oak_fence_gate
execute at @s run setblock ~-7 ~1 ~0 oak_fence_gate

# Apiary roof
execute at @s run fill ~-7 ~11 ~-7 ~7 ~11 ~7 oak_stairs
execute at @s run fill ~-5 ~12 ~-5 ~5 ~12 ~5 oak_stairs
execute at @s run fill ~-3 ~13 ~-3 ~3 ~13 ~3 oak_stairs

# Chimney for ventilation
execute at @s run fill ~2 ~11 ~2 ~2 ~16 ~2 bricks

# Lighting throughout
execute at @s run fill ~-6 ~3 ~-6 ~6 ~3 ~6 wall_torch

# Apiary signage
execute at @s run setblock ~0 ~7 ~7 oak_wall_sign

# Build completion message
tellraw @s [{"text":""},{"text":"[Apiary] ","color":"gold","bold":true},{"text":"Advanced bee farm system completed!","color":"white"}]
tellraw @s [{"text":"Dimensions: 15x15x14 blocks","color":"yellow","italic":true}]
tellraw @s [{"text":"Features: 8 beehives, automated collection, processing facility","color":"gray"}]
tellraw @s [{"text":"Materials: 723 blocks + flowers","color":"gray"}]

# Increment build count
scoreboard players add @s architect_builds 1
