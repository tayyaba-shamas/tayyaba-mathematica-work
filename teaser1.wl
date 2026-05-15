(* 30-Second Mathematical Teaser - Rotating Parametric Klein Bottle *)
(* 16:9 layout, exportable to video *)

(* Create 30-second animation at 30 fps = 900 frames *)
frames = Table[
  Graphics3D[
    {
      (* Klein bottle parametric surface *)
      ParametricPlot3D[
        {
          (2 + Cos[v] Sin[u]) Cos[u],
          (2 + Cos[v] Sin[u]) Sin[u],
          Sin[v] + 2 Cos[v]
        },
        {u, 0, 2 Pi}, {v, 0, 2 Pi},
        Mesh -> None,
        PlotStyle -> {
          ColorData["DarkRainbow"][t/30],
          Specularity[White, 20]
        },
        BoundaryStyle -> None
      ] /. Graphics3D[content_, opts___] :> content,

      (* Animated secondary layer - rotating rings *)
      {
        Opacity[0.3],
        ColorData["Pastel"][Mod[t/30, 1]],
        ParametricPlot3D[
          {2.5 Cos[theta], 2.5 Sin[theta], Sin[3*theta + t*Pi/5]},
          {theta, 0, 2 Pi},
          PlotStyle -> {Thickness[0.01]}
        ] /. Graphics3D[content_, opts___] :> content
      }
    },
    ViewPoint -> {
      3.5 Sin[t*Pi/15],
      3.5 Cos[t*Pi/15],
      2.5 + 0.8 Sin[t*Pi/10]
    },
    ViewVertical -> {0, 0, 1},
    PlotRange -> {{-3.5, 3.5}, {-3.5, 3.5}, {-1, 5}},
    ImageSize -> {1920, 1080},
    Background -> GradientFilter[
      Graphics[Rectangle[]],
      {{RGBColor[0.05, 0.05, 0.1], RGBColor[0.1, 0.05, 0.15]}}
    ],
    Lighting -> {
      {"Ambient", GrayLevel[0.4]},
      {"Directional", White, {1, 1, 1}},
      {"Directional", ColorData["Pastel"][t/30], {-1, -1, 0.5}}
    },
    Boxed -> False,
    Axes -> False,
    SphericalRegion -> True
  ],
  {t, 0, 29, 29/30}
];

(* Export to video: 30 frames/second for 30 seconds *)
Export[
  "teaser1.mp4",
  frames,
  "VideoEncoding" -> "H.264",
  "FrameRate" -> 30,
  "CompressionLevel" -> 0.8
]

(* Alternative: Export as animated GIF (smaller file) *)
(* Export["teaser1.gif", frames, "DisplayDurations" -> 1/30] *)

Print["✓ Exported 30-second teaser to teaser1.mp4 (1920x1080, 16:9)"]