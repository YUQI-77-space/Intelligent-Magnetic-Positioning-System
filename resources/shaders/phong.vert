#version 330 core
in vec3 vertexPosition;
in vec3 vertexNormal;

uniform mat4 projectionMatrix;
uniform mat4 viewMatrix;
uniform mat4 modelMatrix;

out vec3 fragPosition;
out vec3 fragNormal;

void main()
{
    vec4 worldPosition = modelMatrix * vec4(vertexPosition, 1.0);
    fragPosition = worldPosition.xyz;
    fragNormal = mat3(transpose(inverse(modelMatrix))) * vertexNormal;
    
    gl_Position = projectionMatrix * viewMatrix * worldPosition;
} 