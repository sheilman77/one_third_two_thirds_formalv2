import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,15,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031228761861,[],[[44141106929850000,7,6,7],[252606821484650000,32,7,20000,171607,9245,3],[2668764386610000000,32,8,200,1849,9245,3],[34698624290000000,1,0],[34698624290000000,1,1],[34698624290000000,1,2],[34698624290000000,1,3],[34698624290000000,1,4],[34698624290000000,1,5],[34698624290000000,1,6],[34698624290000000,1,7],[34698624290000000,1,8]]⟩
def wire : List Int := (([9,7,-46092238866109,21,0,0,0,5617118068875,0,0,1,1,0,5613648206446,0,1,0,3469862429,2,1,0,5613648206446,0,1,0,3469862429,3,2,1,5610178344017,0,2,2,6939724858,1,6939724858,5,2,1,5610178344017,0,1,1,6939724858,7,3,1,5606708481588] ++ [0,2,5,10409587287,3,10409587287,15,4,1,6700365831901,0,1,7,-4374629401252,23,4,1,5603238619159,0,1,7,13879449716,31,5,1,6696895969472,0,2,23,-5468286751565,15,17349312145,47,5,1,6696895969472,0,1,15,17349312145,63,6,1,6693426107043,0,2,47,20819174574]) ++ ([31,20819174574,127,7,1,1178718338888,0,1,63,38602954377085,143,5,1,6058870232764,0,1,15,3207477995685,159,6,1,6055400370335,0,2,143,20819174574,31,3848973594822,175,6,1,6055400370335,0,2,143,20819174574,47,3848973594822,191,7,1,6051930507906,0,3,175,24289037003,159,24289037003] ++ ([63,4490469193959,255,8,1,537222739751,0,2,191,44117662145240,127,5131964793096,319,7,1,6156203367292,0,1,63,3760559178257,383,8,1,641495599137,0,2,319,44117662145240,127,4297781918008,447,8,1,5514707768155,0,2,319,5131964793096,191,4297781918008,511,9,1,0,0,3,447,49632369913395] ++ [383,5773460392233,255,4835004657759])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,319,383,447,511],21,511,-46092238866109,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5617118068875,0,43157154875239,[],[0,1,2,3,5,7,15,23,31,47,63,127,143,159,175,191,255,319,383,447,511]⟩] [⟨1,5613648206446,0,43153685012810,[(0, 3469862429)],[1,3,5,7,15,23,31,47,63,127,143,159,175,191,255,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,5613648206446,0,43153685012810,[(0, 3469862429)],[2,3,7,15,23,31,47,63,127,143,159,175,191,255,319,383,447,511]⟩] [⟨3,5610178344017,0,43146745287952,[(2, 6939724858),(1, 6939724858)],[3,7,15,23,31,47,63,127,143,159,175,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5610178344017,0,43146745287952,[(1, 6939724858)],[5,7,15,23,31,47,63,127,143,159,175,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5606708481588,0,43136335700665,[(5, 10409587287),(3, 10409587287)],[7,15,23,31,47,63,127,143,159,175,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6700365831901,0,48608092314659,[(7, -4374629401252)],[15,31,47,63,127,143,159,175,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,5603238619159,0,43122456250949,[(7, 13879449716)],[23,31,63,127,159,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6696895969472,0,48590743002514,[(23, -5468286751565),(15, 17349312145)],[31,63,127,159,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,6696895969472,0,48590743002514,[(15, 17349312145)],[47,63,127,175,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,6693426107043,0,48569923827940,[(47, 20819174574),(31, 20819174574)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,1178718338888,0,9966969450855,[(63, 38602954377085)],[127,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,6058870232764,0,48997775014576,[(15, 3207477995685)],[143,159,175,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6055400370335,0,48976955840002,[(143, 20819174574),(31, 3848973594822)],[159,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,6055400370335,0,48976955840002,[(143, 20819174574),(47, 3848973594822)],[175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,6051930507906,0,48952666802999,[(175, 24289037003),(159, 24289037003),(63, 4490469193959)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,537222739751,0,4835004657759,[(191, 44117662145240),(127, 5131964793096)],[255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,6156203367292,0,49891122537473,[(63, 3760559178257)],[319,383,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,641495599137,0,5773460392233,[(319, 44117662145240),(127, 4297781918008)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,5514707768155,0,49632369913395,[(319, 5131964793096),(191, 4297781918008)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 49632369913395),(383, 5773460392233),(255, 4835004657759)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,143,159,175,191,255,319,383,447]⟩
def initial : Sparse.Cells := [(20, 84, 282126328620120),(19, 33, -1395782002956405),(18, 18, -96913995618366),(17, 9, -423117274488525),(16, 33, -126523320713385),(15, 24, -1121999177637936),(14, 6, -281392434325044),(13, 9, -424422994520730),(12, 3, -141715713291306),(11, 9, -109535717699073),(10, 9, -456962307092838),(9, 3, -151286099341926),(8, 6, -305863580322078),(7, 3, -138172620725457),(6, 3, -151338147278361),(5, 3, -138214259074605),(4, 1, -46081829278822),(3, 2, -92163658557644),(2, 1, -46088769003680),(1, 1, -46088769003680),(0, 1, -46092238866109)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10449

namespace NOTTKernel.R10449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10449

namespace NOTTKernel.R10449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10449

namespace NOTTKernel.R10449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10449

namespace NOTTKernel.R10449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10449

namespace NOTTKernel.R10449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10449

namespace NOTTKernel.R10449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,15,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10449
