import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,15,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009399625489,[],[[75242840022100000,4,4,5],[28994078739930000,7,5,6],[29705741043900000,7,6,7],[168879481069850000000,25,7,20,173],[11749531860000000,1,0],[11749531860000000,1,1],[11749531860000000,1,2],[11749531860000000,1,3],[11749531860000000,1,4],[11749531860000000,1,5],[11749531860000000,1,6],[11749531860000000,1,7]]⟩
def wire : List Int := (([8,1,-26404257553565,28,0,0,0,3386989246882,0,0,1,1,1,3385814293696,0,1,0,1174953186,2,1,1,4124150487343,0,1,0,-737161240461,3,2,1,4122975534157,0,2,2,2349906372,1,-1474322480922,5,2,1,3439416128047,0,1,1,-107203668702,7,3,1,4176577368508] ++ ([0,2,5,-2211483721383,3,-160805503053,15,4,1,4950827029940,0,1,7,-3096998645728,21,3,1,2631035987104,0,1,5,2425140422829,23,4,1,3368197227565,0,2,21,-2948644961844,7,3233520563772,31,5,1,4142446888997,0,2,23,-3871248307160,15,4041900704715,47,5,1,2027247988365,0,1] ++ [15,14617895207875,63,6,1,1218867847422,0,2,47,4850280845658,31,17541474249450,79,5,1,4140149652711,0,1,15,4053386886145,95,6,1,3331769511768,0,2,79,4850280845658,31,4864064263374,111,6,1,1216570611136,0,2,79,17541474249450,47,4864064263374,127,7,1,408190470193,0,3,111,5658660986601])) ++ ([95,20465053291025,63,5674741640603,130,2,1,3715960017150,0,1,2,816380940386,131,3,1,3714785063964,0,2,130,3524859558,3,1224571410579,135,4,1,3768386898315,0,2,131,-214407337404,7,1632761880772,143,5,1,4542636559747,0,2,135,-3871248307160,15,2040952350965,151,5,1,2960006757372,0,2] ++ ([135,4041900704715,23,2040952350965,159,6,1,3734256418804,0,3,151,-4645497968592,143,4850280845658,31,2449142821158,175,6,1,1619057518172,0,2,143,17541474249450,47,2449142821158,191,7,1,810677377229,0,3,175,5658660986601,159,20465053291025,63,2857333291351,207,6,1,3731959182518,0,2,143,4864064263374,79,2449142821158] ++ [223,7,1,2923579041575,0,3,207,5658660986601,159,5674741640603,95,2857333291351,239,7,1,808380140943,0,3,207,20465053291025,175,5674741640603,111,2857333291351,255,8,1,0,0,4,239,6467041127544,223,23388632332600,191,6485419017832,127,3265523761544])))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,130,131,135,143,151,159,175,191,207,223,239,255],28,255,-26404257553565,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3386989246882,0,21980958089906,[],[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,130,131,135,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend [⟨1,3385814293696,0,21979783136720,[(0, 1174953186)],[1,3,5,7,15,21,23,31,47,63,79,95,111,127,131,135,143,151,159,175,191,207,223,239,255]⟩] [⟨2,4124150487343,0,25150689976985,[(0, -737161240461)],[2,3,7,15,23,31,47,63,79,95,111,127,130,131,135,143,151,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,4122975534157,0,25148340070613,[(2, 2349906372),(1, -1474322480922)],[3,7,15,23,31,47,63,79,95,111,127,131,135,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3439416128047,0,22086986805422,[(1, -107203668702)],[5,7,15,21,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4176577368508,0,25309145573666,[(5, -2211483721383),(3, -160805503053)],[7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,4950827029940,0,28406144219394,[(7, -3096998645728)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨7,2631035987104,0,19661846382593,[(5, 2425140422829)],[21,23,31,63,95,127,151,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3368197227565,0,22610491344437,[(21, -2948644961844),(7, 3233520563772)],[23,31,63,95,127,151,159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨9,4142446888997,0,26481739651597,[(23, -3871248307160),(15, 4041900704715)],[31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,2027247988365,0,13788249011519,[(15, 14617895207875)],[47,63,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,1218867847422,0,8940265402147,[(47, 4850280845658),(31, 17541474249450)],[63,127,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4140149652711,0,26465658997595,[(15, 4053386886145)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,3331769511768,0,23730577052569,[(79, 4850280845658),(31, 4864064263374)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1216570611136,0,8924184748145,[(79, 17541474249450),(47, 4864064263374)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,408190470193,0,3265523761544,[(111, 5658660986601),(95, 20465053291025),(63, 5674741640603)],[127,255]⟩])) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨16,3715960017150,0,25601126232591,[(2, 816380940386)],[130,131,135,143,151,159,175,191,207,223,239,255]⟩] [⟨17,3714785063964,0,25597601373033,[(130, 3524859558),(3, 1224571410579)],[131,135,143,151,159,175,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨18,3768386898315,0,25812008710437,[(131, -214407337404),(7, 1632761880772)],[135,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,4542636559747,0,29683257017597,[(135, -3871248307160),(15, 2040952350965)],[143,159,175,191,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,2960006757372,0,22304974340265,[(135, 4041900704715),(23, 2040952350965)],[151,159,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,3734256418804,0,26950472308857,[(151, -4645497968592),(143, 4850280845658),(31, 2449142821158)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,1619057518172,0,12141782768147,[(143, 17541474249450),(47, 2449142821158)],[175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,810677377229,0,6485419017832,[(175, 5658660986601),(159, 20465053291025),(63, 2857333291351)],[191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,3731959182518,0,26932094418569,[(143, 4864064263374),(79, 2449142821158)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,2923579041575,0,23388632332600,[(207, 5658660986601),(159, 5674741640603),(95, 2857333291351)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,808380140943,0,6467041127544,[(207, 20465053291025),(175, 5674741640603),(111, 2857333291351)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 6467041127544),(223, 23388632332600),(191, 6485419017832),(127, 3265523761544)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,130,131,135,143,151,159,175,191,207,223,239]⟩
def initial : Sparse.Cells := [(27, 152, 136332394561264),(26, 30, -185291091378386),(25, 48, -966472182659229),(24, 12, -299215802580508),(23, 48, -315698470040661),(22, 12, -153425587740634),(21, 26, -680582303523930),(20, 10, -227671505927455),(19, 9, -269149119170074),(18, 6, -158693635477300),(17, 3, -78888844141879),(16, 1, -26325037853640),(15, 26, -109075177807660),(14, 6, -63471239984886),(13, 10, -230694623963191),(12, 3, -81190690244274),(11, 10, -110259229095469),(10, 3, -49497165279084),(9, 7, -198103226099509),(8, 4, -101393084082305),(7, 1, -24085145846252),(6, 3, -93350850902709),(5, 3, -84059854965525),(4, 1, -26510286269081),(3, 2, -55016473968955),(2, 1, -27141418794026),(1, 1, -26403082600379),(0, 1, -26404257553565)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,3,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨21,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,5,[4]⟩,⟨63,3,[2]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,3,[2]⟩,⟨127,2,[1]⟩,⟨130,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07601

namespace NOTTKernel.R07601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07601

namespace NOTTKernel.R07601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07601

namespace NOTTKernel.R07601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07601

namespace NOTTKernel.R07601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07601

namespace NOTTKernel.R07601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07601

namespace NOTTKernel.R07601
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,15,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07601
