print(time())
print(date.now())

func draw()
    gfx.clear()

    var d = date.now()

    do
        gfx.noStroke()
        gfx.fill(
            math.map(d.millisecond, 0, 999, 1, 0))
            
        gfx.circle(CX, CY, 
            math.map(d.millisecond, 0, 999, 1, 100))
    end

    gfx.rectMode("center")
    gfx.rect(15, CY, 10,
            math.map(d.millisecond, 0, 1000, 0, math.map(d.second, 0, 60, 0, 100)))
    gfx.rect(25, CY, 10,
            math.map(d.second, 0, 59, 0, 100))
    gfx.rect(35, CY, 10,
            math.map(d.minute, 0, 59, 0, 100))
    
    gfx.fill(palette.BLUE)        
    gfx.circle(CX, CY, 
        math.map(d.second, 0, 60, 0, 100))

    gfx.textMode("center", "center")
    gfx.text(
        "{d.hour:02d}:{d.minute:02d}:{d.second:02d}",
        CX, CY-32)
        
    gfx.text(
        "{d.day}/{d.month}/{d.year}",
        CX, CY+32)
end
