func draw()
    gfx.clear()
    gfx.translate(CX, CY)

    func circle(R)
        var points = []
        for angle in [0;math.TAU;.02] do
            var r = R + SIZE / 5 * math.noise(
                math.cos(angle),
                math.sin(angle),
                elapsedTime/10)
            points.push(math.cos(angle) * r)
            points.push(math.sin(angle) * r)        
        end
        gfx.strokeSize(math.map(R, 0, W/5, .5, 7))
        gfx.polygon(points)
    end

    for w in [0;50;3[ do
        circle(w*10)
    end

    gfx.resetTransform()
end
