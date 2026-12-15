#クリックの検知
  execute as @e[type=interaction,tag=menu_interaction] at @s if data entity @s attack run return run function yoxo:system/menu/difficulty/click
  execute as @e[type=interaction,tag=menu_interaction] at @s if data entity @s interaction run function yoxo:system/menu/difficulty/click
