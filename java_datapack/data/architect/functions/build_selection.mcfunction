# Architect NPC Data Pack - Build Selection Handler
# Routes build selection to appropriate build function

# Reset trigger
scoreboard players operation @s architect_build_type = @s architect_build

# Reset trigger
scoreboard players set @s architect_build 0

# Route to appropriate build function based on selection
execute if score @s architect_build_type matches 1 run function architect:build/mansion
execute if score @s architect_build_type matches 2 run function architect:build/townhouse
execute if score @s architect_build_type matches 3 run function architect:build/cottage
execute if score @s architect_build_type matches 4 run function architect:build/skyscraper
execute if score @s architect_build_type matches 5 run function architect:build/farm
execute if score @s architect_build_type matches 6 run function architect:build/greenhouse
execute if score @s architect_build_type matches 7 run function architect:build/apiary
execute if score @s architect_build_type matches 8 run function architect:build/livestock_pen
execute if score @s architect_build_type matches 9 run function architect:dialog/build_library_page2
execute if score @s architect_build_type matches 10 run function architect:build/xp_grinder
execute if score @s architect_build_type matches 11 run function architect:build/smeltery
execute if score @s architect_build_type matches 12 run function architect:build/storage_unit
execute if score @s architect_build_type matches 13 run function architect:build/brewery
execute if score @s architect_build_type matches 14 run function architect:build/village_ext
execute if score @s architect_build_type matches 15 run function architect:build/fountain
execute if score @s architect_build_type matches 16 run function architect:build/tower
execute if score @s architect_build_type matches 17 run function architect:build/dock
execute if score @s architect_build_type matches 18 run function architect:build/enchanting_room
execute if score @s architect_build_type matches 19 run function architect:build/nether_portal_hub

# Menu navigation
execute if score @s architect_menu matches 1 run function architect:dialog/build_library
execute if score @s architect_menu matches 2 run function architect:dialog/build_library
execute if score @s architect_menu matches 9 run function architect:dialog/build_library_page2
execute if score @s architect_menu matches 0 run function architect:dialog/main_menu

# Reset menu trigger
scoreboard players set @s architect_menu 0
