import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07779
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017710781552,[],[[35177187374740000,7,3,4],[15118054531450000,2,5,6],[30563083671510000,7,6,7],[312361180474600000,6,7],[22138476940000000,1,0],[22138476940000000,1,1],[22138476940000000,1,2],[22138476940000000,1,3],[22138476940000000,1,4],[22138476940000000,1,5],[22138476940000000,1,6],[22138476940000000,1,7]]⟩
def wire : List Int := (([8,3,-26784027986681,24,0,0,0,3141322586296,0,0,1,1,1,4189250081099,0,1,0,-1047927494803,2,1,1,3139108738602,0,1,0,2213847694,3,2,1,4187036233405,0,2,2,-2095854989606,1,4427695388,5,2,1,4187036233405,0,1,1,4427695388,7,3,1,5059151377911] ++ [0,2,5,-2616345433518,3,-2616345433518,15,4,1,664889800544,0,1,7,17577046309468,23,4,1,8574656267691,0,1,7,-14062019559120,31,5,1,4180394690324,0,2,23,21971307886835,15,-17577524448900,47,5,1,360314862221,0,1,15,1522874691615,63,6,1,3875819752001,0,2,47,-21093029338680]) ++ ([31,1827449629938,95,6,1,664588121453,0,1,31,21094839413226,127,7,1,360013183130,0,2,95,2132024568261,63,24610645982097,129,2,1,3829236897969,0,1,1,720026366260,131,3,1,3827023050275,0,2,129,6641543082,3,1080039549390,133,3,1,3827023050275,0,2,129,6641543082,5,1080039549390] ++ ([135,4,1,4699138194781,0,3,133,-3488460578024,131,-3488460578024,7,1440052732520,143,5,1,304876617414,0,2,135,21971307886835,15,1800065915650,151,5,1,8214643084561,0,2,135,-17577524448900,23,1800065915650,159,6,1,3820381507194,0,3,151,26365569464202,143,-21093029338680,31,2160079098780,175,6,1,301679091] ++ [0,2,143,1827449629938,47,2160079098780,191,7,1,3515806568871,0,3,175,-24608534228460,159,2132024568261,63,2520092281910,223,7,1,304574938323,0,2,159,24610645982097,95,2520092281910,255,8,1,0,0,3,223,2436599506584,191,28126452550968,127,2880105465040])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,129,131,133,135,143,151,159,175,191,223,255],24,255,-26784027986681,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3141322586296,0,20012493602134,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,129,131,133,135,143,151,159,175,191,223,255]⟩] [⟨1,4189250081099,0,22110562439434,[(0, -1047927494803)],[1,3,5,7,15,23,31,47,63,95,127,129,131,133,135,143,151,159,175,191,223,255]⟩]) (HAppend.hAppend [⟨2,3139108738602,0,20010279754440,[(0, 2213847694)],[2,3,7,15,23,31,47,63,95,127,131,135,143,151,159,175,191,223,255]⟩] (HAppend.hAppend [⟨3,4187036233405,0,22106134744046,[(2, -2095854989606),(1, 4427695388)],[3,7,15,23,31,47,63,95,127,131,135,143,151,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4187036233405,0,22106134744046,[(1, 4427695388)],[5,7,15,23,31,47,63,95,127,133,135,143,151,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5059151377911,0,24722480177564,[(5, -2616345433518),(3, -2616345433518)],[7,15,23,31,47,63,95,127,135,143,151,159,175,191,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,664889800544,0,7145433868096,[(7, 17577046309468)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,8574656267691,0,48022839088555,[(7, -14062019559120)],[23,31,63,95,127,151,159,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,4180394690324,0,26051531201720,[(23, 21971307886835),(15, -17577524448900)],[31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,360314862221,0,5677997421288,[(15, 1522874691615)],[47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,3875819752001,0,27490751447137,[(47, -21093029338680),(31, 1827449629938)],[63,127,191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨11,664588121453,0,4956691788494,[(31, 21094839413226)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,360013183130,0,2880105465040,[(95, 2132024568261),(63, 24610645982097)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,3829236897969,0,23834856804339,[(1, 720026366260)],[129,131,133,135,143,151,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,3827023050275,0,23828215261257,[(129, 6641543082),(3, 1080039549390)],[131,135,143,151,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,3827023050275,0,23828215261257,[(129, 6641543082),(5, 1080039549390)],[133,135,143,151,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,4699138194781,0,27316675839281,[(133, -3488460578024),(131, -3488460578024),(7, 1440052732520)],[135,143,151,159,175,191,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,304876617414,0,5345367952446,[(135, 21971307886835),(15, 1800065915650)],[143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,8214643084561,0,53412814952883,[(135, -17577524448900),(23, 1800065915650)],[151,159,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,3820381507194,0,27047245488681,[(151, 26365569464202),(143, -21093029338680),(31, 2160079098780)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,301679091,0,3517918322508,[(143, 1827449629938),(47, 2160079098780)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,3515806568871,0,28126452550968,[(175, -24608534228460),(159, 2132024568261),(63, 2520092281910)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,304574938323,0,2436599506584,[(159, 24610645982097),(95, 2520092281910)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 2436599506584),(191, 28126452550968),(127, 2880105465040)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,129,131,133,135,143,151,159,175,191,223]⟩
def initial : Sparse.Cells := [(23, 100, 162348498830840),(22, 34, -30610041768554),(21, 51, -1318922931317065),(20, 14, -107986862894535),(19, 28, -700360628000257),(18, 11, -510794904413747),(17, 11, -99487048122103),(16, 8, -241007086890798),(15, 2, -53852775808848),(14, 3, -81650405388051),(13, 1, -27111929115224),(12, 15, -48613573382365),(11, 6, -34468054958473),(10, 9, -248433479672331),(9, 3, -35081997998090),(8, 6, -161037091437829),(7, 3, -134567819678699),(6, 3, -39650622072935),(5, 3, -92381761001339),(4, 1, -27827527786096),(3, 2, -56705196914689),(2, 1, -26781814138987),(1, 1, -27831955481484),(0, 1, -26784027986681)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,24,[]⟩,⟨2,25,[]⟩,⟨3,24,[]⟩]
def batchB003 : List Choice := [⟨5,24,[]⟩,⟨7,22,[]⟩,⟨15,20,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨129,8,[]⟩]
def batchB013 : List Choice := [⟨131,6,[]⟩,⟨133,6,[]⟩,⟨135,5,[]⟩,⟨143,4,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,1,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB013))⟩
end NOTTKernel.R07779

namespace NOTTKernel.R07779
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07779

namespace NOTTKernel.R07779
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07779

namespace NOTTKernel.R07779
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07779

namespace NOTTKernel.R07779
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07779

namespace NOTTKernel.R07779
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07779

namespace NOTTKernel.R07779
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07779

namespace NOTTKernel.R07779
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB013))
end NOTTKernel.R07779

namespace NOTTKernel.R07779
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07779
