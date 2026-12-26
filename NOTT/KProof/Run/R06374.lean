import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,9,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039789483904,[],[[500000000000000000,3,5,6,6],[234500000000000000000,5,3,6],[4765500000000000000,27,8688],[49736854880000000,1,0],[49736854880000000,1,1],[49736854880000000,1,2],[49736854880000000,1,3],[49736854880000000,1,4],[49736854880000000,1,5],[49736854880000000,1,6],[49736854880000000,1,7]]⟩
def wire : List Int := (([8,6,-39427830385718,21,0,0,0,4805289483904,-28593000000000,0,1,1,0,5034815798416,-28593000000000,1,0,-229526314512,2,1,1,4800315798416,0,1,0,4973685488,3,2,1,5029842112928,0,2,2,-459052629024,1,9947370976,5,2,1,5029842112928,-28593000000000,1,1,9947370976,7,3,1,5024868427440] ++ [0,2,5,14921056464,3,14921056464,9,2,1,5025842112928,-28593000000000,1,1,17947370976,11,3,1,5020868427440,0,2,9,14921056464,3,26921056464,13,3,1,5020868427440,-28593000000000,2,9,14921056464,5,26921056464,15,4,1,5015894741952,0,3,13,19894741952,11,19894741952,7,35894741952,23,4]) ++ ([1,5019894741952,0,1,7,19894741952,31,5,1,5010921056464,0,2,23,44868427440,15,24868427440,55,5,1,14921056464,0,1,23,25024868427440,63,6,1,5947370976,0,2,55,53842112928,31,30029842112928,73,3,1,9790368427440,-28593000000000,1,9,-14293578943536,75,4,1,9785394741952,0,2] ++ ([73,19894741952,11,-19058105258048,77,4,1,9785394741952,-28593000000000,2,73,19894741952,13,-19058105258048,79,5,1,9780421056464,0,3,77,24868427440,75,24868427440,15,-23822631572560,95,6,1,9775447370976,0,2,79,29842112928,31,-28587157887072,127,7,1,4770473685488,0,2,95,35034815798416,63,-33351684201584,255,8] ++ [1,0,0,1,127,38163789483904])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,255],21,255,-39427830385718,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4805289483904,-28593000000000,29471552677568,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,255]⟩] [⟨1,5034815798416,-28593000000000,29935578992080,[(0, -229526314512)],[1,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,255]⟩]) (HAppend.hAppend [⟨2,4800315798416,0,29466578992080,[(0, 4973685488)],[2,3,7,11,15,23,31,55,63,75,79,95,127,255]⟩] [⟨3,5029842112928,0,29925631621104,[(2, -459052629024),(1, 9947370976)],[3,7,11,15,23,31,55,63,75,79,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5029842112928,-28593000000000,29925631621104,[(1, 9947370976)],[5,7,13,15,23,31,55,63,77,79,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5024868427440,0,29910710564640,[(5, 14921056464),(3, 14921056464)],[7,15,23,31,55,63,79,95,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5025842112928,-28593000000000,34901631621104,[(1, 17947370976)],[9,11,13,15,31,63,73,75,77,79,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,5020868427440,0,34886710564640,[(9, 14921056464),(3, 26921056464)],[11,15,31,63,75,79,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,5020868427440,-28593000000000,34886710564640,[(9, 14921056464),(5, 26921056464)],[13,15,31,63,77,79,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5015894741952,0,34866815822688,[(13, 19894741952),(11, 19894741952),(7, 35894741952)],[15,31,63,79,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5019894741952,0,29890815822688,[(7, 19894741952)],[23,31,55,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,5010921056464,0,34841947395248,[(23, 44868427440),(15, 24868427440)],[31,63,95,127,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨12,14921056464,0,4865947395248,[(23, 25024868427440)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,5947370976,0,4812105282320,[(55, 53842112928),(31, 30029842112928)],[63,127,255]⟩] (List.replicate 9 (default : Site))) (HAppend.hAppend [⟨14,9790368427440,-28593000000000,73273210564640,[(9, -14293578943536)],[73,75,77,79,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,9785394741952,0,73253315822688,[(73, 19894741952),(11, -19058105258048)],[75,79,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,9785394741952,-28593000000000,73253315822688,[(73, 19894741952),(13, -19058105258048)],[77,79,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,9780421056464,0,73228447395248,[(77, 24868427440),(75, 24868427440),(15, -23822631572560)],[79,95,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,9775447370976,0,73198605282320,[(79, 29842112928),(31, -28587157887072)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,4770473685488,0,38163789483904,[(95, 35034815798416),(63, -33351684201584)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(127, 38163789483904)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127]⟩
def initial : Sparse.Cells := [(20, 40, 161858891674000),(19, 40, -1364692687682160),(18, 26, -1659157957752220),(17, 15, -909138376550970),(16, 3, -257053280592514),(15, 4, -230187374123352),(14, 1, -82525988272790),(13, 14, -149516361866580),(12, 3, -43997675310194),(11, 11, -436008476137378),(10, 3, -119072280592514),(9, 8, -317269748246704),(8, 2, -136430976545580),(7, 3, -119099964818370),(6, 1, -68232409329254),(5, 3, -119131964818370),(4, 1, -68240409329254),(3, 2, -79529318658508),(2, 1, -39422856700230),(1, 1, -68250356700230),(0, 1, -68020830385718)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,42,[]⟩,⟨7,8,[]⟩]
def batchB004 : List Choice := [⟨9,25,[]⟩,⟨11,4,[]⟩,⟨13,5,[]⟩,⟨15,3,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨73,2,[]⟩,⟨75,0,[]⟩,⟨77,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R06374

namespace NOTTKernel.R06374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06374

namespace NOTTKernel.R06374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06374

namespace NOTTKernel.R06374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06374

namespace NOTTKernel.R06374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06374

namespace NOTTKernel.R06374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06374

namespace NOTTKernel.R06374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R06374

namespace NOTTKernel.R06374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,9,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06374
