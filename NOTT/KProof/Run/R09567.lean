import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,63,47,383],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028104458510,[],[[23953153456610000,7,7,8],[26074951001900000000,1,9],[2395315345661000000000,5,8,9],[2604684654339000,28,6,8,5],[28104458510000000,1,0],[28104458510000000,1,1],[28104458510000000,1,2],[28104458510000000,1,3],[28104458510000000,1,4],[28104458510000000,1,5],[28104458510000000,1,6],[28104458510000000,1,7],[28104458510000000,1,8]]⟩
def wire : List Int := (([10,7,-25429662281980,24,0,0,0,2632789112848,0,0,1,1,0,2629978666997,0,1,0,2810445851,2,1,0,2629978666997,0,1,0,2810445851,3,2,1,2627168221146,0,2,2,5620891702,1,5620891702,5,2,1,2627168221146,0,1,1,5620891702,7,3,1,2624357775295] ++ [0,2,5,8431337553,3,8431337553,11,3,1,2624357775295,0,1,3,8431337553,15,4,1,2621547329444,0,2,11,11241783404,7,11241783404,21,3,1,2624357775295,0,1,5,8431337553,23,4,1,2621547329444,0,2,21,11241783404,7,11241783404,31,5,1,2618736883593,0,2]) ++ ([23,14052229255,15,14052229255,47,5,1,5609407858419,0,1,15,-14939302644875,63,6,1,5606597412568,0,2,47,16862675106,31,-17927163173850,95,6,1,11241783403,0,1,31,15644970601140,127,7,1,2999102312378,0,2,95,-20915023702825,63,18252465701330,191,7,1,2613115991892,0,1,63,20954369944732] ++ ([255,8,1,5620891702,0,2,191,20859960801520,127,23947851365408,303,6,1,5815966721246,0,1,47,-1239353176962,319,7,1,5813156275395,0,2,303,19673120957,63,-1445912039789,383,8,1,3205661175205,0,2,319,20859960801520,127,-1652470902616,447,8,1,2819674854719,0,2,319,23947851365408,191,-1652470902616] ++ [511,9,1,212179754529,0,3,447,23467455901710,383,26941332786084,255,-1859029765443,895,9,1,2993481420676,0,1,383,1909617790761,1023,10,1,0,0,2,895,29934814206760,511,2121797545290])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511,895,1023],24,1023,-25429662281980,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2632789112848,0,18982722731335,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511,895,1023]⟩] [⟨1,2629978666997,0,18979912285484,[(0, 2810445851)],[1,3,5,7,11,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511,895,1023]⟩]) (HAppend.hAppend [⟨2,2629978666997,0,18979912285484,[(0, 2810445851)],[2,3,7,11,15,23,31,47,63,95,127,191,255,303,319,383,447,511,895,1023]⟩] (HAppend.hAppend [⟨3,2627168221146,0,18974291393782,[(2, 5620891702),(1, 5620891702)],[3,7,11,15,23,31,47,63,95,127,191,255,303,319,383,447,511,895,1023]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2627168221146,0,18974291393782,[(1, 5620891702)],[5,7,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511,895,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2624357775295,0,18965860056229,[(5, 8431337553),(3, 8431337553)],[7,15,23,31,47,63,95,127,191,255,303,319,383,447,511,895,1023]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,2624357775295,0,18965860056229,[(3, 8431337553)],[11,15,31,47,63,95,127,191,255,303,319,383,447,511,895,1023]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2621547329444,0,18954618272825,[(11, 11241783404),(7, 11241783404)],[15,31,47,63,95,127,191,255,303,319,383,447,511,895,1023]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,2624357775295,0,18965860056229,[(5, 8431337553)],[21,23,31,63,95,127,191,255,319,383,447,511,895,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2621547329444,0,18954618272825,[(21, 11241783404),(7, 11241783404)],[23,31,63,95,127,191,255,319,383,447,511,895,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2618736883593,0,18940566043570,[(23, 14052229255),(15, 14052229255)],[31,63,95,127,191,255,319,383,447,511,895,1023]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,5609407858419,0,42093961201205,[(15, -14939302644875)],[47,63,127,191,255,303,319,383,447,511,895,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5606597412568,0,42077098526099,[(47, 16862675106),(31, -17927163173850)],[63,127,191,255,319,383,447,511,895,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,11241783403,0,3295595442430,[(31, 15644970601140)],[95,127,255,383,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,2999102312378,0,24210619145255,[(95, -20915023702825),(63, 18252465701330)],[127,255,383,511,895,1023]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,2613115991892,0,21122728581367,[(63, 20954369944732)],[191,255,447,511,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,5620891702,0,262767779847,[(191, 20859960801520),(127, 23947851365408)],[255,511,1023]⟩])) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨17,5815966721246,0,49556777933365,[(47, -1239353176962)],[303,319,383,447,511,895,1023]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,5813156275395,0,49537104812408,[(303, 19673120957),(63, -1445912039789)],[319,383,447,511,895,1023]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,3205661175205,0,29063130331374,[(319, 20859960801520),(127, -1652470902616)],[383,511,895,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,2819674854719,0,25589253447000,[(319, 23947851365408),(191, -1652470902616)],[447,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨21,212179754529,0,2121797545290,[(447, 23467455901710),(383, 26941332786084),(255, -1859029765443)],[511,1023]⟩] (List.replicate 383 (default : Site)))) (HAppend.hAppend [⟨22,2993481420676,0,29934814206760,[(383, 1909617790761)],[895,1023]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨23,0,0,0,[(895, 29934814206760),(511, 2121797545290)],[1023]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511,895]⟩
def initial : Sparse.Cells := [(23, 154, 513484210840573),(22, 42, -992796623700162),(21, 112, 11377312784335),(20, 33, -685713724403980),(19, 42, -1073000570912124),(18, 19, -819497479057576),(17, 5, -207901068226535),(16, 37, -67086312350128),(15, 14, -298090828652532),(14, 23, -611835516323260),(13, 9, -87682814937675),(12, 14, -591452007878780),(11, 5, -201704302341725),(10, 9, -228487550347935),(9, 4, -101606231293880),(8, 1, -25412799606874),(7, 5, -127007789117350),(6, 2, -50825599213748),(5, 3, -76238398820622),(4, 1, -25421230944427),(3, 2, -50842461888854),(2, 1, -25426851836129),(1, 1, -25426851836129),(0, 1, -25429662281980)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,31,[]⟩,⟨5,31,[]⟩,⟨7,18,[]⟩]
def batchB003 : List Choice := [⟨11,13,[]⟩,⟨15,8,[]⟩,⟨21,13,[]⟩,⟨23,8,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,11,[6,7,8]⟩,⟨127,2,[]⟩,⟨191,2,[]⟩,⟨255,6,[1,2,3]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩,⟨511,0,[]⟩,⟨895,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R09567

namespace NOTTKernel.R09567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09567

namespace NOTTKernel.R09567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09567

namespace NOTTKernel.R09567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09567

namespace NOTTKernel.R09567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09567

namespace NOTTKernel.R09567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09567

namespace NOTTKernel.R09567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R09567

namespace NOTTKernel.R09567
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,63,47,383],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09567
