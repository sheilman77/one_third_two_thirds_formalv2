import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10692
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,15,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025320534992,[],[[38428446922930000,7,5,6],[31634859657590000,7,6,7],[299366934194800000,6,7],[31650668740000000,1,0],[31650668740000000,1,1],[31650668740000000,1,2],[31650668740000000,1,3],[31650668740000000,1,4],[31650668740000000,1,5],[31650668740000000,1,6],[31650668740000000,1,7]]⟩
def wire : List Int := (([8,7,-26047210611454,20,0,0,0,3018989876938,0,0,1,1,0,3015824810064,0,1,0,3165066874,2,1,0,3015824810064,0,1,0,3165066874,3,2,1,4077355428781,0,2,2,-2123061237434,1,-2123061237434,5,2,1,3012659743190,0,1,1,6330133748,7,3,1,4074190361907] ++ [0,2,5,-3184591856151,3,9495200622,15,4,1,5026164343303,0,1,7,-3807895925584,31,5,1,5022999276429,0,1,15,15825334370,63,6,1,221850468993,0,1,31,28806892844616,79,5,1,4916073566174,0,1,15,550453885645,95,6,1,4912908499300,0,2,79,18990401244,31,660544662774]) ++ ([127,7,1,111759691864,0,2,95,33608041652052,63,770635439903,131,3,1,3965595736917,0,1,3,335279075592,135,4,1,3962430670043,0,2,131,12660267496,7,447038767456,143,5,1,4914404651439,0,2,135,-4759869906980,15,558798459320,159,6,1,4911239584565,0,2,143,18990401244,31,670558151184] ++ [191,7,1,110090777129,0,2,159,33608041652052,63,782317843048,207,6,1,4804313874310,0,2,143,660544662774,79,670558151184,223,7,1,4801148807436,0,3,207,22155468118,159,770635439903,95,782317843048,255,8,1,0,0,3,223,38409190459488,191,880726217032,127,894077534912]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,79,95,127,131,135,143,159,191,207,223,255],20,255,-26047210611454,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3018989876938,0,23502769657953,[],[0,1,2,3,5,7,15,31,63,79,95,127,131,135,143,159,191,207,223,255]⟩] [⟨1,3015824810064,0,23499604591079,[(0, 3165066874)],[1,3,5,7,15,31,63,79,95,127,131,135,143,159,191,207,223,255]⟩]) (HAppend.hAppend [⟨2,3015824810064,0,24564300276670,[(0, 3165066874)],[2,3,7,15,31,63,79,95,127,131,135,143,159,191,207,223,255]⟩] [⟨3,4077355428781,0,26687361514104,[(2, -2123061237434),(1, -2123061237434)],[3,7,15,31,63,79,95,127,131,135,143,159,191,207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3012659743190,0,23493274457331,[(1, 6330133748)],[5,7,15,31,63,79,95,127,135,143,159,191,207,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4074190361907,0,26677866313482,[(5, -3184591856151),(3, 9495200622)],[7,15,31,63,79,95,127,135,143,159,191,207,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5026164343303,0,30485762239066,[(7, -3807895925584)],[15,31,63,79,95,127,143,159,191,207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5022999276429,0,30469936904696,[(15, 15825334370)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,221850468993,0,1663044060080,[(31, 28806892844616)],[63,127,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,4916073566174,0,34521109588208,[(15, 550453885645)],[79,95,127,207,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4912908499300,0,34502119186964,[(79, 18990401244),(31, 660544662774)],[95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,111759691864,0,894077534912,[(95, 33608041652052),(63, 770635439903)],[127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,3965595736917,0,29760548630844,[(3, 335279075592)],[131,135,143,159,191,207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,3962430670043,0,29747888363348,[(131, 12660267496),(7, 447038767456)],[135,143,159,191,207,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,4914404651439,0,34507758270328,[(135, -4759869906980),(15, 558798459320)],[143,159,191,207,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4911239584565,0,34488767869084,[(143, 18990401244),(31, 670558151184)],[159,191,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,110090777129,0,880726217032,[(159, 33608041652052),(63, 782317843048)],[191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4804313874310,0,38431345927606,[(143, 660544662774),(79, 670558151184)],[207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,4801148807436,0,38409190459488,[(207, 22155468118),(159, 770635439903),(95, 782317843048)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 38409190459488),(191, 880726217032),(127, 894077534912)],[255]⟩]))))))).toArray,[3,5,7,15,31,63,79,95,127,131,135,143,159,191,207,223]⟩
def initial : Sparse.Cells := [(19, 51, 229617380257796),(18, 28, -877372198585585),(17, 11, -346932746162550),(16, 14, 7873282123540),(15, 11, -353669065908615),(14, 8, -258918921368710),(13, 5, -139834749005251),(12, 2, -55663655412844),(11, 9, 3282099001521),(10, 6, -190184993560939),(9, 3, -95309856549584),(8, 3, -10493063669561),(7, 3, -96913742203409),(6, 3, -96961218206519),(5, 3, -85537530429767),(4, 1, -26037715410832),(3, 2, -56334213564028),(2, 1, -26044045544580),(1, 1, -26044045544580),(0, 1, -26047210611454)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,4,[1,2,3]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10692

namespace NOTTKernel.R10692
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10692

namespace NOTTKernel.R10692
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10692

namespace NOTTKernel.R10692
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10692

namespace NOTTKernel.R10692
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10692

namespace NOTTKernel.R10692
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10692

namespace NOTTKernel.R10692
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,15,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10692
