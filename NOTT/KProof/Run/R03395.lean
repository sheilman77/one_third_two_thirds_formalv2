import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03395
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,2,75],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10081678923280,[],[[40267613258400000,4,4,5],[47986619337080000,7,5,6],[32629210525060000000,1,7],[1545950746612000000000,5,6,7],[102098654100000000,1,0],[102098654100000000,1,1],[102098654100000000,1,2],[102098654100000000,1,3],[102098654100000000,1,4],[102098654100000000,1,5],[102098654100000000,1,6]]⟩
def wire : List Int := ((([8,2,-29168740240545,34,0,0,0,3334390110373,0,0,1,1,0,3324180244963,0,1,0,10209865410,2,1,1,6062838415199,0,1,0,-2728448304826,3,2,1,6052628549789,0,2,2,20419730820,1,-5456896609652,5,2,1,3343285202006,0,1,1,-38209914086,7,3,1,6101048329285] ++ [0,2,5,-8273289381837,3,-145259338488,9,2,1,3313970379553,0,1,1,20419730820,11,3,1,6042418684379,0,2,9,-8185344914478,3,30629596230,13,3,1,3333075336596,0,2,9,-57314871129,5,30629596230,15,4,1,6090838463875,0,3,13,-11031052509116,11,-193679117984,7,40839461640,21,3]) ++ ([1,2901084381560,0,1,5,1326602461338,23,4,1,5658847508839,0,2,21,-11031052509116,7,1768803281784,29,4,1,2890874516150,0,2,21,40839461640,13,1768803281784,31,5,1,5648637643429,0,3,29,-13788815636395,23,51049327050,15,2211004102230,39,4,1,472830416676,0,1,7,22512871650436,47,5] ++ [1,462620551266,0,2,39,51049327050,15,28141089563045,55,5,1,30629596230,0,2,39,2211004102230,23,28141089563045,63,6,1,20419730820,0,3,55,61259192460,47,2653204922676,31,33769307475654,66,2,1,7759388990273,0,1,2,-3393101150148,67,3,1,7749179124863,0,2,66,30629596230,3,-5089651725222])) ++ (([71,4,1,7797598904359,0,2,67,-193679117984,7,-6786202300296,75,4,1,7738969259453,0,2,67,40839461640,11,-6786202300296,79,5,1,7787389038949,0,3,75,-242098897480,71,51049327050,15,-8482752875370,87,5,1,7355398083913,0,2,71,2211004102230,23,-8482752875370,95,6,1,7345188218503,0,3] ++ [87,61259192460,79,2653204922676,31,-10179303450444,103,5,1,2169380991750,0,2,71,28141089563045,39,-8482752875370,111,6,1,2159171126340,0,3,103,61259192460,79,33769307475654,47,-10179303450444,119,6,1,1727180171304,0,3,103,2653204922676,87,33769307475654,55,-10179303450444,127,7,1,1716970305894,0,4,119,71469057870]) ++ ([111,3095405743122,95,39397525388263,63,-11875854025518,203,5,1,6021998953559,0,1,75,8584851529470,207,6,1,6070418733055,0,2,203,-290518676976,79,10301821835364,223,7,1,5628217912609,0,2,207,3095405743122,95,12018792141258,239,7,1,442200820446,0,2,207,39397525388263,111,12018792141258,255,8,1,0] ++ [0,3,239,3537606563568,223,45025743300872,127,13735762447152])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,203,207,223,239,255],34,255,-29168740240545,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3334390110373,0,18343753936247,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,203,207,223,239,255]⟩] (HAppend.hAppend [⟨1,3324180244963,0,18333544070837,[(0, 10209865410)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,203,207,223,239,255]⟩] [⟨2,6062838415199,0,26520203759092,[(0, -2728448304826)],[2,3,7,11,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6052628549789,0,26499784028272,[(2, 20419730820),(1, -5456896609652)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,203,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3343285202006,0,18371753984923,[(1, -38209914086)],[5,7,13,15,21,23,29,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,6101048329285,0,26645043366760,[(5, -8273289381837),(3, -145259338488)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,3313970379553,0,21565835527110,[(1, 20419730820)],[9,11,13,15,29,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6042418684379,0,32460523789371,[(9, -8185344914478),(3, 30629596230)],[11,15,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3333075336596,0,21623150398239,[(9, -57314871129),(5, 30629596230)],[13,15,29,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6090838463875,0,32654202907355,[(13, -11031052509116),(11, -193679117984),(7, 40839461640)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨10,2901084381560,0,19031204668023,[(5, 1326602461338)],[21,23,29,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,5658847508839,0,30062257177139,[(21, -11031052509116),(7, 1768803281784)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨12,2890874516150,0,21840400260893,[(21, 40839461640),(13, 1768803281784)],[29,31,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,5648637643429,0,35629215897288,[(29, -13788815636395),(23, 51049327050),(15, 2211004102230)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,472830416676,0,4132171716324,[(7, 22512871650436)],[39,47,55,63,103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,462620551266,0,4513113344310,[(39, 51049327050),(15, 28141089563045)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,30629596230,0,1921167614094,[(39, 2211004102230),(23, 28141089563045)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,20419730820,0,1859908421634,[(55, 61259192460),(47, 2653204922676),(31, 33769307475654)],[63,127,255]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨18,7759388990273,0,43595697938577,[(2, -3393101150148)],[66,67,71,75,79,87,95,103,111,119,127,203,207,223,239,255]⟩] [⟨19,7749179124863,0,43565068342347,[(66, 30629596230),(3, -5089651725222)],[67,71,75,79,87,95,103,111,119,127,203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,7797598904359,0,43758747460331,[(67, -193679117984),(7, -6786202300296)],[71,79,87,95,103,111,119,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,7738969259453,0,49083607283000,[(67, 40839461640),(11, -6786202300296)],[75,79,95,111,127,203,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,7787389038949,0,49325706180480,[(75, -242098897480),(71, 51049327050),(15, -8482752875370)],[79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,7355398083913,0,47576538980676,[(71, 2211004102230),(23, -8482752875370)],[87,95,119,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,7345188218503,0,53133287835415,[(87, 61259192460),(79, 2653204922676),(31, -10179303450444)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,2169380991750,0,15617657897286,[(71, 28141089563045),(39, -8482752875370)],[103,111,119,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,2159171126340,0,15556398704826,[(103, 61259192460),(79, 33769307475654),(47, -10179303450444)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1727180171304,0,13807231505022,[(103, 2653204922676),(87, 33769307475654),(55, -10179303450444)],[119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,1716970305894,0,13735762447152,[(119, 71469057870),(111, 3095405743122),(95, 39397525388263),(63, -11875854025518)],[127,255]⟩]) (HAppend.hAppend (List.replicate 75 (default : Site)) [⟨29,6021998953559,0,42644613274855,[(75, 8584851529470)],[203,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨30,6070418733055,0,42935131951831,[(203, -290518676976),(79, 10301821835364)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,5628217912609,0,45025743300872,[(207, 3095405743122),(95, 12018792141258)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨32,442200820446,0,3537606563568,[(207, 39397525388263),(111, 12018792141258)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨33,0,0,0,[(239, 3537606563568),(223, 45025743300872),(127, 13735762447152)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,203,207,223,239]⟩
def initial : Sparse.Cells := [(33, 281, 2263300406420332),(32, 66, 196286714979995),(31, 71, -2048191806562192),(30, 26, -811062010924741),(29, 6, -184412530853890),(28, 144, -1293054101944759),(27, 26, -291122945842286),(26, 40, -497738619840422),(25, 9, -130439398195187),(24, 45, -1858455991315233),(23, 10, -395636059278402),(22, 20, -830942804716275),(21, 6, -235921640030710),(20, 6, -237123547751283),(19, 3, -111931159349071),(18, 1, -35290289695519),(17, 33, -152396429806059),(16, 7, -55364283276213),(15, 11, -100321561219296),(14, 3, -36714129196064),(13, 15, -532864265942016),(12, 3, -82653228011110),(11, 4, -137847524639019),(10, 1, -27870137827883),(9, 8, -288889296508742),(8, 2, -58361536208435),(7, 3, -103754392165671),(6, 1, -29138110644315),(5, 3, -104252744147372),(4, 1, -29196740289221),(3, 2, -66492195799338),(2, 1, -31897188545371),(1, 1, -29158530375135),(0, 1, -29168740240545)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,18,[]⟩,⟨3,22,[]⟩,⟨5,28,[]⟩,⟨7,22,[]⟩]
def batchB004 : List Choice := [⟨9,8,[]⟩,⟨11,5,[]⟩,⟨13,6,[]⟩,⟨15,4,[]⟩,⟨21,8,[]⟩,⟨23,6,[]⟩,⟨29,3,[]⟩,⟨31,2,[]⟩,⟨39,20,[]⟩,⟨47,4,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩]
def batchB029 : List Choice := [⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB029))⟩
end NOTTKernel.R03395

namespace NOTTKernel.R03395
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03395

namespace NOTTKernel.R03395
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03395

namespace NOTTKernel.R03395
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03395

namespace NOTTKernel.R03395
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03395

namespace NOTTKernel.R03395
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03395

namespace NOTTKernel.R03395
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB029 : batchB029.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03395

namespace NOTTKernel.R03395
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB029))
end NOTTKernel.R03395

namespace NOTTKernel.R03395
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,2,75],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03395
