import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,15,63,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨438480000000000,4386556218919069440,[1,1,1,2,1,3,2,5,1,4,9,2,7,16,5,14,12,42,16,58,58],[[38009219780137032000000,0,4,5],[127093232000945448000000,15],[1919108421702662400000000,32,8,100,997,9970,5],[1951354354521600000000,1,0],[1951354354521600000000,1,1],[1951354354521600000000,1,2],[1951354354521600000000,1,3],[1951354354521600000000,1,4],[1951354354521600000000,1,5],[1951354354521600000000,1,6],[1951354354521600000000,1,7],[1951354354521600000000,1,8],[1,33,5,0,3812796960028363440000000000],[1,34,5,1,3812796960028363440000000000],[1,33,7,0,3812796960028363440000000000],[1,34,7,1,1270932320009454480000000000],[1,33,15,0,3812796960028363440000000000],[1,34,15,1,762559392005672688000000000],[1,33,21,0,3812796960028363440000000000],[1,34,21,1,3812796960028363440000000000],[1,33,23,0,7625593920056726880000000000],[1,34,23,1,1906398480014181720000000000],[1,33,31,0,11438390880085090320000000000],[1,34,31,1,1270932320009454480000000000],[1,33,47,0,3812796960028363440000000000],[1,34,47,1,544685280004051920000000000],[1,33,63,0,15251187840113453760000000000],[1,34,63,1,953199240007090860000000000],[1,33,79,0,3812796960028363440000000000],[1,34,79,1,762559392005672688000000000],[1,33,95,0,15251187840113453760000000000],[1,34,95,1,1089370560008103840000000000],[1,33,111,0,7625593920056726880000000000],[1,34,111,1,635466160004727240000000000],[1,33,127,0,38127969600283634400000000000],[1,34,127,1,907808800006753200000000000],[1,33,191,0,15251187840113453760000000000],[1,34,191,1,953199240007090860000000000],[1,33,255,0,53379157440397088160000000000],[1,34,255,1,920330300696501520000000000],[1,33,511,0,53379157440397088160000000000],[1,34,511,1,920330300696501520000000000]]⟩
def wire : List Int := (([9,7,-1786218643155,21,0,0,0,441678209016,0,0,1,1,0,441233182024,0,1,0,445026992,2,1,0,441233182024,0,1,0,445026992,3,2,1,440788155032,0,2,2,890053984,1,890053984,5,2,1,440788155032,-8695486590103,1,1,890053984,7,3,1,440343128040] ++ [-2898495530035,2,5,1335080976,3,1335080976,11,3,1,440343128040,0,1,3,1335080976,15,4,1,439898101048,-1739097318021,2,11,1780107968,7,1780107968,21,3,1,440343128040,-8695486590103,1,5,1335080976,23,4,1,439898101048,-4347743295052,2,21,1780107968,7,1780107968,31,5,1,439453074056,-2898495530035,2]) ++ ([23,2225134960,15,2225134960,43,4,1,439898101048,0,1,11,868620551777,47,5,1,439453074056,-1242212370015,2,43,2225134960,15,869065578769,63,6,1,439008047064,-2173871647526,2,47,2670161952,31,2670161952,79,5,1,439453074056,-1739097318021,1,15,2225134960,95,6,1,439008047064,-2484424740030,2,79,2670161952] ++ ([31,2670161952,111,6,1,439008047064,-1449247765018,2,79,869510605761,47,2670161952,127,7,1,438563020072,-2070353950025,3,111,3115188944,95,3115188944,63,3115188944,191,7,1,438563020072,-2173871647526,1,63,3115188944,255,8,1,438117993080,-2098910556232,2,191,3560215936,127,3560215936,511,9,1,0,-2098910556232,1] ++ [255,3943061937720])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,191,255,511],21,511,-1786218643155,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,441678209016,0,3959082909432,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,191,255,511]⟩] [⟨1,441233182024,0,3958637882440,[(0, 445026992)],[1,3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,191,255,511]⟩]) (HAppend.hAppend [⟨2,441233182024,0,3958637882440,[(0, 445026992)],[2,3,7,11,15,23,31,43,47,63,79,95,111,127,191,255,511]⟩] [⟨3,440788155032,0,3957747828456,[(2, 890053984),(1, 890053984)],[3,7,11,15,23,31,43,47,63,79,95,111,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,440788155032,-8695486590103,3957747828456,[(1, 890053984)],[5,7,15,21,23,31,47,63,79,95,111,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,440343128040,-2898495530035,3956412747480,[(5, 1335080976),(3, 1335080976)],[7,15,23,31,47,63,79,95,111,127,191,255,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,440343128040,0,3956412747480,[(3, 1335080976)],[11,15,31,43,47,63,79,95,111,127,191,255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,439898101048,-1739097318021,3954632639512,[(11, 1780107968),(7, 1780107968)],[15,31,47,63,79,95,111,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,440343128040,-8695486590103,3956412747480,[(5, 1335080976)],[21,23,31,63,95,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,439898101048,-4347743295052,3954632639512,[(21, 1780107968),(7, 1780107968)],[23,31,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,439453074056,-2898495530035,3952407504552,[(23, 2225134960),(15, 2225134960)],[31,63,95,127,191,255,511]⟩] (List.replicate 11 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,439898101048,0,3954632639512,[(11, 868620551777)],[43,47,63,111,127,191,255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,439453074056,-1242212370015,3952407504552,[(43, 2225134960),(15, 869065578769)],[47,63,111,127,191,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,439008047064,-2173871647526,3949737342600,[(47, 2670161952),(31, 2670161952)],[63,127,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,439453074056,-1739097318021,3952407504552,[(15, 2225134960)],[79,95,111,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,439008047064,-2484424740030,3949737342600,[(79, 2670161952),(31, 2670161952)],[95,127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,439008047064,-1449247765018,3949737342600,[(79, 869510605761),(47, 2670161952)],[111,127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,438563020072,-2070353950025,3946622153656,[(111, 3115188944),(95, 3115188944),(63, 3115188944)],[127,255,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,438563020072,-2173871647526,3946622153656,[(63, 3115188944)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,438117993080,-2098910556232,3943061937720,[(191, 3560215936),(127, 3560215936)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨20,0,-2098910556232,0,[(255, 3943061937720)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,79,95,111,127,191,255]⟩
def initial : Sparse.Cells := [(20, 58, 26827166721644),(19, 58, -201870425666116),(18, 16, -57094189451817),(17, 42, -144982728738597),(16, 12, -28311364770384),(15, 14, -59658169428942),(14, 5, -17593202781480),(13, 16, -57144032474921),(12, 7, -15084406151367),(11, 2, -1829855858852),(10, 9, -42102348914790),(9, 4, -24518046673148),(8, 1, -10479035071306),(7, 5, -17604328456280),(6, 2, -3567096962406),(5, 3, -14046132033714),(4, 1, -10480370152282),(3, 2, -3569767124358),(2, 1, -1785773616163),(1, 1, -1785773616163),(0, 1, -1786218643155)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,3,[]⟩,⟨5,73,[]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩]
def batchB005 : List Choice := [⟨21,23,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R08765

namespace NOTTKernel.R08765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08765

namespace NOTTKernel.R08765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08765

namespace NOTTKernel.R08765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08765

namespace NOTTKernel.R08765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08765

namespace NOTTKernel.R08765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08765

namespace NOTTKernel.R08765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R08765

namespace NOTTKernel.R08765
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,15,63,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08765
