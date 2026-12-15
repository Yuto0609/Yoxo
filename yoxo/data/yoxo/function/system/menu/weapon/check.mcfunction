#クリックの検知
  execute as @e[type=interaction,tag=menu_weapon] at @s if data entity @s attack run return run function yoxo:system/menu/weapon/click
  execute as @e[type=interaction,tag=menu_weapon] at @s if data entity @s interaction run function yoxo:system/menu/weapon/click

#視線先の検知
  execute as @a at @s run function yoxo:system/menu/weapon/look