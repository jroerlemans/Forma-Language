const svg = document.getElementById("canvas");
const svgNS = "http://www.w3.org/2000/svg";

svg.setAttribute("viewBox", "0 0 500 500");
// Example shape: Circle
const circle = document.createElementNS(svgNS, "circle");
circle.setAttribute("cx", 50);
circle.setAttribute("cy", 50);
circle.setAttribute("r", 50);
circle.setAttribute("fill", "blue");

svg.appendChild(circle);