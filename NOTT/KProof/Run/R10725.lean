import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,15,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨86328000000000,871127999999992152,[1,1,1,2,1,3,3,3,3,3,6,3,6,9,9,24,9,33],[[902702071350763200000,7,6,7],[45135103567538160000000000,5,7,8],[12530853241236000000000,9,31,5],[335906340851744784000,28,5,7,3],[1905207222096414720000000,32,8,200,1849,9245,3],[8719999999991280000000,1,0],[8719999999991280000000,1,1],[8719999999991280000000,1,2],[8719999999991280000000,1,3],[8719999999991280000000,1,4],[8719999999991280000000,1,5],[8719999999991280000000,1,6],[8719999999991280000000,1,7],[8719999999991280000000,1,8],[1,34,31,0,417695108041200000000000],[1,34,63,1,3642301342119264000000000]]⟩
def wire : List Int := (([9,7,-35508604834443,18,0,0,0,4504789227356,0,0,1,1,0,4494688217255,0,1,0,10101010101,2,1,0,4494688217255,0,1,0,10101010101,3,2,1,4484587207154,0,2,2,20202020202,1,20202020202,5,2,1,4484587207154,0,1,1,20202020202,7,3,1,4474486197053] ++ [0,2,5,30303030303,3,30303030303,15,4,1,5247118061002,0,1,7,-3090527455796,31,5,1,5237017050901,4838466175,1,15,50505050505,63,6,1,1335868630322,-42191425055,1,31,23406890523474,95,6,1,3921350440781,0,1,31,7893999660720,127,7,1,20202020202,0,2,95,27308038944053,63,9209666270840]) ++ ([143,5,1,9128064461379,0,1,15,-19404732001885,159,6,1,9117963451278,0,2,143,60606060606,31,-23285678402262,191,7,1,5216815030699,0,2,159,27308038944053,63,-27166624802639,223,7,1,7802296841158,0,2,159,9209666270840,95,-27166624802639,255,8,1,3901148420579,0,3,223,31209187364632,191,10525332880960] ++ [127,-31047571203016,479,8,1,3901148420579,0,1,223,31209187364632,511,9,1,0,0,2,479,35110335785211,255,35110335785211]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255,479,511],18,511,-35508604834443,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4504789227356,0,33699905031824,[],[0,1,2,3,5,7,15,31,63,95,127,143,159,191,223,255,479,511]⟩] [⟨1,4494688217255,0,33689804021723,[(0, 10101010101)],[1,3,5,7,15,31,63,95,127,143,159,191,223,255,479,511]⟩]) (HAppend.hAppend [⟨2,4494688217255,0,33689804021723,[(0, 10101010101)],[2,3,7,15,31,63,95,127,143,159,191,223,255,479,511]⟩] [⟨3,4484587207154,0,33669602001521,[(2, 20202020202),(1, 20202020202)],[3,7,15,31,63,95,127,143,159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4484587207154,0,33669602001521,[(1, 20202020202)],[5,7,15,31,63,95,127,143,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4474486197053,0,33639298971218,[(5, 30303030303),(3, 30303030303)],[7,15,31,63,95,127,143,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5247118061002,0,36729826427014,[(7, -3090527455796)],[15,31,63,95,127,143,159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5237017050901,4838466175,36679321376509,[(15, 50505050505)],[31,63,95,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,1335868630322,-42191425055,13272430853035,[(31, 23406890523474)],[63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,3921350440781,0,31370803526248,[(31, 7893999660720)],[95,127,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,20202020202,0,4062764582195,[(95, 27308038944053),(63, 9209666270840)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,9128064461379,0,73004313670830,[(15, -19404732001885)],[143,159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,9117963451278,0,72943707610224,[(143, 60606060606),(31, -23285678402262)],[159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,5216815030699,0,45635668666171,[(159, 27308038944053),(63, -27166624802639)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,7802296841158,0,66319523149843,[(159, 9209666270840),(95, -27166624802639)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,3901148420579,0,35110335785211,[(223, 31209187364632),(191, 10525332880960),(127, -31047571203016)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 223 (default : Site)) [⟨16,3901148420579,0,35110335785211,[(223, 31209187364632)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,0,0,[(479, 35110335785211),(255, 35110335785211)],[511]⟩])))))).toArray,[3,5,7,15,31,63,95,127,143,159,191,223,255,479]⟩
def initial : Sparse.Cells := [(17, 33, 325526600150895),(16, 9, -196110310313319),(15, 24, -637004170447749),(14, 9, -476992996595007),(13, 9, -321864087967467),(12, 6, -358969055256906),(11, 3, -173829774694554),(10, 6, -27472340877507),(9, 3, -91782064555224),(8, 3, -45369966242127),(7, 3, -115449548138859),(6, 3, -115615578688899),(5, 3, -106343996321511),(4, 1, -35478301804140),(3, 2, -70956603608280),(2, 1, -35498503824342),(1, 1, -35498503824342),(0, 1, -35508604834443)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,2,[]⟩,⟨95,0,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10725

namespace NOTTKernel.R10725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10725

namespace NOTTKernel.R10725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10725

namespace NOTTKernel.R10725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10725

namespace NOTTKernel.R10725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10725

namespace NOTTKernel.R10725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10725

namespace NOTTKernel.R10725
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,15,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10725
