import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06388
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,11,79],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053161223128,[],[[401712502334300000,4,5,6],[1130504321265000000000,5,3,6],[1965749953315000000000,5,6,7],[2886620702077000000,27,8688],[66451528910000000,1,0],[66451528910000000,1,1],[66451528910000000,1,2],[66451528910000000,1,3],[66451528910000000,1,4],[66451528910000000,1,5],[66451528910000000,1,6],[66451528910000000,1,7]]⟩
def wire : List Int := (([8,6,-23828225515651,21,0,0,0,2939781925203,-17319724212462,0,1,1,0,4063641093577,-17319724212462,1,0,-1123859168374,2,1,1,2933136772312,0,1,0,6645152891,3,2,1,4056995940686,0,2,2,-2247718336748,1,13290305782,5,2,1,4056995940686,-17319724212462,1,1,13290305782,7,3,1,4050350787795] ++ [0,2,5,19935458673,3,19935458673,9,2,1,1795987298156,-17319724212462,1,1,4535307590842,11,3,1,4047538800280,0,2,9,-6754654506372,3,28371421218,13,3,1,1789342145265,-17319724212462,2,9,19935458673,5,6802961386263,15,4,1,4040893647389,0,3,13,-9006206008496,11,26580611564,7,37828561624,23,4]) ++ ([1,4336152336604,0,1,7,-1143206195236,31,5,1,4326695196198,0,2,23,47285702030,15,-1429007744045,55,5,1,19935458671,0,1,23,21581084389665,63,6,1,10478318265,0,2,55,56742842436,31,25897301267598,75,4,1,4964576383668,0,1,11,-3668150333552,79,5,1,4957931230777,0,2] ++ ([75,33225764455,15,-4585187916940,95,6,1,5243732779586,0,2,79,-1714809292854,31,-5502225500328,127,7,1,927515901653,0,2,95,30213518145531,63,-6419263083716,207,6,1,4030415329124,0,1,79,5565095409918,223,7,1,4316216877933,0,2,207,-2000610841663,95,6492611311571,255,8,1,0,0,2] ++ [223,34529735023464,127,7420127213224])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,75,79,95,127,207,223,255],21,255,-23828225515651,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2939781925203,-17319724212462,19274347441189,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,75,79,95,127,207,223,255]⟩] [⟨1,4063641093577,-17319724212462,21018194694080,[(0, -1123859168374)],[1,3,5,7,9,11,13,15,23,31,55,63,75,79,95,127,207,223,255]⟩]) (HAppend.hAppend [⟨2,2933136772312,0,19267702288298,[(0, 6645152891)],[2,3,7,11,15,23,31,55,63,75,79,95,127,207,223,255]⟩] [⟨3,4056995940686,0,21515420625046,[(2, -2247718336748),(1, 13290305782)],[3,7,11,15,23,31,55,63,75,79,95,127,207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4056995940686,-17319724212462,21515420625046,[(1, 13290305782)],[5,7,13,15,23,31,55,63,79,95,127,207,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4050350787795,0,21495485166373,[(5, 19935458673),(3, 19935458673)],[7,15,23,31,55,63,79,95,127,207,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1795987298156,-17319724212462,16482887103238,[(1, 4535307590842)],[9,11,13,15,31,63,75,79,95,127,207,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4047538800280,0,25495738264625,[(9, -6754654506372),(3, 28371421218)],[11,15,31,63,75,79,95,127,207,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1789342145265,-17319724212462,16462951644565,[(9, 19935458673),(5, 6802961386263)],[13,15,31,63,79,95,127,207,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4040893647389,0,25469157653061,[(13, -9006206008496),(11, 26580611564),(7, 37828561624)],[15,31,63,79,95,127,207,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4336152336604,0,22638691361609,[(7, -1143206195236)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,4326695196198,0,26898165397106,[(23, 47285702030),(15, -1429007744045)],[31,63,95,127,223,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨12,19935458671,0,1057606971944,[(23, 21581084389665)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,10478318265,0,1000864129508,[(55, 56742842436),(31, 25897301267598)],[63,127,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨14,4964576383668,0,35952061830356,[(11, -3668150333552)],[75,79,95,127,207,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4957931230777,0,35918836065901,[(75, 33225764455),(15, -4585187916940)],[79,95,127,207,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5243732779586,0,37633645358755,[(79, -1714809292854),(31, -5502225500328)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,927515901653,0,7420127213224,[(95, 30213518145531),(63, -6419263083716)],[127,255]⟩] (List.replicate 79 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4030415329124,0,32529124181801,[(79, 5565095409918)],[207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,4316216877933,0,34529735023464,[(207, -2000610841663),(95, 6492611311571)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(223, 34529735023464),(127, 7420127213224)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,75,79,95,127,207,223]⟩
def initial : Sparse.Cells := [(20, 69, 364054438708115),(19, 33, -870450792003239),(18, 11, -274854731407346),(17, 36, -172100604739022),(16, 22, -716426790192162),(15, 11, -336070780916444),(14, 3, -89127232835526),(13, 14, -30501530576518),(12, 3, -14573446496688),(11, 11, -300968626550716),(10, 3, -79316699665683),(9, 8, -210361722038763),(8, 2, -73172123051414),(7, 3, -78122781834870),(6, 1, -37736501305645),(5, 3, -75887081079975),(4, 1, -42258518590705),(3, 2, -51008093077751),(2, 1, -23821580362760),(1, 1, -42271808896487),(0, 1, -41147949728113)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,12,[]⟩,⟨7,5,[]⟩,⟨9,10,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06388

namespace NOTTKernel.R06388
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06388

namespace NOTTKernel.R06388
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06388

namespace NOTTKernel.R06388
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06388

namespace NOTTKernel.R06388
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06388

namespace NOTTKernel.R06388
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06388

namespace NOTTKernel.R06388
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,11,79],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06388
