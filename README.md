![Noxanubis](docs/banniere.png)

# Noxanubis

Jeu 2D en vue de dessus réalisé avec **Godot 4.6** et **GDScript**.
On y suit Zéphyra, dont l’expérience en laboratoire est interrompue par la visite d’un mystérieux inconnu, Aziel Ricus.

## Personnages

| Zéphyra | Aziel Ricus |
| :---: | :---: |
| <img src="docs/zephyra.png" width="128" alt="Zéphyra en pixel art"> | <img src="docs/aziel.png" width="128" alt="Aziel Ricus en pixel art"> |

## Fonctionnalités

- Exploration de plusieurs lieux (laboratoire, réception, couloirs, hôpital, ville)
- Dialogues scénarisés, avec portraits selon l’humeur et mise en scène des personnages
- Journal de quête et tutoriel
- Sauvegardes sur plusieurs emplacements, avec sauvegarde automatique
- Menu principal, paramètres, crédits et gestion de l’audio

## Commandes (clavier AZERTY)

| Action | Touches |
| --- | --- |
| Se déplacer | Z, Q, S, D ou flèches |
| Courir | A ou Maj |
| Interagir | E |
| Menu / pause | X |

## Lancer le jeu

1. Installer [Godot 4.6](https://godotengine.org/).
2. Cloner le dépôt.
3. Importer `Game_Jam_godot/project.godot` dans Godot, puis appuyer sur F5.

## Architecture

```mermaid
flowchart LR
    M[Menu principal] --> S[Scènes des lieux]
    S --> D[Dialogue Manager]
    S --> G[Global : progression et quêtes]
    G --> F[(Sauvegardes user://)]
    S --> A[AudioManager]
```

`Global`, `DialogueManager` et `AudioManager` sont des *autoloads* : ils restent disponibles d’une scène à l’autre.

## Organisation

```text
Game_Jam_godot/
├── characters/    personnages
├── Tile Maps/     lieux et zones d’interaction
├── ui-ux/         menus, sauvegardes, tutoriel
├── global/        état du jeu et sauvegardes
├── autoload/      gestion de l’audio
└── intro.dialogue scénario d’introduction
```

## Crédits

- [Dialogue Manager](https://github.com/nathanhoad/godot_dialogue_manager), par Nathan Hoad
- Arrière-plan du menu : CraftPix.net![Noxanubis](docs/banniere.png)

# Noxanubis

Jeu narratif et d’aventure en pixel art, réalisé avec **Godot 4.6** et **GDScript** pour la game jam *Pixels-en-Provence*.

**[Jouer sur itch.io](https://tsnm28.itch.io/noxanubis)** (navigateur, Windows et Linux)

## Synopsis

Les eaux du monde sont contaminées et l’humanité s’éteint. Seule survit la cité de **Calystria**, où règne **Ecolyne**, géant du textile écoresponsable dont les recherches secrètes sont à l’origine du poison.

**Zéphyra**, chercheuse de 25 ans, a participé à sa création. Après la mort de sa meilleure amie, elle se retourne contre ceux qu’elle servait pour arrêter la contamination.

Face à elle, **Aziel**, haut responsable de l’État, est chargé de garder le secret.

## L’univers

| Territoire | Description |
| --- | --- |
| Calystria | Cité technologique et quartiers corporatistes |
| Cyclanes | Région industrielle rongée par les déchets chimiques |
| Nexaris | Mégapole sous surveillance |

**Thèmes :** corruption, culpabilité et rédemption, justice, mensonge institutionnel, sacrifice.

## Le lien avec Aix-en-Provence

Aix est connue pour ses eaux thermales et ses fontaines. Le jeu parle de la pollution de l’eau, notamment par la teinture textile, et place une fontaine face à l’entreprise Ecolyne.

## Personnages

| Zéphyra | Aziel Ricus |
| :---: | :---: |
| <img src="docs/zephyra.png" width="128" alt="Zéphyra en pixel art"> | <img src="docs/aziel.png" width="128" alt="Aziel Ricus en pixel art"> |

## Fonctionnalités

- Exploration de plusieurs lieux (laboratoire, réception, couloirs, hôpital, ville)
- Dialogues scénarisés, avec portraits selon l’humeur et mise en scène des personnages
- Journal de quête et tutoriel
- Sauvegardes sur plusieurs emplacements, avec sauvegarde automatique
- Menu principal, paramètres, crédits et gestion de l’audio

## Commandes (clavier AZERTY)

| Action | Touches |
| --- | --- |
| Se déplacer | Z, Q, S, D ou flèches |
| Courir | A ou Maj |
| Interagir | E |
| Menu / pause | X |

## Lancer le jeu

1. Installer [Godot 4.6](https://godotengine.org/).
2. Cloner le dépôt.
3. Importer `Game_Jam_godot/project.godot` dans Godot, puis appuyer sur F5.

## Architecture

```mermaid
flowchart LR
    M[Menu principal] --> S[Scènes des lieux]
    S --> D[Dialogue Manager]
    S --> G[Global : progression et quêtes]
    G --> F[(Sauvegardes user://)]
    S --> A[AudioManager]
```

`Global`, `DialogueManager` et `AudioManager` sont des *autoloads* : ils restent disponibles d’une scène à l’autre.

## Organisation

```text
Game_Jam_godot/
├── characters/    personnages
├── Tile Maps/     lieux et zones d’interaction
├── ui-ux/         menus, sauvegardes, tutoriel
├── global/        état du jeu et sauvegardes
├── autoload/      gestion de l’audio
└── intro.dialogue scénario d’introduction
```

## Crédits

- Développement assisté par IA pour une partie du code
- [Dialogue Manager](https://github.com/nathanhoad/godot_dialogue_manager), par Nathan Hoad
- Arrière-plan du menu : CraftPix.net

## Équipe

Ikram Aouad, Imen Ben Ghada, Yasmine Djebir, Tasnim Sebri.
