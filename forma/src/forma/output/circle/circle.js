const svg = document.getElementById("canvas");
const svgNS = "http://www.w3.org/2000/svg";
svg.setAttribute("viewBox", "0 0 500 500")
const c1 = document.createElementNS(svgNS, "circle")
c1.setAttribute("fill", "aqua")
c1.setAttribute("r", 24)
c1.setAttribute("cx", 50)
c1.setAttribute("cy", 50)
svg.appendChild(c1)
