import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,111],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007801863072,[],[[248717143156350000,2,4,5],[251282856843650000000,25,7,20,173],[9752328840000000,1,0],[9752328840000000,1,1],[9752328840000000,1,2],[9752328840000000,1,3],[9752328840000000,1,4],[9752328840000000,1,5],[9752328840000000,1,6],[9752328840000000,1,7]]⟩
def wire : List Int := (([8,1,-40211456177584,17,0,0,0,5033458999945,0,0,1,1,1,5032483767061,0,1,0,975232884,2,1,1,5032483767061,0,1,0,975232884,3,2,1,5031508534177,0,2,2,1950465768,1,1950465768,5,2,1,5031508534177,0,1,1,1950465768,7,3,1,5030533301293] ++ [0,2,5,2925698652,3,2925698652,11,3,1,5030533301293,0,1,3,2925698652,15,4,1,5029558068409,0,2,11,3900931536,7,3900931536,21,3,1,56190438166,0,1,5,14925954288033,23,4,1,55215205282,0,2,21,3900931536,7,19901272384044,31,5,1,54239972398,0,2]) ++ ([23,4876164420,15,24876590480055,47,5,1,10002925698652,0,1,15,-24866838151215,63,6,1,5027607602641,0,2,47,29851908576066,31,-29840205781458,111,6,1,10001950465768,0,1,47,5851397304,127,7,1,5026632369757,0,2,111,34827226672077,63,6826630188,239,7,1,4975318096011,0,1,111,35186426588299] ++ [255,8,1,0,0,2,239,39802544768088,127,40213058958056]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,239,255],17,255,-40211456177584,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5033458999945,0,25317336889427,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,239,255]⟩] (HAppend.hAppend [⟨1,5032483767061,0,25316361656543,[(0, 975232884)],[1,3,5,7,11,15,21,23,31,47,63,111,127,239,255]⟩] [⟨2,5032483767061,0,30290704519670,[(0, 975232884)],[2,3,7,11,15,23,31,47,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5031508534177,0,30288754053902,[(2, 1950465768),(1, 1950465768)],[3,7,11,15,23,31,47,63,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5031508534177,0,25314411190775,[(1, 1950465768)],[5,7,15,21,23,31,47,63,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5030533301293,0,30285828355250,[(5, 2925698652),(3, 2925698652)],[7,15,23,31,47,63,111,127,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,5030533301293,0,35260171218377,[(3, 2925698652)],[11,15,31,47,63,111,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5029558068409,0,35256270286841,[(11, 3900931536),(7, 3900931536)],[15,31,47,63,111,127,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,56190438166,0,10388456902742,[(5, 14925954288033)],[21,23,31,63,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,55215205282,0,10384555971206,[(21, 3900931536),(7, 19901272384044)],[23,31,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,54239972398,0,10379679806786,[(23, 4876164420),(15, 24876590480055)],[31,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,10002925698652,0,70071794164310,[(15, -24866838151215)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5027607602641,0,40219885588244,[(47, 29851908576066),(31, -29840205781458)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,10001950465768,0,74988971356387,[(47, 5851397304)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,5026632369757,0,40213058958056,[(111, 34827226672077),(63, 6826630188)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨15,4975318096011,0,39802544768088,[(111, 35186426588299)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,0,0,0,[(239, 39802544768088),(127, 40213058958056)],[255]⟩])))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,111,127,239]⟩
def initial : Sparse.Cells := [(16, 24, 55155023355043),(15, 5, -149381320071780),(14, 19, -758524500616681),(13, 5, -325313453013275),(12, 14, -607442753786423),(11, 5, -325342709999795),(10, 9, -162797734633836),(9, 4, -86191672448071),(8, 1, -25282576190899),(7, 5, -201008519243720),(6, 2, -80411209560560),(5, 3, -120616814340840),(4, 1, -40208530478932),(3, 2, -80417060957864),(2, 1, -40210480944700),(1, 1, -40210480944700),(0, 1, -40211456177584)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,51,[]⟩,⟨2,9,[]⟩,⟨3,8,[]⟩]
def batchB003 : List Choice := [⟨5,36,[]⟩,⟨7,10,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨21,17,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R07294

namespace NOTTKernel.R07294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07294

namespace NOTTKernel.R07294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07294

namespace NOTTKernel.R07294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07294

namespace NOTTKernel.R07294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07294

namespace NOTTKernel.R07294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07294

namespace NOTTKernel.R07294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R07294

namespace NOTTKernel.R07294
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,111],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07294
