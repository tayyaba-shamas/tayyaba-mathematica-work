data = Table[{t, 0.5 * 9.8 * t^2}, {t, 0, 10, 0.5}];

plot = ListLinePlot[
  data,
  PlotLabel -> "Distance vs Time (Free Fall)",
  AxesLabel -> {"Time (s)", "Distance (m)"},
  PlotStyle -> {Thick, Green},
  GridLines -> Automatic,
  GridLinesStyle -> LightGray,
  ImageSize -> 600
];

Export["c:\\TayyabMainWork\\distance_time.png", plot];
Print["Saved to c:\\TayyabMainWork\\distance_time.png"]
