frames = Table[
  ParametricPlot3D[
    {(2 + Cos[v] Sin[u]) Cos[u], (2 + Cos[v] Sin[u]) Sin[u], Sin[v] + 2 Cos[v]},
    {u, 0, 2 Pi}, {v, 0, 2 Pi},
    Mesh -> None,
    PlotStyle -> {ColorData["Rainbow"][Mod[t/30, 1]], Specularity[White, 30]},
    ViewPoint -> {3.5 Sin[t*Pi/15], 3.5 Cos[t*Pi/15], 2.5 + 0.8 Sin[t*Pi/10]},
    PlotRange -> {{-3.5, 3.5}, {-3.5, 3.5}, {-1, 5}},
    ImageSize -> {1920, 1080},
    Background -> RGBColor[0.02, 0.02, 0.12],
    Boxed -> False,
    Axes -> False,
    SphericalRegion -> True,
    Lighting -> {{"Ambient", GrayLevel[0.3]}, {"Directional", White, {1, 1, 1}}, {"Directional", ColorData["Rainbow"][Mod[t/30, 1]], {-1, -1, 0.5}}}
  ],
  {t, 0, 29, 1}
];

SetDirectory[Directory[]];
Export["teaser1.mp4", frames, "MP4", "FrameRate" -> 30, "CompressionLevel" -> 0.8];
Print["✓ Video exported: teaser1.mp4 (1920x1080, 30 seconds, 16:9)"];
