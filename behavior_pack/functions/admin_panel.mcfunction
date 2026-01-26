# Architect NPC Behavior Pack - Admin Control Panel
# Administrative commands for testing and management

# Rapid building without animation (testing mode)
execute as @a[tag=admin_rapid_build] at @s run function architect:enable_rapid_build_mode

# Toggle structure previews on/off
execute as @a[tag=admin_toggle_preview] at @s run function architect:toggle_preview_mode

# Adjust global animation speed
execute as @a[tag=admin_speed_multiplier] at @s run function architect:adjust_animation_speed

# Enable/disable specific structures
execute as @a[tag=admin_toggle_structure] at @s run function architect:toggle_structure_availability

# Clear all NPCs command
execute as @a[tag=admin_clear_npcs] at @s run function architect:clear_all_architect_npcs

# Debug mode for troubleshooting
execute as @a[tag=admin_debug_mode] at @s run function architect:enable_debug_logging

# Performance monitoring
execute as @a[tag=admin_performance] at @s run function architect:show_performance_metrics

# Reset all player data
execute as @a[tag=admin_reset_players] at @s run function architect:reset_player_data

# Generate test scenarios
execute as @a[tag=admin_test_scenario] at @s run function architect:generate_test_builds

# Emergency shutdown
execute as @a[tag=admin_emergency_stop] at @s run function architect:emergency_stop_all_builds