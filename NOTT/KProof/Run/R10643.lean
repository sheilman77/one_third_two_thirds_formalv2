import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10643
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,47,175],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035200218789,[],[[50000000000000000,7,4,5],[1250166666667000000000,5,5,7],[18749166666665000000,32,8,200,1849,9245,3],[39111354210000000,1,0],[39111354210000000,1,1],[39111354210000000,1,2],[39111354210000000,1,3],[39111354210000000,1,4],[39111354210000000,1,5],[39111354210000000,1,6],[39111354210000000,1,7],[39111354210000000,1,8]]⟩
def wire : List Int := (([9,7,-33225332568197,18,0,0,0,3785033552122,0,0,1,1,0,3781122416701,0,1,0,3911135421,2,1,0,3781122416701,0,1,0,3911135421,3,2,1,3777211281280,0,2,2,7822270842,1,7822270842,5,2,1,3777211281280,0,1,1,7822270842,7,3,1,3773300145859] ++ [0,2,5,11733406263,3,11733406263,15,4,1,6262305677105,0,1,7,-9956022124984,31,5,1,15644541684,0,1,15,31233305677105,47,5,1,8758061208350,0,1,15,-12478777656225,63,6,1,2511400072929,0,2,47,37479966812526,31,-14974533187470,95,6,1,11733406263,0,1,31,23466812526]) ++ ([127,7,1,2507488937508,0,2,95,-17470288718715,63,27377947947,175,6,1,10004316739596,0,1,47,-7477533187476,191,7,1,3757655604175,0,2,175,43726627947947,63,-8723788718722,255,8,1,3753744468754,0,2,191,31289083368,127,-9970044249968,431,7,1,6250572270842,0,1,175,26276211281278,447,8] ++ [1,3911135421,0,2,431,49973289083368,191,30029955750032,511,9,1,0,0,2,447,35200218789,255,33783700218786]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,175,191,255,431,447,511],18,511,-33225332568197,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3785033552122,0,27667584427276,[],[0,1,2,3,5,7,15,31,47,63,95,127,175,191,255,431,447,511]⟩] [⟨1,3781122416701,0,27663673291855,[(0, 3911135421)],[1,3,5,7,15,31,47,63,95,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend [⟨2,3781122416701,0,27663673291855,[(0, 3911135421)],[2,3,7,15,31,47,63,95,127,175,191,255,431,447,511]⟩] [⟨3,3777211281280,0,27655851021013,[(2, 7822270842),(1, 7822270842)],[3,7,15,31,47,63,95,127,175,191,255,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3777211281280,0,27655851021013,[(1, 7822270842)],[5,7,15,31,47,63,95,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3773300145859,0,27644117614750,[(5, 11733406263),(3, 11733406263)],[7,15,31,47,63,95,127,175,191,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6262305677105,0,37600139739734,[(7, -9956022124984)],[15,31,47,63,95,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,15644541684,0,6366834062629,[(15, 31233305677105)],[31,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,8758061208350,0,58821334062625,[(15, -12478777656225)],[47,63,127,175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,2511400072929,0,21341367250099,[(47, 37479966812526),(31, -14974533187470)],[63,127,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,11733406263,0,6343367250103,[(31, 23466812526)],[95,127,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,2507488937508,0,23813655968818,[(95, -17470288718715),(63, 27377947947)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨12,10004316739596,0,73791783916768,[(47, -7477533187476)],[175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,3757655604175,0,30065155968821,[(175, 43726627947947),(63, -8723788718722)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,3753744468754,0,33783700218786,[(191, 31289083368),(127, -9970044249968)],[255,511]⟩]) (HAppend.hAppend (List.replicate 175 (default : Site)) [⟨15,6250572270842,0,50008489302157,[(175, 26276211281278)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,3911135421,0,35200218789,[(431, 49973289083368),(191, 30029955750032)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,0,0,0,[(447, 35200218789),(255, 33783700218786)],[511]⟩])))))).toArray,[3,5,7,15,31,47,63,95,127,175,191,255,431,447]⟩
def initial : Sparse.Cells := [(17, 30, 114292555772355),(16, 12, 64002619683477),(15, 3, -110513962329234),(14, 18, -558239070474738),(13, 9, -245672886987681),(12, 3, -189342596173068),(11, 9, -223117386987657),(10, 3, -35703346173072),(9, 6, -135167442346122),(8, 3, -166909996610640),(7, 3, -35773746610650),(6, 3, -129473663641965),(5, 3, -99605597267013),(4, 1, -33213599161934),(3, 2, -66427198323868),(2, 1, -33221421432776),(1, 1, -33221421432776),(0, 1, -33225332568197)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,5,[]⟩,⟨31,6,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10643

namespace NOTTKernel.R10643
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10643

namespace NOTTKernel.R10643
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10643

namespace NOTTKernel.R10643
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10643

namespace NOTTKernel.R10643
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10643

namespace NOTTKernel.R10643
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10643

namespace NOTTKernel.R10643
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,47,175],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10643
