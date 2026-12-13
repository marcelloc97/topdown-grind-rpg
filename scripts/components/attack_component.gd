## Este componente deve usar um RangeComponent para detectar inimigos
## que entram no range determinado.
##
## Quando o primeiro inimigo da lista é identificado, ele deve rotacionar
## o nó pai para onde a direção que o inimigo está.
##
## Depois que estiver na visão do nó pai (talvez um ArcSensor), ele começa
## a atacar o inimigo. Tem o auto-attack, que só de andar ele já bate,
## mas também terá o modo manual, onde poderá executar combos para causar
## mais dano aos inimigos.
class_name AttackComponent extends Node

var _targets: Array[CharacterBody3D] = []

@export var attack_speed := 1.0 ## must link with stats component (each 1 point of attack speed increases 0.1 of this attack speed)
@export var turn_speed := 30.0
