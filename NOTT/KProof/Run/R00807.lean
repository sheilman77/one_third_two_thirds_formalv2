import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,9],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002328714631,[],[[254902692150400000,0,1,2],[703063212244100000,0,2,3],[257527099640000000,1,4],[3953644843020000000,1,5],[3881191050000000,1,0],[3881191050000000,1,1],[3881191050000000,1,2],[3881191050000000,1,3]]⟩
def wire : List Int := (([6,4,-6276394631782,20,0,0,0,422669670686,0,0,1,1,1,422281551581,0,1,0,388119105,2,1,1,422281551581,0,1,0,388119105,3,2,1,421893432476,0,2,2,776238210,1,776238210,5,2,1,421893432476,0,1,1,2549803159714,7,3,1,421505313371] ++ [0,2,5,1164357315,3,1164357315,9,2,1,421893432476,0,1,1,7031408360651,11,3,1,421505313371,0,2,9,1164357315,3,7031796479756,13,3,1,421505313371,0,2,9,2550191278819,5,1164357315,15,4,1,421117194266,0,3,13,1552476420,11,1552476420,7,1552476420,21,3]) ++ ([1,396140722512,0,1,5,77258129892,23,4,1,395752603407,0,2,21,1552476420,7,103010839856,29,4,1,395752603407,0,2,21,1552476420,13,103010839856,31,5,1,395364484302,0,3,29,1940595525,23,1940595525,15,128763549820,41,3,1,26528948174,0,1,9,1186093452906,43,4] ++ ([1,26140829069,0,2,41,1552476420,11,1581457937208,45,4,1,26140829069,0,2,41,2550579397924,13,1581457937208,47,5,1,25752709964,0,3,45,1940595525,43,1940595525,15,1976822421510,61,5,1,388119105,0,2,45,128763549820,29,1976822421510,63,6,1,0,0,3,61,2328714630] ++ [47,154516259784,31,2372186905812])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,41,43,45,47,61,63],20,63,-6276394631782,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,422669670686,0,2135219872344,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,41,43,45,47,61,63]⟩] [⟨1,422281551581,0,2134831753239,[(0, 388119105)],[1,3,5,7,9,11,13,15,21,23,29,31,41,43,45,47,61,63]⟩]) (HAppend.hAppend [⟨2,422281551581,0,2134831753239,[(0, 388119105)],[2,3,7,11,15,23,31,43,47,63]⟩] [⟨3,421893432476,0,2134055515029,[(2, 776238210),(1, 776238210)],[3,7,11,15,23,31,43,47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,421893432476,0,1713714558973,[(1, 2549803159714)],[5,7,13,15,21,23,29,31,45,47,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,421505313371,0,2132891157714,[(5, 1164357315),(3, 1164357315)],[7,15,23,31,47,63]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,421893432476,0,1344102784635,[(1, 7031408360651)],[9,11,13,15,29,31,41,43,45,47,61,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,421505313371,0,1737914792517,[(9, 1164357315),(3, 7031796479756)],[11,15,31,43,47,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,421505313371,0,1712550201658,[(9, 2550191278819),(5, 1164357315)],[13,15,29,31,45,47,61,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,421117194266,0,2131338681294,[(13, 1552476420),(11, 1552476420),(7, 1552476420)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,396140722512,0,1980703612560,[(5, 77258129892)],[21,23,29,31,61,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,395752603407,0,2374127501337,[(21, 1552476420),(7, 103010839856)],[23,31,63]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,395752603407,0,1979151136140,[(21, 1552476420),(13, 103010839856)],[29,31,61,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,395364484302,0,2372186905812,[(29, 1940595525),(23, 1940595525),(15, 128763549820)],[31,63]⟩]) (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨14,26528948174,0,158009331729,[(9, 1186093452906)],[41,43,45,47,61,63]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,26140829069,0,156456855309,[(41, 1552476420),(11, 1581457937208)],[43,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨16,26140829069,0,131092264450,[(41, 2550579397924),(13, 1581457937208)],[45,47,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,25752709964,0,154516259784,[(45, 1940595525),(43, 1940595525),(15, 1976822421510)],[47,63]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨18,388119105,0,2328714630,[(45, 128763549820),(29, 1976822421510)],[61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,0,0,0,[(61, 2328714630),(47, 154516259784),(31, 2372186905812)],[63]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,41,43,45,47,61]⟩
def initial : Sparse.Cells := [(19, 36, 28377181935438),(18, 6, 9691485682561),(17, 15, 17610330178331),(16, 3, 7235544704365),(15, 4, 8957120204791),(14, 1, 1941495300880),(13, 15, -36839153697174),(12, 3, -3860816935794),(11, 4, -19611531057035),(10, 1, -3648945223071),(9, 8, -14410498271580),(8, 2, -419445868855),(7, 3, 2269698615867),(6, 1, 755401847974),(5, 3, -16273170829952),(4, 1, -3726203352963),(3, 2, -12550460548934),(2, 1, -6276006512677),(1, 1, -6276006512677),(0, 1, -6276394631782)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,23,[17]⟩,⟨2,51,[25,26,27,33,38,39,46,47]⟩]
def batchB002 : List Choice := [⟨3,25,[7,14,20,21]⟩,⟨5,15,[6]⟩,⟨7,21,[1,2,3,11,16,17]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,4,[1]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨41,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨61,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R00807

namespace NOTTKernel.R00807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00807

namespace NOTTKernel.R00807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00807

namespace NOTTKernel.R00807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00807

namespace NOTTKernel.R00807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00807

namespace NOTTKernel.R00807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00807

namespace NOTTKernel.R00807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R00807

namespace NOTTKernel.R00807
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,9],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00807
