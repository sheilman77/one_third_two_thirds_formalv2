import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10056400499000,[],[[50000000000000000,7,6,7],[250000000000000000000,25,7,20,173],[70500623750000000,1,0],[70500623750000000,1,1],[70500623750000000,1,2],[70500623750000000,1,3],[70500623750000000,1,4],[70500623750000000,1,5],[70500623750000000,1,6],[70500623750000000,1,7]]⟩
def wire : List Int := (([8,1,-39831756934197,23,0,0,0,5056400499000,0,0,1,1,1,5049350436625,0,1,0,7050062375,2,1,1,5049350436625,0,1,0,7050062375,3,2,1,5042300374250,0,2,2,14100124750,1,14100124750,5,2,1,6285050374250,0,1,1,-2471399875250,7,3,1,6278000311875] ++ [0,2,5,21150187125,3,-3707099812875,11,3,1,5035250311875,0,1,3,21150187125,15,4,1,6270950249500,0,2,11,-4942799750500,7,28200249500,21,3,1,6278000311875,0,1,5,21150187125,23,4,1,6270950249500,0,2,21,28200249500,7,28200249500,31,5,1,6263900187125,0,2]) ++ ([23,35250311875,15,35250311875,47,5,1,6263900187125,0,1,15,35250311875,63,6,1,6256850124750,0,2,47,42300374250,31,42300374250,127,7,1,7050062375,0,1,63,43748600436625,133,3,1,6278000311875,0,1,5,21150187125,135,4,1,6270950249500,0,2,133,28200249500,7,28200249500] ++ ([143,5,1,6263900187125,0,2,135,35250311875,15,35250311875,149,4,1,6270950249500,0,2,133,28200249500,21,28200249500,151,5,1,6263900187125,0,3,149,35250311875,135,35250311875,23,35250311875,159,6,1,6256850124750,0,3,151,42300374250,143,42300374250,31,42300374250,175,6,1,6256850124750] ++ [0,2,143,42300374250,47,42300374250,191,7,1,6249800062375,0,3,175,49350436625,159,49350436625,63,49350436625,255,8,1,0,0,2,191,49998400499000,127,56400499000])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,133,135,143,149,151,159,175,191,255],23,255,-39831756934197,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5056400499000,0,38982052245500,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,133,135,143,149,151,159,175,191,255]⟩] [⟨1,5049350436625,0,38975002183125,[(0, 7050062375)],[1,3,5,7,11,15,21,23,31,47,63,127,133,135,143,149,151,159,175,191,255]⟩]) (HAppend.hAppend [⟨2,5049350436625,0,38975002183125,[(0, 7050062375)],[2,3,7,11,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩] (HAppend.hAppend [⟨3,5042300374250,0,38960902058375,[(2, 14100124750),(1, 14100124750)],[3,7,11,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6285050374250,0,43931902058375,[(1, -2471399875250)],[5,7,15,21,23,31,47,63,127,133,135,143,149,151,159,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6278000311875,0,43910751871250,[(5, 21150187125),(3, -3707099812875)],[7,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5035250311875,0,38939751871250,[(3, 21150187125)],[11,15,31,47,63,127,143,159,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6270950249500,0,43882551621750,[(11, -4942799750500),(7, 28200249500)],[15,31,47,63,127,143,159,175,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,6278000311875,0,43910751871250,[(5, 21150187125)],[21,23,31,63,127,149,151,159,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6270950249500,0,43882551621750,[(21, 28200249500),(7, 28200249500)],[23,31,63,127,151,159,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6263900187125,0,43847301309875,[(23, 35250311875),(15, 35250311875)],[31,63,127,159,191,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,6263900187125,0,43847301309875,[(15, 35250311875)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,6256850124750,0,43805000935625,[(47, 42300374250),(31, 42300374250)],[63,127,191,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,7050062375,0,56400499000,[(63, 43748600436625)],[127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,6278000311875,0,50153501871250,[(5, 21150187125)],[133,135,143,149,151,159,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,6270950249500,0,50125301621750,[(133, 28200249500),(7, 28200249500)],[135,143,151,159,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,6263900187125,0,50090051309875,[(135, 35250311875),(15, 35250311875)],[143,159,175,191,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,6270950249500,0,50125301621750,[(133, 28200249500),(21, 28200249500)],[149,151,159,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,6263900187125,0,50090051309875,[(149, 35250311875),(135, 35250311875),(23, 35250311875)],[151,159,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,6256850124750,0,50047750935625,[(151, 42300374250),(143, 42300374250),(31, 42300374250)],[159,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,6256850124750,0,50047750935625,[(143, 42300374250),(47, 42300374250)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,6249800062375,0,49998400499000,[(175, 49350436625),(159, 49350436625),(63, 49350436625)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 49998400499000),(127, 56400499000)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,127,133,135,143,149,151,159,175,191]⟩
def initial : Sparse.Cells := [(22, 70, 387049171791210),(21, 56, -2418363890511032),(20, 14, -607767378740508),(19, 28, -1205592757481016),(18, 10, -427086059985720),(17, 2, -84493512620894),(16, 9, -389845553987148),(15, 4, -171472525241788),(14, 1, -42274956559947),(13, 14, 4713027372242),(12, 14, -607767378740508),(11, 5, -218514029992860),(10, 9, -389845553987148),(9, 4, -171472525241788),(8, 1, -42274956559947),(7, 5, -218690281552235),(6, 2, -79578913119894),(5, 3, -129310369679841),(4, 1, -42296106747072),(3, 2, -79621213494144),(2, 1, -39824706871822),(1, 1, -39824706871822),(0, 1, -39831756934197)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07299

namespace NOTTKernel.R07299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07299

namespace NOTTKernel.R07299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07299

namespace NOTTKernel.R07299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07299

namespace NOTTKernel.R07299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07299

namespace NOTTKernel.R07299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07299

namespace NOTTKernel.R07299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07299
