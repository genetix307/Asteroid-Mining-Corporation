audio_play_sound(sfx_click,1,false)
effect_btn()

if room=rm_menu_promotion {
if store.job_level=2 {room=rm_story_default exit}
if store.job_level=8 {room=rm_story_default exit}
if store.job_level=12 {room=rm_story_default exit}
}
//if store.total_runs=5 and store.show_rating=0 {store.show_rating=1 room=rm_menu_rating} else {room = rm_shop}
room=rm_menu_upgrades

save_game()