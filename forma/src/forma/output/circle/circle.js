const svg = document.getElementById("canvas");
const svgNS = "http://www.w3.org/2000/svg";
svg.setAttribute("viewBox", "0 0 500 500")
const c1 = document.createElementNS(svgNS, "circle")
c1.setAttribute("fill","pink")
c1.setAttribute("cx",250)
c1.setAttribute("cy",250)
c1.setAttribute("r",10)
svg.appendChild(c1)
