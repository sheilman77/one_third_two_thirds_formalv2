import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012513950673,[],[[39210794529540000,7,3,4],[3187075491800000,2,5,6],[1196406506567000000000,5,4,6],[22309100377820000,7,6,7],[129393124643100000000,25,7,20,173],[15642438340000000,1,0],[15642438340000000,1,1],[15642438340000000,1,2],[15642438340000000,1,3],[15642438340000000,1,4],[15642438340000000,1,5],[15642438340000000,1,6],[15642438340000000,1,7]]⟩
def wire : List Int := (([8,1,-19437044109116,21,0,0,0,2600376443532,0,0,1,1,1,2598812199698,0,1,0,1564243834,2,1,1,2598812199698,0,1,0,1564243834,3,2,1,2597247955864,0,2,2,3128487668,1,3128487668,5,2,1,2597247955864,0,1,1,3128487668,7,3,1,5321167206520] ++ [0,2,5,-8171757751968,3,-8171757751968,15,4,1,423939211701,0,1,7,19588911979276,23,4,1,6847869402506,0,1,7,-6106808783944,31,5,1,1950641407687,0,2,23,24486139974095,15,-7633510979930,47,5,1,358633458031,0,1,15,326528768350,63,6,1,1885335654017,0,2,47,-9160213175916]) ++ ([31,391834522020,95,6,1,423822452584,0,1,31,9160913730618,127,7,1,358516698914,0,2,95,457140275690,63,10687732685721,135,4,1,4962650507606,0,1,7,1434066795656,143,5,1,65422512787,0,2,135,24486139974095,15,1792583494570,151,5,1,6489352703592,0,2,135,-7633510979930,23,1792583494570] ++ ([159,6,1,1592124708773,0,3,151,29383367968914,143,-9160213175916,31,2151100193484,175,6,1,116759117,0,2,143,391834522020,47,2151100193484,191,7,1,1526818955103,0,3,175,-10686915371902,159,457140275690,63,2509616892398,223,7,1,65305753670,0,2,159,10687732685721,95,2509616892398,255,8,1,0] ++ [0,3,223,522446029360,191,12214551640824,127,2868133591312])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,135,143,151,159,175,191,223,255],21,255,-19437044109116,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2600376443532,0,15133901244322,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,135,143,151,159,175,191,223,255]⟩] [⟨1,2598812199698,0,15132337000488,[(0, 1564243834)],[1,3,5,7,15,23,31,47,63,95,127,135,143,151,159,175,191,223,255]⟩]) (HAppend.hAppend [⟨2,2598812199698,0,15132337000488,[(0, 1564243834)],[2,3,7,15,23,31,47,63,95,127,135,143,151,159,175,191,223,255]⟩] [⟨3,2597247955864,0,15129208512820,[(2, 3128487668),(1, 3128487668)],[3,7,15,23,31,47,63,95,127,135,143,151,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2597247955864,0,15129208512820,[(1, 3128487668)],[5,7,15,23,31,47,63,95,127,135,143,151,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5321167206520,0,23300966264788,[(5, -8171757751968),(3, -8171757751968)],[7,15,23,31,47,63,95,127,135,143,151,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,423939211701,0,3712054285512,[(7, 19588911979276)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,6847869402506,0,36679116626471,[(7, -6106808783944)],[23,31,63,95,127,151,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,1950641407687,0,12192976652376,[(23, 24486139974095),(15, -7633510979930)],[31,63,95,127,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,358633458031,0,3678736462406,[(15, 326528768350)],[47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,1885335654017,0,13555866277033,[(47, -9160213175916),(31, 391834522020)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,423822452584,0,3032062921758,[(31, 9160913730618)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨12,358516698914,0,2868133591312,[(95, 457140275690),(63, 10687732685721)],[127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,4962650507606,0,26405610765037,[(7, 1434066795656)],[135,143,151,159,175,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,65422512787,0,1919470790942,[(135, 24486139974095),(15, 1792583494570)],[143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6489352703592,0,40593546683995,[(135, -7633510979930),(23, 1792583494570)],[151,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1592124708773,0,11210178715081,[(151, 29383367968914),(143, -9160213175916),(31, 2151100193484)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,116759117,0,1527636268922,[(143, 391834522020),(47, 2151100193484)],[175,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1526818955103,0,12214551640824,[(175, -10686915371902),(159, 457140275690),(63, 2509616892398)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,65305753670,0,522446029360,[(159, 10687732685721),(95, 2509616892398)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(223, 522446029360),(191, 12214551640824),(127, 2868133591312)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,135,143,151,159,175,191,223]⟩
def initial : Sparse.Cells := [(20, 75, 90843064111794),(19, 24, 26521774336827),(18, 36, -387424642118856),(17, 9, -37981245479997),(16, 18, -161260139535246),(15, 6, -197165663198436),(14, 6, -23719548046701),(13, 3, -78510127001778),(12, 15, -43538635750161),(11, 6, -19654975825293),(10, 9, -122816095750497),(9, 3, -23066005145868),(8, 6, -74620458209001),(7, 3, -101132753740578),(6, 3, -24045591450918),(5, 3, -82812327388746),(4, 1, -19432351377614),(3, 2, -38864702755228),(2, 1, -19435479865282),(1, 1, -19435479865282),(0, 1, -19437044109116)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,23,[]⟩,⟨2,16,[]⟩,⟨3,15,[]⟩,⟨5,15,[]⟩,⟨7,14,[]⟩]
def batchB005 : List Choice := [⟨15,20,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨135,3,[]⟩,⟨143,4,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,1,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R07783

namespace NOTTKernel.R07783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07783

namespace NOTTKernel.R07783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07783

namespace NOTTKernel.R07783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07783

namespace NOTTKernel.R07783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07783

namespace NOTTKernel.R07783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07783

namespace NOTTKernel.R07783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R07783

namespace NOTTKernel.R07783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07783
