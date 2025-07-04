Rectangle r1 {
  color = "green",
  width = 80,
  height = 40,
  pos = (100, 200)
};

Triangle t1 {
    color = "red",
    width = 60,
    height = 40,
    pos = (100, 100)
};

Repeat pyramids {
    shape = t1,
    amount = 3
};

draw t1;
draw r1;
draw pyramids;