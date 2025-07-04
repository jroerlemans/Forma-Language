const svg = document.getElementById("canvas");
const svgNS = "http://www.w3.org/2000/svg";
function getRandomNum(min, max) {
   return Math.random() * (max - min) + min;
}
svg.setAttribute("viewBox", "0 0 500 500");

class Pos {
   constructor(x, y) {
       this.x = x
       this.y = y
    }   
}
    
class Circle_c1 {
    
   constructor() {
       this.svg = document.createElementNS(svgNS, "circle")
       svg.appendChild(this.svg)
       this.setcolor("green")
       this.setpos(new Pos(50, 50))
       this.setradius(24)
   }
    
   setcolor(color) {
       this.color = color
       this.svg.setAttribute("fill", color)
   }
    
   setradius(radius) {
       this.radius = radius
       this.svg.setAttribute("r", radius)
   }
    
   setpos(pos) {
       this.pos = pos
       if (this.pos === "random") {
           this.svg.setAttribute("cy", getRandomNum(100, 400))
           this.svg.setAttribute("cx", getRandomNum(100, 400))
       } else {
           this.svg.setAttribute("cy", this.pos.x)
           this.svg.setAttribute("cx", this.pos.y)
       }
   }
    
   create() {
       svg.appendChild(this.svg)
   }
    
}
    
class Circle_c2 {
    
   constructor() {
       this.svg = document.createElementNS(svgNS, "circle")
       svg.appendChild(this.svg)
       this.setcolor("red")
       this.setpos(random)
       this.setradius(30)
   }
    
   setcolor(color) {
       this.color = color
       this.svg.setAttribute("fill", color)
   }
    
   setradius(radius) {
       this.radius = radius
       this.svg.setAttribute("r", radius)
   }
    
   setpos(pos) {
       this.pos = pos
       if (this.pos === "random") {
           this.svg.setAttribute("cy", getRandomNum(100, 400))
           this.svg.setAttribute("cx", getRandomNum(100, 400))
       } else {
           this.svg.setAttribute("cy", this.pos.x)
           this.svg.setAttribute("cx", this.pos.y)
       }
   }
    
   create() {
       svg.appendChild(this.svg)
   }
    
}
    const houses_0 = c1.cloneNode(true);
houses_0.setAttribute("cx", getRandomNum(50, 450));
houses_0.setAttribute("cy", getRandomNum(50, 450));
svg.appendChild(houses_0);
const houses_1 = c1.cloneNode(true);
houses_1.setAttribute("cx", getRandomNum(50, 450));
houses_1.setAttribute("cy", getRandomNum(50, 450));
svg.appendChild(houses_1);
const houses_2 = c1.cloneNode(true);
houses_2.setAttribute("cx", getRandomNum(50, 450));
houses_2.setAttribute("cy", getRandomNum(50, 450));
svg.appendChild(houses_2);
const houses_3 = c1.cloneNode(true);
houses_3.setAttribute("cx", getRandomNum(50, 450));
houses_3.setAttribute("cy", getRandomNum(50, 450));
svg.appendChild(houses_3);
const villas_0 = c1.cloneNode(true);
villas_0.setAttribute("cx", getRandomNum(50, 450));
villas_0.setAttribute("cy", getRandomNum(50, 450));
svg.appendChild(villas_0);
const villas_1 = c1.cloneNode(true);
villas_1.setAttribute("cx", getRandomNum(50, 450));
villas_1.setAttribute("cy", getRandomNum(50, 450));
svg.appendChild(villas_1);
const villas_2 = c1.cloneNode(true);
villas_2.setAttribute("cx", getRandomNum(50, 450));
villas_2.setAttribute("cy", getRandomNum(50, 450));
svg.appendChild(villas_2);
const villas_3 = c1.cloneNode(true);
villas_3.setAttribute("cx", getRandomNum(50, 450));
villas_3.setAttribute("cy", getRandomNum(50, 450));
svg.appendChild(villas_3);
const mansions_0 = c1.cloneNode(true);
mansions_0.setAttribute("cx", getRandomNum(50, 450));
mansions_0.setAttribute("cy", getRandomNum(50, 450));
svg.appendChild(mansions_0);
const mansions_1 = c1.cloneNode(true);
mansions_1.setAttribute("cx", getRandomNum(50, 450));
mansions_1.setAttribute("cy", getRandomNum(50, 450));
svg.appendChild(mansions_1);
const mansions_2 = c1.cloneNode(true);
mansions_2.setAttribute("cx", getRandomNum(50, 450));
mansions_2.setAttribute("cy", getRandomNum(50, 450));
svg.appendChild(mansions_2);
const mansions_3 = c1.cloneNode(true);
mansions_3.setAttribute("cx", getRandomNum(50, 450));
mansions_3.setAttribute("cy", getRandomNum(50, 450));
svg.appendChild(mansions_3);

//house.setpos() x;
    
//if (house color null) {
//
//}
    