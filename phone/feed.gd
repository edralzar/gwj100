extends MarginContainer

@onready var blockPostButton : TextureButton = $VBoxContainer/HBoxContainer2/blockPostButton
@onready var likePostButton : TextureButton = $VBoxContainer/HBoxContainer2/likePostButton
@onready var postRichText : RichTextLabel = $VBoxContainer/MarginContainer/postRichText

const social_media_posts = {
	"ClosedAI is so awesome: for a kindergarten project my son's school asked me to state 3 things I'm proud of about my son, I asked ClosedAI and it delivered so fast!": true,
	"Can AI make me grilled cheese? No? Then its USELESS": false,
	"At first I was concerned when tap water at home became brown, but apparently it's just supplements for taste. yummy!": true,
	"if I'm understanding the sales pitch for AI, it is: There's an outside chance we will create an evil machine god that kills us all. But if it works, the good news is you'll all be fired and we'll own all your stuff": false,
	"today is a great day: our family-run independent bookshop established 1919 has been acquired by ClosedAI Corp. They assure us the future of books is very hot!":true
}

var current_index = 0
var default_text = "There is no new posts for you to check at the moment"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	update_text()
	
func update_text() -> void:
	if (current_index >= social_media_posts.size()):
		postRichText.text = default_text
		likePostButton.hide()
		blockPostButton.hide()
		return
	postRichText.text = social_media_posts.keys()[current_index]
	return


func _on_block_post_button_pressed() -> void:
	if (social_media_posts.get(social_media_posts.keys()[current_index],false)):
		# good, the user blocked a pro AI post
		GameManager.change_bar(-50)
	else:
		GameManager.change_bar(100)
	common_button_clicked()


func _on_like_post_button_pressed() -> void:
	if (social_media_posts.get(social_media_posts.keys()[current_index],true)):
		#bad, user liked a pro AI post
		GameManager.change_bar(100)
	else:
		GameManager.change_bar(-50)
	common_button_clicked()

func common_button_clicked() -> void:
	current_index = current_index + 1
	update_text()
