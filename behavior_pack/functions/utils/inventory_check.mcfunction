# Architect NPC Behavior Pack - Inventory Check Utility
# Checks player inventory for required materials efficiently

# Check for specific materials needed for builds
execute as @a[tag=check_inventory] at @s run function architect:check_basic_materials

# Count emeralds (primary currency)
execute as @a[tag=check_inventory] at @s run scoreboard players set @s architect_materials 0
execute as @a[tag=check_inventory] at @s run execute if entity @s[hasitem=slot.inventory 0:emerald] run scoreboard players add @s architect_materials 1

# Count stones for foundation
execute as @a[tag=check_inventory] at @s run execute if entity @s[hasitem=slot.inventory 1:stone] run scoreboard players add @s architect_materials 1

# Count wood materials
execute as @a[tag=check_inventory] at @s run execute if entity @s[hasitem=slot.inventory 2:oak_planks] run scoreboard players add @s architect_materials 1

# Count cobblestone
execute as @a[tag=check_inventory] at @s run execute if entity @s[hasitem=slot.inventory 3:cobblestone] run scoreboard players add @s architect_materials 1

# Count glass for windows
execute as @a[tag=check_inventory] at @s run execute if entity @s[hasitem=slot.inventory 4:glass] run scoreboard players add @s architect_materials 1

# Check for rare materials
execute as @a[tag=check_inventory] at @s run execute if entity @s[hasitem=slot.inventory 5:quartz_block] run scoreboard players add @s architect_materials 5

# Store inventory status
execute as @a[tag=check_inventory] at @s run scoreboard players operation @s architect_material = @s architect_materials

# Clear check tags
tag @a remove check_inventory