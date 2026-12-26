import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10416
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,31,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003608291709,[],[[399899637610400000,0,6,7],[522501610793200000,0,7,8],[156701205460000,7,7,8],[3801586977090000000,32,8,200,1849,9245,3],[4009213010000000,1,0],[4009213010000000,1,1],[4009213010000000,1,2],[4009213010000000,1,3],[4009213010000000,1,4],[4009213010000000,1,5],[4009213010000000,1,6],[4009213010000000,1,7],[4009213010000000,1,8]]⟩
def wire : List Int := (([9,7,-10124915531176,22,0,0,0,763925687126,0,0,1,1,0,763524765825,0,1,0,400921301,2,1,0,763524765825,0,1,0,400921301,3,2,1,763123844524,0,2,2,801842602,1,801842602,5,2,1,763123844524,0,1,1,801842602,7,3,1,762722923223] ++ [0,2,5,1202763903,3,1202763903,15,4,1,762322001922,0,1,7,1603685204,23,4,1,762322001922,0,1,7,1603685204,31,5,1,765815889083,0,2,23,-17469435805,15,-17469435805,47,5,1,761921080621,0,1,15,2004606505,63,6,1,765414967782,0,2,47,-20963322966]) ++ ([31,2405527806,111,6,1,761520159320,0,1,47,2405527806,127,7,1,765014046481,0,2,111,-24457210127,63,2806449107,159,6,1,745850038775,0,1,31,4118791477952,191,7,1,745449117474,0,2,159,2806449107,63,4138757328260,255,8,1,745048196173,0,2,191,3207370408,127,159726802464] ++ ([287,6,1,20767692910,0,1,31,9695305284970,319,7,1,20366771609,0,2,287,2806449107,63,10440353481143,383,8,1,19965850308,0,2,319,3207370408,127,11185401677316,415,7,1,801842602,0,2,287,4138757328260,159,5215337373211,447,8,1,400921301,0,3,415,3207370408,319,4158723178568] ++ [191,5960385569384,511,9,1,0,0,3,447,3608291709,383,179692652772,255,6705433765557])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,159,191,255,287,319,383,415,447,511],22,511,-10124915531176,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,763925687126,0,6849122705215,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,159,191,255,287,319,383,415,447,511]⟩] [⟨1,763524765825,0,6848721783914,[(0, 400921301)],[1,3,5,7,15,23,31,47,63,111,127,159,191,255,287,319,383,415,447,511]⟩]) (HAppend.hAppend [⟨2,763524765825,0,6848721783914,[(0, 400921301)],[2,3,7,15,23,31,47,63,111,127,159,191,255,287,319,383,415,447,511]⟩] (HAppend.hAppend [⟨3,763123844524,0,6847919941312,[(2, 801842602),(1, 801842602)],[3,7,15,23,31,47,63,111,127,159,191,255,287,319,383,415,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,763123844524,0,6847919941312,[(1, 801842602)],[5,7,15,23,31,47,63,111,127,159,191,255,287,319,383,415,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,762722923223,0,6846717177409,[(5, 1202763903),(3, 1202763903)],[7,15,23,31,47,63,111,127,159,191,255,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,762322001922,0,6845113492205,[(7, 1603685204)],[15,31,47,63,111,127,159,191,255,287,319,383,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,762322001922,0,6852903109129,[(7, 1603685204)],[23,31,63,127,159,191,255,287,319,383,415,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,765815889083,0,6870372544934,[(23, -17469435805),(15, -17469435805)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,761921080621,0,6843108885700,[(15, 2004606505)],[47,63,111,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,765414967782,0,6867967017128,[(47, -20963322966),(31, 2405527806)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨11,761520159320,0,6840703357894,[(47, 2405527806)],[111,127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,765014046481,0,6865160568021,[(111, -24457210127),(63, 2806449107)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨13,745850038775,0,5222153035328,[(31, 4118791477952)],[159,191,255,415,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,745449117474,0,5963993861093,[(159, 2806449107),(63, 4138757328260)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,745048196173,0,6705433765557,[(191, 3207370408),(127, 159726802464)],[255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,20767692910,0,185706472287,[(31, 9695305284970)],[287,319,383,415,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,20366771609,0,182900023180,[(287, 2806449107),(63, 10440353481143)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨18,19965850308,0,179692652772,[(319, 3207370408),(127, 11185401677316)],[383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,801842602,0,6815662117,[(287, 4138757328260),(159, 5215337373211)],[415,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,400921301,0,3608291709,[(415, 3207370408),(319, 4158723178568),(191, 5960385569384)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 3608291709),(383, 179692652772),(255, 6705433765557)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,111,127,159,191,255,287,319,383,415,447]⟩
def initial : Sparse.Cells := [(21, 96, 68193273181533),(20, 42, 79172672684931),(19, 12, 17348639738706),(18, 27, 12726092833110),(17, 15, 86180750052),(16, 6, -2658422814006),(15, 27, -209755453883169),(14, 15, -90087267468003),(13, 6, -36117505656114),(12, 12, -121633018600854),(11, 3, -30349488551565),(10, 9, -91235416460871),(9, 3, -30356705134983),(8, 6, -60830254523826),(7, 3, -30362718954498),(6, 3, -30362718954498),(5, 3, -30367530010110),(4, 1, -10123712767273),(3, 2, -20247425534546),(2, 1, -10124514609875),(1, 1, -10124514609875),(0, 1, -10124915531176)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,51,[]⟩]
def batchB001 : List Choice := [⟨5,51,[]⟩,⟨7,41,[]⟩]
def batchB003 : List Choice := [⟨15,27,[]⟩,⟨23,16,[]⟩,⟨31,11,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨111,7,[6]⟩,⟨127,3,[2]⟩,⟨159,1,[]⟩,⟨191,0,[]⟩,⟨255,1,[]⟩]
def batchB013 : List Choice := [⟨287,4,[1]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB013))⟩
end NOTTKernel.R10416

namespace NOTTKernel.R10416
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10416

namespace NOTTKernel.R10416
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10416

namespace NOTTKernel.R10416
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10416

namespace NOTTKernel.R10416
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10416

namespace NOTTKernel.R10416
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10416

namespace NOTTKernel.R10416
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10416

namespace NOTTKernel.R10416
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10416

namespace NOTTKernel.R10416
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB013))
end NOTTKernel.R10416

namespace NOTTKernel.R10416
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,31,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10416
