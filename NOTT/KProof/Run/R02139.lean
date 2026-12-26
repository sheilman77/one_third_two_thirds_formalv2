import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02139
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,15,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002028632920,[],[[280204793533900000,0,2,3],[255555912938300000,0,3,4],[259078466821400000,0,4,5],[187613194553700000,0,5,6],[1757299006420000000,1,7],[2535791150000000,1,0],[2535791150000000,1,1],[2535791150000000,1,2],[2535791150000000,1,3],[2535791150000000,1,4],[2535791150000000,1,5],[2535791150000000,1,6]]⟩
def wire : List Int := (([8,2,-4932789719913,24,0,0,0,177504954447,0,0,1,1,0,177251375332,0,1,0,253579115,2,1,1,177251375332,0,1,0,253579115,3,2,1,176997796217,0,2,2,507158230,1,507158230,5,2,1,176997796217,0,1,1,507158230,7,3,1,176744217102] ++ [0,2,5,760737345,3,760737345,9,2,1,176997796217,0,1,1,2802555093569,11,3,1,176744217102,0,2,9,760737345,3,2802808672684,13,3,1,176744217102,0,2,9,760737345,5,760737345,15,4,1,176490637987,0,3,13,1014316460,11,1014316460,7,1014316460,18,2]) ++ ([1,176997796217,0,1,2,2556066287613,19,3,1,176744217102,0,2,18,760737345,3,2556319866728,23,4,1,176490637987,0,2,19,1014316460,7,2556573445843,27,4,1,176490637987,0,2,19,2803062251799,11,1014316460,31,5,1,176237058872,0,3,27,1267895575,23,1267895575,15,1267895575] ++ ([39,4,1,176490637987,0,1,7,2591798984674,47,5,1,176237058872,0,2,39,1267895575,15,2592052563789,55,5,1,176237058872,0,2,39,2556827024958,23,1267895575,63,6,1,175983479757,0,3,55,1521474690,47,1521474690,31,1521474690,79,5,1,176237058872,0,1,15,1877399841112] ++ [95,6,1,175983479757,0,2,79,1521474690,31,1877653420227,111,6,1,175983479757,0,2,79,2592306142904,47,1521474690,127,7,1,175729900642,0,3,111,1775053805,95,1775053805,63,1775053805,255,8,1,0,0,1,127,1405839205136])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,79,95,111,127,255],24,255,-4932789719913,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,177504954447,0,1412939420356,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,79,95,111,127,255]⟩] [⟨1,177251375332,0,1412685841241,[(0, 253579115)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,177251375332,0,1412685841241,[(0, 253579115)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend [⟨3,176997796217,0,1412178683011,[(2, 507158230),(1, 507158230)],[3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,176997796217,0,1412178683011,[(1, 507158230)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,176744217102,0,1411417945666,[(5, 760737345),(3, 760737345)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,176997796217,0,1412178683011,[(1, 2802555093569)],[9,11,13,15,27,31,47,63,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,176744217102,0,1411417945666,[(9, 760737345),(3, 2802808672684)],[11,15,27,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,176744217102,0,1411417945666,[(9, 760737345),(5, 760737345)],[13,15,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,176490637987,0,1410403629206,[(13, 1014316460),(11, 1014316460),(7, 1014316460)],[15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,176997796217,0,1412178683011,[(2, 2556066287613)],[18,19,23,27,31,55,63,95,127,255]⟩])) (HAppend.hAppend [⟨11,176744217102,0,1411417945666,[(18, 760737345),(3, 2556319866728)],[19,23,27,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,176490637987,0,1410403629206,[(19, 1014316460),(7, 2556573445843)],[23,31,55,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,176490637987,0,1410403629206,[(19, 2803062251799),(11, 1014316460)],[27,31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,176237058872,0,1409135733631,[(27, 1267895575),(23, 1267895575),(15, 1267895575)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,176490637987,0,1410403629206,[(7, 2591798984674)],[39,47,55,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,176237058872,0,1409135733631,[(39, 1267895575),(15, 2592052563789)],[47,63,111,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,176237058872,0,1409135733631,[(39, 2556827024958),(23, 1267895575)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,175983479757,0,1407614258941,[(55, 1521474690),(47, 1521474690),(31, 1521474690)],[63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,176237058872,0,1409135733631,[(15, 1877399841112)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,175983479757,0,1407614258941,[(79, 1521474690),(31, 1877653420227)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,175983479757,0,1407614258941,[(79, 2592306142904),(47, 1521474690)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,175729900642,0,1405839205136,[(111, 1775053805),(95, 1775053805),(63, 1775053805)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨23,0,0,0,[(127, 1405839205136)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,79,95,111,127]⟩
def initial : Sparse.Cells := [(23, 87, 16683490194480),(22, 87, -105624520652352),(21, 19, -6971478868388),(20, 28, -23208609903715),(19, 8, -13214640959852),(18, 40, -75598861561284),(17, 9, -13588488129603),(16, 11, -14512023273358),(15, 3, -7018407781647),(14, 20, -47559209145923),(13, 6, -5102558572395),(12, 6, -14248168796280),(11, 3, -7127127347520),(10, 1, -2376469853185),(9, 8, -28233839688748),(8, 2, -7060488555107),(7, 3, -6387660929652),(6, 1, -2129981047229),(5, 3, -14793804735669),(4, 1, -4932028982568),(3, 2, -9864057965136),(2, 1, -4932536140798),(1, 1, -4932536140798),(0, 1, -4932789719913)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,96,[]⟩]
def batchB001 : List Choice := [⟨3,66,[]⟩]
def batchB002 : List Choice := [⟨5,89,[]⟩]
def batchB003 : List Choice := [⟨7,36,[]⟩,⟨9,28,[]⟩,⟨11,17,[]⟩]
def batchB006 : List Choice := [⟨13,19,[]⟩,⟨15,11,[]⟩,⟨18,18,[]⟩,⟨19,13,[]⟩,⟨23,10,[]⟩,⟨27,3,[]⟩,⟨31,4,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩]
def batchB016 : List Choice := [⟨63,1,[]⟩,⟨79,1,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB006 batchB016)))⟩
end NOTTKernel.R02139

namespace NOTTKernel.R02139
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02139

namespace NOTTKernel.R02139
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02139

namespace NOTTKernel.R02139
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02139

namespace NOTTKernel.R02139
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02139

namespace NOTTKernel.R02139
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02139

namespace NOTTKernel.R02139
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02139

namespace NOTTKernel.R02139
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02139

namespace NOTTKernel.R02139
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02139

namespace NOTTKernel.R02139
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02139

namespace NOTTKernel.R02139
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB006 passB016)))
end NOTTKernel.R02139

namespace NOTTKernel.R02139
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,15,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02139
