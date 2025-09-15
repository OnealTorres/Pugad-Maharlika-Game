extends Control

export var character_name = ""
export(String, "Joyful", "Cool", "Cold", "Love", "Broken","Prideful","Friendly","Impressed", "Kid", "Greedy", "Custom", "Diego_Quest", "Gabriela_Quest", "Church", "NPC Quest 1", "Spaniards") var mood = "Joyful"
export  (Array, String) var custom_message_list = []

var messages = {
"Joyful" : [
	"Hey there, friend! How are you?", 
	"It's so fun here!", 
	"La la la la...", 
	"Haha, that was funny!", 
	"Hey! Come join us!"
], 
"Cool": [
	"I'm here to help everyone!", 
	"I love my home!", 
	"I want to be a hero someday!", 
	"Just ask, and I'll be there for you!"
], 
"Cold": [
	"What do you want?", 
	"Please, leave me alone.", 
	"I'm not really interested...", 
	"I don't think I know you, sorry!", 
	"I have to keep going, no matter what."
], 
"Love": [
	"I wish you were here with me.", 
	"That person is special to me.", 
	"I'd do anything for them!", 
	"My heart beats for someone very dear."
], 
"Broken": [
	"I just want to go home...", 
	"Where are you?", 
	"Do you know where I can find some love?", 
	"Oh, I miss you so much...", 
	"Paumanhin, nakita mo ba ang mahal ko?",  
	"I feel like I'm not on their mind anymore."
], 
"Prideful": [
	"I'm the best at this!", 
	"You? What do you want?", 
	"Want to see all the cool things I've done?", 
	"No one is smarter than me!"
], 
"Friendly": [
	"Hi there! How are you?", 
	"Can I get to know you?", 
	"Welcome!", 
	"I'm so happy to meet you!", 
	"How's it going?", 
	"Hola, amigo!", 
	"How can I help you today?"
],
"Impressed": [
	"Great job! Keep it up!", 
	"Wow, you look strong!", 
	"You're doing amazing things!"
],
"Kid": [
	"What’s up?", 
	"Hi there!", 
	"Mano po... (a respectful greeting)", 
	"Do you have some candy?", 
	"Let’s play!", 
	"Have you seen my mom?", 
	"Skibidi bop!"
],
"Greedy": [
	"Looks like I won again!", 
	"I’m going to be so rich!", 
	"Hey, that’s mine!", 
	"Haha, you’ll never beat me!"
],
"Church": [
	"Purihin ang Panginoon!", 
	"Nawa'y gabayan tayo ng Diyos.", 
	"Peace be with you.", 
	"Give praise to God.", 
	"Orar a Dios!", 
	"Come, let's pray to the Lord.", 
	"Dios los bendiga a todos!"
],
"Diego_Quest": [
	"Hi there! I heard something interesting!",
	"Should we keep asking for more help?",
	"I have an important message for you!",
	"We’re ready to lend a hand!",
	"We found out something new!",
	"This is a secret, okay?",
	"Welcome, Back!"
],
"Gabriela_Quest": [
	"We should seek help with the Tinguans",		
	"You cannot let emotions drive you",
	"We’re ready to lend a hand!",
	"We got this Gabriela!",
	"Keep Vigilance?",
	"Welcome, Back!"
],
"NPC Quest 1": [
	"I heard someone stood up to the bad guys!", 
	"I want to see what happens!", 
	"They say some brave folks did it!", 
	"Do you think we can help too?", 
	"Wow, I hope I get to meet those heroes!", 
	"Maybe I’ll grow up to be as brave as them!", 
	"Let’s be brave, just like them!", 
	"Do you know what happened after the fight?", 
	"I wonder if they’ll need more help..."
],
"Spaniards": [
	"Move along! It’s God’s will!", 
	"By the Church’s command, listen up!", 
	"Give what is owed to the Church!", 
	"You must obey for your salvation!", 
	"Work hard, God expects it!", 
	"Loyalty to the Church is a must!", 
	"No slacking! God sees all!", 
	"Follow the Church’s laws, or face judgment!", 
	"Keep order! It’s what God wants!"
]



}

var allmsg = []

func _ready():
	randomize()
	var formatted_name = name_formatter(get_parent().name)
	$VBoxContainer/name.text = formatted_name + " :"
	visible = false
	
	
	if mood != "Custom":
		allmsg = messages.get(mood)
	
	else:
		allmsg = custom_message_list

func _pop_up():

	var random_index = randi() % allmsg.size()
	$VBoxContainer/msg.text = allmsg[random_index]
	$AnimationPlayer.play("pop up")

func _pop_out():
	$AnimationPlayer.play("pop out")
	
func _set_character_name(name):
	$VBoxContainer/name.text = name+" :"

func _set_mood(npc_mood):
	allmsg = messages.get(npc_mood)
	
	if visible:
		_pop_up()
		
	# Removes the number on the node
func name_formatter(input_string: String) -> String:
	var result_string = ""
	for i in input_string:
		if not i.is_valid_integer():
			result_string += i
	return result_string

