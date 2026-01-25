# Architect NPC Behavior Pack - Material Cost System
# Validates player inventory for required materials before building

# Get player's current inventory counts for required materials
execute as @a[tag=checking_materials] at @s run function architect:check_player_inventory

# Check nearby chests for additional materials
execute as @a[tag=checking_materials] at @s run function architect:check_nearby_chests

# Calculate total materials available (inventory + chests)
execute as @a[tag=checking_materials] at @s run function architect:calculate_total_materials

# Compare against required materials for selected structure
execute as @a[tag=checking_materials] at @s run function architect:compare_materials_needed

# Display material cost breakdown to player
execute as @a[tag=checking_materials] at @s run function architect:display_material_cost

# Handle insufficient materials scenario
execute as @a[tag=materials_insufficient] at @s run function architect:handle_insufficient_materials

# Grant materials from chests if auto-collect is enabled
execute as @a[tag=auto_collect_enabled] at @s run function architect:auto_collect_materials

# Confirm materials are sufficient and proceed to build
execute as @a[tag=materials_sufficient] at @s run function architect:proceed_with_build