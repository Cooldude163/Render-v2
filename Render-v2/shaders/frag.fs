//
//  frag.fs
//  Render-v2
//
//  Created by Oscar  on 8/4/2026.
//

#version 330 core
out vec4 FragColor;

in vec2 texCoord;

uniform sampler2D texture1;
uniform sampler2D texture2;
uniform float     mixAmount;

void main()
{
    FragColor = mix(texture(texture1, vec2(1.0 - texCoord.x, texCoord.y)), texture(texture2, texCoord), 0.5);
}
