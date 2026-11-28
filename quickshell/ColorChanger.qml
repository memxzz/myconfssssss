import QtQuick 
import QtMultimedia 
ShaderEffect {
    property variant source
    property color from: "green"
    property color to: "transparent"
    property double tolerance: 0.10
    fragmentShader: `
        varying highp vec2 qt_TexCoord0;
        uniform lowp sampler2D source;
        uniform lowp vec4 from;
        uniform lowp vec4 to;
        uniform lowp float tolerance;
        void main(void) {
            lowp vec4 tex = texture2D(source, qt_TexCoord0);
            if (   abs(tex.r - from.r) < tolerance
                && abs(tex.g - from.g) < tolerance
                && abs(tex.b - from.b) < tolerance
            ) {
                gl_FragColor = to;
            } else {
                gl_FragColor = tex;
            }
        }
`
}
