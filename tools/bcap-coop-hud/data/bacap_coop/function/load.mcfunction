# BCAP Coop HUD: инициализация при загрузке мира или /reload
scoreboard objectives add bacap_hud dummy
scoreboard players set #timer bacap_hud 0
scoreboard players set #total bacap_hud 1243
scoreboard players set #synced bacap_hud 0

bossbar remove bacap_coop:progress
bossbar add bacap_coop:progress "Выполнено 0 из 1243"
bossbar set bacap_coop:progress color blue
bossbar set bacap_coop:progress style notched_20
execute store result bossbar bacap_coop:progress max run scoreboard players get #total bacap_hud
bossbar set bacap_coop:progress value 0
bossbar set bacap_coop:progress players @a
