#弾丸でfunction実行
  execute as @e[type=item_display,tag=bullet_disc] at @s run function yoxo:system/weapon/7/loop

#弾丸が存在する場合次tickにスケジュール
  execute if entity @e[type=item_display,tag=bullet_disc] run schedule function yoxo:system/weapon/7/schedule 1t