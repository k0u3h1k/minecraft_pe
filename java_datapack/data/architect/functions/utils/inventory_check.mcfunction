# Architect NPC Data Pack - Inventory Check Utility
# Checks player inventory for required materials

# Check for emeralds using clear with return value
execute store result score @s architect_materials run clear @s minecraft:emerald 0

# Check for other common materials
execute store result score @s architect_material run clear @s minecraft:stone 0
