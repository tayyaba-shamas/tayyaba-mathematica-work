 (* 30-Second Mathematical Teaser - Rotating Parametric Klein Bottle *)
(* 16:9 layout, ffmpeg video encoding *)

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
    Background -> Blend[{RGBColor[0.05, 0.05, 0.1], RGBColor[0.1, 0.05, 0.15]}],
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

(* Export frames as numbered PNGs into a temp directory *)
frameDir = FileNameJoin[{$TemporaryDirectory, "teaser1_frames"}];
If[DirectoryQ[frameDir], DeleteDirectory[frameDir, DeleteContents -> True]];
CreateDirectory[frameDir];

WriteString[$Output, "Exporting " <> ToString[Length[frames]] <> " frames to " <> frameDir <> " ...\n"];
Do[
  Export[
    FileNameJoin[{frameDir, "frame_" <> IntegerString[i - 1, 10, 5] <> ".png"}],
    frames[[i]]
  ],
  {i, 1, Length[frames]}
];
WriteString[$Output, "Frames written.\n"];

(* Encode with ffmpeg *)
outFile = FileNameJoin[{DirectoryName[$InputFileName], "teaser1.mp4"}];
result = RunProcess[{
  "C:\\Users\\tayya\\AppData\\Local\\Microsoft\\WinGet\\Packages\\Gyan.FFmpeg_Microsoft.Winget.Source_8wekyb3d8bbwe\\ffmpeg-8.1.1-full_build\\bin\\ffmpeg.exe",
  "-y",
  "-framerate", "30",
  "-i", FileNameJoin[{frameDir, "frame_%05d.png"}],
  "-c:v", "libx264",
  "-pix_fmt", "yuv420p",
  "-crf", "18",
  "-movflags", "+faststart",
  outFile
}];

(* Clean up temp frames *)
DeleteDirectory[frameDir, DeleteContents -> True];

message = If[result["ExitCode"] === 0,
  "\[Checkmark] Exported 30-second teaser to teaser1.mp4 (1920x1080, 16:9) via ffmpeg",
  "\[Times] ffmpeg failed (exit " <> ToString[result["ExitCode"]] <> "):\n" <> result["StandardError"]
];
WriteString[$Output, message <> "\n"]
