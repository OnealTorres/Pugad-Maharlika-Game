extends Control


const intro = {
	"story1": ["Diego Silang was born in Aringay, La Union, on December 16, 1730. When the British attacked Manila in 1762, Diego Silang demanded that the Spaniards abolish polo (forced labor) and the tribute. His demands were denied and he was imprisoned by the alcalde mayor. Upon his release, he organized a troop and on December 14, 1762, he was able to expel the alcalde mayor. He made Vigan his capital and was undefeated in Ilocos, Pangasinan, and Cagayan. When the British heard of Diego Silang, they befriended him and gave him presents to get his cooperation and help against Simon De Anda. The ever cunning Spanish authorities was so alarmed by the prospective alliance between Silang and the British troops, devised a plan to silence Diego. The friars convinced Manuel Vicos, a Spanish mestizo who was Diegos's friend to do the unthinkable - betray his friend in the name of Catholicism and loyalty to Spain. On May 28, 1763, Vicos, together with Pedro Becbec paid Diego a friendly visit in his house and shot dead the unsuspecting rebel leader.","Duka, C. (2008). Struggle for freedom. Rex Bookstore Inc. ISBN 978-971-235-045-0. Retrieved from https://books.google.com/books?id=4wk8yqCEmJUC (p. 103)"]
	,"story2":["Maria Josefa Gabriela Silang was born on March 19, 1731 in Santa, Ilocos Sur. She was the widow of Diego Silang. When her husband was assassinated, she took over the leadership of the revolt in llocos. With the help of Nicolas Carino, Diego's uncle, Gabriela was able to drive away the government forces from Santa. But in the subsequent skirmishes with the combined Filipino and Spanish troops, she was forced to retreat to Abra, riding a fast horse. Gabriela led her troops towards Vigan, but she was driven back. She fled again to Abra, where she was captured. On September 20, 1763, she and about 100 Gabriela Silang followers were executed. Incidentally, Gabriela Silang came to be known as the 'Joan of Arc of the Ilocandia'","Duka, C. (2008). Struggle for freedom. Rex Bookstore Inc. ISBN 978-971-235-045-0. Retrieved from https://books.google.com/books?id=4wk8yqCEmJUC (p. 104)"]
}

onready var narration_btn = $NinePatchRect/btnnarration
var is_playing = false

func _ready():
	GlobalSoundEffects.reset_playing_intro()
	if Tracker.get_current_story() == "story1":
		$NinePatchRect/RichTextLabel.text = intro[Tracker.get_current_story()][0]
		$NinePatchRect/TextureRect2/lblreference.text = intro[Tracker.get_current_story()][1]
		$NinePatchRect/lbltitle.text = "Deigo Silang"
		$AnimatedSprite.animation = "diego_idle"
	
	elif Tracker.get_current_story() == "story2":
		$NinePatchRect/RichTextLabel.text = intro[Tracker.get_current_story()][0]
		$NinePatchRect/TextureRect2/lblreference.text = intro[Tracker.get_current_story()][1]
		$NinePatchRect/lbltitle.text = "Garbiela Silang"
		$AnimatedSprite.animation = "gabriela_idle"
		

func _on_btnenter_pressed():
	GlobalSoundEffects.sfx_play('click')
	GlobalSoundEffects._on_GlobalSoundEffects_finished()
	get_tree().change_scene("res://scenes/diego world/Deigo-World.tscn")


func _on_btnclose_pressed():
	GlobalSoundEffects.sfx_play('click')
	GlobalSoundEffects._on_GlobalSoundEffects_finished()
	get_tree().change_scene("res://interface/History.tscn")
	
func _on_btnreset_pressed():
	GlobalSoundEffects.sfx_play('click')
	is_playing = true
	
	if Tracker.get_current_story() == "story1":
		GlobalSoundEffects.sfx_play("diego_introduction")
		
	elif Tracker.get_current_story() == "story2":
		GlobalSoundEffects.sfx_play("gabriela_introduction")
		
	$NinePatchRect/TextureRect3/btnplay.pressed = true
	$NinePatchRect/TextureRect3/lblplay.text = "Pause"
		


func _on_btnplay_pressed():
	GlobalSoundEffects.sfx_play('click')
	if not is_playing:
		is_playing = true  # If the button is toggled ON
		$NinePatchRect/TextureRect3/lblplay.text = "Pause"
		if Tracker.get_current_story() == "story1":
			if GlobalSoundEffects.is_playing_intro():
				GlobalSoundEffects.resume()
			else:
				GlobalSoundEffects.sfx_play("diego_introduction")
		elif Tracker.get_current_story() == "story2":
			if GlobalSoundEffects.is_playing_intro():
				GlobalSoundEffects.resume()
			else:
				GlobalSoundEffects.sfx_play("gabriela_introduction")
	else:
		is_playing = false
		GlobalSoundEffects.pause()
		$NinePatchRect/TextureRect3/lblplay.text = "Play"

