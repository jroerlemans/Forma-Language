Rectangle r1 {
  color = "green",
  width = 80,
  height = 40,
  pos = (100, 200)
};

Repeat boxes {
    shape = r1,
    amount = 3
};

draw r1;
draw boxes;