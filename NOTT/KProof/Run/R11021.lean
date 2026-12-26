import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R11021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,3,3,7,7,31,11],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1216395929588754775019651,[],[[13538472756150352539127500000,3,5,6,5],[4924822935800633906795390000,7,6,7],[483114400405700000,24,7,1214711769170000,9492800247880647],[2105200523595307745710000000,1,0],[2105200523595307745710000000,1,1],[2105200523595307745710000000,1,2],[2105200523595307745710000000,1,3],[2105200523595307745710000000,1,4],[2105200523595307745710000000,1,5],[2105200523595307745710000000,1,6],[2105200523595307745710000000,1,7]]⟩
def wire : List Int := (([8,0,-35993076056117,21,0,0,1,4845008695759,0,0,1,1,1,4843275609296,0,1,0,1733086463,3,2,1,4841542522833,0,1,1,3466172926,7,3,1,4943461841680,0,1,3,-305757956541,11,3,1,5847509181907,0,1,3,-3017899977222,15,4,1,5949428500754,0,2] ++ [11,-407677275388,7,-4023866636296,23,4,1,4941728755217,0,1,7,6932345852,31,5,1,5947695414291,0,2,23,-5029833295370,15,8665432315,39,4,1,3723534357333,0,1,7,4879709937388,47,5,1,4729501016407,0,2,39,-5029833295370,15,6099637421735,55,5,1,3721801270870,0,2,39,8665432315]) ++ ([23,6099637421735,63,6,1,4727767929944,0,3,55,-6035799954444,47,10398518778,31,7319564906082,95,6,1,1998490571500,0,1,31,23695229056746,127,7,1,778563087153,0,2,95,8539492390429,63,27644433899537,139,4,1,5068946094754,0,1,11,3114252348612,143,5,1,5170865413601,0,2,139,-509596594235] ++ ([15,3892815435765,159,6,1,5169132327138,0,2,143,10398518778,31,4671378522918,175,6,1,3950937929254,0,2,143,7319564906082,47,4671378522918,191,7,1,3949204842791,0,3,175,12131605241,159,8539492390429,63,5449941610071,223,7,1,1219927484347,0,2,159,27644433899537,95,5449941610071,255,8,1,0] ++ [0,3,223,9759419874776,191,31593638742328,127,6228504697224])))
def view : Image := ⟨[0,1,3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223,255],21,255,-35993076056117,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4845008695759,0,32424955314868,[],[0,1,3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223,255]⟩] [⟨1,4843275609296,0,32423222228405,[(0, 1733086463)],[1,3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨2,4841542522833,0,32419756055479,[(1, 3466172926)],[3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨3,4943461841680,0,32725514012020,[(3, -305757956541)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨4,5847509181907,0,38064214301326,[(3, -3017899977222)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨5,5949428500754,0,38471891576714,[(11, -407677275388),(7, -4023866636296)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4941728755217,0,33433392849029,[(7, 6932345852)],[23,31,55,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨7,5947695414291,0,38463226144399,[(23, -5029833295370),(15, 8665432315)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨8,3723534357333,0,27845804074632,[(7, 4879709937388)],[39,47,55,63,127,175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨9,4729501016407,0,33883337115539,[(39, -5029833295370),(15, 6099637421735)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3721801270870,0,27837138642317,[(39, 8665432315),(23, 6099637421735)],[55,63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4727767929944,0,33872938596761,[(55, -6035799954444),(47, 10398518778),(31, 7319564906082)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨12,1998490571500,0,14767997087653,[(31, 23695229056746)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨13,778563087153,0,6228504697224,[(95, 8539492390429),(63, 27644433899537)],[127,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨14,5068946094754,0,36904655698856,[(11, 3114252348612)],[139,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,5170865413601,0,37414252293091,[(139, -509596594235),(15, 3892815435765)],[143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5169132327138,0,37403853774313,[(143, 10398518778),(31, 4671378522918)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,3950937929254,0,31605770347569,[(143, 7319564906082),(47, 4671378522918)],[175,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3949204842791,0,31593638742328,[(175, 12131605241),(159, 8539492390429),(63, 5449941610071)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,1219927484347,0,9759419874776,[(159, 27644433899537),(95, 5449941610071)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(223, 9759419874776),(191, 31593638742328),(127, 6228504697224)],[255]⟩]))))))).toArray,[0,1,3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(20, 40, 51860943165904),(19, 9, -83059319618305),(18, 20, -573450684878260),(17, 6, -176349054006630),(16, 6, -215331274738918),(15, 3, -108346445586946),(14, 1, -35891524425338),(13, 11, -79850157726539),(12, 3, -49944473106822),(11, 8, -276679632987300),(10, 2, -61592324369248),(9, 3, -103975438706684),(8, 1, -31413924815881),(7, 3, -121030160277060),(6, 1, -36286702407417),(5, 2, -79730955438903),(4, 1, -39005776773950),(3, 1, -36293634753269),(2, 1, -35987876796728),(1, 1, -35991342969654),(0, 1, -35993076056117)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R11021

namespace NOTTKernel.R11021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R11021

namespace NOTTKernel.R11021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R11021

namespace NOTTKernel.R11021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R11021

namespace NOTTKernel.R11021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11021

namespace NOTTKernel.R11021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R11021

namespace NOTTKernel.R11021
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,3,3,7,7,31,11],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11021
