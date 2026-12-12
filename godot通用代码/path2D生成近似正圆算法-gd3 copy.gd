# 基于正多面体的近似圆形的顶点生成算法

extends Path2D

export var radius: float = 1.0 # 半径
export var num_sides: int = 32 # 边数

func _ready():
	# 计算等分角度 
	# TAU = 6.283185 圆常量，单位圆的周长，单位为弧度。相当于 PI * 2，即 360 度的旋转值。
	var angle_step = TAU / num_sides
	for i in range(num_sides):
		var angle = i * angle_step
		var vertex = Vector2(
			radius * cos(angle),
			radius * sin(angle)
		)
		self.curve.add_point(vertex)
