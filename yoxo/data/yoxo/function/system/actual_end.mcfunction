#演出
  playsound entity.firework_rocket.twinkle master @s[x=0]
  title @s title [{"text":"スコア ","color": "gold","bold": true},{"score": {"name": "@s","objective": "Score"},"color": "green","bold": true}]
  tellraw @s [{"text":"スコア ","color": "gold","bold": true},{"score": {"name": "@s","objective": "Score"},"color": "green","bold": true}]

#位置リセット
  tp @s 23.5 -18.0 128.5 0 0

#看板設置
  function yoxo:system/set_sign

#時刻リセット
  time set day

#タグ削除
  tag @s remove ingame

#スコアリセット
  scoreboard players reset @s Score