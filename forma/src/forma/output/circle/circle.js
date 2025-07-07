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

class Generatort1 {
   constructor() {
       this.svg = document.createElementNS(svgNS, "polygon")
       svg.appendChild(this.svg)
       this.setcolor("random")
       this.width = 50
       this.height = 50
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
       this.width = width;
       this.setpos(this.pos);
   }
   getwidth() {
       return this.width;
   }
    
   setheight(height) {
       this.height = height;
       this.setpos(this.pos);
   }
   getheight() {
       return this.height;
   }
    
   setpos(pos) {
       this.pos = pos
       if (this.pos === "random") {
           this.pos = getRandomPos();
       }
       const x1 = this.pos.x;
       const y1 = this.pos.y;
       const x2 = x1 + this.width;
       const y2 = y1;
       const x3 = (x1 + x2) / 2;
       const y3 = y1 - this.height;
       this.svg.setAttribute("points", `${x1}, ${y1} ${x2},${y2} ${x3},${y3}`);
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
t1 = [];
// Cannot copy unknown shape: c2
t1.push(new Generatort1())
houses = [];
for (let i=0; i < 20; i++) {houses.push(new Generatort1());}
t1.push(...houses);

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
       for (i=0; i < t1.length; i++) {
              t1[i].setwidth(t1[i].getwidth() + 1);;
       }for (i=0; i < t1.length; i++) {
              t1[i].setheight(t1[i].getheight() + 1);;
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
    