import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09627
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨71820000000000,718264180811116800,[1,1,1,2,1,3,2,5,1,4,9,5,14,5,19,19],[[22008143280669336000000,0,3,4],[17864303662459044000000,0,4,5],[10237186810804086000000,15],[123679488459832200000000,1,7],[80226013896000000000,1,0],[80226013896000000000,1,1],[80226013896000000000,1,2],[80226013896000000000,1,3],[80226013896000000000,1,4],[80226013896000000000,1,5],[80226013896000000000,1,6],[1,33,5,0,307115604324122580000000000],[1,34,5,1,307115604324122580000000000],[1,33,7,0,307115604324122580000000000],[1,34,7,1,102371868108040860000000000],[1,33,15,0,307115604324122580000000000],[1,34,15,1,61423120864824516000000000],[1,33,21,0,307115604324122580000000000],[1,34,21,1,307115604324122580000000000],[1,33,23,0,614231208648245160000000000],[1,34,23,1,153557802162061290000000000],[1,33,31,0,921346812972367740000000000],[1,34,31,1,102371868108040860000000000],[1,33,47,0,307115604324122580000000000],[1,34,47,1,61423120864824516000000000],[1,33,63,0,1228462417296490320000000000],[1,34,63,1,87747315521177880000000000],[1,33,111,0,307115604324122580000000000],[1,34,111,1,61423120864824516000000000],[1,33,127,0,1535578021620612900000000000],[1,34,127,1,80819895874769100000000000],[1,33,255,0,1535578021620612900000000000],[1,34,255,1,80819895874769100000000000]]⟩
def wire : List Int := ([8,7,-2046403722805,16,0,0,0,172989516231,0,0,1,1,0,172877811951,0,1,0,111704280,2,1,0,172877811951,0,1,0,111704280,3,2,1,172766107671,0,2,2,223408560,1,223408560,5,2,1,172766107671,-4276184966919,1,1,223408560,7,3,1,172654403391] ++ ([-1425394988973,2,5,335112840,3,335112840,11,3,1,172654403391,0,1,3,335112840,15,4,1,172542699111,-855236993384,2,11,446817120,7,446817120,21,3,1,172654403391,-4276184966919,1,5,3064682548188,23,4,1,172542699111,-2138092483460,2,21,446817120,7,3064794252468,31,5,1,172430994831,-1425394988973,2] ++ [23,558521400,15,558521400,47,5,1,172430994831,-855236993384,1,15,2487930237142,63,6,1,172319290551,-1221767133406,2,47,670225680,31,670225680,111,6,1,172319290551,-855236993384,1,47,670225680,127,7,1,172207586271,-1125311833400,2,111,781929960,63,781929960,255,8,1,0,-1125311833400,1,127,1377660690168]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,255],16,255,-2046403722805,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,172989516231,0,1380788410008,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,255]⟩] (HAppend.hAppend [⟨1,172877811951,0,1380676705728,[(0, 111704280)],[1,3,5,7,11,15,21,23,31,47,63,111,127,255]⟩] [⟨2,172877811951,0,1380676705728,[(0, 111704280)],[2,3,7,11,15,23,31,47,63,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,172766107671,0,1380453297168,[(2, 223408560),(1, 223408560)],[3,7,11,15,23,31,47,63,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,172766107671,-4276184966919,1380453297168,[(1, 223408560)],[5,7,15,21,23,31,47,63,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,172654403391,-1425394988973,1380118184328,[(5, 335112840),(3, 335112840)],[7,15,23,31,47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,172654403391,0,1380118184328,[(3, 335112840)],[11,15,31,47,63,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,172542699111,-855236993384,1379671367208,[(11, 446817120),(7, 446817120)],[15,31,47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,172654403391,-4276184966919,1380118184328,[(5, 3064682548188)],[21,23,31,63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,172542699111,-2138092483460,1379671367208,[(21, 446817120),(7, 3064794252468)],[23,31,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,172430994831,-1425394988973,1379112845808,[(23, 558521400),(15, 558521400)],[31,63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,172430994831,-855236993384,1379112845808,[(15, 2487930237142)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,172319290551,-1221767133406,1378442620128,[(47, 670225680),(31, 670225680)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,172319290551,-855236993384,1378442620128,[(47, 670225680)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,172207586271,-1125311833400,1377660690168,[(111, 781929960),(63, 781929960)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,0,-1125311833400,0,[(127, 1377660690168)],[255]⟩])))))).toArray,[3,5,7,11,15,21,23,31,47,63,111,127]⟩
def initial : Sparse.Cells := [(15, 19, 3103491121069),(14, 19, -23072061992123),(13, 5, -2059616052835),(12, 14, -21027302608532),(11, 5, -2062967181235),(10, 9, -18973718586810),(9, 4, -4476126912468),(8, 1, -3257571028696),(7, 5, -14502618366945),(6, 2, -4091466994250),(5, 3, -10413385458294),(4, 1, -6322253576884),(3, 2, -4092137219930),(2, 1, -2046292018525),(1, 1, -2046292018525),(0, 1, -2046403722805)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,17,[]⟩,⟨5,69,[]⟩]
def batchB002 : List Choice := [⟨7,10,[]⟩,⟨11,10,[]⟩,⟨15,6,[]⟩,⟨21,6,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R09627

namespace NOTTKernel.R09627
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09627

namespace NOTTKernel.R09627
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09627

namespace NOTTKernel.R09627
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09627

namespace NOTTKernel.R09627
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09627

namespace NOTTKernel.R09627
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09627

namespace NOTTKernel.R09627
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R09627

namespace NOTTKernel.R09627
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09627
