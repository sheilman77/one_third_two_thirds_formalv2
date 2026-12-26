import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04439
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,15,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005180266095,[],[[480099611849100000,0,4,5],[468434755155800000,0,5,6],[5153038632120000000,1,7],[6475332620000000,1,0],[6475332620000000,1,1],[6475332620000000,1,2],[6475332620000000,1,3],[6475332620000000,1,4],[6475332620000000,1,5],[6475332620000000,1,6]]⟩
def wire : List Int := (([8,2,-8012798800356,24,0,0,0,519836596046,0,0,1,1,0,519189062784,0,1,0,647533262,2,1,1,519189062784,0,1,0,647533262,3,2,1,518541529522,0,2,2,1295066524,1,1295066524,5,2,1,518541529522,0,1,1,1295066524,7,3,1,517893996260] ++ [0,2,5,1942599786,3,1942599786,9,2,1,518541529522,0,1,1,1295066524,11,3,1,517893996260,0,2,9,1942599786,3,1942599786,13,3,1,517893996260,0,2,9,1942599786,5,1942599786,15,4,1,517246462998,0,3,13,2590133048,11,2590133048,7,2590133048,23,4]) ++ ([1,517246462998,0,1,7,2590133048,31,5,1,516598929736,0,2,23,3237666310,15,3237666310,35,3,1,517893996260,0,1,3,4802938718277,39,4,1,517246462998,0,2,35,2590133048,7,4803586251539,43,4,1,517246462998,0,2,35,2590133048,11,4803586251539,47,5,1,516598929736] ++ ([0,3,43,3237666310,39,3237666310,15,4804233784801,55,5,1,516598929736,0,2,39,3237666310,23,3237666310,63,6,1,515951396474,0,3,55,3885199572,47,3885199572,31,3885199572,79,5,1,516598929736,0,1,15,4687585217868,95,6,1,515951396474,0,2,79,3885199572,31,4688232751130] ++ [111,6,1,515951396474,0,2,79,4804881318063,47,3885199572,127,7,1,515303863212,0,3,111,4532732834,95,4532732834,63,4532732834,223,7,1,647533262,0,1,95,3607127042484,255,8,1,0,0,2,223,5180266096,127,4122430905696])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,223,255],24,255,-8012798800356,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,519836596046,0,4140561837032,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,223,255]⟩] [⟨1,519189062784,0,4139914303770,[(0, 647533262)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,519189062784,0,4139914303770,[(0, 647533262)],[2,3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,518541529522,0,4138619237246,[(2, 1295066524),(1, 1295066524)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,518541529522,0,4138619237246,[(1, 1295066524)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,517893996260,0,4136676637460,[(5, 1942599786),(3, 1942599786)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,518541529522,0,4138619237246,[(1, 1295066524)],[9,11,13,15,31,43,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,517893996260,0,4136676637460,[(9, 1942599786),(3, 1942599786)],[11,15,31,43,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,517893996260,0,4136676637460,[(9, 1942599786),(5, 1942599786)],[13,15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,517246462998,0,4134086504412,[(13, 2590133048),(11, 2590133048),(7, 2590133048)],[15,31,47,63,79,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,517246462998,0,4134086504412,[(7, 2590133048)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,516598929736,0,4130848838102,[(23, 3237666310),(15, 3237666310)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,517893996260,0,4136676637460,[(3, 4802938718277)],[35,39,43,47,55,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,517246462998,0,4134086504412,[(35, 2590133048),(7, 4803586251539)],[39,47,55,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,517246462998,0,4134086504412,[(35, 2590133048),(11, 4803586251539)],[43,47,63,111,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,516598929736,0,4130848838102,[(43, 3237666310),(39, 3237666310),(15, 4804233784801)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,516598929736,0,4130848838102,[(39, 3237666310),(23, 3237666310)],[55,63,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,515951396474,0,4126963638530,[(55, 3885199572),(47, 3885199572),(31, 3885199572)],[63,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,516598929736,0,3616192508152,[(15, 4687585217868)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,515951396474,0,3612307308580,[(79, 3885199572),(31, 4688232751130)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,515951396474,0,4126963638530,[(79, 4804881318063),(47, 3885199572)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,515303863212,0,4122430905696,[(111, 4532732834),(95, 4532732834),(63, 4532732834)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨22,647533262,0,5180266096,[(95, 3607127042484)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 5180266096),(127, 4122430905696)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(23, 101, 49854393612953),(22, 19, 5553205851572),(21, 82, -293836571561515),(20, 26, -45678536154974),(19, 19, -62982207955624),(18, 8, -26549905998944),(17, 37, -185547511543305),(16, 8, -40019705818953),(15, 18, -57637614292830),(14, 5, -16026636746225),(13, 5, -16026636746225),(12, 2, -6415834964586),(11, 11, -88033943815686),(10, 3, -24018970403208),(9, 8, -64050587741888),(8, 2, -16017827201568),(7, 3, -24026740802352),(6, 1, -8010856200570),(5, 3, -24026740802352),(4, 1, -8010856200570),(3, 2, -16021712401140),(2, 1, -8012151267094),(1, 1, -8012151267094),(0, 1, -8012798800356)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,78,[]⟩]
def batchB001 : List Choice := [⟨3,46,[]⟩,⟨5,41,[]⟩]
def batchB003 : List Choice := [⟨7,20,[]⟩,⟨9,36,[]⟩,⟨11,13,[]⟩,⟨13,12,[]⟩,⟨15,8,[]⟩]
def batchB008 : List Choice := [⟨23,10,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R04439

namespace NOTTKernel.R04439
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04439

namespace NOTTKernel.R04439
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04439

namespace NOTTKernel.R04439
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04439

namespace NOTTKernel.R04439
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04439

namespace NOTTKernel.R04439
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04439

namespace NOTTKernel.R04439
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04439

namespace NOTTKernel.R04439
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04439

namespace NOTTKernel.R04439
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB008))
end NOTTKernel.R04439

namespace NOTTKernel.R04439
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,15,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04439
