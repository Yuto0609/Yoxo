#スコア加算
  scoreboard players add @p[tag=me,distance=..128] Score 1

#ヒット時演出
  particle minecraft:firework ~ ~1 ~ 0 0 0 0.5 50 force
  summon text_display ~ ~2 ~ {Tags:["point_display"],text:{"text":"+1","color": "#00c20a","bold": true},alignment:"center",billboard:"center",background:0,transformation:[16f,0f,0f,0f,0f,16f,0f,0f,0f,0f,16f,0f,0f,0f,0f,1f],teleport_duration:1}
  execute at @p[tag=me,distance=..128] run playsound entity.experience_orb.pickup master @a[x=0]

#ターゲットのキル
  tp @s 0 0 0
  kill @s