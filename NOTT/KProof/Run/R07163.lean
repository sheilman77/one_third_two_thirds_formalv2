import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07163
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,63,111],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017726003848,[],[[103523578318500000,4,4,5],[3429333451697000,12,4,6],[105304865671100000,26,7,20000,163707],[171466672584850000000,26,8,20,177],[19695559830000000,1,0],[19695559830000000,1,1],[19695559830000000,1,2],[19695559830000000,1,3],[19695559830000000,1,4],[19695559830000000,1,5],[19695559830000000,1,6],[19695559830000000,1,7],[19695559830000000,1,8]]⟩
def wire : List Int := (([9,1,-42619210462156,22,0,0,0,5553156768964,0,0,1,1,1,5551187212981,0,1,0,1969555983,2,1,1,5551187212981,0,1,0,1969555983,3,2,1,5549217656998,0,2,2,3939111966,1,3939111966,5,2,1,5624582822014,0,1,1,-146791218066,7,3,1,5622613266031] ++ [0,2,5,5908667949,3,-220186827099,11,3,1,5547248101015,0,1,3,5908667949,15,4,1,5696008875064,0,2,11,-595043096196,7,-293582436132,21,3,1,1082678866134,0,1,5,13625711867640,23,4,1,1080709310151,0,2,21,7878223932,7,18167615823520,31,5,1,1154104919184,0,2]) ++ ([23,-366978045165,15,22709519779400,47,5,1,6653909937251,0,1,15,-4789505310935,63,6,1,2112005981371,0,2,47,27251423735280,31,-5747406373122,79,5,1,9123372770778,0,1,15,-17136819478570,95,6,1,4581468814898,0,2,79,27251423735280,31,-20564183374284,111,6,1,10081273832965,0,2,79,-5747406373122] ++ ([47,-20564183374284,127,7,1,5539369877085,0,3,111,31793327691160,95,-6705307435309,63,-23991547269998,191,7,1,3939111966,0,1,63,14756468085835,255,8,1,3431303007680,0,2,191,-27418911165712,127,16864534955240,367,7,1,6649970825285,0,1,111,24019121053760,383,8,1,2108066869405,0,2,367,36335231647040] ++ [127,27450424061440,511,9,1,0,0,2,383,18972601824645,255,30881727069120])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,367,383,511],22,511,-42619210462156,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5553156768964,0,25593668000445,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,367,383,511]⟩] [⟨1,5551187212981,0,25591698444462,[(0, 1969555983)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,367,383,511]⟩]) (HAppend.hAppend [⟨2,5551187212981,0,30056267679343,[(0, 1969555983)],[2,3,7,11,15,23,31,47,63,79,95,111,127,191,255,367,383,511]⟩] (HAppend.hAppend [⟨3,5549217656998,0,30052328567377,[(2, 3939111966),(1, 3939111966)],[3,7,11,15,23,31,47,63,79,95,111,127,191,255,367,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5624582822014,0,25738489662528,[(1, -146791218066)],[5,7,15,21,23,31,47,63,79,95,111,127,191,255,367,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5622613266031,0,30272515394476,[(5, 5908667949),(3, -220186827099)],[7,15,23,31,47,63,79,95,111,127,191,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5547248101015,0,34586354299325,[(3, 5908667949)],[11,15,31,47,63,79,95,111,127,191,255,367,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5696008875064,0,35181397395521,[(11, -595043096196),(7, -293582436132)],[15,31,47,63,79,95,111,127,191,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,1082678866134,0,12112777794888,[(5, 13625711867640)],[21,23,31,63,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1080709310151,0,12104899570956,[(21, 7878223932),(7, 18167615823520)],[23,31,63,95,127,191,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,1154104919184,0,12471877616121,[(23, -366978045165),(15, 22709519779400)],[31,63,95,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6653909937251,0,45470707724523,[(15, -4789505310935)],[47,63,111,127,191,255,367,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,2112005981371,0,18219283989243,[(47, 27251423735280),(31, -5747406373122)],[63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,9123372770778,0,66969142186056,[(15, -17136819478570)],[79,95,111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,4581468814898,0,39717718450776,[(79, 27251423735280),(31, -20564183374284)],[95,127,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,10081273832965,0,78216353577245,[(79, -5747406373122),(47, -20564183374284)],[111,127,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5539369877085,0,46423025886085,[(111, 31793327691160),(95, -6705307435309),(63, -23991547269998)],[127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,3939111966,0,3462815903408,[(63, 14756468085835)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨18,3431303007680,0,30881727069120,[(191, -27418911165712),(127, 16864534955240)],[255,511]⟩] (List.replicate 111 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,6649970825285,0,55307833471685,[(111, 24019121053760)],[367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,2108066869405,0,18972601824645,[(367, 36335231647040),(127, 27450424061440)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(383, 18972601824645),(255, 30881727069120)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,367,383]⟩
def initial : Sparse.Cells := [(21, 100, 186061341883929),(20, 48, -729095668017453),(19, 10, -432419803051367),(18, 52, -1601377685275818),(17, 14, -155220961483764),(16, 38, -1703144295771206),(15, 10, -672611013588967),(14, 14, -556899078534087),(13, 5, -301394817845056),(12, 14, -361811514685454),(11, 5, -239658247006881),(10, 9, -206683728996875),(9, 4, -103052695261009),(8, 1, -29138320256599),(7, 5, -215710720452206),(6, 2, -85214786252516),(5, 3, -128425100698902),(4, 1, -42764032124239),(3, 2, -85226603588414),(2, 1, -42617240906173),(1, 1, -42617240906173),(0, 1, -42619210462156)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,68,[]⟩]
def batchB001 : List Choice := [⟨2,35,[]⟩,⟨3,27,[]⟩]
def batchB003 : List Choice := [⟨5,67,[]⟩]
def batchB004 : List Choice := [⟨7,37,[]⟩,⟨11,11,[]⟩,⟨15,10,[]⟩]
def batchB007 : List Choice := [⟨21,61,[]⟩,⟨23,27,[]⟩]
def batchB009 : List Choice := [⟨31,10,[]⟩,⟨47,5,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003)) (HAppend.hAppend batchB004 (HAppend.hAppend batchB007 batchB009)))⟩
end NOTTKernel.R07163

namespace NOTTKernel.R07163
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07163

namespace NOTTKernel.R07163
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07163

namespace NOTTKernel.R07163
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07163

namespace NOTTKernel.R07163
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07163

namespace NOTTKernel.R07163
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07163

namespace NOTTKernel.R07163
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07163

namespace NOTTKernel.R07163
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07163

namespace NOTTKernel.R07163
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07163

namespace NOTTKernel.R07163
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07163

namespace NOTTKernel.R07163
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB003)) (Sparse.both passB004 (Sparse.both passB007 passB009)))
end NOTTKernel.R07163

namespace NOTTKernel.R07163
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,63,111],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07163
