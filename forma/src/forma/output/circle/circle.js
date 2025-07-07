const svg = document.getElementById("canvas");
const svgNS = "http://www.w3.org/2000/svg";
WIDTH = 500;
HEIGHT = 500;
function getRandomNum(min, max) {
   return Math.random() * (max - min) + min;
}
function getRandomPos() {
   return new Pos(getRandomNum(0, WIDTH), getRandomNum(0, HEIGHT));
}
function getRandomsmall() {
   return getRandomNum(0, 30);
}
function getRandomcolor() {
  var letters = "0123456789ABCDEF";
  var color = "#";
  for (var i = 0; i < 6; i++) {
    color += letters[Math.floor(Math.random() * 16)];
  }
  return color;
}
svg.setAttribute("viewBox", "0 0 500 500");

class Pos {
   constructor(x, y) {
       this.x = x
       this.y = y
   }   

   add(pos) {
       return new Pos(this.x + pos.x, this.y + pos.y);
   }
   sub(pos) {
       return new Pos(this.x - pos.x, this.y - pos.y);
   }
}
    
class Generatorc1 {
   constructor() {
       this.svg = document.createElementNS(svgNS, "circle")
       svg.appendChild(this.svg)
       this.setcolor("random")
       this.setpos("random")
       this.setradius("random")
   }
    
   setcolor(color) {
       this.color = color ===  "random" ? getRandomcolor() : color
       this.svg.setAttribute("fill", this.color)
   }
   getcolor() {
       return this.color; 
   }
    
   setradius(radius) {
       this.radius = radius ===  "random" ? getRandomsmall() : radius
       this.svg.setAttribute("r", this.radius)
   }
   getradius() {
       return this.radius; 
   }
    
   setpos(pos) {
       this.pos = pos
       if (this.pos === "random") {
           this.pos = getRandomPos();
           this.svg.setAttribute("cx", this.pos.x)
           this.svg.setAttribute("cy", this.pos.y)
       } else {
           this.svg.setAttribute("cx", this.pos.x)
           this.svg.setAttribute("cy", this.pos.y)
       }
   }
   getpos() {
       return this.pos;
   }
   setx(val) {
       this.setpos(new Pos(val, this.pos.y))
   }
   getx() {
       return this.pos.x
   }
   sety(val) {
       this.setpos(new Pos(this.pos.x, val))
   }
   gety() {
       return this.pos.y
   }
    
}
c1 = [];

class Generatorr1 {
   constructor() {
       this.svg = document.createElementNS(svgNS, "rect")
       svg.appendChild(this.svg)
       this.setcolor("random")
       this.setwidth(10)
       this.setheight(10)
       this.setpos("random")
   }
    
   setcolor(color) {
       this.color = color ===  "random" ? getRandomcolor() : color
       this.svg.setAttribute("fill", this.color)
   }
   getcolor() {
       return this.color; 
   }
    
   setwidth(width) {
       this.width = width ===  "random" ? getRandomsmall() : width
       this.svg.setAttribute("width", this.width)
   }
   getwidth() {
       return this.width; 
   }
    
   setheight(height) {
       this.height = height ===  "random" ? getRandomsmall() : height
       this.svg.setAttribute("height", this.height)
   }
   getheight() {
       return this.height; 
   }
    
   setpos(pos) {
       this.pos = pos
       if (this.pos === "random") {
           this.pos = getRandomPos();
           this.svg.setAttribute("x", this.pos.x)
           this.svg.setAttribute("y", this.pos.y)
       } else {
           this.svg.setAttribute("x", this.pos.x)
           this.svg.setAttribute("y", this.pos.y)
       }
   }
   getpos() {
       return this.pos;
   }
   setx(val) {
       this.setpos(new Pos(val, this.pos.y))
   }
   getx() {
       return this.pos.x
   }
   sety(val) {
       this.setpos(new Pos(this.pos.x, val))
   }
   gety() {
       return this.pos.y
   }
    
}
r1 = [];
// Cannot copy unknown shape: c2
r1.push(new Generatorr1())

fps = 60;
fpsInterval = 1000 / fps;
then = window.performance.now();
startTime = then;
function animate() {
   requestAnimationFrame(animate);
   now = window.performance.now();
   elapsed = now - then;
   if (elapsed > fpsInterval) {
       then = now - (elapsed % fpsInterval);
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
           
   }

}
animate();
    