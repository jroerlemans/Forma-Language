Circle c1 { 
    color = "aqua",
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

draw c1;
draw c2;
draw houses;