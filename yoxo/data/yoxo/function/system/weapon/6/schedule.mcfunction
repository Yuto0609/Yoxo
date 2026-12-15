#弾丸でfunction実行
  execute as @e[type=marker,tag=bullet_pumpkin] at @s run function yoxo:system/weapon/6/loop

#弾丸が存在する場合次tickにスケジュール
  execute if entity @e[type=marker,tag=bullet_pumpkin] run schedule function yoxo:system/weapon/6/schedule 1t