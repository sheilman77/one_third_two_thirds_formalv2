import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07062
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,63,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10041695589619,[],[[41439163540740000,7,7,8],[303723725116000000,26,6,5000,37427],[216873251017300000000,26,8,20,177],[46328432910000000,1,0],[46328432910000000,1,1],[46328432910000000,1,2],[46328432910000000,1,3],[46328432910000000,1,4],[46328432910000000,1,5],[46328432910000000,1,6],[46328432910000000,1,7],[46328432910000000,1,8]]⟩
def wire : List Int := (([9,1,-48638671516638,28,0,0,0,5897779235544,0,0,1,1,1,5893146392253,0,1,0,4632843291,2,1,1,5893146392253,0,1,0,4632843291,3,2,1,5888513548962,0,2,2,9265686582,1,9265686582,5,2,1,5888513548962,0,1,1,9265686582,7,3,1,6913851115477] ++ ([0,2,5,-3076012699545,3,-3076012699545,11,3,1,5883880705671,0,1,3,13898529873,15,4,1,6909218272186,0,2,11,-4101350266060,7,18531373164,21,3,1,5883880705671,0,1,5,13898529873,23,4,1,6909218272186,0,2,21,-4101350266060,7,18531373164,31,5,1,6904585428895,0,2] ++ [23,23164216455,15,23164216455,43,4,1,5879247862380,0,1,11,18531373164,47,5,1,6904585428895,0,2,43,-5126687832575,15,23164216455,63,6,1,6899952585604,0,2,47,27797059746,31,27797059746,95,6,1,5381333960024,0,1,31,9139508813226,127,7,1,5376701116733,0,2,95,32429903037])) ++ ([63,10662760282097,191,7,1,1721432978434,0,1,63,36249637250190,255,8,1,198181509563,0,2,191,12186011750968,127,41428156857360,263,4,1,6715669605914,0,1,7,792726038252,271,5,1,6711036762623,0,2,263,23164216455,15,990907547815,279,5,1,6711036762623,0,2,263,23164216455,23,990907547815] ++ ([287,6,1,6706403919332,0,3,279,27797059746,271,27797059746,31,1189089057378,303,6,1,6706403919332,0,2,271,27797059746,47,1189089057378,319,7,1,6701771076041,0,3,303,32429903037,287,32429903037,63,1387270566941,351,7,1,5183152450461,0,2,287,10662760282097,95,1387270566941,383,8,1,5178519607170] ++ [0,3,351,37062746328,319,12186011750968,127,1585452076504,447,8,1,1523251468871,0,2,319,41428156857360,191,1585452076504,511,9,1,0,0,3,447,13709263219839,383,46606676464530,255,1783633586067])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511],28,511,-48638671516638,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5897779235544,0,45166720247306,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,5893146392253,0,45162087404015,[(0, 4632843291)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] [⟨2,5893146392253,0,45162087404015,[(0, 4632843291)],[2,3,7,11,15,23,31,43,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,5888513548962,0,45152821717433,[(2, 9265686582),(1, 9265686582)],[3,7,11,15,23,31,43,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5888513548962,0,46182792127239,[(1, 9265686582)],[5,7,15,21,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6913851115477,0,50288775236590,[(5, -3076012699545),(3, -3076012699545)],[7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,5883880705671,0,45138923187560,[(3, 13898529873)],[11,15,31,43,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6909218272186,0,50270243863426,[(11, -4101350266060),(7, 18531373164)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5883880705671,0,46168893597366,[(5, 13898529873)],[21,23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6909218272186,0,50270243863426,[(21, -4101350266060),(7, 18531373164)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,6904585428895,0,50247079646971,[(23, 23164216455),(15, 23164216455)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,5879247862380,0,45120391814396,[(11, 18531373164)],[43,47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,6904585428895,0,50247079646971,[(43, -5126687832575),(15, 23164216455)],[47,63,127,191,255,303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,6899952585604,0,50219282587225,[(47, 27797059746),(31, 27797059746)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,5381333960024,0,43244220346464,[(31, 9139508813226)],[95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨15,5376701116733,0,43211790443427,[(95, 32429903037),(63, 10662760282097)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨16,1721432978434,0,13969645337035,[(63, 36249637250190)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,198181509563,0,1783633586067,[(191, 12186011750968),(127, 41428156857360)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,6715669605914,0,55220811256437,[(7, 792726038252)],[263,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,6711036762623,0,55197647039982,[(263, 23164216455),(15, 990907547815)],[271,287,303,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,6711036762623,0,55197647039982,[(263, 23164216455),(23, 990907547815)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6706403919332,0,55169849980236,[(279, 27797059746),(271, 27797059746),(31, 1189089057378)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,6706403919332,0,55169849980236,[(271, 27797059746),(47, 1189089057378)],[303,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,6701771076041,0,55137420077199,[(303, 32429903037),(287, 32429903037),(63, 1387270566941)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,5183152450461,0,46643739210858,[(287, 10662760282097),(95, 1387270566941)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,5178519607170,0,46606676464530,[(351, 37062746328),(319, 12186011750968),(127, 1585452076504)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,1523251468871,0,13709263219839,[(319, 41428156857360),(191, 1585452076504)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(447, 13709263219839),(383, 46606676464530),(255, 1783633586067)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(27, 225, 1006889727947364),(26, 71, -752312876478540),(25, 113, -4478901853457364),(24, 33, -1338898830301866),(23, 55, -2800852510581070),(22, 15, -767418814197135),(21, 24, -1221524369394060),(20, 7, -356450043765939),(19, 8, -408171360941076),(18, 3, -152724178944174),(17, 41, -74936648245938),(16, 16, -255376226276334),(15, 25, -1050240531419092),(14, 9, -385766142780603),(13, 16, -835370422279374),(12, 7, -367793453135673),(11, 2, -97184686167456),(10, 9, -468021722099637),(9, 4, -207758987662390),(8, 1, -48610874456892),(7, 5, -260471212385342),(6, 2, -97221748913784),(5, 3, -155102357058930),(4, 1, -48624772986765),(3, 2, -97249545973530),(2, 1, -48634038673347),(1, 1, -48634038673347),(0, 1, -48638671516638)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07062

namespace NOTTKernel.R07062
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07062

namespace NOTTKernel.R07062
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07062

namespace NOTTKernel.R07062
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07062

namespace NOTTKernel.R07062
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07062

namespace NOTTKernel.R07062
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07062

namespace NOTTKernel.R07062
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,63,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07062
