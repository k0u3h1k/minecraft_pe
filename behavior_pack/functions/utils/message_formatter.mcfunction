# Architect NPC Behavior Pack - Message Formatter Utility
# Formats all messages with consistent styling and colors

# Format success messages
execute as @a[tag=format_success] at @s run tellraw @s {"rawtext":[{"text":"§a§l[SUCCESS]§r §7"}]}

# Format error messages  
execute as @a[tag=format_error] at @s run tellraw @s {"rawtext":[{"text":"§c§l[ERROR]§r §7"}]}

# Format warning messages
execute as @a[tag=format_warning] at @s run tellraw @s {"rawtext":[{"text":"§e§l[WARNING]§r §7"}]}

# Format info messages
execute as @a[tag=format_info] at @s run tellraw @s {"rawtext":[{"text":"§b§l[INFO]§r §7"}]}

# Format NPC status messages
execute as @a[tag=format_npc_status] at @s run tellraw @s {"rawtext":[{"text":"§6§l[NPC]§r §7"}]}

# Format build progress messages
execute as @a[tag=format_progress] at @s run tellraw @s {"rawtext":[{"text":"§d§l[PROGRESS]§r §7"}]}

# Clear all formatting tags
tag @a remove format_success
tag @a remove format_error
tag @a remove format_warning
tag @a remove format_info
tag @a remove format_npc_status
tag @a remove format_progress