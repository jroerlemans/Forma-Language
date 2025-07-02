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
svg.appendChild(c1);
svg.appendChild(c2);
const houses_0 = c1.cloneNode(true);
houses_0.setAttribute("cx", getRandomNum(50, 450));
houses_0.setAttribute("cy", getRandomNum(50, 450));
svg.appendChild(houses_0);
const houses_1 = c1.cloneNode(true);
houses_1.setAttribute("cx", getRandomNum(50, 450));
houses_1.setAttribute("cy", getRandomNum(50, 450));
svg.appendChild(houses_1);
const houses_2 = c1.cloneNode(true);
houses_2.setAttribute("cx", getRandomNum(50, 450));
houses_2.setAttribute("cy", getRandomNum(50, 450));
svg.appendChild(houses_2);
const houses_3 = c1.cloneNode(true);
houses_3.setAttribute("cx", getRandomNum(50, 450));
houses_3.setAttribute("cy", getRandomNum(50, 450));
svg.appendChild(houses_3);

//house pos x;
    
//if (house color null) {
//
//}
    