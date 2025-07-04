
Triangle t1 {
    color = "red",
    width = 60,
    height = 40,
    pos = (100, 100)
};

Repeat pyramids {
    shape = t1,
    amount = 2
};

Copy pyramids as [giza, farao];

draw t1;
draw pyramids;
draw giza;