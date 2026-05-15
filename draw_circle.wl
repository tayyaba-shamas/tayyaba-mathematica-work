circle = Graphics[
  {Blue, Thick, Circle[]},
  Axes -> True,
  AxesLabel -> {"x", "y"},
  PlotLabel -> "Circle",
  ImageSize -> 4000
];

Export["c:\\TayyabMainWork\\circle.png", circle];
Print["Saved to c:\\TayyabMainWork\\circle.png"]
