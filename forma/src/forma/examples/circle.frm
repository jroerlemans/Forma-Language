Circle c1 { 
    color = random,
    radius = random,
    pos = random
};

Rectangle r1 {
    color = random,
    pos = random
};

Repeat houses {
    shape = c1,
    amount = 10
};

Copy c2 as [c3];
Copy houses as [villas, mansions];

draw r1;


Rule c1.radius += 1;
Rule c1.color = "blue" when c1.radius > 50;