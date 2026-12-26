import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002561939368,[],[[291817376293800000,0,3,4],[620081148551100000,0,4,5],[3504677003190000,7,6,7],[26527352561600000000,25,7,20,173],[3202424210000000,1,0],[3202424210000000,1,1],[3202424210000000,1,2],[3202424210000000,1,3],[3202424210000000,1,4],[3202424210000000,1,5],[3202424210000000,1,6],[3202424210000000,1,7]]⟩
def wire : List Int := (([8,1,-7530492030902,17,0,0,0,533108990599,0,0,1,1,1,532788748178,0,1,0,320242421,2,1,1,532788748178,0,1,0,320242421,3,2,1,532468505757,0,2,2,640484842,1,640484842,5,2,1,532468505757,0,1,1,640484842,7,3,1,532148263336] ++ [0,2,5,960727263,3,960727263,15,4,1,531828020915,0,1,7,1280969684,23,4,1,531828020915,0,1,7,2919454732622,31,5,1,531507778494,0,2,23,1601212105,15,1601212105,47,5,1,618616525409,0,1,15,5766868963041,63,6,1,618296282988,0,2,47,1921454526]) ++ ([31,-520731026964,111,6,1,180719835755,0,1,47,2627380137924,127,7,1,180399593334,0,2,111,2241696947,63,3065276827578,175,6,1,438216932075,0,1,47,1082397560004,191,7,1,437896689654,0,2,175,2241696947,63,1262797153338,239,7,1,320242421,0,2,175,3065276827578,111,1262797153338] ++ [255,8,1,0,0,3,239,2561939368,191,3503173517232,127,1443196746672]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,175,191,239,255],17,255,-7530492030902,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,533108990599,0,3992546183601,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨1,532788748178,0,3992225941180,[(0, 320242421)],[1,3,5,7,15,23,31,47,63,111,127,175,191,239,255]⟩] [⟨2,532788748178,0,3992225941180,[(0, 320242421)],[2,3,7,15,23,31,47,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,532468505757,0,3991585456338,[(2, 640484842),(1, 640484842)],[3,7,15,23,31,47,63,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,532468505757,0,3991585456338,[(1, 640484842)],[5,7,15,23,31,47,63,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,532148263336,0,3990624729075,[(5, 960727263),(3, 960727263)],[7,15,23,31,47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,531828020915,0,3989343759391,[(7, 1280969684)],[15,31,47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,531828020915,0,3989343759391,[(7, 2919454732622)],[23,31,63,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,531507778494,0,3987742547286,[(23, 1601212105),(15, 1601212105)],[31,63,127,191,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,618616525409,0,3892739230630,[(15, 5766868963041)],[47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,618296282988,0,4508473574250,[(47, 1921454526),(31, -520731026964)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨11,180719835755,0,1265359092706,[(47, 2627380137924)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,180399593334,0,1443196746672,[(111, 2241696947),(63, 3065276827578)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,438216932075,0,3067838766946,[(47, 1082397560004)],[175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,437896689654,0,3503173517232,[(175, 2241696947),(63, 1262797153338)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,320242421,0,2561939368,[(175, 3065276827578),(111, 1262797153338)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,0,0,0,[(239, 2561939368),(191, 3503173517232),(127, 1443196746672)],[255]⟩])))))).toArray,[1,2,3,5,7,15,23,31,47,63,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(16, 30, 22856785603752),(15, 6, 13551031174626),(14, 12, -35461662587925),(13, 3, -2034069250941),(12, 12, -14604397786005),(11, 3, 2600878482819),(10, 9, -44799492807867),(9, 3, -5281261930953),(8, 6, -36399609078708),(7, 3, -13827347531262),(6, 3, -22581868820076),(5, 3, -22585711729128),(4, 1, -7529531303639),(3, 2, -15059062607278),(2, 1, -7530171788481),(1, 1, -7530171788481),(0, 1, -7530492030902)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,43,[]⟩,⟨2,23,[]⟩,⟨3,16,[]⟩]
def batchB003 : List Choice := [⟨5,16,[]⟩,⟨7,10,[]⟩,⟨15,4,[]⟩,⟨23,4,[]⟩,⟨31,3,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R07826

namespace NOTTKernel.R07826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07826

namespace NOTTKernel.R07826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07826

namespace NOTTKernel.R07826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07826

namespace NOTTKernel.R07826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07826

namespace NOTTKernel.R07826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07826

namespace NOTTKernel.R07826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R07826

namespace NOTTKernel.R07826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07826
