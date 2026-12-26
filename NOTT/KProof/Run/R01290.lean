import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01290
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,15,79],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10042644270929,[],[[422829505484600000,4,5,6],[927094788420000000000,5,3,6],[1543409890309000000000,5,6,7],[165060013321300000000,25,7,20,173],[53305338660000000,1,0],[53305338660000000,1,1],[53305338660000000,1,2],[53305338660000000,1,3],[53305338660000000,1,4],[53305338660000000,1,5],[53305338660000000,1,6],[53305338660000000,1,7]]⟩
def wire : List Int := (([8,4,-27160893795437,20,0,0,0,3343844537352,0,0,1,1,1,4265608791906,0,1,0,-921764254554,2,1,1,3338514003486,0,1,0,5330533866,3,2,1,4260278258040,0,2,2,-1843528509108,1,10661067732,5,2,1,4260278258040,0,1,1,10661067732,7,3,1,4254947724174] ++ [0,2,5,15991601598,3,15991601598,9,2,1,2406088681200,0,1,1,3719040221412,11,3,1,2400758147334,0,2,9,15991601598,3,5578560332118,13,3,1,2400758147334,0,2,9,15991601598,5,5578560332118,15,4,1,4246657383770,0,3,13,-7383596945744,11,-7383596945744,7,33161361616,23,4]) ++ ([1,4557437070301,0,1,7,-1209957384508,31,5,1,4549146729897,0,2,23,41451702020,15,-1512446730635,55,5,1,15991601597,0,1,23,22707227343520,63,6,1,7701261193,0,2,55,49742042424,31,27248672812224,79,5,1,6002077032560,0,1,15,-8777098243950,95,6,1,6304566378687,0,2] ++ [79,-1814936076762,31,-10532517892740,127,7,1,1763120909983,0,2,95,31790118280928,63,-12287937541530,207,6,1,4238956122577,0,1,79,10578725459898,223,7,1,4541445468704,0,2,207,-2117425422889,95,12341846369881,255,8,1,0,0,2,223,36331563749632,127,14104967279864]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,207,223,255],20,255,-27160893795437,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3343844537352,0,21541835366126,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,207,223,255]⟩] [⟨1,4265608791906,0,23390694409100,[(0, -921764254554)],[1,3,5,7,9,11,13,15,23,31,55,63,79,95,127,207,223,255]⟩]) (HAppend.hAppend [⟨2,3338514003486,0,21536504832260,[(0, 5330533866)],[2,3,7,11,15,23,31,55,63,79,95,127,207,223,255]⟩] [⟨3,4260278258040,0,23380033341368,[(2, -1843528509108),(1, 10661067732)],[3,7,11,15,23,31,55,63,79,95,127,207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4260278258040,0,23380033341368,[(1, 10661067732)],[5,7,13,15,23,31,55,63,79,95,127,207,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4254947724174,0,23364041739770,[(5, 15991601598),(3, 15991601598)],[7,15,23,31,55,63,79,95,127,207,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2406088681200,0,20185650475777,[(1, 3719040221412)],[9,11,13,15,31,63,79,95,127,207,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2400758147334,0,20169658874179,[(9, 15991601598),(3, 5578560332118)],[11,15,31,63,79,95,127,207,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2400758147334,0,20169658874179,[(9, 15991601598),(5, 5578560332118)],[13,15,31,63,79,95,127,207,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,4246657383770,0,27553255819923,[(13, -7383596945744),(11, -7383596945744),(7, 33161361616)],[15,31,63,79,95,127,207,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4557437070301,0,24573999124278,[(7, -1209957384508)],[23,31,55,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4549146729897,0,29065702550558,[(23, 41451702020),(15, -1512446730635)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,15991601597,0,1866771780758,[(23, 22707227343520)],[55,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,7701261193,0,1817029738334,[(55, 49742042424),(31, 27248672812224)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,6002077032560,0,44080149484030,[(15, -8777098243950)],[79,95,127,207,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6304566378687,0,45895085560792,[(79, -1814936076762),(31, -10532517892740)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,1763120909983,0,14104967279864,[(95, 31790118280928),(63, -12287937541530)],[127,255]⟩] (List.replicate 79 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4238956122577,0,34214138326743,[(79, 10578725459898)],[207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,4541445468704,0,36331563749632,[(207, -2117425422889),(95, 12341846369881)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 36331563749632),(127, 14104967279864)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,207,223]⟩
def initial : Sparse.Cells := [(19, 60, 252261123769375),(18, 27, -786374284137812),(17, 8, -224603251039496),(16, 33, -407780733568389),(15, 19, -779326710742943),(14, 8, -309233054718680),(13, 14, -60435144581658),(12, 3, -20603301053367),(11, 11, -339716470590027),(10, 3, -88724983083927),(9, 8, -239016268767080),(8, 2, -46841062877122),(7, 3, -70261594315683),(6, 1, -24363617828579),(5, 3, -85095110930403),(4, 1, -28071996982259),(3, 2, -57071088752938),(2, 1, -27155563261571),(1, 1, -28082658049991),(0, 1, -27160893795437)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,9,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨9,3,[]⟩,⟨11,1,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01290

namespace NOTTKernel.R01290
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01290

namespace NOTTKernel.R01290
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01290

namespace NOTTKernel.R01290
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01290

namespace NOTTKernel.R01290
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01290

namespace NOTTKernel.R01290
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01290

namespace NOTTKernel.R01290
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,15,79],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01290
