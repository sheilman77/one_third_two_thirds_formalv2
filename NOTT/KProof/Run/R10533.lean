import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,7,31,31,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009824567094,[],[[51533774016000000,4,5,6],[28961982655020000,7,6,7],[31999205450090000,7,7,8],[16942717246645000000,32,8,200,1849,9245,3],[10916185660000000,1,0],[10916185660000000,1,1],[10916185660000000,1,2],[10916185660000000,1,3],[10916185660000000,1,4],[10916185660000000,1,5],[10916185660000000,1,6],[10916185660000000,1,7],[10916185660000000,1,8]]⟩
def wire : List Int := (([9,7,-28491688167379,27,0,0,0,3398368016420,0,0,1,1,0,3397276397854,0,1,0,1091618566,2,1,0,3397276397854,0,1,0,1091618566,3,2,1,3396184779288,0,2,2,2183237132,1,2183237132,5,2,1,3396184779288,0,1,1,2183237132,7,3,1,3432609748206] ++ ([0,2,5,-109274906754,3,-109274906754,15,4,1,4226858381102,0,1,7,-3176994531584,31,5,1,4983133428911,0,1,15,-3781375239045,39,4,1,2878663801997,0,1,7,2215783784836,47,5,1,3672912434893,0,2,39,-3971243164480,15,2769729731045,63,6,1,4429187482702,0,2,47,-4537650286854] ++ [31,3323675677254,95,6,1,1843814618629,0,1,31,18835912861692,127,7,1,1289868672420,0,2,95,3877621623463,63,21975231671974,159,6,1,3882979279377,0,1,31,6600924897204,191,7,1,3329033333168,0,2,159,3877621623463,63,7701079046738,223,7,1,743660469095,0,2,159,21975231671974,95,7701079046738])) ++ ([255,8,1,189714522886,0,3,223,4431567569672,191,25114550482256,127,8801233196272,271,5,1,4037143858216,0,1,15,948572614430,287,6,1,4793418906025,0,2,271,-4537650286854,31,1138287137316,303,6,1,3483197912007,0,2,271,3323675677254,47,1138287137316,319,7,1,4239472959816,0,3,303,-5293925334663] ++ ([287,3877621623463,63,1328001660202,351,7,1,1654100095743,0,2,287,21975231671974,95,1328001660202,383,8,1,1100154149534,0,3,351,4431567569672,319,25114550482256,127,1517716183088,415,7,1,3693264756491,0,2,287,7701079046738,159,1328001660202,447,8,1,3139318810282,0,3,415,4431567569672,319,8801233196272,191,1517716183088] ++ [479,8,1,553945946209,0,3,415,25114550482256,351,8801233196272,223,1517716183088,511,9,1,0,0,4,479,4985513515881,447,28253869292538,383,9901387345806,255,1707430705974])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,39,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511],27,511,-28491688167379,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3398368016420,0,25611620362391,[],[0,1,2,3,5,7,15,31,39,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3397276397854,0,25610528743825,[(0, 1091618566)],[1,3,5,7,15,31,39,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] [⟨2,3397276397854,0,25610528743825,[(0, 1091618566)],[2,3,7,15,31,39,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,3396184779288,0,25608345506693,[(2, 2183237132),(1, 2183237132)],[3,7,15,31,39,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3396184779288,0,25608345506693,[(1, 2183237132)],[5,7,15,31,39,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3432609748206,0,25717620413447,[(5, -109274906754),(3, -109274906754)],[7,15,31,39,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,4226858381102,0,28894614945031,[(7, -3176994531584)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,4983133428911,0,32675990184076,[(15, -3781375239045)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,2878663801997,0,23975002122886,[(7, 2215783784836)],[39,47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨9,3672912434893,0,27946245287366,[(39, -3971243164480),(15, 2769729731045)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4429187482702,0,32483895574220,[(47, -4537650286854),(31, 3323675677254)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,1843814618629,0,13840077322384,[(31, 18835912861692)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1289868672420,0,10508663902246,[(95, 3877621623463),(63, 21975231671974)],[127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,3882979279377,0,28114229947620,[(31, 6600924897204)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3329033333168,0,26821981188230,[(159, 3877621623463),(63, 7701079046738)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,743660469095,0,6138998275646,[(159, 21975231671974),(95, 7701079046738)],[223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,189714522886,0,1707430705974,[(223, 4431567569672),(191, 25114550482256),(127, 8801233196272)],[255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,4037143858216,0,31224328097273,[(15, 948572614430)],[271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,4793418906025,0,35761978384127,[(271, -4537650286854),(31, 1138287137316)],[287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,3483197912007,0,29722012493399,[(271, 3323675677254),(47, 1138287137316)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4239472959816,0,35015937828062,[(303, -5293925334663),(287, 3877621623463),(63, 1328001660202)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,1654100095743,0,13786746712153,[(287, 21975231671974),(95, 1328001660202)],[351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,1100154149534,0,9901387345806,[(351, 4431567569672),(319, 25114550482256),(127, 1517716183088)],[383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,3693264756491,0,30100063998137,[(287, 7701079046738),(159, 1328001660202)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,3139318810282,0,28253869292538,[(415, 4431567569672),(319, 8801233196272),(191, 1517716183088)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,553945946209,0,4985513515881,[(415, 25114550482256),(351, 8801233196272),(223, 1517716183088)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(479, 4985513515881),(447, 28253869292538),(383, 9901387345806),(255, 1707430705974)],[511]⟩]))))))).toArray,[3,5,7,15,31,39,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(26, 144, 274210226870814),(25, 24, -103337700325638),(24, 45, -1062134798356674),(23, 9, -246019513837119),(22, 45, -383092966327590),(21, 9, -123669634192239),(20, 24, -777521410061925),(19, 9, -253751882402268),(18, 6, -209344593822573),(17, 3, -92478330406767),(16, 30, -65086102405128),(15, 6, -47996902501560),(14, 12, -307920173492262),(13, 3, -86865399275580),(12, 12, -142747835971674),(11, 3, -50160435382116),(10, 9, -301997350507713),(9, 6, -178074301851159),(8, 3, -79145713300797),(7, 3, -106668173967192),(6, 3, -95324048250057),(5, 3, -85793064655305),(4, 1, -28488413311681),(3, 2, -56976826623362),(2, 1, -28490596548813),(1, 1, -28490596548813),(0, 1, -28491688167379)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,6,[4,5]⟩,⟨127,3,[2]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,4,[2,3]⟩,⟨255,2,[1]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10533

namespace NOTTKernel.R10533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10533

namespace NOTTKernel.R10533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10533

namespace NOTTKernel.R10533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10533

namespace NOTTKernel.R10533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10533

namespace NOTTKernel.R10533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10533

namespace NOTTKernel.R10533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,7,31,31,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10533
