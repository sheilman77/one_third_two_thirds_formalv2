import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09973
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,7,15,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001724099581,[],[[611941206274600000,0,1,2],[90707336491300000,0,4,5],[259999636907900000,0,5,6],[3737645032030000000,1,6],[2462999400000000,1,0],[2462999400000000,1,1],[2462999400000000,1,2],[2462999400000000,1,3],[2462999400000000,1,4],[2462999400000000,1,5]]⟩
def wire : List Int := (([7,7,-6344210338601,16,0,0,0,375242302843,0,0,1,1,0,374996002903,0,1,0,246299940,2,1,0,374996002903,0,1,0,246299940,3,2,1,374749702963,0,2,2,492599880,1,492599880,5,2,1,374749702963,0,1,1,6119904662626,7,3,1,374503403023] ++ [0,2,5,738899820,3,738899820,13,3,1,374503403023,0,1,5,738899820,15,4,1,374257103083,0,2,13,985199760,7,985199760,23,4,1,374257103083,0,1,7,985199760,31,5,1,374010803143,0,2,23,1231499700,15,1231499700,47,5,1,374010803143,0,1]) ++ ([15,908304864613,63,6,1,373764503203,0,2,47,1477799640,31,1477799640,79,5,1,492599880,0,1,15,4468818885094,95,6,1,246299940,0,2,79,1477799640,31,4842583388297,111,6,1,246299940,0,2,79,908551164553,47,2242587019218,127,7,1,0,0,3,111,1724099580] ++ [95,1724099580,63,2616351522421]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,47,63,79,95,111,127],16,127,-6344210338601,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,375242302843,0,2621523821161,[],[0,1,2,3,5,7,13,15,23,31,47,63,79,95,111,127]⟩] (HAppend.hAppend [⟨1,374996002903,0,2621277521221,[(0, 246299940)],[1,3,5,7,13,15,23,31,47,63,79,95,111,127]⟩] [⟨2,374996002903,0,2621277521221,[(0, 246299940)],[2,3,7,15,23,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,374749702963,0,2620784921341,[(2, 492599880),(1, 492599880)],[3,7,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,374749702963,0,2620784921341,[(1, 6119904662626)],[5,7,13,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,374503403023,0,2620046021521,[(5, 738899820),(3, 738899820)],[7,15,23,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,374503403023,0,2620046021521,[(5, 738899820)],[13,15,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,374257103083,0,2619060821761,[(13, 985199760),(7, 985199760)],[15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,374257103083,0,2619060821761,[(7, 985199760)],[23,31,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,374010803143,0,2617829322061,[(23, 1231499700),(15, 1231499700)],[31,63,95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,374010803143,0,2244311118798,[(15, 908304864613)],[47,63,111,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,373764503203,0,2616351522421,[(47, 1477799640),(31, 1477799640)],[63,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,492599880,0,3201899220,[(15, 4468818885094)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,246299940,0,1724099580,[(79, 1477799640),(31, 4842583388297)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,246299940,0,1724099580,[(79, 908551164553),(47, 2242587019218)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,0,0,0,[(111, 1724099580),(95, 1724099580),(63, 2616351522421)],[127]⟩])))))).toArray,[3,5,7,13,15,23,31,47,63,79,95,111]⟩
def initial : Sparse.Cells := [(15, 30, 13791007782284),(14, 8, 7856717271288),(13, 11, 12625730537434),(12, 4, 4747110309064),(11, 11, -35504064665089),(10, 4, -9494945772860),(9, 7, -26025374688269),(8, 3, -12905829954857),(7, 4, -13128165231312),(6, 1, -223320476215),(5, 3, -12908785554137),(4, 1, -224059376035),(3, 2, -12686942877562),(2, 1, -6343964038661),(1, 1, -6343964038661),(0, 1, -6344210338601)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,24,27,29,40,43,57,60,62,76,79,86,92]
def hB000P00000_2 : List Nat := [97,100]
def batchB000 : List Choice := [⟨3,101,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,6,[]⟩,⟨7,14,[13]⟩,⟨13,3,[]⟩,⟨15,4,[]⟩,⟨23,7,[6]⟩,⟨31,3,[2]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R09973

namespace NOTTKernel.R09973
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09973

namespace NOTTKernel.R09973
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09973

namespace NOTTKernel.R09973
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09973

namespace NOTTKernel.R09973
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 11, 365120600737118031396050414185359992606295019332744566975484191474464268317107538046826274505561439663546747795711475411959295999025797610993862534741613495486623102832397347839917954575247093134950521387356321809728480141523337407451346916603029726410674538690334662480842305778796821902613628915023688611474683653107192703297415145978435810251559184527654927)] 7 4650273405590097115139)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 11, 365120600737118031396050414185359992606295019332744566975484191474464268317107538046826274505561439663546747795711475411959295999025797610993862534741613495486623102832397347839917954575247093134950521387356321809728480141523337407451346916603029726410674538690334662480842305778796821902613628915023688611474683653107192703297415145978435810251559184527654927)] 2 129071)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 101 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 5 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09973

namespace NOTTKernel.R09973
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09973

namespace NOTTKernel.R09973
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09973

namespace NOTTKernel.R09973
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R09973

namespace NOTTKernel.R09973
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,7,15,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09973
