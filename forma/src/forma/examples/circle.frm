Circle c1 { 
    color = random,
    radius = random,
    pos = random
};

Rectangle r1 {
    color = random,
    width = 50,
    height = 50,
    pos = random
};

Triangle t1 {
    color = random,
    width = 50,
    height = 50,
    pos = random
};

Repeat houses {
    shape = t1,
    amount = 20
};

Copy c2 as [c3];
Copy houses as [villas, mansions];

draw r1;
draw houses;


Rule t1.width += 1;
Rule r1.height += 1;
Rule c1.color = "blue" when c1.radius > 50;