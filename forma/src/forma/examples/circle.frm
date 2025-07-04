Circle c1 { 
    color = "green",
    radius = 24,
    pos = (50, 50)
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


Rule house.pos.x += 100;
Rule house.color = blue when house.pos.x > 100;