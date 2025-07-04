Circle c1 { 
    color = "green",
    radius = 24,
    pos = random
};

Circle c2 { 
    color = "red",
    radius = 30,
    pos = random
};

Repeat houses {
    shape = c1,
    amount = 4
};

Copy c2 as [c3];
Copy houses as [villas, mansions];

draw houses;
draw villas;
draw mansions;


Rule c1.radius += 1;
Rule c1.color = "blue" when c1.radius > 50;