//
//  vertex.vs
//  Render-v2
//
//  Created by Oscar  on 8/4/2026.
//

#version 330 core
layout (location = 0) in vec3 aPos;
layout (location = 1) in vec2 aTexCoords;

uniform mat4 model;
uniform mat4 view;
uniform mat4 projection;

out vec3 vertexColor;
out vec2 texCoord;
void main()
{
    gl_Position = projection * view * model * vec4(aPos, 1.0);
    texCoord   = aTexCoords * 2;
}
