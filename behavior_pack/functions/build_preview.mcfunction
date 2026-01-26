# Architect NPC Behavior Pack - Build Preview System
# Shows structure dimensions, materials, and build time estimates

# Display structure preview for selected building
execute as @a[tag=preview_build] at @s run function architect:show_structure_preview

# Show dimensions and material costs
execute as @a[tag=preview_build] at @s run function architect:display_build_dimensions

# Calculate estimated build time based on structure complexity
execute as @a[tag=preview_build] at @s run function architect:calculate_build_time

# Display confirmation dialog
execute as @a[tag=preview_build] at @s run function architect:show_confirmation_dialog

# Handle preview cancellation
execute as @a[tag=cancel_preview] at @s run function architect:cancel_preview_action

# Preview specific structures
execute as @a[tag=preview_mansion] at @s run function architect:preview_mansion_details
execute as @a[tag=preview_townhouse] at @s run function architect:preview_townhouse_details
execute as @a[tag=preview_cottage] at @s run function architect:preview_cottage_details
execute as @a[tag=preview_skyscraper] at @s run function architect:preview_skyscraper_details
execute as @a[tag=preview_farm] at @s run function architect:preview_farm_details