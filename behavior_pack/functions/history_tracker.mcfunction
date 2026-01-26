# Architect NPC Behavior Pack - History Tracker System
# Tracks build history with timestamps and analytics

# Record build completion
execute as @a at @s run function architect:record_build_completion

# Store build timestamp
execute as @a at @s run scoreboard players operation @s architect_builds = @s architect_player

# Display last 5 builds to player
execute as @a[tag=show_history] at @s run function architect:display_build_history

# Clear build history
execute as @a[tag=clear_history] at @s run function architect:clear_build_history

# Build statistics
execute as @a[tag=build_stats] at @s run function architect:show_build_statistics

# Export build data
execute as @a[tag=export_data] at @s run function architect:export_build_data