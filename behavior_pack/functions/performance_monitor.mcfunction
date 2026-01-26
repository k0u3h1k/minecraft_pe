# Architect NPC Behavior Pack - Performance Monitor
# Tracks system performance and optimizes operations

# Monitor command execution time
execute as @a run function architect:check_execution_performance

# Optimize for large structures
execute as @e[tag=architect_npc,tag=large_structure] at @s run function architect:optimize_large_builds

# Memory management for complex builds
execute as @e[tag=architect_npc,tag=building_active] at @s run function architect:memory_optimization

# Performance alerts
execute as @a[tag=performance_warning] at @s run function architect:show_performance_alert

# Auto-optimization settings
execute as @a run function architect:auto_optimize_settings

# Performance statistics
execute as @a[tag=show_perf_stats] at @s run function architect:display_performance_stats