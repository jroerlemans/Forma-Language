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
svg.appendChild(t1);
svg.appendChild(r1);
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
const pyramids_2 = t1.cloneNode(true);
let pyramids_2_px = Math.floor(getRandomNum(50, 450));
let pyramids_2_py = Math.floor(getRandomNum(50, 450));
let pyramids_2_x2 = pyramids_2_px + 60;
let pyramids_2_y2 = pyramids_2_py;
let pyramids_2_x3 = (pyramids_2_px + pyramids_2_x2) / 2;
let pyramids_2_y3 = pyramids_2_py - 40;
pyramids_2.setAttribute("points", `${pyramids_2_px},${pyramids_2_py} ${pyramids_2_x2},${pyramids_2_y2} ${pyramids_2_x3},${pyramids_2_y3}`)
svg.appendChild(pyramids_2);
