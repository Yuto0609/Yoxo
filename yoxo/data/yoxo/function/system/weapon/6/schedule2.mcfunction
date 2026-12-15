#アイテムでfunction実行
  execute as @e[type=item,tag=bomb_pumpkin] at @s run function yoxo:system/weapon/6/loop2

#アイテムが存在する場合次tickにスケジュール
  execute if entity @e[type=item,tag=bomb_pumpkin] run schedule function yoxo:system/weapon/6/schedule2 1t