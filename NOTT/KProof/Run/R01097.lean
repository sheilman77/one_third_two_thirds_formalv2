import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01097
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,15,127],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015755384777,[],[[32980109867310000,7,4,5],[335099450663500000,4,5,6],[167549725331750000000,25,7,20,173],[19694230970000000,1,0],[19694230970000000,1,1],[19694230970000000,1,2],[19694230970000000,1,3],[19694230970000000,1,4],[19694230970000000,1,5],[19694230970000000,1,6],[19694230970000000,1,7]]⟩
def wire : List Int := (([8,4,-26676494923337,21,0,0,0,3366749891408,0,0,1,1,1,3364780468311,0,1,0,1969423097,2,1,1,3364780468311,0,1,0,1969423097,3,2,1,3362811045214,0,2,2,3938846194,1,3938846194,5,2,1,3362811045214,0,1,1,3938846194,7,3,1,4424514652953] ++ [0,2,5,-3185110823217,3,-3185110823217,9,2,1,3362811045214,0,1,1,3938846194,11,3,1,3360841622117,0,2,9,5908269291,3,5908269291,13,3,1,3360841622117,0,2,9,5908269291,5,5908269291,15,4,1,4666497629940,0,3,13,-5222624031292,11,-5222624031292,7,-967931907948,23,4]) ++ ([1,304813612374,0,1,7,16478804162316,31,5,1,546796589361,0,2,23,-1209914884935,15,20598505202895,39,4,1,4125609309869,0,1,7,1195621372336,47,5,1,4367592286856,0,2,39,-1209914884935,15,1494526715420,55,5,1,5908269290,0,2,39,20598505202895,23,1494526715420,63,6,1,247891246277] ++ ([0,3,55,-1451897861922,47,24718206243474,31,1793432058504,79,5,1,7771570313395,0,1,15,-15525363417275,95,6,1,3651869272816,0,2,79,24718206243474,31,-18630436100730,111,6,1,7472664970311,0,2,79,1793432058504,47,-18630436100730,127,7,1,3352963929732,0,3,111,28837907284053,95,2092337401588,63,-21735508784185] ++ [255,8,1,0,0,1,127,26823711437856])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,255],21,255,-26676494923337,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3366749891408,0,18430433115559,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,255]⟩] [⟨1,3364780468311,0,18428463692462,[(0, 1969423097)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,3364780468311,0,18428463692462,[(0, 1969423097)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,255]⟩] [⟨3,3362811045214,0,18424524846268,[(2, 3938846194),(1, 3938846194)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3362811045214,0,18424524846268,[(1, 3938846194)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4424514652953,0,21609635669485,[(5, -3185110823217),(3, -3185110823217)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3362811045214,0,22263424153069,[(1, 3938846194)],[9,11,13,15,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3360841622117,0,22257515883778,[(9, 5908269291),(3, 5908269291)],[11,15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3360841622117,0,22257515883778,[(9, 5908269291),(5, 5908269291)],[13,15,31,47,63,79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4666497629940,0,27480139915070,[(13, -5222624031292),(11, -5222624031292),(7, -967931907948)],[15,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,304813612374,0,5130831507169,[(7, 16478804162316)],[23,31,55,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,546796589361,0,6881634712175,[(23, -1209914884935),(15, 20598505202895)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,4125609309869,0,24234809994644,[(7, 1195621372336)],[39,47,55,63,111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,4367592286856,0,29806408897145,[(39, -1209914884935),(15, 1494526715420)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,5908269290,0,3636304791749,[(39, 20598505202895),(23, 1494526715420)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,247891246277,0,5088202653671,[(55, -1451897861922),(47, 24718206243474),(31, 1793432058504)],[63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,7771570313395,0,53634255082918,[(15, -15525363417275)],[79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,3651869272816,0,28916048839444,[(79, 24718206243474),(31, -18630436100730)],[95,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,7472664970311,0,55661618721909,[(79, 1793432058504),(47, -18630436100730)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,3352963929732,0,26823711437856,[(111, 28837907284053),(95, 2092337401588),(63, -21735508784185)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(127, 26823711437856)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127]⟩
def initial : Sparse.Cells := [(20, 66, 101651191276776),(19, 66, -1668713763621720),(18, 19, -896258807696160),(17, 19, -514179237946660),(16, 8, -376110307574068),(15, 28, -237356121048899),(14, 6, -59831812504677),(13, 11, -329561159482094),(12, 3, -85980228314781),(11, 11, -130879783212354),(10, 3, -40130679944841),(9, 8, -251907400235868),(8, 2, -53329356769510),(7, 3, -79994035154265),(6, 1, -26670586654046),(5, 3, -89567092431789),(4, 1, -26670586654046),(3, 2, -53341173308092),(2, 1, -26674525500240),(1, 1, -26674525500240),(0, 1, -26676494923337)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,41,[]⟩,⟨2,32,[]⟩]
def batchB002 : List Choice := [⟨3,24,[]⟩,⟨5,24,[]⟩,⟨7,22,[]⟩,⟨9,9,[]⟩,⟨11,7,[]⟩]
def batchB007 : List Choice := [⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R01097

namespace NOTTKernel.R01097
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01097

namespace NOTTKernel.R01097
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01097

namespace NOTTKernel.R01097
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01097

namespace NOTTKernel.R01097
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01097

namespace NOTTKernel.R01097
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01097

namespace NOTTKernel.R01097
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01097

namespace NOTTKernel.R01097
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB007))
end NOTTKernel.R01097

namespace NOTTKernel.R01097
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,15,127],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01097
