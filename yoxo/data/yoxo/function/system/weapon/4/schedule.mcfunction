#弾丸でfunction実行
  execute as @e[type=marker,tag=bullet_blaze] at @s run function yoxo:system/weapon/4/loop

#弾丸が存在する場合次tickにスケジュール
  execute if entity @e[type=marker,tag=bullet_blaze] run schedule function yoxo:system/weapon/4/schedule 1t