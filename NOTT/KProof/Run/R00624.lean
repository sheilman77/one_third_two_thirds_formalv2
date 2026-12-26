import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,19],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002397348324,[],[[132634226313500000,0,1,2],[344189351693500000,0,2,3],[448317558992900000,0,3,4],[33240569032600000,0,4,5],[570291778600000,4,3,4],[933445803300000,4,5,6],[20057278192800000000,25,6,20,157],[3424783320000000,1,0],[3424783320000000,1,1],[3424783320000000,1,2],[3424783320000000,1,3],[3424783320000000,1,4],[3424783320000000,1,5],[3424783320000000,1,6]]⟩
def wire : List Int := (([7,4,-6354114190864,26,0,0,0,403542912176,0,0,1,1,1,403615606259,0,1,0,-72694083,2,1,1,403200433844,0,1,0,342478332,3,2,1,403688300342,0,2,2,-975732996,1,-145388166,5,2,1,403952676472,0,1,1,1325668122709,7,3,1,404025370555] ++ ([0,2,5,-218082249,3,-1011210639,9,2,1,397155037727,0,1,1,3454814653999,11,3,1,397227731810,0,2,9,-218082249,3,3461275222531,13,3,1,397492107940,0,2,9,1325331052496,5,19381705596,15,4,1,397564802023,0,3,13,-290776332,11,-1348280852,7,25842274128,19,3] ++ [1,409313115927,0,1,3,4466301143174,23,4,1,409650186140,0,2,19,-1348280852,7,4460676327589,27,4,1,402852547395,0,2,19,3467735791063,11,-22499262340,31,5,1,403189617608,0,3,27,-1685351065,23,32302842660,15,-28124077925,37,3,1,393596191563,0,1,5,363475145053,39,4])) ++ ([1,393668885646,0,2,37,-290776332,7,373831629962,45,4,1,387135623031,0,2,37,25842274128,13,373831629962,47,5,1,387208317114,0,3,45,-363470415,39,32302842660,15,384188114871,55,5,1,399293701231,0,2,39,4455051512004,23,51782424545,63,6,1,392833132699,0,3,55,38763411192] ++ ([47,-33748893510,31,62138909454,83,4,1,16479983228,0,1,19,1571332530796,87,5,1,16817053441,0,2,83,-1685351065,23,1964165663495,91,5,1,10019414696,0,2,83,3474196359595,27,1964165663495,95,6,1,10356484909,0,3,91,-2022421278,87,38763411192,31,2356998796194,119,6,1,6460568532] ++ [0,2,87,62138909454,55,2356998796194,127,7,1,0,0,3,119,45223979724,95,72495394363,63,2749831928893])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,83,87,91,95,119,127],26,127,-6354114190864,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,403542912176,0,2425567921457,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,83,87,91,95,119,127]⟩] (HAppend.hAppend [⟨1,403615606259,0,2426055787955,[(0, -72694083)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,83,87,91,95,119,127]⟩] [⟨2,403200433844,0,2425225443125,[(0, 342478332)],[2,3,7,11,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩])) (HAppend.hAppend [⟨3,403688300342,0,2426201176121,[(2, -975732996),(1, -145388166)],[3,7,11,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,403952676472,0,2420461041896,[(1, 1325668122709)],[5,7,13,15,23,31,37,39,45,47,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,404025370555,0,2427212386760,[(5, -218082249),(3, -1011210639)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,397155037727,0,2011921291991,[(1, 3454814653999)],[9,11,13,15,27,31,45,47,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,397227731810,0,2012139374240,[(9, -218082249),(3, 3461275222531)],[11,15,27,31,47,63,91,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,397492107940,0,2401079336300,[(9, 1325331052496),(5, 19381705596)],[13,15,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,397564802023,0,2401370112632,[(13, -290776332),(11, -1348280852),(7, 25842274128)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,409313115927,0,1677010068909,[(3, 4466301143174)],[19,23,27,31,55,63,83,87,91,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,409650186140,0,2071528552673,[(19, -1348280852),(7, 4460676327589)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,402852547395,0,2034638636580,[(19, 3467735791063),(11, -22499262340)],[27,31,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,403189617608,0,2429494190557,[(27, -1685351065),(23, 32302842660),(15, -28124077925)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,393596191563,0,2741561839096,[(5, 363475145053)],[37,39,45,47,55,63,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,393668885646,0,2748385878043,[(37, -290776332),(7, 373831629962)],[39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,387135623031,0,2715719564968,[(37, 25842274128),(13, 373831629962)],[45,47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,387208317114,0,2716083035383,[(45, -363470415),(39, 32302842660),(15, 384188114871)],[47,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,399293701231,0,2402222775918,[(39, 4455051512004),(23, 51782424545)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,392833132699,0,2749831928893,[(55, 38763411192),(47, -33748893510),(31, 62138909454)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 19 (default : Site)) (HAppend.hAppend [⟨20,16479983228,0,105677538113,[(19, 1571332530796)],[83,87,91,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,16817053441,0,107362889178,[(83, -1685351065),(23, 1964165663495)],[87,95,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,10019414696,0,70472973085,[(83, 3474196359595),(27, 1964165663495)],[91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,10356484909,0,72495394363,[(91, -2022421278),(87, 38763411192),(31, 2356998796194)],[95,127]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨24,6460568532,0,45223979724,[(87, 62138909454),(55, 2356998796194)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 45223979724),(95, 72495394363),(63, 2749831928893)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,83,87,91,95,119]⟩
def initial : Sparse.Cells := [(25, 90, 18807158248638),(24, 16, 11353078468000),(23, 32, 7530863187763),(22, 7, 10540785442001),(21, 7, 1046661249008),(20, 2, -633812370701),(19, 42, -118613160715831),(18, 9, -11341544312932),(17, 15, -61493005307013),(16, 3, -10474716318227),(15, 4, -21283678488037),(14, 1, -4665043617185),(13, 18, -46739748764136),(12, 5, -5594623223963),(11, 5, -8136983995636),(10, 2, -3776477432293),(9, 8, -32936236379112),(8, 2, -6583178235094),(7, 3, -8686119586776),(6, 1, -2899372230948),(5, 3, -17739838984406),(4, 1, -5028518762238),(3, 2, -12709079718641),(2, 1, -6353771712532),(1, 1, -6354186884947),(0, 1, -6354114190864)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,46,[]⟩,⟨2,39,[]⟩]
def batchB002 : List Choice := [⟨3,18,[]⟩,⟨5,42,[15,16,29]⟩,⟨7,15,[6]⟩,⟨9,6,[]⟩,⟨11,3,[]⟩]
def batchB007 : List Choice := [⟨13,16,[1,8]⟩,⟨15,7,[1]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,8,[]⟩,⟨39,2,[]⟩,⟨45,3,[]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨83,5,[1,2]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R00624

namespace NOTTKernel.R00624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00624

namespace NOTTKernel.R00624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00624

namespace NOTTKernel.R00624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00624

namespace NOTTKernel.R00624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00624

namespace NOTTKernel.R00624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00624

namespace NOTTKernel.R00624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00624

namespace NOTTKernel.R00624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB007))
end NOTTKernel.R00624

namespace NOTTKernel.R00624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,19],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00624
