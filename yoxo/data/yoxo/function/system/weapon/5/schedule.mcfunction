#弾丸でfunction実行
  execute as @e[type=sheep,tag=bullet_sheep] at @s run function yoxo:system/weapon/5/loop

#弾丸が存在する場合次tickにスケジュール
  execute if entity @e[type=sheep,tag=bullet_sheep] run schedule function yoxo:system/weapon/5/schedule 1t