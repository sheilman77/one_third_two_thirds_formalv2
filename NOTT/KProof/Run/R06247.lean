import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06247
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,95,3],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017992938879,[],[[265627468648900000,3,5,6,5],[36695988170830000,7,7,8],[367412649642800000,6,8],[19992154310000000,1,0],[19992154310000000,1,1],[19992154310000000,1,2],[19992154310000000,1,3],[19992154310000000,1,4],[19992154310000000,1,5],[19992154310000000,1,6],[19992154310000000,1,7],[19992154310000000,1,8]]⟩
def wire : List Int := ((([9,2,-36305725225227,34,0,0,0,3692119435304,0,0,1,1,0,3690120219873,0,1,0,1999215431,2,1,1,3690120219873,0,1,0,1999215431,3,2,1,4941893554596,0,2,2,-2503546669446,1,-2503546669446,5,2,1,3688121004442,0,1,1,3998430862,7,3,1,5186927885009] ++ [0,2,5,-4496420641701,3,-735102991239,9,2,1,3688121004442,0,1,1,3998430862,11,3,1,4939894339165,0,2,9,-3755320004169,3,5997646293,13,3,1,3686121789011,0,2,9,5997646293,5,5997646293,15,4,1,5184928669578,0,3,13,-5995227522268,11,-980137321652,7,7996861724,23,4]) ++ ([1,5184928669578,0,1,7,7996861724,31,5,1,5182929454147,0,2,23,9996077155,15,9996077155,39,4,1,2281620437246,0,1,7,11621229791052,47,5,1,2279621221815,0,2,39,9996077155,15,14526537238815,55,5,1,2279621221815,0,2,39,9996077155,23,14526537238815,63,6,1,2277622006384] ++ [0,3,55,11995292586,47,11995292586,31,17431844686578,95,6,1,7837204925205,0,1,31,-15925652826348,127,7,1,4931897477442,0,2,95,20337152134341,63,-18579928297406,223,7,1,3253528106706,0,1,95,32085737729493,255,8,1,348220658943,0,2,223,23242459582104,127,36669414547992,259,3,1,4593672895653])) ++ (([0,1,3,1044661976829,263,4,1,4838707226066,0,2,259,-980137321652,7,1392882635772,267,4,1,4591673680222,0,2,259,7996861724,11,1392882635772,271,5,1,4836708010635,0,3,267,-1225171652065,263,9996077155,15,1741103294715,279,5,1,4836708010635,0,2,263,9996077155,23,1741103294715,287,6] ++ [1,4834708795204,0,3,279,11995292586,271,11995292586,31,2089323953658,295,5,1,1933399778303,0,2,263,14526537238815,39,1741103294715,303,6,1,1931400562872,0,3,295,11995292586,271,17431844686578,47,2089323953658,311,6,1,1931400562872,0,3,295,11995292586,279,17431844686578,55,2089323953658,319,7,1,1929401347441]) ++ ([0,4,311,13994508017,303,13994508017,287,20337152134341,63,2437544612601,351,7,1,7488984266262,0,2,287,-18579928297406,95,2437544612601,383,8,1,4583676818499,0,3,351,23242459582104,319,-21234203768464,127,2785765271544,479,8,1,2905307447763,0,2,351,36669414547992,223,2785765271544,511,9,1,0,0,3] ++ [479,26147767029867,383,41253091366491,255,3133985930487])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,259,263,267,271,279,287,295,303,311,319,351,383,479,511],34,511,-36305725225227,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3692119435304,0,28376270346458,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,259,263,267,271,279,287,295,303,311,319,351,383,479,511]⟩] [⟨1,3690120219873,0,28374271131027,[(0, 1999215431)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,259,263,267,271,279,287,295,303,311,319,351,383,479,511]⟩]) (HAppend.hAppend [⟨2,3690120219873,0,29628043681181,[(0, 1999215431)],[2,3,7,11,15,23,31,39,47,55,63,95,127,223,255,259,263,267,271,279,287,295,303,311,319,351,383,479,511]⟩] [⟨3,4941893554596,0,32131590350627,[(2, -2503546669446),(1, -2503546669446)],[3,7,11,15,23,31,39,47,55,63,95,127,223,255,259,263,267,271,279,287,295,303,311,319,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3688121004442,0,28370272700165,[(1, 3998430862)],[5,7,13,15,23,31,39,47,55,63,95,127,223,255,263,271,279,287,295,303,311,319,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5186927885009,0,32866693341866,[(5, -4496420641701),(3, -735102991239)],[7,15,23,31,39,47,55,63,95,127,223,255,263,271,279,287,295,303,311,319,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3688121004442,0,29772774836499,[(1, 3998430862)],[9,11,13,15,31,47,63,95,127,223,255,267,271,287,303,319,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4939894339165,0,34781867390822,[(9, -3755320004169),(3, 5997646293)],[11,15,31,47,63,95,127,223,255,267,271,287,303,319,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3686121789011,0,29766777190206,[(9, 5997646293),(5, 5997646293)],[13,15,31,47,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5184928669578,0,35762004712474,[(13, -5995227522268),(11, -980137321652),(7, 7996861724)],[15,31,47,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5184928669578,0,35762004712474,[(7, 7996861724)],[23,31,55,63,95,127,223,255,279,287,311,319,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,5182929454147,0,38655316867651,[(23, 9996077155),(15, 9996077155)],[31,63,95,127,223,255,287,319,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,2281620437246,0,21245463550814,[(7, 11621229791052)],[39,47,55,63,127,255,295,303,311,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2279621221815,0,21235467473659,[(39, 9996077155),(15, 14526537238815)],[47,63,127,255,303,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2279621221815,0,21235467473659,[(39, 9996077155),(23, 14526537238815)],[55,63,127,255,311,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,2277622006384,0,21223472181073,[(55, 11995292586),(47, 11995292586),(31, 17431844686578)],[63,127,255,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,7837204925205,0,58462183242084,[(31, -15925652826348)],[95,127,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,4931897477442,0,39803400478479,[(95, 20337152134341),(63, -18579928297406)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨18,3253528106706,0,26376445512591,[(95, 32085737729493)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,348220658943,0,3133985930487,[(223, 23242459582104),(127, 36669414547992)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,4593672895653,0,33591277315793,[(3, 1044661976829)],[259,263,267,271,279,287,295,303,311,319,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,4838707226066,0,34571414637445,[(259, -980137321652),(7, 1392882635772)],[263,271,279,287,295,303,311,319,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,4591673680222,0,36239555140557,[(259, 7996861724),(11, 1392882635772)],[267,271,287,303,319,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,4836708010635,0,37464726792622,[(267, -1225171652065),(263, 9996077155),(15, 1741103294715)],[271,287,303,319,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,4836708010635,0,37464726792622,[(263, 9996077155),(23, 1741103294715)],[279,287,311,319,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,4834708795204,0,40356039732368,[(279, 11995292586),(271, 11995292586),(31, 2089323953658)],[287,319,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1933399778303,0,20044877398630,[(263, 14526537238815),(39, 1741103294715)],[295,303,311,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1931400562872,0,20032882106044,[(295, 11995292586),(271, 17431844686578),(47, 2089323953658)],[303,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,1931400562872,0,20032882106044,[(295, 11995292586),(279, 17431844686578),(55, 2089323953658)],[311,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,1929401347441,0,20018887598027,[(311, 13994508017),(303, 13994508017),(287, 20337152134341),(63, 2437544612601)],[319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,7488984266262,0,62817181577859,[(287, -18579928297406),(95, 2437544612601)],[351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,4583676818499,0,41253091366491,[(351, 23242459582104),(319, -21234203768464),(127, 2785765271544)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨32,2905307447763,0,26147767029867,[(351, 36669414547992),(223, 2785765271544)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,0,0,0,[(479, 26147767029867),(383, 41253091366491),(255, 3133985930487)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,223,255,259,263,267,271,279,287,295,303,311,319,351,383,479]⟩
def initial : Sparse.Cells := [(33, 320, 581439541495018),(32, 59, -1185462379467750),(31, 211, -8431284143302266),(30, 48, -2709218844065025),(29, 124, -2688917801046336),(28, 22, -517298183883244),(27, 37, -856660799312462),(26, 8, -200348961812632),(25, 37, -1428612521081866),(24, 8, -307771366408916),(23, 18, -699355810142504),(22, 5, -188988177423063),(21, 5, -193187747702411),(20, 2, -75525221404826),(19, 50, -205633765351070),(18, 11, -267018851693325),(17, 39, -1624389136432577),(16, 11, -619961966717748),(15, 28, -707897850865212),(14, 6, -161264519216956),(13, 11, -293807757546656),(12, 3, -85017210188441),(11, 11, -444779785627920),(10, 3, -119856908976425),(9, 8, -325032833500200),(8, 2, -72587459865282),(7, 3, -117657597649001),(6, 1, -36299727578934),(5, 3, -119880899561597),(4, 1, -36299727578934),(3, 2, -77614545358484),(2, 1, -36303726009796),(1, 1, -36303726009796),(0, 1, -36305725225227)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,12,[]⟩,⟨3,13,[]⟩,⟨5,14,[]⟩,⟨7,10,[]⟩,⟨9,7,[]⟩,⟨11,5,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨23,4,[]⟩,⟨31,2,[]⟩]
def batchB010 : List Choice := [⟨39,10,[]⟩,⟨47,4,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩,⟨255,2,[1]⟩,⟨259,3,[]⟩,⟨263,4,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨279,2,[]⟩,⟨287,0,[]⟩,⟨295,4,[]⟩,⟨303,2,[]⟩,⟨311,2,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB010)⟩
end NOTTKernel.R06247

namespace NOTTKernel.R06247
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06247

namespace NOTTKernel.R06247
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06247

namespace NOTTKernel.R06247
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06247

namespace NOTTKernel.R06247
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06247

namespace NOTTKernel.R06247
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06247

namespace NOTTKernel.R06247
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB010)
end NOTTKernel.R06247

namespace NOTTKernel.R06247
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,95,3],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06247
