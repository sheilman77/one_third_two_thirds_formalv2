import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07561
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,3,5,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014649522924,[],[[25322238033290000,7,3,4],[280438746885800000,4,4,5],[23411505952140000,7,5,6],[232223813260000000,6,6],[20927889890000000,1,0],[20927889890000000,1,1],[20927889890000000,1,2],[20927889890000000,1,3],[20927889890000000,1,4],[20927889890000000,1,5],[20927889890000000,1,6]]⟩
def wire : List Int := (([7,3,-17587317378166,28,0,0,0,2336887655519,0,0,1,1,1,3132655993303,0,1,0,-795768337784,2,1,1,2334794866530,0,1,0,2092788989,3,2,1,3964106838365,0,2,2,-3258623943670,1,-1662901690124,5,2,1,3334722612047,0,1,1,-404133237488,7,3,1,4166173457109] ++ ([0,2,5,-2494352535186,3,-606199856232,15,4,1,1002472638474,0,1,7,12654803274540,19,3,1,3485690976115,0,1,3,1435247586750,23,4,1,3687757594859,0,2,19,-808266474976,7,1913663449000,31,5,1,524056776224,0,2,23,15818504093175,15,2392079311250,37,3,1,3009814308529,0,1] ++ [5,974724910554,39,4,1,3841265153591,0,2,37,-3325803380248,7,1299633214072,47,5,1,677564334956,0,2,39,15818504093175,15,1624541517590,55,5,1,3362849291341,0,2,39,2392079311250,23,1624541517590,63,6,1,199148472706,0,3,55,18982204911810,47,2870495173500,31,1949449821108,65,2,1,2933507520597])) ++ ([0,1,1,398296945412,67,3,1,3764958365659,0,2,65,-2494352535186,3,597445418118,69,3,1,3135574139341,0,2,65,-606199856232,5,597445418118,71,4,1,3967024984403,0,3,69,-3325803380248,67,-808266474976,7,796593890824,79,5,1,803324165768,0,2,71,15818504093175,15,995742363530,83,4] ++ ([1,3286542503409,0,2,67,1913663449000,19,796593890824,87,5,1,3488609122153,0,3,83,-1010333093720,71,2392079311250,23,995742363530,95,6,1,324908303518,0,3,87,18982204911810,79,2870495173500,31,1194890836236,101,4,1,2810665835823,0,2,69,1299633214072,37,796593890824,103,5,1,3642116680885,0,3] ++ [101,-4157254225310,71,1624541517590,39,995742363530,111,6,1,478415862250,0,3,103,18982204911810,79,1949449821108,47,1194890836236,119,6,1,3163700818635,0,3,103,2870495173500,87,1949449821108,55,1194890836236,127,7,1,0,0,4,119,22145905730445,111,3348911035750,95,2274358124626,63,1394039308942])))
def view : Image := ⟨[0,1,2,3,5,7,15,19,23,31,37,39,47,55,63,65,67,69,71,79,83,87,95,101,103,111,119,127],28,127,-17587317378166,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2336887655519,0,14527640704927,[],[0,1,2,3,5,7,15,19,23,31,37,39,47,55,63,65,67,69,71,79,83,87,95,101,103,111,119,127]⟩] (HAppend.hAppend [⟨1,3132655993303,0,15491885943166,[(0, -795768337784)],[1,3,5,7,15,19,23,31,37,39,47,55,63,65,67,69,71,79,83,87,95,101,103,111,119,127]⟩] [⟨2,2334794866530,0,14525547915938,[(0, 2092788989)],[2,3,7,15,19,23,31,39,47,55,63,67,71,79,83,87,95,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,3964106838365,0,17784171859608,[(2, -3258623943670),(1, -1662901690124)],[3,7,15,19,23,31,39,47,55,63,67,71,79,83,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3334722612047,0,15896019180654,[(1, -404133237488)],[5,7,15,23,31,37,39,47,55,63,69,71,79,87,95,101,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4166173457109,0,18390371715840,[(5, -2494352535186),(3, -606199856232)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1002472638474,0,5735568441300,[(7, 12654803274540)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,3485690976115,0,18353726748249,[(3, 1435247586750)],[19,23,31,55,63,83,87,95,119,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3687757594859,0,19161993223225,[(19, -808266474976),(7, 1913663449000)],[23,31,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,524056776224,0,3343489130050,[(23, 15818504093175),(15, 2392079311250)],[31,63,95,127]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨10,3009814308529,0,16757235195369,[(5, 974724910554)],[37,39,47,55,63,101,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,3841265153591,0,20083038575617,[(37, -3325803380248),(7, 1299633214072)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,677564334956,0,4264534482442,[(39, 15818504093175),(15, 1624541517590)],[47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3362849291341,0,20376244220752,[(39, 2392079311250),(23, 1624541517590)],[55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,199148472706,0,1394039308942,[(55, 18982204911810),(47, 2870495173500),(31, 1949449821108)],[63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,2933507520597,0,17031354154821,[(1, 398296945412)],[65,67,69,71,79,83,87,95,101,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨16,3764958365659,0,20155090916325,[(65, -2494352535186),(3, 597445418118)],[67,71,79,83,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,3135574139341,0,17637554011053,[(65, -606199856232),(5, 597445418118)],[69,71,79,87,95,101,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,3967024984403,0,20963357391301,[(69, -3325803380248),(67, -808266474976),(7, 796593890824)],[71,79,87,95,103,111,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,803324165768,0,5144853298126,[(71, 15818504093175),(15, 995742363530)],[79,95,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨20,3286542503409,0,20246229942716,[(67, 1913663449000),(19, 796593890824)],[83,87,95,119,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,3488609122153,0,21256563036436,[(83, -1010333093720),(71, 2392079311250),(23, 995742363530)],[87,95,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,324908303518,0,2274358124626,[(87, 18982204911810),(79, 2870495173500),(31, 1194890836236)],[95,127]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨23,2810665835823,0,18173861722250,[(69, 1299633214072),(37, 796593890824)],[101,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,3642116680885,0,22331115947560,[(101, -4157254225310),(71, 1624541517590),(39, 995742363530)],[103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,478415862250,0,3348911035750,[(103, 18982204911810),(79, 1949449821108),(47, 1194890836236)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,3163700818635,0,22145905730445,[(103, 2870495173500),(87, 1949449821108),(55, 1194890836236)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,0,0,0,[(119, 22145905730445),(111, 3348911035750),(95, 2274358124626),(63, 1394039308942)],[127]⟩]))))))).toArray,[1,2,3,5,7,15,19,23,31,37,39,47,55,63,65,67,69,71,79,83,87,95,101,103,111,119]⟩
def initial : Sparse.Cells := [(27, 136, 295271349183068),(26, 42, -701747209737244),(25, 33, -80601463564194),(24, 15, -294338342111481),(23, 3, -51197395886006),(22, 37, -52624024056011),(21, 18, -336099538937974),(20, 5, -90859249045182),(19, 11, -62909417703859),(18, 8, -167025280223460),(17, 2, -36780762162090),(16, 3, -60174086408409),(15, 1, -17984788770538),(14, 24, -28006252343693),(13, 9, -160210870596357),(12, 7, -37894961311844),(11, 4, -80623204920925),(10, 1, -17812494042884),(9, 8, -36429329425146),(8, 5, -97278690508382),(7, 2, -38019340765421),(6, 3, -25419397316389),(5, 3, -63383807140009),(4, 1, -18787218953438),(3, 2, -40889835938921),(2, 1, -17585224589177),(1, 1, -18383085715950),(0, 1, -17587317378166)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨15,9,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07561

namespace NOTTKernel.R07561
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07561

namespace NOTTKernel.R07561
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07561

namespace NOTTKernel.R07561
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07561

namespace NOTTKernel.R07561
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07561

namespace NOTTKernel.R07561
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07561

namespace NOTTKernel.R07561
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,3,5,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07561
