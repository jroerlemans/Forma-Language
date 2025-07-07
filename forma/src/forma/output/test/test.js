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
    
class Generatort1 {
   constructor() {
       this.svg = document.createElementNS(svgNS, "polygon")
       svg.appendChild(this.svg)
       this.setcolor("red")
       this.width = 60
       this.height = 40
       this.setpos(new Pos(100, 100))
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
       const x1 = this.pos.x - (this.width / 2);
       const y1 = this.pos.y + (this.height / 2);
       const x2 = this.pos.x + (this.width / 2);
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
t1.push(new Generatort1())
pyramids = [];
for (let i=0; i < 2; i++) {pyramids.push(new Generatort1());}
t1.push(...pyramids);
giza = [];
for (let i=0; i < 2; i++) {giza.push(new Generatort1());}
t1.push(...giza);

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
       

       // Conditional rules
       
   }

}
animate();
    