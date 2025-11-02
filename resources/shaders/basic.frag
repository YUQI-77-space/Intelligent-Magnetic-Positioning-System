#version 330 core
in vec3 fragNormal;
in vec3 fragPosition;

uniform vec3 color;
uniform vec3 lightPos;

out vec4 fragColor;

void main() {
    vec3 lightDir = normalize(lightPos - fragPosition);
    float diff = max(dot(normalize(fragNormal), lightDir), 0.0);
    vec3 diffuse = diff * vec3(1.0, 1.0, 1.0);
    vec3 ambient = 0.3 * vec3(1.0, 1.0, 1.0);
    fragColor = vec4((ambient + diffuse) * color, 1.0);
}
