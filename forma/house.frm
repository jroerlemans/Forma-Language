define house {
  pos: random

  Rectangle base {
    width: 40
    height: 30
    pos: parent.pos
  }

  Triangle roof {
    point1: base.topleft
    point2: base.topright
    point3: base.top + 10
    color: red
  }
}

repeat 3 house

Rule house.pos.x += 100