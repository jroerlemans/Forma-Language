const svg = document.getElementById("canvas");
const svgNS = "http://www.w3.org/2000/svg";
function getRandomNum(min, max) {
   return Math.random() * (max - min) + min;
}
svg.setAttribute("viewBox", "0 0 500 500");
const c1 = document.createElementNS(svgNS, "circle")
c1.setAttribute("cx", 50)
c1.setAttribute("cy", 50)
c1.setAttribute("fill", "aqua")
c1.setAttribute("r", 24)
const c2 = document.createElementNS(svgNS, "circle")
c2.setAttribute("cx", getRandomNum(100, 400))
c2.setAttribute("cy", getRandomNum(100, 400))
c2.setAttribute("fill", "red")
c2.setAttribute("r", 30)
svg.appendChild(c1)
svg.appendChild(c2)
