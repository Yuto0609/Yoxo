
#title & playsound
  execute if score @s GameTick matches -160 run title @s times 0t 60t 10t
  execute if score @s GameTick matches -160 run title @s title ""
  execute if score @s GameTick matches -160 run title @s subtitle ""
  execute if score @s GameTick matches -160 run title @s actionbar ""
  execute if score @s GameTick matches -160 run data modify storage shooting: title set value {"text":"射"}
  execute if score @s GameTick matches -160 run playsound block.lever.click master @s[x=0] ~ ~ ~ 1 1
  execute if score @s GameTick matches -158 run data modify storage shooting: title.text set value "射的"
  execute if score @s GameTick matches -158 run playsound block.lever.click master @s[x=0] ~ ~ ~ 1 1
  execute if score @s GameTick matches -156 run data modify storage shooting: title.text set value "射的ゲ"
  execute if score @s GameTick matches -156 run playsound block.lever.click master @s[x=0] ~ ~ ~ 1 1
  execute if score @s GameTick matches -154 run data modify storage shooting: title.text set value "射的ゲー"
  execute if score @s GameTick matches -154 run playsound block.lever.click master @s[x=0] ~ ~ ~ 1 1
  execute if score @s GameTick matches -152 run data modify storage shooting: title.text set value "射的ゲーム"
  execute if score @s GameTick matches -152 run playsound block.lever.click master @s[x=0] ~ ~ ~ 1 1
  execute if score @s GameTick matches -150 run title @s subtitle {"text":"情報科学専門学校 マインクラフト部","color": "green","bold": true}
  execute if score @s GameTick matches -150 run playsound entity.player.levelup master @s[x=0] ~ ~ ~ 1 2
  execute if score @s GameTick matches -160..-150 run title @s title {"storage": "shooting:", "nbt": "title","interpret": true,"color":"gold","bold": true}

#カウントダウン
  execute if score @s GameTick matches -100 run title @s subtitle ""
  execute if score @s GameTick matches -100 run title @s title {"text":"5","color": "gold","bold":true}
  execute if score @s GameTick matches -100 run playsound block.beacon.power_select master @s[x=0] ~ ~ ~ 1 2
  execute if score @s GameTick matches -80 run title @s title {"text":"4","color": "gold","bold":true}
  execute if score @s GameTick matches -80 run playsound block.beacon.power_select master @s[x=0] ~ ~ ~ 1 2
  execute if score @s GameTick matches -60 run title @s title {"text":"3","color": "gold","bold":true}
  execute if score @s GameTick matches -60 run playsound block.beacon.power_select master @s[x=0] ~ ~ ~ 1 2
  execute if score @s GameTick matches -40 run title @s title {"text":"2","color": "gold","bold":true}
  execute if score @s GameTick matches -40 run playsound block.beacon.power_select master @s[x=0] ~ ~ ~ 1 2
  execute if score @s GameTick matches -20 run title @s title {"text":"1","color": "gold","bold":true}
  execute if score @s GameTick matches -20 run playsound block.beacon.power_select master @s[x=0] ~ ~ ~ 1 2
  execute if score @s GameTick matches 0 run title @s title {"text":"スタート！！","color": "gold","bold":true}
  execute if score @s GameTick matches 0 run playsound entity.wither.spawn master @s[x=0]

#ボスバー
  execute if score @s GameTick matches 0 run bossbar add shooting_time "残り時間" 
  execute if score @s GameTick matches 0 if score @s Difficulty matches 1..4 run bossbar set shooting_time color green
  execute if score @s GameTick matches 0 if score @s Difficulty matches 1..4 run bossbar set shooting_time players @a
  execute if score @s GameTick matches 0 store result bossbar shooting_time max run scoreboard players get #EndTick GameTick
  execute if score @s GameTick matches 0 store result bossbar shooting_time value run scoreboard players get #EndTick GameTick
  execute if score @s GameTick matches 0.. if score @s GameTick <= #EndTick GameTick run scoreboard players operation # GameTick = @s GameTick
  execute if score @s GameTick matches 0.. if score @s GameTick <= #EndTick GameTick run scoreboard players operation # Num = #EndTick GameTick
  execute if score @s GameTick matches 0.. if score @s GameTick <= #EndTick GameTick run scoreboard players operation # Num -= # GameTick
  execute if score @s GameTick matches 0.. if score @s GameTick <= #EndTick GameTick store result bossbar shooting_time value run scoreboard players get # Num

#武器の付与
  execute store result storage shooting: weapon_id int 1 run scoreboard players get @s WeaponID
  execute if score @s GameTick matches 0 run function yoxo:system/give_weapon with storage shooting:

#開始時の配置
  execute if score @s GameTick matches 0 run function yoxo:system/target/start

