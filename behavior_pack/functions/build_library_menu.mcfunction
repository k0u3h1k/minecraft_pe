# Architect NPC Behavior Pack - Build Library Menu
# Displays all available structures organized by category

# Clear any existing menu tags
tag @a remove menu_build_library
tag @a remove menu_settings  
tag @a remove menu_history
tag @a remove menu_help
tag @a remove menu_back
tag @a remove structure_selected

# Main menu display
execute as @a at @e[tag=architect_npc,limit=1,sort=nearest] run tellraw @s {"rawtext":[
  {"text":"§a§l=== ARCHITECT NPC BUILD LIBRARY ===§r"},
  {"text":"\n§7Select a structure category:"},
  {"text":"\n§e[1] §bResidential Buildings"},
  {"text":"\n§e[2] §dAgricultural Structures"},  
  {"text":"\n§e[3] §cIndustrial & Utility"},
  {"text":"\n§e[4] §6Decorative & Community"},
  {"text":"\n§e[5] §5Game Mechanics"},
  {"text":"\n§e[6] §7Settings & Options"},
  {"text":"\n§e[7] §8Build History"},
  {"text":"\n§e[8] §9Help & Controls"},
  {"text":"\n§7§oClick buttons or use number keys 1-8"}
]}

# Set up number key triggers for menu selection
execute as @a run tag @s add menu_selection_pending

# Store current menu state
scoreboard players set @a architect_menu_state 0