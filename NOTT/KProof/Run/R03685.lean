import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,11,107],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10099999999999,[],[[29181467091000000,3,1,2,1],[48540926645450000,7,4,5],[32261135527440000000,1,7],[1640479111800000000000,5,5,7],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6]]⟩
def wire : List Int := (([8,2,-28919416533917,28,0,0,0,3340752317137,0,0,1,1,0,3328252317137,0,1,0,12500000000,2,1,1,5856262725406,0,1,0,-2515510408269,3,2,1,5843762725406,0,2,2,25000000000,1,-5031020816538,5,2,1,3607566988047,0,1,1,-558629341820,7,3,1,6123077396316] ++ ([0,2,5,-7546531224807,3,-837944012730,9,2,1,3315752317137,0,1,1,25000000000,11,3,1,5831262725406,0,2,9,-7546531224807,3,37500000000,13,3,1,3595066988047,0,2,9,-837944012730,5,37500000000,15,4,1,6110577396316,0,3,13,-10062041633076,11,-1117258683640,7,50000000000,23,4] ++ [1,49999999999,0,1,7,24292309585268,31,5,1,37499999999,0,2,23,62500000000,15,30365386981585,34,2,1,7416897166351,0,1,2,-3121268881890,35,3,1,7404397166351,0,2,34,37500000000,3,-4681903322835,39,4,1,7683711837261,0,2,35,-1117258683640,7,-6242537763780,43,4,1,7391897166351])) ++ ([0,2,35,50000000000,11,-6242537763780,47,5,1,7671211837261,0,3,43,-1396573354550,39,62500000000,15,-7803172204725,55,5,1,1610634440944,0,2,39,30365386981585,23,-7803172204725,63,6,1,1598134440944,0,3,55,75000000000,47,36438464377902,31,-9363806645670,75,4,1,5818762725406,0,1,11,50000000000] ++ ([79,5,1,6098077396316,0,2,75,-1396573354550,15,62500000000,95,6,1,24999999999,0,2,79,36438464377902,31,75000000000,107,5,1,7379397166351,0,2,75,-7803172204725,43,62500000000,111,6,1,7658711837261,0,3,107,-1675888025460,79,-9363806645670,47,75000000000,127,7,1,1585634440944,0,3] ++ [111,42511541774219,95,-10924441086615,63,87500000000,235,6,1,5793762725407,0,1,107,9513806645664,239,7,1,6073077396317,0,2,235,-1955202696370,111,11099441086608,255,8,1,0,0,2,239,48584619170536,127,12685075527552])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,235,239,255],28,255,-28919416533917,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3340752317137,0,18097783459578,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,235,239,255]⟩] (HAppend.hAppend [⟨1,3328252317137,0,18085283459578,[(0, 12500000000)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,235,239,255]⟩] [⟨2,5856262725406,0,25377500013475,[(0, -2515510408269)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,235,239,255]⟩])) (HAppend.hAppend [⟨3,5843762725406,0,25352500013475,[(2, 25000000000),(1, -5031020816538)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,235,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3607566988047,0,18643912801398,[(1, -558629341820)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6123077396316,0,26190444026205,[(5, -7546531224807),(3, -837944012730)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3315752317137,0,21301035776716,[(1, 25000000000)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127,235,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5831262725406,0,31083762738882,[(9, -7546531224807),(3, 37500000000)],[11,15,31,43,47,63,75,79,95,107,111,127,235,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3595066988047,0,22138979789446,[(9, -837944012730),(5, 37500000000)],[13,15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6110577396316,0,32201021422522,[(13, -10062041633076),(11, -1117258683640),(7, 50000000000)],[15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,49999999999,0,1898134440937,[(7, 24292309585268)],[23,31,55,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,37499999999,0,1835634440937,[(23, 62500000000),(15, 30365386981585)],[31,63,95,127,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,7416897166351,0,42133203825497,[(2, -3121268881890)],[34,35,39,43,47,55,63,107,111,127,235,239,255]⟩] [⟨13,7404397166351,0,42095703825497,[(34, 37500000000),(3, -4681903322835)],[35,39,43,47,55,63,107,111,127,235,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,7683711837261,0,43212962509137,[(35, -1117258683640),(7, -6242537763780)],[39,47,55,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,7391897166351,0,47814466550904,[(35, 50000000000),(11, -6242537763780)],[43,47,63,107,111,127,235,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨16,7671211837261,0,49211039905454,[(43, -1396573354550),(39, 62500000000),(15, -7803172204725)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1610634440944,0,12847575527552,[(39, 30365386981585),(23, -7803172204725)],[55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,1598134440944,0,12772575527552,[(55, 75000000000),(47, 36438464377902),(31, -9363806645670)],[63,127,255]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,5818762725406,0,36802525464289,[(11, 50000000000)],[75,79,95,107,111,127,235,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨20,6098077396316,0,38199098818839,[(75, -1396573354550),(15, 62500000000)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,24999999999,0,1760634440937,[(79, 36438464377902),(31, 75000000000)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨22,7379397166351,0,53520729276311,[(75, -7803172204725),(43, 62500000000)],[107,111,127,235,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,7658711837261,0,55196617301771,[(107, -1675888025460),(79, -9363806645670),(47, 75000000000)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,1585634440944,0,12685075527552,[(111, 42511541774219),(95, -10924441086615),(63, 87500000000)],[127,255]⟩] (HAppend.hAppend (List.replicate 107 (default : Site)) [⟨25,5793762725407,0,46629416474166,[(107, 9513806645664)],[235,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,6073077396317,0,48584619170536,[(235, -1955202696370),(111, 11099441086608)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 48584619170536),(127, 12685075527552)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,235,239]⟩
def initial : Sparse.Cells := [(27, 151, 1471705788143095),(26, 49, -1529717569792239),(25, 9, -268470860959656),(24, 102, -673100685231234),(23, 40, -1687627528029573),(22, 9, -354095120770632),(21, 22, -68063043187186),(20, 11, -393451939324481),(19, 3, -101551312051365),(18, 40, -381034081077705),(17, 9, -107721680910798),(16, 20, -823495602602950),(15, 6, -229509292105092),(14, 6, -235345585523292),(13, 3, -109230366762387),(12, 1, -34556195824076),(11, 11, -76259212019627),(10, 3, -31158900662841),(9, 8, -288210907209466),(8, 2, -59147906422384),(7, 3, -101701312051365),(6, 1, -28881916533917),(5, 3, -104035829418645),(4, 1, -29465545875737),(3, 2, -65347864292641),(2, 1, -31434926942186),(1, 1, -28906916533917),(0, 1, -28919416533917)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,17,[]⟩,⟨3,16,[]⟩,⟨5,16,[]⟩,⟨7,14,[]⟩,⟨9,7,[]⟩,⟨11,5,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩]
def batchB008 : List Choice := [⟨23,13,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,1,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨235,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R03685

namespace NOTTKernel.R03685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03685

namespace NOTTKernel.R03685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03685

namespace NOTTKernel.R03685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03685

namespace NOTTKernel.R03685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03685

namespace NOTTKernel.R03685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03685

namespace NOTTKernel.R03685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R03685

namespace NOTTKernel.R03685
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,11,107],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03685
