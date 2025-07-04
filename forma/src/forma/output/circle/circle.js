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
    
class Generatorc1 {
    
   constructor() {
       this.svg = document.createElementNS(svgNS, "circle")
       svg.appendChild(this.svg)
       this.setcolor("green")
       this.setpos("random")
       this.setradius(24)
   }
    
   setcolor(color) {
       this.color = color
       this.svg.setAttribute("fill", color)
   }
   getcolor() {
       return this.color; 
   }
    
   setradius(radius) {
       this.radius = radius
       this.svg.setAttribute("r", radius)
   }
   getradius() {
       return this.radius;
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
   getpos() {
       return this.pos;
   }
    
   create() {
       svg.appendChild(this.svg)
   }
    
}
c1 = []
    
class Generatorc2 {
    
   constructor() {
       this.svg = document.createElementNS(svgNS, "circle")
       svg.appendChild(this.svg)
       this.setcolor("red")
       this.setpos("random")
       this.setradius(30)
   }
    
   setcolor(color) {
       this.color = color
       this.svg.setAttribute("fill", color)
   }
   getcolor() {
       return this.color; 
   }
    
   setradius(radius) {
       this.radius = radius
       this.svg.setAttribute("r", radius)
   }
   getradius() {
       return this.radius;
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
   getpos() {
       return this.pos;
   }
    
   create() {
       svg.appendChild(this.svg)
   }
    
}
c2 = []
    
class Generatorc3 {
    
   constructor() {
       this.svg = document.createElementNS(svgNS, "circle")
       svg.appendChild(this.svg)
       this.setcolor("red")
       this.setpos("random")
       this.setradius(30)
   }
    
   setcolor(color) {
       this.color = color
       this.svg.setAttribute("fill", color)
   }
   getcolor() {
       return this.color; 
   }
    
   setradius(radius) {
       this.radius = radius
       this.svg.setAttribute("r", radius)
   }
   getradius() {
       return this.radius;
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
   getpos() {
       return this.pos;
   }
    
   create() {
       svg.appendChild(this.svg)
   }
    
}
c3 = []
    houses = [];
houses.push(new Generatorc1())
houses.push(new Generatorc1())
houses.push(new Generatorc1())
houses.push(new Generatorc1())
c1.push(...houses);
villas = [];
villas.push(new Generatorc1())
villas.push(new Generatorc1())
villas.push(new Generatorc1())
villas.push(new Generatorc1())
c1.push(...villas);
mansions = [];
mansions.push(new Generatorc1())
mansions.push(new Generatorc1())
mansions.push(new Generatorc1())
mansions.push(new Generatorc1())
c1.push(...mansions);

function animate() {
   // Rules
   for (i=0; i < c1.length; i++) {
          c1[i].setradius(c1[i].getradius() + 1);;
   }

   // Conditional rules
   for (i=0; i < c1.length; i++) {
      if (c1[i].getradius() > 50) {
              c1[i].setcolor("blue");
      }
   }
       

   requestAnimationFrame(animate);
}
animate();
    