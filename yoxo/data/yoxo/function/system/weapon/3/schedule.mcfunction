#弾丸でfunction実行
  execute as @e[type=cow,tag=bullet_cow] at @s run function yoxo:system/weapon/3/loop

#弾丸が存在する場合次tickにスケジュール
  execute if entity @e[type=cow,tag=bullet_cow] run schedule function yoxo:system/weapon/3/schedule 1t