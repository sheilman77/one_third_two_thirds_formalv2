import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,63,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030323696436,[],[[246548024633000000,4,4,5],[250776491126300000,4,6,7],[24833297174810000,7,7,8],[12717125624630000000,32,8,200,1849,9245,3],[33692996040000000,1,0],[33692996040000000,1,1],[33692996040000000,1,2],[33692996040000000,1,3],[33692996040000000,1,4],[33692996040000000,1,5],[33692996040000000,1,6],[33692996040000000,1,7],[33692996040000000,1,8]]⟩
def wire : List Int := (([9,7,-20428130081987,23,0,0,0,2573748821358,0,0,1,1,0,2570379521754,0,1,0,3369299604,2,1,0,2570379521754,0,1,0,3369299604,3,2,1,2567010222150,0,2,2,6738599208,1,6738599208,5,2,1,2567010222150,0,1,1,6738599208,7,3,1,2743127884479] ++ [0,2,5,-528352986987,3,-528352986987,15,4,1,3536477148088,0,1,7,-3173397054436,23,4,1,94791376613,0,1,7,10593346031464,31,5,1,888140640222,0,2,23,-3966746318045,15,13241682539330,47,5,1,6001666418422,0,1,15,-12325946351670,63,6,1,3535895196096,0,2,47,14794627333956]) ++ ([31,-15886527335244,111,6,1,3307966922016,0,1,47,16162196978436,127,7,1,842195699690,0,2,111,17260398556282,63,18855896474842,191,7,1,2757164203455,0,1,63,5451116948487,255,8,1,63464707049,0,2,191,21549595971248,127,6229847941128,271,5,1,3473012441039,0,1,15,317323535245,287,6] ++ ([1,824675933173,0,2,271,15890019047196,31,380788242294,303,6,1,5938201711373,0,2,271,-14791135622004,47,380788242294,319,7,1,3472430489047,0,3,303,17260398556282,287,-18534281891118,63,444252949343,367,7,1,3244502214967,0,2,303,18855896474842,111,444252949343,383,8,1,778730992641,0,3,367,19726169778608] ++ [319,21549595971248,127,507717656392,447,8,1,2693699496406,0,2,319,6229847941128,191,507717656392,511,9,1,0,0,3,447,24243295467654,383,7008578933769,255,571182363441])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511],23,511,-20428130081987,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2573748821358,0,15878754069411,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511]⟩] [⟨1,2570379521754,0,15875384769807,[(0, 3369299604)],[1,3,5,7,15,23,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511]⟩]) (HAppend.hAppend [⟨2,2570379521754,0,15875384769807,[(0, 3369299604)],[2,3,7,15,23,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511]⟩] (HAppend.hAppend [⟨3,2567010222150,0,15868646170599,[(2, 6738599208),(1, 6738599208)],[3,7,15,23,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2567010222150,0,15868646170599,[(1, 6738599208)],[5,7,15,23,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2743127884479,0,16396999157586,[(5, -528352986987),(3, -528352986987)],[7,15,23,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3536477148088,0,23012081983497,[(7, -3173397054436)],[15,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,94791376613,0,5803653126122,[(7, 10593346031464)],[23,31,63,127,191,255,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,888140640222,0,9770399444167,[(23, -3966746318045),(15, 13241682539330)],[31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6001666418422,0,40223625839287,[(15, -12325946351670)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,3535895196096,0,25656926779411,[(47, 14794627333956),(31, -15886527335244)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨11,3307966922016,0,24061428860851,[(47, 16162196978436)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,842195699690,0,6801030304569,[(111, 17260398556282),(63, 18855896474842)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,2757164203455,0,22120778334689,[(63, 5451116948487)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,63464707049,0,571182363441,[(191, 21549595971248),(127, 6229847941128)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,3473012441039,0,25913912061095,[(15, 317323535245)],[271,287,303,319,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,824675933173,0,10023893013899,[(271, 15890019047196),(31, 380788242294)],[287,319,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,5938201711373,0,45590645187219,[(271, -14791135622004),(47, 380788242294)],[303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,3472430489047,0,28558174905017,[(303, 17260398556282),(287, -18534281891118),(63, 444252949343)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨19,3244502214967,0,26734748712377,[(303, 18855896474842),(111, 444252949343)],[367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,778730992641,0,7008578933769,[(367, 19726169778608),(319, 21549595971248),(127, 507717656392)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,2693699496406,0,24243295467654,[(319, 6229847941128),(191, 507717656392)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 24243295467654),(383, 7008578933769),(255, 571182363441)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,111,127,191,255,271,287,303,319,367,383,447]⟩
def initial : Sparse.Cells := [(22, 99, 324312621213528),(21, 33, -648855772270899),(20, 45, -160907462991234),(19, 9, -170357971032408),(18, 24, -616135601137449),(17, 6, -223975543935993),(16, 9, -97046154898740),(15, 3, -71407346068059),(14, 21, 6666224391213),(13, 9, -186805980628050),(12, 12, -75232334015505),(11, 3, -60850564793496),(10, 9, -235866033164433),(9, 3, -109337155728804),(8, 6, -75593595426033),(7, 3, -31059087416094),(6, 3, -72359316673794),(5, 3, -62839125510486),(4, 1, -20418022183175),(3, 2, -40836044366350),(2, 1, -20424760782383),(1, 1, -20424760782383),(0, 1, -20428130081987)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,2,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10428

namespace NOTTKernel.R10428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10428

namespace NOTTKernel.R10428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10428

namespace NOTTKernel.R10428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10428

namespace NOTTKernel.R10428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10428

namespace NOTTKernel.R10428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10428

namespace NOTTKernel.R10428
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,63,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10428
