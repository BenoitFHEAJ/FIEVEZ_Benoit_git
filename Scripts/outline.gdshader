shader_type canvas_item;

uniform bool outline_enabled = false;
uniform vec4 outline_color : source_color = vec4(1.0, 0.8, 0.0, 1.0);
uniform float outline_width = 2.0;

void fragment() {
    vec4 base = texture(TEXTURE, UV);

    if (outline_enabled && base.a < 0.1) {
        vec2 size = TEXTURE_PIXEL_SIZE * outline_width;
        float alpha = 0.0;

        alpha = max(alpha, texture(TEXTURE, UV + vec2(size.x, 0.0)).a);
        alpha = max(alpha, texture(TEXTURE, UV - vec2(size.x, 0.0)).a);
        alpha = max(alpha, texture(TEXTURE, UV + vec2(0.0, size.y)).a);
        alpha = max(alpha, texture(TEXTURE, UV - vec2(0.0, size.y)).a);
        alpha = max(alpha, texture(TEXTURE, UV + size).a);
        alpha = max(alpha, texture(TEXTURE, UV - size).a);
        alpha = max(alpha, texture(TEXTURE, UV + vec2(size.x, -size.y)).a);
        alpha = max(alpha, texture(TEXTURE, UV + vec2(-size.x, size.y)).a);

        if (alpha > 0.1) {
            COLOR = outline_color;
        }
    } else {
        COLOR = base;
    }
}