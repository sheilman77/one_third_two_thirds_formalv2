import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,15,111],5)
def packet : Insertion.Rows.Replay.Packet := ⟨2984520000000000,29864706661173901440,[1,1,1,2,1,3,1,3,2,8,3,11,3,11,6,28,8,19,19,66,19,85],[[9607358637608886000000,7,4,5],[108139092356240484000000,4,5,6],[12876718650947197200000000,1,7],[2651783968022872452000000,23],[24383326467376800000000,1,0],[24383326467376800000000,1,1],[24383326467376800000000,1,2],[24383326467376800000000,1,3],[24383326467376800000000,1,4],[24383326467376800000000,1,5],[24383326467376800000000,1,6],[1,33,11,0,79553519040686173560000000000],[1,34,11,1,26517839680228724520000000000],[1,33,13,1,106071358720914898080000000000],[1,34,13,0,53035679360457449040000000000],[1,33,15,1,26517839680228724520000000000],[1,34,15,0,3314729960028590565000000000],[1,33,31,1,26517839680228724520000000000],[1,34,31,0,2410712698202611320000000000],[1,33,47,1,26517839680228724520000000000],[1,34,47,0,2410712698202611320000000000],[1,33,63,1,53035679360457449040000000000],[1,34,63,0,1894131405730623180000000000],[1,33,79,1,26517839680228724520000000000],[1,34,79,0,3314729960028590565000000000],[1,33,95,1,53035679360457449040000000000],[1,34,95,0,2791351545287234160000000000],[1,33,111,1,53035679360457449040000000000],[1,34,111,0,2791351545287234160000000000],[1,33,127,1,159107038081372347120000000000],[1,34,127,0,2410712698202611320000000000],[1,33,239,1,53035679360457449040000000000],[1,34,239,0,2791351545287234160000000000],[1,33,255,1,212142717441829796160000000000],[1,34,255,0,2495796675786232896000000000]]⟩
def wire : List Int := (([8,5,-3830646961160,22,0,0,0,437169190897,0,0,1,1,0,436352197663,0,1,0,816993234,2,1,0,436352197663,0,1,0,816993234,3,2,0,435535204429,0,2,2,1633986468,1,1633986468,5,2,1,435535204429,0,1,1,1633986468,7,3,1,541105891014] ++ [0,2,5,-316712059755,3,-316712059755,9,2,1,435535204429,0,1,1,1633986468,11,3,1,434718211195,-8885127149501,2,9,2450979702,3,2450979702,13,3,1,434718211195,17770254299002,2,9,2450979702,5,2450979702,15,4,1,566666760631,1110640893687,3,13,-527794197744,11,-527794197744,7,-102243478468,23,4]) ++ ([1,138372756257,0,1,7,1610932539028,31,5,1,163933625874,807738831772,2,23,-127804348085,15,2013665673785,39,4,1,473484078568,0,1,7,270487249784,47,5,1,499044948185,807738831772,2,39,-127804348085,15,338109062230,55,5,1,70750943811,0,2,39,2013665673785,23,338109062230,63,6,1,96311813428] ++ ([634651939250,3,55,-153365217702,47,2416398808542,31,405730874676,79,5,1,901805185464,1110640893687,1,15,-1675692124165,95,6,1,499072050707,935276542052,2,79,2416398808542,31,-2010830548998,111,6,1,834183373018,935276542052,2,79,405730874676,47,-2010830548998,127,7,1,431450238261,807738831772,3,111,2819131943299,95,473352687122,63,-2345968973831] ++ [239,7,1,402733134757,935276542052,1,111,3020151667827,255,8,1,0,836247261129,2,239,3221865078056,127,3451601906088])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,239,255],22,255,-3830646961160,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,437169190897,0,2587048235760,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] [⟨1,436352197663,0,2586231242526,[(0, 816993234)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,436352197663,0,2586231242526,[(0, 816993234)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,435535204429,0,2584597256058,[(2, 1633986468),(1, 1633986468)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,435535204429,0,2584597256058,[(1, 1633986468)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,541105891014,0,2901309315813,[(5, -316712059755),(3, -316712059755)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,435535204429,0,2999686262676,[(1, 1633986468)],[9,11,13,15,31,47,63,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,434718211195,-8885127149501,2997235282974,[(9, 2450979702),(3, 2450979702)],[11,15,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,434718211195,17770254299002,2997235282974,[(9, 2450979702),(5, 2450979702)],[13,15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,566666760631,1110640893687,3525029480718,[(13, -527794197744),(11, -527794197744),(7, -102243478468)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,138372756257,0,1290376776785,[(7, 1610932539028)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,163933625874,807738831772,1511363806933,[(23, -127804348085),(15, 2013665673785)],[31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,473484078568,0,2965933388340,[(7, 270487249784)],[39,47,55,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,499044948185,807738831772,3522031740799,[(39, -127804348085),(15, 338109062230)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,70750943811,0,952267714555,[(39, 2013665673785),(23, 338109062230)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,96311813428,634651939250,1105632932257,[(55, -153365217702),(47, 2416398808542),(31, 405730874676)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,901805185464,1110640893687,6341353401752,[(15, -1675692124165)],[79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,499072050707,935276542052,3924954593210,[(79, 2416398808542),(31, -2010830548998)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,834183373018,935276542052,6242016745883,[(79, 405730874676),(47, -2010830548998)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,431450238261,807738831772,3451601906088,[(111, 2819131943299),(95, 473352687122),(63, -2345968973831)],[127,255]⟩] (List.replicate 111 (default : Site))) (HAppend.hAppend [⟨20,402733134757,935276542052,3221865078056,[(111, 3020151667827)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,836247261129,0,[(239, 3221865078056),(127, 3451601906088)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(21, 85, 63826732247418),(20, 19, -35445794080977),(19, 66, -189748635956502),(18, 19, -92828675769690),(17, 19, -59317543538590),(16, 8, -39029560400367),(15, 28, -34472493358929),(14, 6, -12169864672797),(13, 11, -34925826327753),(12, 3, -11623262374287),(11, 11, -17500037567581),(10, 3, -7601926506555),(9, 8, -25624023407047),(8, 2, 27889018594492),(7, 3, -38132616453771),(6, 1, -3828195981458),(5, 3, -12434724123639),(4, 1, -3828195981458),(3, 2, -7656391962916),(2, 1, -3829829967926),(1, 1, -3829829967926),(0, 1, -3830646961160)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,18,[]⟩,⟨7,14,[]⟩,⟨9,20,[]⟩]
def batchB003 : List Choice := [⟨11,58,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,10,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R01469

namespace NOTTKernel.R01469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01469

namespace NOTTKernel.R01469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01469

namespace NOTTKernel.R01469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01469

namespace NOTTKernel.R01469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01469

namespace NOTTKernel.R01469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01469

namespace NOTTKernel.R01469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R01469

namespace NOTTKernel.R01469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,15,111],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01469
