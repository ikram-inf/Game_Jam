extends Button

@onready var portrait_joueur: TextureRect = $PortraitJoueur
@onready var label_nom_slot: Label = $LabelNomSlot
@onready var label_duree: Label = $LabelDuree
@onready var label_date: Label = $LabelDate

func remplir(donnees: Dictionary) -> void:
	label_nom_slot.text = donnees.get("nom_affiche", "")
	label_date.text = donnees.get("date_affichee", "")
	label_duree.text = donnees.get("duree_affichee", "")

	var chemin_portrait = "res://images/portraits/joueur.png"
	if ResourceLoader.exists(chemin_portrait):
		portrait_joueur.texture = load(chemin_portrait)
