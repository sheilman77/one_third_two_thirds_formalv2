import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,23,47,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002961059714,[],[[494917236529800000,0,3,4],[267261380336600000,0,6,7],[206931033021200000,0,7,8],[1513343554100000,4,7,8],[1468850327910000000,32,8,200,1849,9245,3],[3290066350000000,1,0],[3290066350000000,1,1],[3290066350000000,1,2],[3290066350000000,1,3],[3290066350000000,1,4],[3290066350000000,1,5],[3290066350000000,1,6],[3290066350000000,1,7],[3290066350000000,1,8]]⟩
def wire : List Int := (([9,7,-5962770114689,21,0,0,0,296731125295,0,0,1,1,0,296402118660,0,1,0,329006635,2,1,0,296402118660,0,1,0,329006635,3,2,1,296073112025,0,2,2,658013270,1,658013270,5,2,1,296073112025,0,1,1,658013270,7,3,1,295744105390] ++ [0,2,5,987019905,3,987019905,15,4,1,295415098755,0,1,7,1316026540,23,4,1,295415098755,0,1,7,4950488391838,31,5,1,295086092120,0,2,23,1645033175,15,1645033175,47,5,1,296187806228,0,1,15,-3863537365,63,6,1,296960513701,0,2,47,-4636244838]) ++ ([31,-11246529486,87,5,1,295086092120,0,1,23,1645033175,95,6,1,294757085485,0,2,87,1974039810,31,1974039810,127,7,1,296631507066,0,2,95,-13120951067,63,2303046445,175,6,1,279623649945,0,1,47,2771998741064,191,7,1,280396357418,0,2,175,-5408952311,63,2788562897347] ++ ([255,8,1,280067350783,0,2,191,2632053080,127,132513250264,319,7,1,16893162918,0,1,63,4029781785693,383,8,1,16564156283,0,2,319,2632053080,127,4309849136476,447,8,1,329006635,0,2,319,2805127053630,191,2240538806264,511,9,1,0,0,3,447,2961059715,383,149077406547] ++ [255,2520606157047])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,87,95,127,175,191,255,319,383,447,511],21,511,-5962770114689,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,296731125295,0,2646907595579,[],[0,1,2,3,5,7,15,23,31,47,63,87,95,127,175,191,255,319,383,447,511]⟩] [⟨1,296402118660,0,2646578588944,[(0, 329006635)],[1,3,5,7,15,23,31,47,63,87,95,127,175,191,255,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,296402118660,0,2646578588944,[(0, 329006635)],[2,3,7,15,23,31,47,63,87,95,127,175,191,255,319,383,447,511]⟩] [⟨3,296073112025,0,2645920575674,[(2, 658013270),(1, 658013270)],[3,7,15,23,31,47,63,87,95,127,175,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,296073112025,0,2645920575674,[(1, 658013270)],[5,7,15,23,31,47,63,87,95,127,175,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,295744105390,0,2644933555769,[(5, 987019905),(3, 987019905)],[7,15,23,31,47,63,87,95,127,175,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,295415098755,0,2643617529229,[(7, 1316026540)],[15,31,47,63,95,127,175,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,295415098755,0,2643617529229,[(7, 4950488391838)],[23,31,63,87,95,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,295086092120,0,2641972496054,[(23, 1645033175),(15, 1645033175)],[31,63,95,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,296187806228,0,2650786208918,[(15, -3863537365)],[47,63,127,175,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,296960513701,0,2655422453756,[(47, -4636244838),(31, -11246529486)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 23 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,295086092120,0,2641972496054,[(23, 1645033175)],[87,95,127,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,294757085485,0,2639998456244,[(87, 1974039810),(31, 1974039810)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,296631507066,0,2653119407311,[(95, -13120951067),(63, 2303046445)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨14,279623649945,0,2238090913668,[(47, 2771998741064)],[175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,280396357418,0,2243499865979,[(175, -5408952311),(63, 2788562897347)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,280067350783,0,2520606157047,[(191, 2632053080),(127, 132513250264)],[255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,16893162918,0,151709459627,[(63, 4029781785693)],[319,383,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,16564156283,0,149077406547,[(319, 2632053080),(127, 4309849136476)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,329006635,0,2961059715,[(319, 2805127053630),(191, 2240538806264)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 2961059715),(383, 149077406547),(255, 2520606157047)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,87,95,127,175,191,255,319,383,447]⟩
def initial : Sparse.Cells := [(20, 78, 34169922251262),(19, 21, 26165626587081),(18, 27, 12122109950265),(17, 9, -2602875592395),(16, 30, -83823271228278),(15, 12, -23364106978362),(14, 3, -9574034533920),(13, 18, -62875987391628),(12, 9, -23907714586398),(11, 3, -3025987949598),(10, 9, -38870911663632),(9, 3, -17890030757112),(8, 6, -20899492995090),(7, 3, -3030923049123),(6, 3, -17878440145017),(5, 3, -17882388224637),(4, 1, -5961783094784),(3, 2, -11923566189568),(2, 1, -5962441108054),(1, 1, -5962441108054),(0, 1, -5962770114689)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,94,[]⟩]
def batchB001 : List Choice := [⟨5,93,[]⟩]
def batchB002 : List Choice := [⟨7,58,[]⟩]
def batchB003 : List Choice := [⟨15,90,[1,41,42,43,52,65,66,67,84,85,86,87]⟩]
def batchB004 : List Choice := [⟨23,6,[]⟩,⟨31,4,[]⟩,⟨47,27,[1,12,13,14,23,24,25,26]⟩,⟨63,4,[]⟩,⟨87,4,[]⟩,⟨95,3,[]⟩,⟨127,2,[]⟩,⟨175,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨319,4,[1]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB004)))⟩
end NOTTKernel.R10347

namespace NOTTKernel.R10347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10347

namespace NOTTKernel.R10347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10347

namespace NOTTKernel.R10347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10347

namespace NOTTKernel.R10347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10347

namespace NOTTKernel.R10347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10347

namespace NOTTKernel.R10347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10347

namespace NOTTKernel.R10347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10347

namespace NOTTKernel.R10347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10347

namespace NOTTKernel.R10347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB004)))
end NOTTKernel.R10347

namespace NOTTKernel.R10347
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,23,47,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10347
