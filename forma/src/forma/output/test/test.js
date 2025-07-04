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
svg.appendChild(r1);
const boxes_0 = r1.cloneNode(true);
boxes_0.setAttribute("x", getRandomNum(50, 450));
boxes_0.setAttribute("y", getRandomNum(50, 450));
svg.appendChild(boxes_0);
const boxes_1 = r1.cloneNode(true);
boxes_1.setAttribute("x", getRandomNum(50, 450));
boxes_1.setAttribute("y", getRandomNum(50, 450));
svg.appendChild(boxes_1);
const boxes_2 = r1.cloneNode(true);
boxes_2.setAttribute("x", getRandomNum(50, 450));
boxes_2.setAttribute("y", getRandomNum(50, 450));
svg.appendChild(boxes_2);
