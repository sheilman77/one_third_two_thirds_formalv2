import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,47,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005070921237,[],[[305421838907900000,0,6,7],[593525897508200000,0,7,8],[50526131791950000000,26,8,20,177],[5634356930000000,1,0],[5634356930000000,1,1],[5634356930000000,1,2],[5634356930000000,1,3],[5634356930000000,1,4],[5634356930000000,1,5],[5634356930000000,1,6],[5634356930000000,1,7],[5634356930000000,1,8]]⟩
def wire : List Int := (([9,1,-11975164992669,24,0,0,0,1015593557076,0,0,1,1,1,1015030121383,0,1,0,563435693,2,1,1,1015030121383,0,1,0,563435693,3,2,1,1014466685690,0,2,2,1126871386,1,1126871386,5,2,1,1014466685690,0,1,1,1126871386,7,3,1,1013903249997] ++ [0,2,5,1690307079,3,1690307079,11,3,1,1013903249997,0,1,3,1690307079,15,4,1,1013339814304,0,2,11,2253742772,7,2253742772,21,3,1,1013903249997,0,1,5,1690307079,23,4,1,1013339814304,0,2,21,2253742772,7,2253742772,31,5,1,1012776378611,0,2]) ++ ([23,2817178465,15,2817178465,47,5,1,1012776378611,0,1,15,2817178465,63,6,1,1012212942918,0,2,47,3380614158,31,3380614158,95,6,1,1012212942918,0,1,31,3380614158,127,7,1,1011649507225,0,2,95,3944049851,63,3944049851,175,6,1,1012212942918,0,1,47,3057599003237] ++ ([191,7,1,1011649507225,0,2,175,3944049851,63,3058162438930,255,8,1,1011086071532,0,2,191,4507485544,127,4507485544,287,6,1,1690307079,0,1,31,12001775404274,319,7,1,1126871386,0,2,287,3944049851,63,13012861475806,351,7,1,1126871386,0,2,287,3944049851,95,13012861475806] ++ [383,8,1,563435693,0,3,351,4507485544,319,4507485544,127,14023947547338,447,8,1,563435693,0,2,319,3058725874623,191,8088688572256,511,9,1,0,0,3,447,5070921237,383,5070921237,255,9099774643788])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,287,319,351,383,447,511],24,511,-11975164992669,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1015593557076,0,9120058328736,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,287,319,351,383,447,511]⟩] [⟨1,1015030121383,0,9119494893043,[(0, 563435693)],[1,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,1015030121383,0,9119494893043,[(0, 563435693)],[2,3,7,11,15,23,31,47,63,95,127,175,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,1014466685690,0,9118368021657,[(2, 1126871386),(1, 1126871386)],[3,7,11,15,23,31,47,63,95,127,175,191,255,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1014466685690,0,9118368021657,[(1, 1126871386)],[5,7,15,21,23,31,47,63,95,127,175,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1013903249997,0,9116677714578,[(5, 1690307079),(3, 1690307079)],[7,15,23,31,47,63,95,127,175,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,1013903249997,0,9116677714578,[(3, 1690307079)],[11,15,31,47,63,95,127,175,191,255,287,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,1013339814304,0,9114423971806,[(11, 2253742772),(7, 2253742772)],[15,31,47,63,95,127,175,191,255,287,319,351,383,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,1013903249997,0,9116677714578,[(5, 1690307079)],[21,23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1013339814304,0,9114423971806,[(21, 2253742772),(7, 2253742772)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1012776378611,0,9111606793341,[(23, 2817178465),(15, 2817178465)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,1012776378611,0,9111606793341,[(15, 2817178465)],[47,63,127,175,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,1012212942918,0,9108226179183,[(47, 3380614158),(31, 3380614158)],[63,127,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,1012212942918,0,9108226179183,[(31, 3380614158)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,1011649507225,0,9104282129332,[(95, 3944049851),(63, 3944049851)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,1012212942918,0,8097703543344,[(47, 3057599003237)],[175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,1011649507225,0,8093759493493,[(175, 3944049851),(63, 3058162438930)],[191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,1011086071532,0,9099774643788,[(191, 4507485544),(127, 4507485544)],[255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,1690307079,0,13522456632,[(31, 12001775404274)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,1126871386,0,9578406781,[(287, 3944049851),(63, 13012861475806)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,1126871386,0,9578406781,[(287, 3944049851),(95, 13012861475806)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,563435693,0,5070921237,[(351, 4507485544),(319, 4507485544),(127, 14023947547338)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨22,563435693,0,5070921237,[(319, 3058725874623),(191, 8088688572256)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(447, 5070921237),(383, 5070921237),(255, 9099774643788)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(23, 148, 81046107043586),(22, 42, 69881995138978),(21, 64, 72510924746171),(20, 18, 9796811665869),(19, 23, 15044454829319),(18, 9, 315557523000),(17, 42, -444074865531781),(16, 19, -169198237679534),(15, 5, -44545572270185),(14, 23, -275065942245095),(13, 9, -107669995588044),(12, 14, -167486659803624),(11, 5, -59833567286370),(10, 9, -107700421115466),(9, 4, -47878122542956),(8, 1, -11971784378511),(7, 5, -59847653178695),(6, 2, -23943568757022),(5, 3, -35915353135533),(4, 1, -11973474685590),(3, 2, -23946949371180),(2, 1, -11974601556976),(1, 1, -11974601556976),(0, 1, -11975164992669)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,85,[]⟩]
def batchB001 : List Choice := [⟨2,65,[]⟩]
def batchB002 : List Choice := [⟨3,53,[]⟩]
def batchB003 : List Choice := [⟨5,52,[]⟩,⟨7,34,[]⟩]
def batchB005 : List Choice := [⟨11,23,[]⟩,⟨15,15,[]⟩,⟨21,14,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,6,[]⟩,⟨63,4,[]⟩,⟨95,4,[3]⟩,⟨127,2,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩]
def batchB019 : List Choice := [⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB019)))⟩
end NOTTKernel.R07256

namespace NOTTKernel.R07256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07256

namespace NOTTKernel.R07256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07256

namespace NOTTKernel.R07256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07256

namespace NOTTKernel.R07256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07256

namespace NOTTKernel.R07256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07256

namespace NOTTKernel.R07256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07256

namespace NOTTKernel.R07256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07256

namespace NOTTKernel.R07256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07256

namespace NOTTKernel.R07256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB019 : batchB019.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07256

namespace NOTTKernel.R07256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB005 passB019)))
end NOTTKernel.R07256

namespace NOTTKernel.R07256
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,47,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07256
