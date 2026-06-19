shader_type canvas_item;

uniform vec4 shadow_color : source_color = vec4(0.0, 0.0, 0.0, 1.0);
uniform float blur_size = 3.0;
uniform vec2 shadow_offset = vec2(2.0, 2.0);

void fragment() {
    vec4 col = texture(TEXTURE, UV);
    
    vec4 shadow = vec4(0.0);
    float total = 0.0;
    
    for (float x = -blur_size; x <= blur_size; x++) {
        for (float y = -blur_size; y <= blur_size; y++) {
            vec2 offset = (shadow_offset + vec2(x, y)) * TEXTURE_PIXEL_SIZE;
            float a = texture(TEXTURE, UV - offset).a;
            shadow += vec4(shadow_color.rgb, a * shadow_color.a);
            total += 1.0;
        }
    }
    
    shadow /= total;
    
    COLOR = mix(shadow, col, col.a);
}ize