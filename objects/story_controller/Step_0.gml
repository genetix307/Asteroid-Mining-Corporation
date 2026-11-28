if room=rm_story_intro and x>1010 {x-=3}

if show_frame<1 {show_frame+=.05}
if wait>0 {wait-=1} //Don't accidentally click on open
var bg_layer=layer_get_id("Background");
var bg_id=layer_background_get_id(bg_layer)

if input_a_anywhere() {
alarm[0]=5	
}

// Intro Scene
if store.story_scene=0 {
    if story_frame>=6 { show_fade+=.025 }
    if show_fade>1 { store.story_scene=1 save_game() room=rm_main_game }

    if story_frame=0 { text_frame="Greetings, employee!\nI'm Evan Dash, trillionaire founder of the Asteroid Mining Corporation and humanity's greatest visionary." }
    if story_frame=1 { text_frame="Our mission is simple, extract the galaxy's resources and deliver shareholder value." }
    if story_frame=2 { text_frame="Asteroids contain unimaginable wealth. Unfortunately, mining them is dangerous and expensive." }
    if story_frame=3 { text_frame="Fortunately, we found a way to reduce costs. We hired you." }
    if story_frame=4 { text_frame="Your job is to destroy asteroids, collect resources, and meet your quotas. Any questions will be deducted from your break." }
    if story_frame=5 { text_frame="Welcome to the team. Remember, here at Asteroid Mining Corporation, the sky isn't the limit. It's a resource deposit." }
    exit
}

if store.story_scene=1 {
    if story_frame>=3 { show_fade+=.025 }
    if show_fade>1 { store.story_scene=2 save_game() room=rm_menu_upgrades }

    if story_frame=0 { text_frame="Hey there, umm... You're doing excellent work out there breaking up those asteroids." }
    if story_frame=1 { text_frame="I wanted to personally tell you congrats on your recent promotion here at the Asteroid Mining Corporation!" }
    if story_frame=2 { text_frame="Keep it up and I'll have a special surprise for you! Say around job level 8. Alright, better get back at it then." }
    exit
}

if store.story_scene=2 {
    if story_frame>=3 { show_fade+=.025 }
    if show_fade>1 { store.story_scene=4 save_game() room=rm_demo_cta }

    if story_frame=0 { text_frame="Look at you, you've come a long ways since your first day here at the company haven't you." }
    if story_frame=1 { text_frame="I've seen your hard work and diligence, and I think it is about time we do something to truly recognize the effort you've put in to help grow my business." }
    if story_frame=2 { text_frame="A pizza party!! Go ahead, take an extra hour for lunch and we'll have some fresh pizzas delivered up to your ship. You earned it!" }
    exit
}

if store.story_scene=3 {
    if story_frame>=3 { show_fade+=.025 }
    if show_fade>1 { store.story_scene=3 save_game() room=rm_menu_upgrades }

    if story_frame=0 { text_frame="You're doing great work out there, I can see you've got a bright future here at the Asteroid Mining Corporation!" }
    if story_frame=1 { text_frame="Anyways, it's that time of the year again for all employees to complete their corporate management reviews." }
    if story_frame=2 { text_frame="I know you already love your job, but care to leave a review and tell others about it some?" }
    exit
}





