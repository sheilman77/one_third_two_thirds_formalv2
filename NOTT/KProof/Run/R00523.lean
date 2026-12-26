import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00523
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,19],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006588498846,[],[[334188815088200000,0,2,3],[603838563313100000,0,3,4],[2753099511800000,4,5,6],[29609761043400000000,25,6,20,157],[9412141210000000,1,0],[9412141210000000,1,1],[9412141210000000,1,2],[9412141210000000,1,3],[9412141210000000,1,4],[9412141210000000,1,5],[9412141210000000,1,6]]⟩
def wire : List Int := (([7,4,-7803537405365,25,0,0,0,598783719713,0,0,1,1,1,597842505592,0,1,0,941214121,2,1,1,597842505592,0,1,0,941214121,3,2,1,596901291471,0,2,2,1882428242,1,1882428242,5,2,1,596901291471,0,1,1,1882428242,7,3,1,597964333795] ++ ([0,2,5,-3189126972,3,-3189126972,9,2,1,596901291471,0,1,1,3343770579124,11,3,1,595960077350,0,2,9,2823642363,3,3344711793245,13,3,1,595960077350,0,2,9,2823642363,5,2823642363,15,4,1,597023119674,0,3,13,-4252169296,11,-4252169296,7,3764856484,18,2] ++ [1,596901291471,0,1,2,6040268061373,19,3,1,597964333795,0,2,18,-3189126972,3,6035196506159,23,4,1,599027376119,0,2,19,-4252169296,7,6034133463835,27,4,1,597023119674,0,2,19,3345653007366,11,-4252169296,31,5,1,598086161998,0,3,27,-5315211620,23,4706070605,15,-5315211620])) ++ ([39,4,1,567487868112,0,1,7,121905862732,47,5,1,566546653991,0,2,39,4706070605,15,152382328415,55,5,1,568550910436,0,2,39,6033070421511,23,152382328415,63,6,1,567609696315,0,3,55,5647284726,47,-6378253944,31,182858794098,83,4,1,30354637480,0,1,19,2270438785260] ++ ([87,5,1,31417679804,0,2,83,-5315211620,23,2838048481575,91,5,1,29413423359,0,2,83,3346594221487,27,2838048481575,95,6,1,30476465683,0,3,91,-6378253944,87,5647284726,31,3405658177890,119,6,1,941214121,0,2,87,182858794098,55,3405658177890,127,7,1,0,0,3] ++ [119,6588498847,95,213335259781,63,3973267874205])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,83,87,91,95,119,127],25,127,-7803537405365,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,598783719713,0,3615073341481,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩] [⟨1,597842505592,0,3614132127360,[(0, 941214121)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩]) (HAppend.hAppend [⟨2,597842505592,0,3616136383805,[(0, 941214121)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩] (HAppend.hAppend [⟨3,596901291471,0,3614253955563,[(2, 1882428242),(1, 1882428242)],[3,7,11,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,596901291471,0,3612249699118,[(1, 1882428242)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,597964333795,0,3617443082535,[(5, -3189126972),(3, -3189126972)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,596901291471,0,3043576960479,[(1, 3343770579124)],[9,11,13,15,27,31,47,63,91,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,595960077350,0,3040753318116,[(9, 2823642363),(3, 3344711793245)],[11,15,27,31,47,63,91,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,595960077350,0,3609426056755,[(9, 2823642363),(5, 2823642363)],[13,15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,597023119674,0,3613678226051,[(13, -4252169296),(11, -4252169296),(7, 3764856484)],[15,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,596901291471,0,2451381739613,[(2, 6040268061373)],[18,19,23,27,31,55,63,83,87,91,95,119,127]⟩] [⟨11,597964333795,0,2454570866585,[(18, -3189126972),(3, 6035196506159)],[19,23,27,31,55,63,83,87,91,95,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,599027376119,0,3027495774520,[(19, -4252169296),(7, 6034133463835)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,597023119674,0,3045005487412,[(19, 3345653007366),(11, -4252169296)],[27,31,63,91,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,598086161998,0,3618993437671,[(27, -5315211620),(23, 4706070605),(15, -5315211620)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,567487868112,0,3971595690866,[(7, 121905862732)],[39,47,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,566546653991,0,3966889620261,[(39, 4706070605),(15, 152382328415)],[47,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,568550910436,0,3412246676737,[(39, 6033070421511),(23, 152382328415)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,567609696315,0,3973267874205,[(55, 5647284726),(47, -6378253944),(31, 182858794098)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 19 (default : Site)) (HAppend.hAppend [⟨19,30354637480,0,184132081325,[(19, 2270438785260)],[83,87,91,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨20,31417679804,0,189447292945,[(83, -5315211620),(23, 2838048481575)],[87,95,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,29413423359,0,206957005837,[(83, 3346594221487),(27, 2838048481575)],[91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,30476465683,0,213335259781,[(91, -6378253944),(87, 5647284726),(31, 3405658177890)],[95,127]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨23,941214121,0,6588498847,[(87, 182858794098),(55, 3405658177890)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,0,0,0,[(119, 6588498847),(95, 213335259781),(63, 3973267874205)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,83,87,91,95,119]⟩
def initial : Sparse.Cells := [(24, 96, 70100561180086),(23, 18, 25554043627362),(22, 38, 27608839883326),(21, 9, 19942482973572),(20, 9, 7908493283007),(19, 3, 1514764585251),(18, 40, -150218370149726),(17, 9, -14651102403537),(16, 11, -70856387189208),(15, 3, -23045991081726),(14, 20, -68348721208091),(13, 6, -8640355165590),(12, 6, -10618616556834),(11, 3, -5296551770529),(10, 1, -1762328129871),(9, 8, -49043572946617),(8, 2, -12253892090396),(7, 3, -13368005909271),(6, 1, -4458825612120),(5, 3, -23411708669922),(4, 1, -7800713763002),(3, 2, -15601427526004),(2, 1, -7802596191244),(1, 1, -7802596191244),(0, 1, -7803537405365)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,44,[]⟩,⟨2,26,[]⟩,⟨3,16,[]⟩]
def batchB003 : List Choice := [⟨5,24,[]⟩,⟨7,8,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,4,[]⟩,⟨15,2,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R00523

namespace NOTTKernel.R00523
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00523

namespace NOTTKernel.R00523
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00523

namespace NOTTKernel.R00523
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00523

namespace NOTTKernel.R00523
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00523

namespace NOTTKernel.R00523
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00523

namespace NOTTKernel.R00523
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R00523

namespace NOTTKernel.R00523
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,19],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00523
