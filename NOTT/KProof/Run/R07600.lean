import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,15,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016018624263,[],[[113383043491050000,2,1,2],[89380334369500000,4,4,5],[21303920467040000,7,5,6],[24404828699580000,7,6,7],[226766086982100000,6,7],[20023280330000000,1,0],[20023280330000000,1,1],[20023280330000000,1,2],[20023280330000000,1,3],[20023280330000000,1,4],[20023280330000000,1,5],[20023280330000000,1,6],[20023280330000000,1,7]]⟩
def wire : List Int := (([8,3,-18191143659836,30,0,0,0,2283679494082,0,0,1,1,1,3099151644271,0,1,0,-815472150189,2,1,1,14016296228,0,1,0,2269663197854,3,2,1,829488446417,0,2,2,-1630944300378,1,4539326395708,5,2,1,5429879069480,0,1,1,-4661454850418,7,3,1,3160215871626] ++ ([0,2,5,6808989593562,3,-6992182275627,15,4,1,3752791370223,0,1,7,-2370301994388,21,3,1,4469004514332,0,1,5,2882623665444,23,4,1,2199341316478,0,2,21,9078652791416,7,3843498220592,31,5,1,2791916815075,0,2,23,-2962877492985,15,4804372775740,47,5,1,1919622512552,0,1] ++ [15,9165844288355,63,6,1,958747957404,0,2,47,5765247330888,31,10999013146026,79,5,1,2834116201608,0,1,15,4593375843075,95,6,1,1873241646460,0,2,79,5765247330888,31,5512051011690,111,6,1,1000947343937,0,2,79,10999013146026,47,5512051011690,127,7,1,40072788789,0,3,111,6726121886036])) ++ (([95,12832182003697,63,6430726180305,129,2,1,3059078855482,0,1,1,80145577578,131,3,1,789415657628,0,2,129,6808989593562,3,120218366367,133,3,1,5389806280691,0,2,129,-6992182275627,5,120218366367,135,4,1,3120143082837,0,3,133,9078652791416,131,-9322909700836,7,160291155156,143,5,1,3712718581434] ++ [0,2,135,-2962877492985,15,200363943945,149,4,1,4428931725543,0,2,133,3843498220592,21,160291155156,151,5,1,2159268527689,0,3,149,11348315989270,135,4804372775740,23,200363943945,159,6,1,2751844026286,0,3,151,-3555452991582,143,5765247330888,31,240436732734,175,6,1,1879549723763,0,2,143,10999013146026]) ++ ([47,240436732734,191,7,1,918675168615,0,3,175,6726121886036,159,12832182003697,63,280509521523,207,6,1,2794043412819,0,2,143,5512051011690,79,240436732734,223,7,1,1833168857671,0,3,207,6726121886036,159,6430726180305,95,280509521523,239,7,1,960874555148,0,3,207,12832182003697,175,6430726180305,111,280509521523] ++ [255,8,1,0,0,4,239,7686996441184,223,14665350861368,191,7349401348920,127,320582310312])))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,129,131,133,135,143,149,151,159,175,191,207,223,239,255],30,255,-18191143659836,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2283679494082,0,12277478986099,[],[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,129,131,133,135,143,149,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend [⟨1,3099151644271,0,16178086484331,[(0, -815472150189)],[1,3,5,7,15,21,23,31,47,63,79,95,111,127,129,131,133,135,143,149,151,159,175,191,207,223,239,255]⟩] [⟨2,14016296228,0,10007815788245,[(0, 2269663197854)],[2,3,7,15,23,31,47,63,79,95,111,127,131,135,143,151,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,829488446417,0,11638760088623,[(2, -1630944300378),(1, 4539326395708)],[3,7,15,23,31,47,63,79,95,111,127,131,135,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5429879069480,0,25439931957812,[(1, -4661454850418)],[5,7,15,21,23,31,47,63,79,95,111,127,133,135,143,149,151,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3160215871626,0,18630942364250,[(5, 6808989593562),(3, -6992182275627)],[7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3752791370223,0,21682400109860,[(7, -2370301994388)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨7,4469004514332,0,23866096935074,[(5, 2882623665444)],[21,23,31,63,95,127,149,151,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2199341316478,0,14787444143658,[(21, 9078652791416),(7, 3843498220592)],[23,31,63,95,127,151,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,2791916815075,0,17750321636643,[(23, -2962877492985),(15, 4804372775740)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1919622512552,0,12516555821505,[(15, 9165844288355)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,958747957404,0,6751308490617,[(47, 5765247330888),(31, 10999013146026)],[63,127,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2834116201608,0,18045717342374,[(15, 4593375843075)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1873241646460,0,13152764314009,[(79, 5765247330888),(31, 5512051011690)],[95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1000947343937,0,7046704196348,[(79, 10999013146026),(47, 5512051011690)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,40072788789,0,320582310312,[(111, 6726121886036),(95, 12832182003697),(63, 6430726180305)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,3059078855482,0,18916583029501,[(1, 80145577578)],[129,131,133,135,143,149,151,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,789415657628,0,12107593435939,[(129, 6808989593562),(3, 120218366367)],[131,135,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,5389806280691,0,30509155928191,[(129, -6992182275627),(5, 120218366367)],[133,135,143,149,151,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3120143082837,0,21430503136775,[(133, 9078652791416),(131, -9322909700836),(7, 160291155156)],[135,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,3712718581434,0,25074536380982,[(135, -2962877492985),(15, 200363943945)],[143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨21,4428931725543,0,27974446350305,[(133, 3843498220592),(21, 160291155156)],[149,151,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,2159268527689,0,16626130361035,[(149, 11348315989270),(135, 4804372775740),(23, 200363943945)],[151,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,2751844026286,0,20181583352617,[(151, -3555452991582),(143, 5765247330888),(31, 240436732734)],[159,191,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1879549723763,0,14075523234956,[(143, 10999013146026),(47, 240436732734)],[175,191,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,918675168615,0,7349401348920,[(175, 6726121886036),(159, 12832182003697),(63, 280509521523)],[191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,2794043412819,0,20519178444881,[(143, 5512051011690),(79, 240436732734)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,1833168857671,0,14665350861368,[(207, 6726121886036),(159, 6430726180305),(95, 280509521523)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,960874555148,0,7686996441184,[(207, 12832182003697),(175, 6430726180305),(111, 280509521523)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 7686996441184),(223, 14665350861368),(191, 7349401348920),(127, 320582310312)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,129,131,133,135,143,149,151,159,175,191,207,223,239]⟩
def initial : Sparse.Cells := [(29, 174, 285600374491800),(28, 34, -210645585261768),(27, 57, -670089634719825),(26, 14, -253473033545978),(25, 57, -332641463458161),(24, 14, -179399044732442),(23, 33, -595035610810074),(22, 15, -217719710321916),(21, 3, -62404664200809),(20, 11, -258632966624019),(19, 8, -165556972733998),(18, 2, -49466504802150),(17, 3, -43896758082828),(16, 1, -18926470232447),(15, 26, -25556837123230),(14, 6, -49137278688514),(13, 10, -130765755933572),(12, 3, -56193938248751),(11, 10, -78639615657380),(10, 3, -42476532912911),(9, 7, -130451916759315),(8, 4, -63039459336619),(7, 1, -20785446994999),(6, 3, -69974065777976),(5, 3, -62863159794812),(4, 1, -23668070660443),(3, 2, -32019714176677),(2, 1, -15921480461982),(1, 1, -19006615810025),(0, 1, -18191143659836)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,4,[]⟩,⟨2,11,[]⟩,⟨3,5,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,12,[4,5,6,7,8,9,10,11]⟩,⟨63,14,[2,3,4,5,6,7,8,9,10,11,12,13]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,15,[2,3,4,5,6,7,8,9,10,11,12,13,14]⟩,⟨127,16,[1,2,3,4,5,6,7,8,9,10,11,12,13,14,15]⟩,⟨129,2,[]⟩]
def batchB016 : List Choice := [⟨131,1,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB016)⟩
end NOTTKernel.R07600

namespace NOTTKernel.R07600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07600

namespace NOTTKernel.R07600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07600

namespace NOTTKernel.R07600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07600

namespace NOTTKernel.R07600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07600

namespace NOTTKernel.R07600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07600

namespace NOTTKernel.R07600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB016)
end NOTTKernel.R07600

namespace NOTTKernel.R07600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,15,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07600
