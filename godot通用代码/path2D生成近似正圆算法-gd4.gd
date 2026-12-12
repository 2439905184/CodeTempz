extends Path2D

# 可调整的参数
@export var radius: float = 1.0  # 圆的半径
@export var num_sides: int = 32   # 正多边形的边数（点数），越多越圆

func _ready() -> void:
	var curve = Curve2D.new()  # 创建一个新的曲线对象
	
	# 计算等分角度
	var angle_step = TAU / num_sides  # TAU 是 Godot 中 2*PI 的常量
	
	# 循环生成每个顶点并添加到曲线中
	for i in range(num_sides):
		var angle = i * angle_step
		var vertex = Vector2(
			radius * cos(angle),
			radius * sin(angle)
		)
		curve.add_point(vertex)
	
	# 将生成的曲线设置给 Path2D 节点
	self.curve = curve
	
	# （可选）确保曲线是闭合的
	# 在 Godot 4 中，最后一个点会自动连接回第一个点，无需额外操作。
