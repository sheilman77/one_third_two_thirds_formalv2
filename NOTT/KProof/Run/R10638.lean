import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,47,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003850191944,[],[[555378956779300000,0,4,5],[401104313641400000,0,7,8],[2593524992900000,4,7,8],[2046160229315000000,32,8,200,1849,9245,3],[4277991050000000,1,0],[4277991050000000,1,1],[4277991050000000,1,2],[4277991050000000,1,3],[4277991050000000,1,4],[4277991050000000,1,5],[4277991050000000,1,6],[4277991050000000,1,7],[4277991050000000,1,8]]⟩
def wire : List Int := (([9,7,-6989535949474,21,0,0,0,413082237806,0,0,1,1,0,412654438701,0,1,0,427799105,2,1,0,412654438701,0,1,0,427799105,3,2,1,412226639596,0,2,2,855598210,1,855598210,5,2,1,412226639596,0,1,1,855598210,7,3,1,411798840491] ++ [0,2,5,1283397315,3,1283397315,15,4,1,411371041386,0,1,7,1711196420,31,5,1,412831328476,0,1,15,-7301435450,47,5,1,412831328476,0,1,15,5546488132343,63,6,1,414291615566,0,2,47,-8761722540,31,-8761722540,95,6,1,412403529371,0,1,31,2566794630]) ++ ([127,7,1,413863816461,0,2,95,-10222009630,63,2994593735,175,6,1,384580193248,0,1,47,169506811368,191,7,1,386040480338,0,2,175,-10222009630,63,197757946596,255,8,1,385612681233,0,2,191,3422392840,127,226009081824,287,6,1,27218647243,0,1,31,6324719223812,319,7] ++ ([1,28678934333,0,2,287,-10222009630,63,6710331905045,351,7,1,26790848138,0,2,287,2994593735,95,6710331905045,383,8,1,28251135228,0,3,351,-11682296720,319,3422392840,127,7095944586278,447,8,1,427799105,0,2,319,226009081824,191,3084901449864,511,9,1,0,0,3,447,3850191945] ++ [383,254260217052,255,3470514131097])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,175,191,255,287,319,351,383,447,511],21,511,-6989535949474,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,413082237806,0,3274724421465,[],[0,1,2,3,5,7,15,31,47,63,95,127,175,191,255,287,319,351,383,447,511]⟩] [⟨1,412654438701,0,3274296622360,[(0, 427799105)],[1,3,5,7,15,31,47,63,95,127,175,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,412654438701,0,3274296622360,[(0, 427799105)],[2,3,7,15,31,47,63,95,127,175,191,255,287,319,351,383,447,511]⟩] [⟨3,412226639596,0,3273441024150,[(2, 855598210),(1, 855598210)],[3,7,15,31,47,63,95,127,175,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,412226639596,0,3273441024150,[(1, 855598210)],[5,7,15,31,47,63,95,127,175,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,411798840491,0,3272157626835,[(5, 1283397315),(3, 1283397315)],[7,15,31,47,63,95,127,175,191,255,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,411371041386,0,3270446430415,[(7, 1711196420)],[15,31,47,63,95,127,175,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,412831328476,0,3277747865865,[(15, -7301435450)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,412831328476,0,3248036443547,[(15, 5546488132343)],[47,63,127,175,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,414291615566,0,3286509588405,[(47, -8761722540),(31, -8761722540)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,412403529371,0,3686301203291,[(31, 2566794630)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,413863816461,0,3696523212921,[(95, -10222009630),(63, 2994593735)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨12,384580193248,0,3078529632179,[(47, 169506811368)],[175,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,386040480338,0,3088751641809,[(175, -10222009630),(63, 197757946596)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨14,385612681233,0,3470514131097,[(191, 3422392840),(127, 226009081824)],[255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,27218647243,0,219637264139,[(31, 6324719223812)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,28678934333,0,229859273769,[(287, -10222009630),(63, 6710331905045)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,26790848138,0,242577920332,[(287, 2994593735),(95, 6710331905045)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,28251135228,0,254260217052,[(351, -11682296720),(319, 3422392840),(127, 7095944586278)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,427799105,0,3850191945,[(319, 226009081824),(191, 3084901449864)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 3850191945),(383, 254260217052),(255, 3470514131097)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,175,191,255,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(20, 60, 38601665797764),(19, 18, 14680976292723),(18, 24, 27542702856936),(17, 6, -2833518811578),(16, 9, 12881246896089),(15, 3, -2003520510186),(14, 18, -72262816375899),(13, 9, -27998465388558),(12, 3, -3807789044139),(11, 9, -46329234259317),(10, 3, -20969977797732),(9, 6, -25346557995105),(8, 3, -4316309478243),(7, 3, -20977678181622),(6, 3, -20955773875272),(5, 3, -20960907464532),(4, 1, -6988252552159),(3, 2, -13976505104318),(2, 1, -6989108150369),(1, 1, -6989108150369),(0, 1, -6989535949474)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,82,[56]⟩]
def batchB001 : List Choice := [⟨5,76,[]⟩]
def batchB002 : List Choice := [⟨7,50,[]⟩,⟨15,30,[]⟩]
def batchB004 : List Choice := [⟨31,61,[1,2,13,16,28,31,39,45,50,53,55]⟩,⟨47,3,[]⟩,⟨63,4,[]⟩,⟨95,14,[1,7,12]⟩,⟨127,3,[2]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,1,[]⟩]
def batchB012 : List Choice := [⟨287,20,[1,2,3,4,5,12,14,18,19]⟩,⟨319,0,[]⟩,⟨351,2,[1]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB012)))⟩
end NOTTKernel.R10638

namespace NOTTKernel.R10638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10638

namespace NOTTKernel.R10638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10638

namespace NOTTKernel.R10638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10638

namespace NOTTKernel.R10638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10638

namespace NOTTKernel.R10638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10638

namespace NOTTKernel.R10638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10638

namespace NOTTKernel.R10638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10638

namespace NOTTKernel.R10638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10638

namespace NOTTKernel.R10638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB012)))
end NOTTKernel.R10638

namespace NOTTKernel.R10638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,47,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10638
