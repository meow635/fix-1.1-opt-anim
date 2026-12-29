# Раз в 10 тиков обновляем боссбар (в Cooperative Mode счёт у всех игроков одинаковый)
scoreboard players set #timer bacap_hud 0
execute store result bossbar bacap_coop:progress value run scoreboard players get #completed bacap_hud
bossbar set bacap_coop:progress players @a
bossbar set bacap_coop:progress name [{"text":"Выполнено ","color":"gold"},{"score":{"name":"#completed","objective":"bacap_hud"},"color":"aqua"},{"text":" из ","color":"gray"},{"score":{"name":"#total","objective":"bacap_hud"},"color":"gray"}]
