import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,1,3,15,15,31,0],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10078012337040,[],[[104610226729400000,3,5,6,5],[46775113860130000,7,6,7],[427638634669300000,6,7],[97515421300000000,1,0],[97515421300000000,1,1],[97515421300000000,1,2],[97515421300000000,1,3],[97515421300000000,1,4],[97515421300000000,1,5],[97515421300000000,1,6],[97515421300000000,1,7]]⟩
def wire : List Int := (([8,3,-35980162858153,24,0,0,0,5914698068967,0,0,1,1,1,5904946526837,0,1,0,9751542130,3,2,1,5895194984707,0,1,1,19503084260,5,2,1,5895194984707,0,1,1,19503084260,7,3,1,5885443442577,0,2,5,29254626390,3,29254626390,11,3,1,5885443442577] ++ [0,1,3,29254626390,15,4,1,5972979411306,0,2,11,-350143874916,7,-350143874916,31,5,1,5963227869176,0,1,15,48757710650,47,5,1,4819838091024,0,1,15,5765706601410,63,6,1,4810086548894,0,2,47,58509252780,31,6918847921692,95,6,1,1159471753334,0,1,31,28822536695052]) ++ ([127,7,1,6330433052,0,2,95,8071989241974,63,33626292810894,128,1,1,5908367635915,0,1,0,6330433052,129,2,1,5898616093785,0,2,128,19503084260,1,12660866104,131,3,1,5888864551655,0,2,129,29254626390,3,18991299156,133,3,1,5888864551655,0,2,129,29254626390,5,18991299156] ++ ([135,4,1,5879113009525,0,3,133,39006168520,131,39006168520,7,25321732208,139,4,1,5879113009525,0,2,131,39006168520,11,25321732208,143,5,1,5966648978254,0,3,139,-437679843645,135,-437679843645,15,31652165260,159,6,1,5956897436124,0,2,143,58509252780,31,37982598312,175,6,1,4813507657972] ++ [0,2,143,6918847921692,47,37982598312,191,7,1,4803756115842,0,3,175,68260794910,159,8071989241974,63,44313031364,223,7,1,1153141320282,0,2,159,33626292810894,95,44313031364,255,8,1,0,0,3,223,9225130562256,191,38430048926736,127,50643464416])))
def view : Image := ⟨[0,1,3,5,7,11,15,31,47,63,95,127,128,129,131,133,135,139,143,159,175,191,223,255],24,255,-35980162858153,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5914698068967,0,36702292489956,[],[0,1,3,5,7,11,15,31,47,63,95,127,128,129,131,133,135,139,143,159,175,191,223,255]⟩] [⟨1,5904946526837,0,36692540947826,[(0, 9751542130)],[1,3,5,7,11,15,31,47,63,95,127,129,131,133,135,139,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨2,5895194984707,0,36673037863566,[(1, 19503084260)],[3,7,11,15,31,47,63,95,127,131,135,139,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨3,5895194984707,0,36673037863566,[(1, 19503084260)],[5,7,15,31,47,63,95,127,133,135,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5885443442577,0,36643783237176,[(5, 29254626390),(3, 29254626390)],[7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨5,5885443442577,0,36643783237176,[(3, 29254626390)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5972979411306,0,36993927112092,[(11, -350143874916),(7, -350143874916)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5963227869176,0,36945169401442,[(15, 48757710650)],[31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,4819838091024,0,33735445528090,[(15, 5765706601410)],[47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,4810086548894,0,33676936275310,[(47, 58509252780),(31, 6918847921692)],[63,127,191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨10,1159471753334,0,8122632706390,[(31, 28822536695052)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,6330433052,0,50643464416,[(95, 8071989241974),(63, 33626292810894)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5908367635915,0,42560016661455,[(0, 6330433052)],[128,129,131,133,135,139,143,159,175,191,223,255]⟩] [⟨13,5898616093785,0,42540513577195,[(128, 19503084260),(1, 12660866104)],[129,131,133,135,139,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,5888864551655,0,42511258950805,[(129, 29254626390),(3, 18991299156)],[131,135,139,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,5888864551655,0,42511258950805,[(129, 29254626390),(5, 18991299156)],[133,135,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,5879113009525,0,42472252782285,[(133, 39006168520),(131, 39006168520),(7, 25321732208)],[135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,5879113009525,0,42472252782285,[(131, 39006168520),(11, 25321732208)],[139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,5966648978254,0,42909932625930,[(139, -437679843645),(135, -437679843645),(15, 31652165260)],[143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,5956897436124,0,42851423373150,[(143, 58509252780),(31, 37982598312)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,4813507657972,0,38498309721646,[(143, 6918847921692),(47, 37982598312)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,4803756115842,0,38430048926736,[(175, 68260794910),(159, 8071989241974),(63, 44313031364)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,1153141320282,0,9225130562256,[(159, 33626292810894),(95, 44313031364)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 9225130562256),(191, 38430048926736),(127, 50643464416)],[255]⟩]))))))).toArray,[1,3,5,7,11,15,31,47,63,95,127,128,129,131,133,135,139,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(23, 72, 546524580540708),(22, 21, -69139828839261),(21, 42, -1217098073475450),(20, 18, -532288602599724),(19, 18, -652344529305684),(18, 15, -544666996583403),(17, 4, -143564800838192),(16, 8, -287129601676384),(15, 3, -107785487470587),(14, 3, -107785487470587),(13, 2, -71912079790760),(12, 1, -35973832425101),(11, 9, 24516894945387),(10, 3, -22201509223761),(9, 6, -179255320422138),(8, 3, -91518272636637),(7, 3, -108669119308917),(6, 3, -108815392440867),(5, 1, -35921653605373),(4, 2, -71843307210746),(3, 1, -35950908231763),(2, 1, -35950908231763),(1, 1, -35970411316023),(0, 1, -35980162858153)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨128,0,[]⟩,⟨129,0,[]⟩,⟨131,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10958

namespace NOTTKernel.R10958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10958

namespace NOTTKernel.R10958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10958

namespace NOTTKernel.R10958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10958

namespace NOTTKernel.R10958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10958

namespace NOTTKernel.R10958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10958

namespace NOTTKernel.R10958
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,1,3,15,15,31,0],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10958
