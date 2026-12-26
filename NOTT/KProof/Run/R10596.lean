import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,63,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025863888582,[],[[40735777348370000,7,4,5],[24701300230990000,7,5,6],[511673289800000000000,5,6,8],[49308110948300000,32,7,20000,171607,9245,3],[9792283666490000000,32,8,200,1849,9245,3],[28737653980000000,1,0],[28737653980000000,1,1],[28737653980000000,1,2],[28737653980000000,1,3],[28737653980000000,1,4],[28737653980000000,1,5],[28737653980000000,1,6],[28737653980000000,1,7],[28737653980000000,1,8]]⟩
def wire : List Int := (([9,7,-24552007596696,18,0,0,0,2970482840844,0,0,1,1,0,2967609075446,0,1,0,2873765398,2,1,0,2967609075446,0,1,0,2873765398,3,2,1,2964735310048,0,2,2,5747530796,1,5747530796,5,2,1,2964735310048,0,1,1,5747530796,7,3,1,2961861544650] ++ [0,2,5,8621296194,3,8621296194,15,4,1,5097099632288,0,1,7,-8540952350552,31,5,1,8160386060,0,1,15,25444696231140,47,5,1,6083722761387,0,1,15,-4933115645495,63,6,1,994783515159,0,2,47,30533635477368,31,-5919738774594,79,5,1,6541009310389,0,1,15,-7219548390505]) ++ ([95,6,1,1452070064161,0,2,79,30533635477368,31,-8663458068606,111,6,1,7527632439488,0,2,79,-5919738774594,47,-8663458068606,127,7,1,2438693193260,0,3,111,35622574723596,95,-6906361903693,63,-10107367746707,191,7,1,5747530795,0,1,63,6923251890548,255,8,1,1449657208896,0,2,191,-11551277424808] ++ [127,7912287874912,383,8,1,989035984364,0,1,127,11597257671168,511,9,1,0,0,2,383,8901323859276,255,13046914880064]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,191,255,383,511],18,511,-24552007596696,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2970482840844,0,19420137044186,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,191,255,383,511]⟩] [⟨1,2967609075446,0,19417263278788,[(0, 2873765398)],[1,3,5,7,15,31,47,63,79,95,111,127,191,255,383,511]⟩]) (HAppend.hAppend [⟨2,2967609075446,0,19417263278788,[(0, 2873765398)],[2,3,7,15,31,47,63,79,95,111,127,191,255,383,511]⟩] [⟨3,2964735310048,0,19411515747992,[(2, 5747530796),(1, 5747530796)],[3,7,15,31,47,63,79,95,111,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2964735310048,0,19411515747992,[(1, 5747530796)],[5,7,15,31,47,63,79,95,111,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2961861544650,0,19402894451798,[(5, 8621296194),(3, 8621296194)],[7,15,31,47,63,79,95,111,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5097099632288,0,27943846802350,[(7, -8540952350552)],[15,31,47,63,79,95,111,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,8160386060,0,2499150571210,[(15, 25444696231140)],[31,63,95,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,6083722761387,0,38952524823172,[(15, -4933115645495)],[47,63,111,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,994783515159,0,8418889345804,[(47, 30533635477368),(31, -5919738774594)],[63,127,191,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6541009310389,0,44125855104119,[(15, -7219548390505)],[79,95,111,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1452070064161,0,13592219626751,[(79, 30533635477368),(31, -8663458068606)],[95,127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,7527632439488,0,56121156254040,[(79, -5919738774594),(47, -8663458068606)],[111,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,2438693193260,0,20498581530444,[(111, 35622574723596),(95, -6906361903693),(63, -10107367746707)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,5747530795,0,1495637455256,[(63, 6923251890548)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,1449657208896,0,13046914880064,[(191, -11551277424808),(127, 7912287874912)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,989035984364,0,8901323859276,[(127, 11597257671168)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,0,0,[(383, 8901323859276),(255, 13046914880064)],[511]⟩])))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,191,255,383]⟩
def initial : Sparse.Cells := [(17, 42, 117165547003569),(16, 18, -99504378891432),(15, 24, -256679860693503),(14, 6, -21538360920615),(13, 18, -308255016972456),(12, 6, -278661886766760),(11, 6, -78168328380969),(10, 3, -120885797236095),(9, 6, -63077872263903),(8, 3, -114026499001065),(7, 3, -22893063371160),(6, 3, -99227152064580),(5, 3, -73604295012924),(4, 1, -24543386300502),(3, 2, -49086772601004),(2, 1, -24549133831298),(1, 1, -24549133831298),(0, 1, -24552007596696)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,4,[]⟩,⟨5,4,[]⟩,⟨7,3,[]⟩,⟨15,2,[]⟩,⟨31,13,[]⟩,⟨47,0,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10596

namespace NOTTKernel.R10596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10596

namespace NOTTKernel.R10596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10596

namespace NOTTKernel.R10596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10596

namespace NOTTKernel.R10596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10596

namespace NOTTKernel.R10596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10596

namespace NOTTKernel.R10596
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,63,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10596
