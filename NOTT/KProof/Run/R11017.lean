import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R11017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,3,3,7,7,31,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10077179138320,[],[[103297774553300000,3,5,6,5],[46843676291600000,7,6,7],[428265462530700000,6,7],[96473922900000000,1,0],[96473922900000000,1,1],[96473922900000000,1,2],[96473922900000000,1,3],[96473922900000000,1,4],[96473922900000000,1,5],[96473922900000000,1,6],[96473922900000000,1,7]]⟩
def wire : List Int := (([8,3,-36033822462426,28,0,0,0,5922420218006,0,0,1,1,1,5912772825716,0,1,0,9647392290,3,2,1,5903125433426,0,1,1,19294784580,7,3,1,5989544971471,0,1,3,-259258614135,11,3,1,5893478041136,0,1,3,28942176870,15,4,1,5979897579181,0,2] ++ ([11,-345678152180,7,38589569160,23,4,1,5979897579181,0,1,7,38589569160,31,5,1,5970250186891,0,2,23,48236961450,15,48236961450,39,4,1,4850852903314,0,1,7,4554768272628,47,5,1,4841205511024,0,2,39,48236961450,15,5693460340785,55,5,1,4841205511024,0,2,39,48236961450] ++ [23,5693460340785,63,6,1,4831558118734,0,3,55,57884353740,47,57884353740,31,6832152408942,95,6,1,1144913336747,0,1,31,28952021100864,127,7,1,6221268590,0,2,95,7970844477099,63,33777357951008,128,1,1,5916198949416,0,1,0,6221268590,129,2,1,5906551557126,0,2,128,19294784580])) ++ ([1,12442537180,131,3,1,5896904164836,0,2,129,28942176870,3,18663805770,135,4,1,5983323702881,0,2,131,-345678152180,7,24885074360,139,4,1,5887256772546,0,2,131,38589569160,11,24885074360,143,5,1,5973676310591,0,3,139,-432097690225,135,48236961450,15,31106342950,151,5,1,5973676310591] ++ ([0,2,135,48236961450,23,31106342950,159,6,1,5964028918301,0,3,151,57884353740,143,57884353740,31,37327611540,167,5,1,4844631634724,0,2,135,5693460340785,39,31106342950,175,6,1,4834984242434,0,3,167,57884353740,143,6832152408942,47,37327611540,183,6,1,4834984242434,0,3,167,57884353740] ++ [151,6832152408942,55,37327611540,191,7,1,4825336850144,0,4,183,67531746030,175,67531746030,159,7970844477099,63,43548880130,223,7,1,1138692068157,0,2,159,33777357951008,95,43548880130,255,8,1,0,0,3,223,9109536545256,191,38602694801152,127,49770148720])))
def view : Image := ⟨[0,1,3,7,11,15,23,31,39,47,55,63,95,127,128,129,131,135,139,143,151,159,167,175,183,191,223,255],28,255,-36033822462426,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5922420218006,0,36733078889693,[],[0,1,3,7,11,15,23,31,39,47,55,63,95,127,128,129,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend [⟨1,5912772825716,0,36723431497403,[(0, 9647392290)],[1,3,7,11,15,23,31,39,47,55,63,95,127,129,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨2,5903125433426,0,36704136712823,[(1, 19294784580)],[3,7,11,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨3,5989544971471,0,37059462257293,[(3, -259258614135)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨4,5893478041136,0,36675194535953,[(3, 28942176870)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨5,5979897579181,0,37020872688133,[(11, -345678152180),(7, 38589569160)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,5979897579181,0,37020872688133,[(7, 38589569160)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5970250186891,0,36972635726683,[(23, 48236961450),(15, 48236961450)],[31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4850852903314,0,33933249414918,[(7, 4554768272628)],[39,47,55,63,127,167,175,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,4841205511024,0,33885012453468,[(39, 48236961450),(15, 5693460340785)],[47,63,127,175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,4841205511024,0,33885012453468,[(39, 48236961450),(23, 5693460340785)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4831558118734,0,33827128099728,[(55, 57884353740),(47, 57884353740),(31, 6832152408942)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,1144913336747,0,8020614625819,[(31, 28952021100864)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,6221268590,0,49770148720,[(95, 7970844477099),(63, 33777357951008)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5916198949416,0,42599507690389,[(0, 6221268590)],[128,129,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend [⟨15,5906551557126,0,42580212905809,[(128, 19294784580),(1, 12442537180)],[129,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨16,5896904164836,0,42551270728939,[(129, 28942176870),(3, 18663805770)],[131,135,139,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,5983323702881,0,42993015811454,[(131, -345678152180),(7, 24885074360)],[135,143,151,159,167,175,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨18,5887256772546,0,42512681159779,[(131, 38589569160),(11, 24885074360)],[139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,5973676310591,0,42944778850004,[(139, -432097690225),(135, 48236961450),(15, 31106342950)],[143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,5973676310591,0,42944778850004,[(135, 48236961450),(23, 31106342950)],[151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,5964028918301,0,42886894496264,[(151, 57884353740),(143, 57884353740),(31, 37327611540)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,4844631634724,0,38728110900922,[(135, 5693460340785),(39, 31106342950)],[167,175,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,4834984242434,0,38670226547182,[(167, 57884353740),(143, 6832152408942),(47, 37327611540)],[175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,4834984242434,0,38670226547182,[(167, 57884353740),(151, 6832152408942),(55, 37327611540)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,4825336850144,0,38602694801152,[(183, 67531746030),(175, 67531746030),(159, 7970844477099),(63, 43548880130)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,1138692068157,0,9109536545256,[(159, 33777357951008),(95, 43548880130)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(223, 9109536545256),(191, 38602694801152),(127, 49770148720)],[255]⟩]))))))).toArray,[1,3,7,11,15,23,31,39,47,55,63,95,127,128,129,131,135,139,143,151,159,167,175,183,191,223]⟩
def initial : Sparse.Cells := [(27, 88, 664360239732042),(26, 21, -65551471931050),(25, 56, -1653189666319240),(24, 12, -363023620381881),(23, 18, -541256242719632),(22, 5, -154129082271102),(21, 18, -651902620954598),(20, 5, -181226154491910),(19, 10, -363028710565830),(18, 4, -143783655395104),(17, 4, -145224659350129),(16, 3, -107948371068258),(15, 2, -72020038942212),(14, 1, -36027601193836),(13, 11, 29502730031524),(12, 3, -21771940734986),(11, 8, -242856726272851),(10, 2, -62193222655359),(9, 3, -92821378575440),(8, 1, -31709370627063),(7, 3, -108628004037578),(6, 1, -36225549330531),(5, 2, -72547165591397),(4, 1, -35975938108686),(3, 1, -36264138899691),(2, 1, -36004880285556),(1, 1, -36024175070136),(0, 1, -36033822462426)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨128,0,[]⟩,⟨129,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R11017

namespace NOTTKernel.R11017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R11017

namespace NOTTKernel.R11017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R11017

namespace NOTTKernel.R11017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R11017

namespace NOTTKernel.R11017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11017

namespace NOTTKernel.R11017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R11017

namespace NOTTKernel.R11017
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,3,3,7,7,31,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11017
