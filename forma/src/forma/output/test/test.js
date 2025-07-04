const svg = document.getElementById("canvas");
const svgNS = "http://www.w3.org/2000/svg";
function getRandomNum(min, max) {
   return Math.random() * (max - min) + min;
}
svg.setAttribute("viewBox", "0 0 500 500");
const r1 = document.createElementNS(svgNS, "rect")
r1.setAttribute("x", 100)
r1.setAttribute("y", 200)
r1.setAttribute("fill", "green")
r1.setAttribute("width", 80)
r1.setAttribute("height", 40)
const t1 = document.createElementNS(svgNS, "polygon")
t1.setAttribute("points", "100,100 160,100 130,60")
t1.setAttribute("fill", "red")
const t2 = document.createElementNS(svgNS, "polygon")
let px = Math.floor(getRandomNum(50, 450))
let py = Math.floor(getRandomNum(50, 450))
let x2 = px + 100
let y2 = py
let x3 = (px + x2) / 2
let y3 = py - 50
t2.setAttribute("points", `${px},${py} ${x2},${y2} ${x3},${y3}`)
t2.setAttribute("fill", "red")
svg.appendChild(t1);
svg.appendChild(r1);
svg.appendChild(t2);
