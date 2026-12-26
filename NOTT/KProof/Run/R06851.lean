import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06851
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019444518224,[],[[245167126934200000,4,3,4],[37741643653290000,7,4,5],[1322493095987000000000,5,5,7],[122583563467100000000,25,7,20,173],[24305647780000000,1,0],[24305647780000000,1,1],[24305647780000000,1,2],[24305647780000000,1,3],[24305647780000000,1,4],[24305647780000000,1,5],[24305647780000000,1,6],[24305647780000000,1,7]]⟩
def wire : List Int := (([8,1,-19110083551664,26,0,0,0,2471115787563,0,0,1,1,1,2468685222785,0,1,0,2430564778,2,1,1,2468685222785,0,1,0,2430564778,3,2,1,2644736326416,0,2,2,-352102207262,1,-352102207262,5,2,1,4905297975406,0,1,1,-4873225505242,7,3,1,5081349079037] ++ ([0,2,5,-528153310893,3,-7309838257863,11,3,1,12152823888,0,1,3,7897750507584,15,4,1,2448765576509,0,2,11,-9746451010484,7,10530334010112,21,3,1,2463824093231,0,1,5,7324421646525,23,4,1,2639875196862,0,2,21,-704204414524,7,9765895528700,31,5,1,7291694334,0,2] ++ [23,13162917512640,15,12207369410875,37,3,1,6032045583983,0,1,5,-3380242825731,39,4,1,6208096687614,0,2,37,-704204414524,7,-4506990434308,47,5,1,3575513185086,0,2,39,13162917512640,15,-5633738042885,53,4,1,3590571701808,0,2,37,9765895528700,21,-4506990434308,55,5,1,3766622805439,0,3])) ++ ([53,-880255518155,39,12207369410875,23,-5633738042885,63,6,1,1134039302911,0,3,55,15795501015168,47,14648843293050,31,-6760485651462,75,4,1,9722259110,0,1,11,9722259112,79,5,1,2446335011731,0,2,75,-12183063763105,15,12152823890,95,6,1,4861129556,0,2,79,14648843293050,31,14583388668,111,6] ++ ([1,3573082620308,0,2,79,-6760485651462,47,14583388668,127,7,1,1131608738133,0,3,111,17090317175225,95,-7887233260039,63,17013953446,175,6,1,2443904446953,0,1,47,6789652428798,191,7,1,2430564778,0,2,175,17090317175225,63,7921261166931,239,7,1,2441473882175,0,2,175,17013953446,111,7921261166931] ++ [255,8,1,0,0,3,239,19531791057400,191,19444518224,127,9052869905064])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,175,191,239,255],26,255,-19110083551664,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2471115787563,0,11189217299182,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨1,2468685222785,0,11186786734404,[(0, 2430564778)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,175,191,239,255]⟩] [⟨2,2468685222785,0,11186786734404,[(0, 2430564778)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend [⟨3,2644736326416,0,11538888941666,[(2, -352102207262),(1, -352102207262)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4905297975406,0,20963354778334,[(1, -4873225505242)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5081349079037,0,23917923454680,[(5, -528153310893),(3, -7309838257863)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,12152823888,0,3641138434082,[(3, 7897750507584)],[11,15,31,47,63,75,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2448765576509,0,13387589444568,[(11, -9746451010484),(7, 10530334010112)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2463824093231,0,13638933131809,[(5, 7324421646525)],[21,23,31,53,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2639875196862,0,14343137546333,[(21, -704204414524),(7, 9765895528700)],[23,31,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,7291694334,0,1180220033693,[(23, 13162917512640),(15, 12207369410875)],[31,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,6032045583983,0,32621846710868,[(5, -3380242825731)],[37,39,47,53,55,63,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,6208096687614,0,35752466490845,[(37, -704204414524),(7, -4506990434308)],[39,47,55,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3575513185086,0,22589548978205,[(39, 13162917512640),(15, -5633738042885)],[47,63,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,3590571701808,0,22855951182168,[(37, 9765895528700),(21, -4506990434308)],[53,55,63,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,3766622805439,0,23736206700323,[(53, -880255518155),(39, 12207369410875),(23, -5633738042885)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1134039302911,0,7940705685155,[(55, 15795501015168),(47, 14648843293050),(31, -6760485651462)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨17,9722259110,0,3631416174970,[(11, 9722259112)],[75,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨18,2446335011731,0,15814479938075,[(75, -12183063763105),(15, 12152823890)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,4861129556,0,1165636645025,[(79, 14648843293050),(31, 14583388668)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,3573082620308,0,26143187080289,[(79, -6760485651462),(47, 14583388668)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,1131608738133,0,9052869905064,[(111, 17090317175225),(95, -7887233260039),(63, 17013953446)],[127,255]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨22,2443904446953,0,17109761693449,[(47, 6789652428798)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,2430564778,0,19444518224,[(175, 17090317175225),(63, 7921261166931)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨24,2441473882175,0,19531791057400,[(175, 17013953446),(111, 7921261166931)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 19531791057400),(191, 19444518224),(127, 9052869905064)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(25, 122, 231579378336818),(24, 25, -364127357237633),(23, 37, 55746767978433),(22, 9, -123118792117836),(21, 60, -492226450317110),(20, 16, -367901869371707),(19, 16, -75307707130043),(18, 7, -136484056332467),(17, 2, -23104564854904),(16, 28, -196742607154824),(15, 10, -199970367756840),(14, 2, -38758673069070),(13, 9, -184225663977018),(12, 4, -119634515742350),(11, 1, -27361121317859),(10, 9, -41496804346938),(9, 4, -66111193381070),(8, 1, -16656456845603),(7, 5, -89074128070803),(6, 2, -23124009373128),(5, 3, -78048218707043),(4, 1, -23980878492128),(3, 2, -38919510388296),(2, 1, -19107652986886),(1, 1, -19107652986886),(0, 1, -19110083551664)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,43,[]⟩,⟨2,44,[]⟩]
def batchB002 : List Choice := [⟨3,30,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩,⟨11,27,[]⟩,⟨15,10,[]⟩]
def batchB007 : List Choice := [⟨21,13,[]⟩,⟨23,8,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,8,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R06851

namespace NOTTKernel.R06851
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06851

namespace NOTTKernel.R06851
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06851

namespace NOTTKernel.R06851
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06851

namespace NOTTKernel.R06851
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06851

namespace NOTTKernel.R06851
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06851

namespace NOTTKernel.R06851
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06851

namespace NOTTKernel.R06851
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB007))
end NOTTKernel.R06851

namespace NOTTKernel.R06851
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06851
