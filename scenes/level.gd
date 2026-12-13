extends Node

#each unit will be 40 pixels? 
@export var level_hight:int = 200
@export var level_width:int = 200 
@export var unit_size:int = Global.unitSize
var leftBoundry:int
var rightBoundry:int
var topBoundry:int
var bottomBoundry:int

@export var baisc_resource:PackedScene
var resource_density:int = Global.resource_density

#list of all resource node locations 
var resList:Array[Vector2i]
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if !multiplayer.is_server():
		return
	leftBoundry = -level_width/2 * unit_size
	rightBoundry = level_width/2 * unit_size
	topBoundry = -level_hight/2 * unit_size
	bottomBoundry = level_hight/2 * unit_size
	addResources()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func add_basic_resource(row:int, col:int) -> void:
	var x_pix = leftBoundry + col * unit_size
	var y_pix = topBoundry + row * unit_size
	var resourceInstance = baisc_resource.instantiate()
	var resourcePosition = Vector2(x_pix, y_pix)
	add_child(resourceInstance, true)
	resourceInstance.global_position = resourcePosition

func addResources() ->void:
	for i in range(level_hight):
		for j in range(level_width):
			if i == 0: 
				add_basic_resource(i,j)
				continue
			if i == level_hight - 1:
				add_basic_resource(i,j)
				continue
			if j == 0:
				add_basic_resource(i,j)
				continue
			if j == level_width - 1:
				add_basic_resource(i,j)
				continue
			var dis_var = randi_range(0,resource_density)
			if dis_var == 0:
				if resList.find(Vector2(i,j)) != -1:
					continue
				add_basic_resource(i,j)
				var tempList = getAreaVectors(i,j, 0)
				for k in tempList:
					resList.append(k)

func getAreaVectors(row:int, col:int, radius: int) -> Array[Vector2i]:
	var vecList:Array[Vector2i]
	for i in range(radius * 2 + 1):
		for j in range(radius * 2 + 1):
			vecList.append(Vector2i(row + i - radius, col + j - radius))
	return vecList
	 
	
	
	
