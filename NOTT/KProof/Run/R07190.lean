import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,47,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003289440195,[],[[458446947442100000,0,3,4],[319683345384000000,0,6,7],[154249352588200000,0,7,8],[15708281466300000,4,7,8],[25956036559700000000,26,8,20,177],[3654933550000000,1,0],[3654933550000000,1,1],[3654933550000000,1,2],[3654933550000000,1,3],[3654933550000000,1,4],[3654933550000000,1,5],[3654933550000000,1,6],[3654933550000000,1,7],[3654933550000000,1,8]]⟩
def wire : List Int := (([9,1,-7665400690836,26,0,0,0,522410171387,0,0,1,1,1,522044678032,0,1,0,365493355,2,1,1,522044678032,0,1,0,365493355,3,2,1,521679184677,0,2,2,730986710,1,730986710,5,2,1,521679184677,0,1,1,730986710,7,3,1,521313691322] ++ ([0,2,5,1096480065,3,1096480065,11,3,1,521313691322,0,1,3,1096480065,15,4,1,520948197967,0,2,11,1461973420,7,1461973420,21,3,1,521313691322,0,1,5,4585565954486,23,4,1,520948197967,0,2,21,1461973420,7,4585931447841,31,5,1,532018333520,0,2] ++ [23,-55350677765,15,-55350677765,47,5,1,532018333520,0,1,15,-55350677765,63,6,1,543088469073,0,2,47,-66420813318,31,-66420813318,85,4,1,520948197967,0,1,21,1461973420,87,5,1,520582704612,0,2,85,1827466775,23,1827466775,95,6,1,531652840165,0,2,87,-66420813318])) ++ ([31,2192960130,127,7,1,542722975718,0,2,95,-77490948871,63,2558453485,175,6,1,363134396595,0,1,47,4210137075390,191,7,1,374204532148,0,2,175,-77490948871,63,4379021012315,255,8,1,373839038793,0,2,191,2923946840,127,1351071495400,287,6,1,158179294727,0,1,31,3785527758640] ++ ([319,7,1,169249430280,0,2,287,-77490948871,63,4159366797433,351,7,1,157813801372,0,2,287,2558453485,95,4159366797433,383,8,1,168883936925,0,3,351,-88561084424,319,2923946840,127,4533205836226,447,8,1,365493355,0,2,319,4547904949240,191,2990712310344,511,9,1,0,0,3] ++ [447,3289440195,383,1519955432325,255,3364551349137])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,287,319,351,383,447,511],26,511,-7665400690836,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,522410171387,0,4588629111581,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,522044678032,0,4588263618226,[(0, 365493355)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,287,319,351,383,447,511]⟩] [⟨2,522044678032,0,4588263618226,[(0, 365493355)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,521679184677,0,4587532631516,[(2, 730986710),(1, 730986710)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,521679184677,0,4587532631516,[(1, 730986710)],[5,7,15,21,23,31,47,63,85,87,95,127,175,191,255,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,521313691322,0,4586436151451,[(5, 1096480065),(3, 1096480065)],[7,15,23,31,47,63,87,95,127,175,191,255,287,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,521313691322,0,4586436151451,[(3, 1096480065)],[11,15,31,47,63,95,127,175,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,520948197967,0,4584974178031,[(11, 1461973420),(7, 1461973420)],[15,31,47,63,95,127,175,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,521313691322,0,4575000522543,[(5, 4585565954486)],[21,23,31,63,85,87,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,520948197967,0,4573538549123,[(21, 1461973420),(7, 4585931447841)],[23,31,63,87,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,532018333520,0,4640324855796,[(23, -55350677765),(15, -55350677765)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,532018333520,0,4651760484704,[(15, -55350677765)],[47,63,127,175,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,543088469073,0,4718181298022,[(47, -66420813318),(31, -66420813318)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨13,520948197967,0,4573538549123,[(21, 1461973420)],[85,87,95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,520582704612,0,4571711082348,[(85, 1827466775),(23, 1827466775)],[87,95,127,255,351,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,531652840165,0,4638131895666,[(87, -66420813318),(31, 2192960130)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,542722975718,0,4715622844537,[(95, -77490948871),(63, 2558453485)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨17,363134396595,0,2916510801668,[(47, 4210137075390)],[175,191,255,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,374204532148,0,2994001750539,[(175, -77490948871),(63, 4379021012315)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,373839038793,0,3364551349137,[(191, 2923946840),(127, 1351071495400)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,158179294727,0,1433952801386,[(31, 3785527758640)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,169249430280,0,1522879379165,[(287, -77490948871),(63, 4159366797433)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,157813801372,0,1431394347901,[(287, 2558453485),(95, 4159366797433)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,168883936925,0,1519955432325,[(351, -88561084424),(319, 2923946840),(127, 4533205836226)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,365493355,0,3289440195,[(319, 4547904949240),(191, 2990712310344)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 3289440195),(383, 1519955432325),(255, 3364551349137)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(25, 163, 57667648994484),(24, 42, 64034139634050),(23, 74, -109267478402142),(22, 23, -25597680468233),(21, 23, -50143887145274),(20, 9, -17046240190015),(19, 47, -167847784127103),(18, 19, -47247320949732),(17, 5, -17534796798305),(16, 28, -158486020038531),(15, 14, -66805601523645),(14, 5, -15377244080450),(13, 1, -3077276282865),(12, 14, -90631363579482),(11, 5, -38585482175255),(10, 9, -51115990017775),(9, 4, -12309105131460),(8, 1, -3078738256285),(7, 5, -38308728786430),(6, 2, -15326415461412),(5, 3, -22989623192118),(4, 1, -7664304210771),(3, 2, -15328608421542),(2, 1, -7665035197481),(1, 1, -7665035197481),(0, 1, -7665400690836)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,93,[]⟩]
def batchB001 : List Choice := [⟨2,86,[]⟩]
def batchB002 : List Choice := [⟨3,47,[]⟩,⟨5,33,[]⟩]
def batchB004 : List Choice := [⟨7,22,[]⟩,⟨11,39,[]⟩,⟨15,24,[]⟩,⟨21,4,[]⟩]
def batchB008 : List Choice := [⟨23,3,[]⟩,⟨31,6,[]⟩,⟨47,8,[]⟩,⟨63,3,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,2,[]⟩,⟨127,2,[]⟩,⟨175,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨287,2,[]⟩,⟨319,1,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB008)))⟩
end NOTTKernel.R07190

namespace NOTTKernel.R07190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07190

namespace NOTTKernel.R07190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07190

namespace NOTTKernel.R07190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07190

namespace NOTTKernel.R07190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07190

namespace NOTTKernel.R07190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07190

namespace NOTTKernel.R07190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07190

namespace NOTTKernel.R07190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07190

namespace NOTTKernel.R07190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07190

namespace NOTTKernel.R07190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB008)))
end NOTTKernel.R07190

namespace NOTTKernel.R07190
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,47,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07190
