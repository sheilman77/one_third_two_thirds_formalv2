import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,47,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004270426605,[],[[334915490011200000,0,6,7],[572950826353100000,0,7,8],[46066841817850000000,26,8,20,177],[4744918450000000,1,0],[4744918450000000,1,1],[4744918450000000,1,2],[4744918450000000,1,3],[4744918450000000,1,4],[4744918450000000,1,5],[4744918450000000,1,6],[4744918450000000,1,7],[4744918450000000,1,8]]⟩
def wire : List Int := (([9,1,-11210540822680,22,0,0,0,925607262962,0,0,1,1,1,925132771117,0,1,0,474491845,2,1,1,925132771117,0,1,0,474491845,3,2,1,924658279272,0,2,2,948983690,1,948983690,5,2,1,924658279272,0,1,1,948983690,7,3,1,924183787427] ++ [0,2,5,1423475535,3,1423475535,11,3,1,924183787427,0,1,3,1423475535,15,4,1,923709295582,0,2,11,1897967380,7,1897967380,21,3,1,924183787427,0,1,5,1423475535,23,4,1,923709295582,0,2,21,1897967380,7,1897967380,31,5,1,923234803737,0,2]) ++ ([23,2372459225,15,2372459225,47,5,1,923234803737,0,1,15,2372459225,63,6,1,922760311892,0,2,47,2846951070,31,2846951070,95,6,1,922760311892,0,1,31,2846951070,127,7,1,922285820047,0,2,95,3321442915,63,3321442915,175,6,1,922760311892,0,1,47,3352001851182] ++ ([191,7,1,922285820047,0,2,175,3321442915,63,3352476343027,255,8,1,921811328202,0,2,191,3795934760,127,3795934760,319,7,1,948983690,0,1,63,12182187560945,383,8,1,474491845,0,2,319,3795934760,127,13103998889147,447,8,1,474491845,0,2,319,3352950834872,191,7374490625616] ++ [511,9,1,0,0,3,447,4270426605,383,4270426605,255,8296301953818])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,319,383,447,511],22,511,-11210540822680,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,925607262962,0,8313383660238,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,319,383,447,511]⟩] [⟨1,925132771117,0,8312909168393,[(0, 474491845)],[1,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,925132771117,0,8312909168393,[(0, 474491845)],[2,3,7,11,15,23,31,47,63,95,127,175,191,255,319,383,447,511]⟩] (HAppend.hAppend [⟨3,924658279272,0,8311960184703,[(2, 948983690),(1, 948983690)],[3,7,11,15,23,31,47,63,95,127,175,191,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,924658279272,0,8311960184703,[(1, 948983690)],[5,7,15,21,23,31,47,63,95,127,175,191,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,924183787427,0,8310536709168,[(5, 1423475535),(3, 1423475535)],[7,15,23,31,47,63,95,127,175,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,924183787427,0,8310536709168,[(3, 1423475535)],[11,15,31,47,63,95,127,175,191,255,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,923709295582,0,8308638741788,[(11, 1897967380),(7, 1897967380)],[15,31,47,63,95,127,175,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,924183787427,0,8310536709168,[(5, 1423475535)],[21,23,31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,923709295582,0,8308638741788,[(21, 1897967380),(7, 1897967380)],[23,31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,923234803737,0,8306266282563,[(23, 2372459225),(15, 2372459225)],[31,63,95,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,923234803737,0,8306266282563,[(15, 2372459225)],[47,63,127,175,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,922760311892,0,8303419331493,[(47, 2846951070),(31, 2846951070)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨13,922760311892,0,8303419331493,[(31, 2846951070)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,922285820047,0,8300097888578,[(95, 3321442915),(63, 3321442915)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨15,922760311892,0,7382082495136,[(47, 3352001851182)],[175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,922285820047,0,7378761052221,[(175, 3321442915),(63, 3352476343027)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,921811328202,0,8296301953818,[(191, 3795934760),(127, 3795934760)],[255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨18,948983690,0,8066361365,[(63, 12182187560945)],[319,383,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,474491845,0,4270426605,[(319, 3795934760),(127, 13103998889147)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,474491845,0,4270426605,[(319, 3352950834872),(191, 7374490625616)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 4270426605),(383, 4270426605),(255, 8296301953818)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,319,383,447]⟩
def initial : Sparse.Cells := [(21, 112, 51588364089415),(20, 33, 51685285645800),(19, 37, 57650806301701),(18, 14, 13742554938140),(17, 42, -406491339780792),(16, 19, -149113902867252),(15, 5, -39257107969115),(14, 23, -257536866173460),(13, 9, -100805188445415),(12, 14, -156808070915090),(11, 5, -56017117225025),(10, 9, -100830811005045),(9, 4, -44823183616920),(8, 1, -11207693871610),(7, 5, -56028979521150),(6, 2, -22415387743220),(5, 3, -33623081614830),(4, 1, -11209117347145),(3, 2, -22418234694290),(2, 1, -11210066330835),(1, 1, -11210066330835),(0, 1, -11210540822680)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,85,[]⟩]
def batchB001 : List Choice := [⟨2,65,[]⟩]
def batchB002 : List Choice := [⟨3,53,[]⟩]
def batchB003 : List Choice := [⟨5,52,[]⟩,⟨7,34,[]⟩]
def batchB005 : List Choice := [⟨11,27,[]⟩,⟨15,19,[]⟩,⟨21,23,[]⟩,⟨23,16,[]⟩]
def batchB009 : List Choice := [⟨31,10,[]⟩,⟨47,6,[]⟩,⟨63,4,[]⟩,⟨95,4,[3]⟩,⟨127,3,[2]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,1,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB009)))⟩
end NOTTKernel.R07258

namespace NOTTKernel.R07258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07258

namespace NOTTKernel.R07258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07258

namespace NOTTKernel.R07258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07258

namespace NOTTKernel.R07258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07258

namespace NOTTKernel.R07258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07258

namespace NOTTKernel.R07258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07258

namespace NOTTKernel.R07258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07258

namespace NOTTKernel.R07258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07258

namespace NOTTKernel.R07258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07258

namespace NOTTKernel.R07258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB005 passB009)))
end NOTTKernel.R07258

namespace NOTTKernel.R07258
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,47,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07258
