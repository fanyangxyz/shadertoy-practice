vec2 N22(vec2 p) {
    vec3 a = fract(p.xyx * vec3(123.34, 234.34, 345.65));
    a += dot(a, a + 34.45);
    return fract(vec2 (a.x * a.y, a.y * a.z));
}

void mainImage( out vec4 fragColor, in vec2 fragCoord )
{
    vec2 uv = (2. * fragCoord - iResolution.xy) / iResolution.y;
    
    float t = iTime;
    
    float minDist = 100.;
    
    // float cellIndex = 0.;
    
    // for (float i = 0.; i < 50.; i++) {
    //    vec2 n = N22(vec2(i));
    //    vec2 p = sin(n*t);
    //    
    //    float d = length(uv - p);
    //
    //    if (d < minDist) {
    //        minDist = d;
    //        cellIndex = i;
    //    }
    // }
    
    // vec3 col = vec3(cellIndex/50.);
    
    uv *= 10.;
    vec2 gv = fract(uv) - .5;
    vec2 id = floor(uv);
    // col.rg = id * .1;
    vec2 cid = vec2(0.);
    
    for (float y = -1.; y <= 1.; y++) {
        for (float x = -1.; x <= 1.; x++) {
            vec2 offs = vec2(x, y);
            
            vec2 n = N22(id + offs);
            vec2 p = offs + sin(n*t) * .5;
        
            float d = length(gv - p);
            
            if (d < minDist) {
                minDist = d;
                cid = id + offs;
            }
        }
    }
            
    vec3 col = vec3(minDist);
    // col.rg = cid * .1;
    fragColor = vec4(col, 1.0);

}