#的の召喚
  execute if score @s GameTick matches 1.. if score @s GameTick < #EndTick GameTick if score @s Difficulty matches 1..4 run scoreboard players operation # GameTick = @s GameTick
  execute if score @s GameTick matches 1.. if score @s GameTick < #EndTick GameTick if score @s Difficulty matches 1..4 run scoreboard players operation # GameTick %= #20 Num
  execute if score @s GameTick matches 1.. if score @s GameTick < #EndTick GameTick if score @s Difficulty matches 1..4 if score # GameTick matches 0 run function yoxo:system/target/summon

#Demo的の召喚
  execute if score @s GameTick matches 1.. if score @s Difficulty matches 5 run scoreboard players operation # GameTick = @s GameTick
  execute if score @s GameTick matches 1.. if score @s Difficulty matches 5 run scoreboard players operation # GameTick %= #20 Num
  execute if score @s GameTick matches 1.. if score @s Difficulty matches 5 if score # GameTick matches 0 run function yoxo:system/target/summon

#Lunatic、Demo専用処理
  #tick毎
    execute if score @s GameTick matches 1.. if score @s GameTick < #EndTick GameTick if score @s Difficulty matches 4 run function yoxo:system/lunatic
    execute if score @s GameTick matches 1.. if score @s Difficulty matches 5 run function yoxo:system/lunatic
  #1秒毎
    execute if score @s GameTick matches 1.. if score @s GameTick < #EndTick GameTick if score @s Difficulty matches 4 if score # GameTick matches 0 run function yoxo:system/lunatic_1sec
    execute if score @s GameTick matches 1.. if score @s Difficulty matches 5 if score # GameTick matches 0 run function yoxo:system/lunatic_1sec

#命中判定
  execute if score @s GameTick matches 0.. if score @s GameTick <= #EndTick GameTick if score @s Difficulty matches 1..4 run tag @s add me
  execute if score @s GameTick matches 0.. if score @s GameTick <= #EndTick GameTick if score @s Difficulty matches 1..4 as @e[distance=..128,tag=target] if data entity @s {HurtTime:9s} at @s run function yoxo:system/target/hit
  execute if score @s GameTick matches 0.. if score @s GameTick <= #EndTick GameTick if score @s Difficulty matches 1..4 run tag @s remove me

#Demo命中判定
  execute if score @s GameTick matches 0.. if score @s Difficulty matches 5 run tag @s add me
  execute if score @s GameTick matches 0.. if score @s Difficulty matches 5 as @e[distance=..128,tag=target] if data entity @s {HurtTime:9s} at @s run function yoxo:system/target/hit
  execute if score @s GameTick matches 0.. if score @s Difficulty matches 5 run tag @s remove me

#スコア表示
  execute if score @s GameTick matches 40.. if score @s GameTick < #EndTick GameTick if score @s Difficulty matches 1..4 run title @s title ""
  execute if score @s GameTick matches 1.. if score @s GameTick < #EndTick GameTick if score @s Difficulty matches 1..4 run title @s subtitle [{"text":"スコア: ","color": "gray","bold": true},{"score": {"name": "@s","objective": "Score"},"color": "gray","bold": true}]

#Demoスコア表示
  execute if score @s GameTick matches 40.. if score @s Difficulty matches 5 run title @s title ""
  execute if score @s GameTick matches 1.. if score @s Difficulty matches 5 run title @s subtitle [{"text":"スコア: ","color": "gray","bold": true},{"score": {"name": "@s","objective": "Score"},"color": "gray","bold": true}]


#ポイント表示ディスプレイ
  scoreboard players add @e[type=text_display,tag=point_display,distance=..128] LivesTick 1
  execute as @e[type=text_display,tag=point_display,distance=..128] at @s if score @s LivesTick matches 1..20 run tp @s ~ ~0.1 ~
  execute as @e[type=text_display,tag=point_display,distance=..128] if score @s LivesTick matches 20.. run kill @s

#刺さった矢の削除
  execute if score @s GameTick matches 0.. if score @s GameTick <= #EndTick GameTick run kill @e[type=arrow,nbt={inGround:1b}]

#落下時TP
  execute as @s[y=-22,dy=2] run tp @s 23.5 -18.0 128.5 0 0

#tickスコア加算
  scoreboard players operation # GameTick = #EndTick GameTick
  scoreboard players operation # GameTick += #60 Num
  execute if score @s GameTick < # GameTick run scoreboard players add @s GameTick 1
  execute if score @s GameTick >= #EndTick GameTick if score @s Difficulty matches 5 run scoreboard players set @s GameTick 1

#終了処理
  execute if score @s GameTick = #EndTick GameTick if score @s Difficulty matches 1..4 run function yoxo:system/end
  execute if score @s GameTick = # GameTick if score @s Difficulty matches 1..4 run function yoxo:system/actual_end

#Demo終了処理
  execute if score @s Difficulty matches 5 if score @s Score matches 1.. run function yoxo:system/end
  execute if score @s Difficulty matches 5 if score @s Score matches 1.. run function yoxo:system/actual_end