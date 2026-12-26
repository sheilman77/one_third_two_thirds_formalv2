import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,79],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10047570440384,[],[[33350938910860000,7,5,6],[1990238900311000000000,5,6,7],[1664906108914000,12,4,6],[150488054984450000000,25,7,20,173],[59463050480000000,1,0],[59463050480000000,1,1],[59463050480000000,1,2],[59463050480000000,1,3],[59463050480000000,1,4],[59463050480000000,1,5],[59463050480000000,1,6],[59463050480000000,1,7]]⟩
def wire : List Int := (([8,1,-22930178896969,21,0,0,0,3057331540072,0,0,1,1,1,3051385235024,0,1,0,5946305048,2,1,1,3051385235024,0,1,0,5946305048,3,2,1,3045438929976,0,2,2,11892610096,1,11892610096,5,2,1,3045438929976,0,1,1,11892610096,7,3,1,3039492624928] ++ [0,2,5,17838915144,3,17838915144,11,3,1,3039492624928,0,1,3,17838915144,15,4,1,5852722806821,0,2,11,-11252920727572,7,-11252920727572,21,3,1,1374586516014,0,1,5,5012557241886,23,4,1,1368640210966,0,2,21,23785220192,7,6683409655848,31,5,1,4181870392859,0,2]) ++ ([23,-14066150909465,15,8354262069810,47,5,1,1682745024058,0,1,15,20849888913815,63,6,1,11892610096,0,2,47,10025114483772,31,25019866696578,79,5,1,6866298701151,0,1,15,-5067879471650,95,6,1,5195446287189,0,2,79,10025114483772,31,-6081455365980,111,6,1,2696320918388,0,2,79,25019866696578] ++ ([47,-6081455365980,127,7,1,1025468504426,0,3,111,11695966897734,95,29189844479341,63,-7095031260310,207,6,1,5840830196725,0,1,79,6152811026556,223,7,1,4169977782763,0,2,207,11695966897734,95,7178279530982,239,7,1,1670852413962,0,2,207,29189844479341,111,7178279530982,255,8,1,0,0,3] ++ [239,13366819311696,223,33359822262104,127,8203748035408])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,207,223,239,255],21,255,-22930178896969,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3057331540072,0,17116613939433,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,207,223,239,255]⟩] [⟨1,3051385235024,0,17110667634385,[(0, 5946305048)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,3051385235024,0,18775573743299,[(0, 5946305048)],[2,3,7,11,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩] [⟨3,3045438929976,0,18763681133203,[(2, 11892610096),(1, 11892610096)],[3,7,11,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3045438929976,0,17098775024289,[(1, 11892610096)],[5,7,15,21,23,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3039492624928,0,18745842218059,[(5, 17838915144),(3, 17838915144)],[7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3039492624928,0,20730799445113,[(3, 17838915144)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5852722806821,0,31983720172685,[(11, -11252920727572),(7, -11252920727572)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1374586516014,0,12086217782403,[(5, 5012557241886)],[21,23,31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1368640210966,0,12062432562211,[(21, 23785220192),(7, 6683409655848)],[23,31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4181870392859,0,26128583471676,[(23, -14066150909465),(15, 8354262069810)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,1682745024058,0,11133831258870,[(15, 20849888913815)],[47,63,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,11892610096,0,1108716775098,[(47, 10025114483772),(31, 25019866696578)],[63,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6866298701151,0,44919581629720,[(15, -5067879471650)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,5195446287189,0,37393592514749,[(79, 10025114483772),(31, -6081455365980)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,2696320918388,0,19899714933142,[(79, 25019866696578),(47, -6081455365980)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,1025468504426,0,8203748035408,[(111, 11695966897734),(95, 29189844479341),(63, -7095031260310)],[127,255]⟩]) (HAppend.hAppend (List.replicate 79 (default : Site)) (HAppend.hAppend [⟨17,5840830196725,0,42556663791037,[(79, 6152811026556)],[207,223,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4169977782763,0,33359822262104,[(207, 11695966897734),(95, 7178279530982)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,1670852413962,0,13366819311696,[(207, 29189844479341),(111, 7178279530982)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(239, 13366819311696),(223, 33359822262104),(127, 8203748035408)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(20, 72, 334936648962696),(19, 15, -115452547568925),(18, 19, -458760409491113),(17, 5, -165312451196735),(16, 38, -236931731978186),(15, 10, -167872114078715),(14, 14, -452423706216796),(13, 5, -196076506329515),(12, 14, -42922965726449),(11, 5, -66487664402190),(10, 9, -251739674012321),(9, 4, -66509271752246),(8, 1, -17899782739939),(7, 5, -170737108971265),(6, 2, -45789002133362),(5, 3, -68683503200043),(4, 1, -22912339981825),(3, 2, -45824679963650),(2, 1, -22924232591921),(1, 1, -22924232591921),(0, 1, -22930178896969)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,6,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,4,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07167

namespace NOTTKernel.R07167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07167

namespace NOTTKernel.R07167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07167

namespace NOTTKernel.R07167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07167

namespace NOTTKernel.R07167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07167

namespace NOTTKernel.R07167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07167

namespace NOTTKernel.R07167
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,79],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07167
