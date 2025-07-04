const svg = document.getElementById("canvas");
const svgNS = "http://www.w3.org/2000/svg";

svg.setAttribute("viewBox", "0 0 500 500");
// Example shape: Circle
const circle = document.createElementNS(svgNS, "circle");
circle.setAttribute("cx", 50);
circle.setAttribute("cy", 50);
circle.setAttribute("r", 50);
circle.setAttribute("fill", "blue");

svg.appendChild(circle);


class Pos {
    constructor(x, y) {
        this.x = x
        this.y = y
    }
}

class Generate_c1 {
    constructor(color, pos) {
        this.color = color
        this.pos = pos
    }

    setcolor(color) {
        this.color = color
        this.svg.setAttribute("fill", color)
    }

    setpos(pos) {
        this.pos = pos
    }

    create() {
        this.svg = document.createElementNS(svgNS, "circle")

        if (this.pos === "random") {
            this.svg.setAttribute("cy", getRandomNum(100, 400))
            this.svg.setAttribute("cx", getRandomNum(100, 400))
        } else {
            this.svg.setAttribute("cy", this.pos.x)
            this.svg.setAttribute("cx", this.pos.y)
        }
        this.svg.setAttribute("fill", this.color)
        this.svg.setAttribute("r", 30)
        svg.appendChild(this.svg)
    }
}

const c3 = [new Generate_c1("aqua", new Pos(10, 10)), new Generate_c1()]

for (i=0; i<c3.length; i++) {
    c3[i].create()
}

const circles = [new Generate_c1()]
    