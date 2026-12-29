# Один раз за мир: пересчитать счётчики достижений всех онлайн-игроков
# (учитывает прогресс, полученный до установки BCAP, например ванильные достижения старого мира)
scoreboard players set #score_done bacap_hud 1
function blazeandcave:config/update_score
