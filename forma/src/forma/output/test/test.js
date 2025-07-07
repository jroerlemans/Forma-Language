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
    const t1 = document.createElementNS(svgNS, "polygon")
t1.setAttribute("points", "100,100 160,100 130,60")
t1.setAttribute("fill", "red")
t1.push(new Generatort1())
const pyramids_0 = t1.cloneNode(true);
let pyramids_0_px = Math.floor(getRandomNum(50, 450));
let pyramids_0_py = Math.floor(getRandomNum(50, 450));
let pyramids_0_x2 = pyramids_0_px + 60;
let pyramids_0_y2 = pyramids_0_py;
let pyramids_0_x3 = (pyramids_0_px + pyramids_0_x2) / 2;
let pyramids_0_y3 = pyramids_0_py - 40;
pyramids_0.setAttribute("points", `${pyramids_0_px},${pyramids_0_py} ${pyramids_0_x2},${pyramids_0_y2} ${pyramids_0_x3},${pyramids_0_y3}`)
svg.appendChild(pyramids_0);
const pyramids_1 = t1.cloneNode(true);
let pyramids_1_px = Math.floor(getRandomNum(50, 450));
let pyramids_1_py = Math.floor(getRandomNum(50, 450));
let pyramids_1_x2 = pyramids_1_px + 60;
let pyramids_1_y2 = pyramids_1_py;
let pyramids_1_x3 = (pyramids_1_px + pyramids_1_x2) / 2;
let pyramids_1_y3 = pyramids_1_py - 40;
pyramids_1.setAttribute("points", `${pyramids_1_px},${pyramids_1_py} ${pyramids_1_x2},${pyramids_1_y2} ${pyramids_1_x3},${pyramids_1_y3}`)
svg.appendChild(pyramids_1);
const giza_0 = t1.cloneNode(true);
let giza_0_px = Math.floor(getRandomNum(50, 450));
let giza_0_py = Math.floor(getRandomNum(50, 450));
let giza_0_x2 = giza_0_px + 60;
let giza_0_y2 = giza_0_py;
let giza_0_x3 = (giza_0_px + giza_0_x2) / 2;
let giza_0_y3 = giza_0_py - 40;
giza_0.setAttribute("points", `${giza_0_px},${giza_0_py} ${giza_0_x2},${giza_0_y2} ${giza_0_x3},${giza_0_y3}`)
svg.appendChild(giza_0);
const giza_1 = t1.cloneNode(true);
let giza_1_px = Math.floor(getRandomNum(50, 450));
let giza_1_py = Math.floor(getRandomNum(50, 450));
let giza_1_x2 = giza_1_px + 60;
let giza_1_y2 = giza_1_py;
let giza_1_x3 = (giza_1_px + giza_1_x2) / 2;
let giza_1_y3 = giza_1_py - 40;
giza_1.setAttribute("points", `${giza_1_px},${giza_1_py} ${giza_1_x2},${giza_1_y2} ${giza_1_x3},${giza_1_y3}`)
svg.appendChild(giza_1);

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
    