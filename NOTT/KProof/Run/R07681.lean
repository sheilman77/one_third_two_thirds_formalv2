import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07681
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035090839824,[],[[153023672025900000,4,4,5],[32054439166590000,7,5,6],[26791345946730000,7,6,7],[258518476840900000,6,7],[43863549780000000,1,0],[43863549780000000,1,1],[43863549780000000,1,2],[43863549780000000,1,3],[43863549780000000,1,4],[43863549780000000,1,5],[43863549780000000,1,6],[43863549780000000,1,7]]⟩
def wire : List Int := (([8,3,-22065214842923,32,0,0,0,2620275608229,0,0,1,1,1,3522210340220,0,1,0,-901934731991,2,1,1,2615889253251,0,1,0,4386354978,3,2,1,3517823985242,0,2,2,-1803869463982,1,8772709956,5,2,1,3517823985242,0,1,1,8772709956,7,3,1,4421551948985] ++ ([0,2,5,-2711183891229,3,-2711183891229,15,4,1,4528566827242,0,1,7,-428059513028,23,4,1,2775527640514,0,1,7,6584097233884,31,5,1,2882542518771,0,2,23,-535074391285,15,8230121542355,47,5,1,1940858957144,0,1,15,12938539350490,63,6,1,294834648673,0,2,47,9876145850826] ++ [31,15526247220588,71,4,1,4277576012488,0,1,7,575903745988,79,5,1,4384590890745,0,2,71,-535074391285,15,719879682485,87,5,1,2631551704017,0,2,71,8230121542355,23,719879682485,95,6,1,2738566582274,0,3,87,-642089269542,79,9876145850826,31,863855618982,111,6,1,1796883020647,0,2])) ++ (([79,15526247220588,47,863855618982,127,7,1,150858712176,0,3,111,11522170159297,95,18113955090686,63,1007831555479,129,2,1,3371351628044,0,1,1,301717424352,131,3,1,3366965273066,0,2,129,13159064934,3,452576136528,133,3,1,3366965273066,0,2,129,13159064934,5,452576136528,135,4,1,4270693236809] ++ [0,3,133,-3614911854972,131,-3614911854972,7,603434848704,143,5,1,4377708115066,0,2,135,-535074391285,15,754293560880,151,5,1,2624668928338,0,2,135,8230121542355,23,754293560880,159,6,1,2731683806595,0,3,151,-642089269542,143,9876145850826,31,905152273056,175,6,1,1790000244968,0,2,143,15526247220588]) ++ ([47,905152273056,191,7,1,143975936497,0,3,175,11522170159297,159,18113955090686,63,1056010985232,199,5,1,4126717300312,0,2,135,719879682485,71,754293560880,207,6,1,4233732178569,0,3,199,-642089269542,143,863855618982,79,905152273056,215,6,1,2480692991841,0,3,199,9876145850826,151,863855618982,87,905152273056] ++ [223,7,1,2587707870098,0,4,215,-749104147799,207,11522170159297,159,1007831555479,95,1056010985232,239,7,1,1646024308471,0,3,207,18113955090686,175,1007831555479,111,1056010985232,255,8,1,0,0,4,239,13168194467768,223,20701662960784,191,1151807491976,127,1206869697408])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,129,131,133,135,143,151,159,175,191,199,207,215,223,239,255],32,255,-22065214842923,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2620275608229,0,19272421540162,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,129,131,133,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (HAppend.hAppend [⟨1,3522210340220,0,21080677359122,[(0, -901934731991)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,129,131,133,135,143,151,159,175,191,199,207,215,223,239,255]⟩] [⟨2,2615889253251,0,19268035185184,[(0, 4386354978)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,131,135,143,151,159,175,191,199,207,215,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3517823985242,0,21071904649166,[(2, -1803869463982),(1, 8772709956)],[3,7,15,23,31,47,63,71,79,87,95,111,127,131,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3517823985242,0,21071904649166,[(1, 8772709956)],[5,7,15,23,31,47,63,71,79,87,95,111,127,133,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4421551948985,0,23783088540395,[(5, -2711183891229),(3, -2711183891229)],[7,15,23,31,47,63,71,79,87,95,111,127,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,4528566827242,0,25022503678524,[(7, -428059513028)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,2775527640514,0,17198991306511,[(7, 6584097233884)],[23,31,63,87,95,127,151,159,191,215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,2882542518771,0,17734065697796,[(23, -535074391285),(15, 8230121542355)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,1940858957144,0,12083964328034,[(15, 12938539350490)],[47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,294834648673,0,2207818477208,[(47, 9876145850826),(31, 15526247220588)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4277576012488,0,26908857060907,[(7, 575903745988)],[71,79,87,95,111,127,199,207,215,223,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,4384590890745,0,28255287077293,[(71, -535074391285),(15, 719879682485)],[79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2631551704017,0,18678735518552,[(71, 8230121542355),(23, 719879682485)],[87,95,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2738566582274,0,19320824788094,[(87, -642089269542),(79, 9876145850826),(31, 863855618982)],[95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,1796883020647,0,12729039856705,[(79, 15526247220588),(47, 863855618982)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,150858712176,0,1206869697408,[(111, 11522170159297),(95, 18113955090686),(63, 1007831555479)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,3371351628044,0,23252042065437,[(1, 301717424352)],[129,131,133,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,3366965273066,0,23238883000503,[(129, 13159064934),(3, 452576136528)],[131,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,3366965273066,0,23238883000503,[(129, 13159064934),(5, 452576136528)],[133,135,143,151,159,175,191,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4270693236809,0,26853794855475,[(133, -3614911854972),(131, -3614911854972),(7, 603434848704)],[135,143,151,159,175,191,199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨21,4377708115066,0,28200224871861,[(135, -535074391285),(15, 754293560880)],[143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,2624668928338,0,18623673313120,[(135, 8230121542355),(23, 754293560880)],[151,159,191,215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,2731683806595,0,19265762582662,[(151, -642089269542),(143, 9876145850826),(31, 905152273056)],[159,191,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,1790000244968,0,12673977651273,[(143, 15526247220588),(47, 905152273056)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,143975936497,0,1151807491976,[(175, 11522170159297),(159, 18113955090686),(63, 1056010985232)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,4126717300312,0,29828704663811,[(135, 719879682485),(71, 754293560880)],[199,207,215,223,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,4233732178569,0,31282149558454,[(199, -642089269542),(143, 863855618982),(79, 905152273056)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,2480692991841,0,19952558812985,[(199, 9876145850826),(151, 863855618982),(87, 905152273056)],[215,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,2587707870098,0,20701662960784,[(215, -749104147799),(207, 11522170159297),(159, 1007831555479),(95, 1056010985232)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,1646024308471,0,13168194467768,[(207, 18113955090686),(175, 1007831555479),(111, 1056010985232)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,0,0,0,[(239, 13168194467768),(223, 20701662960784),(191, 1151807491976),(127, 1206869697408)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,129,131,133,135,143,151,159,175,191,199,207,215,223,239]⟩
def initial : Sparse.Cells := [(31, 240, 804098553428660),(30, 51, -436824940115093),(29, 102, -1631637431595738),(28, 28, -457968357953730),(27, 28, -712159040029290),(26, 11, -276072901502839),(25, 51, -4235008986581),(24, 14, -156003811467555),(23, 28, -494362026093060),(22, 11, -197966386160191),(21, 11, -289124423870047),(20, 8, -207907527527793),(19, 2, -45158073814058),(18, 3, -68570195629457),(17, 1, -22665432150562),(16, 36, -8541096927528),(15, 9, -99466571801250),(14, 18, -316021337129190),(13, 6, -107500000096924),(12, 6, -154832058138580),(11, 3, -76187292117566),(10, 9, -31874395062420),(9, 3, -40383563843144),(8, 6, -114276752095282),(7, 3, -58162711653878),(6, 3, -79199181894614),(5, 3, -77915003355530),(4, 1, -22958376864958),(3, 2, -46823074816885),(2, 1, -22060828487945),(1, 1, -22967149574914),(0, 1, -22065214842923)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨129,0,[]⟩,⟨131,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07681

namespace NOTTKernel.R07681
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07681

namespace NOTTKernel.R07681
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07681

namespace NOTTKernel.R07681
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07681

namespace NOTTKernel.R07681
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07681

namespace NOTTKernel.R07681
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07681

namespace NOTTKernel.R07681
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07681
