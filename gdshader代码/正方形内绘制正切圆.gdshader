shader_type canvas_item;

uniform vec4 color:hint_color;

void fragment() {
    // 内切圆：圆心在正中心，半径为0.5（UV坐标系下从中心到边的距离）
    vec2 center = vec2(0.5, 0.5);
    float radius = 0.5;
    
    // 计算当前像素到中心的距离
    float dist = distance(UV, center);
    
    // 用step生成硬边缘的圆（抗锯齿版本见下方注释）
    float circle_mask = step(dist, radius);
    
    // 输出颜色，例如红色圆
    COLOR = color * circle_mask;
    
    // 圆外完全透明
    COLOR.a = circle_mask;
}