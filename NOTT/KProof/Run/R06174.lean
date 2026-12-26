import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,31,95,15],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005935617129,[],[[223512547022800000,4,5,6],[68922642923600000,4,7,8],[31493614384570000,7,8,9],[3926286662078000000,27,10450],[5935617130000000,1,0],[5935617130000000,1,1],[5935617130000000,1,2],[5935617130000000,1,3],[5935617130000000,1,4],[5935617130000000,1,5],[5935617130000000,1,6],[5935617130000000,1,7],[5935617130000000,1,8],[5935617130000000,1,9]]⟩
def wire : List Int := ((([10,6,-38227911757679,40,0,0,0,3932222279203,-23557719972468,0,1,1,0,3931628717490,-23557719972468,1,0,593561713,2,1,1,3931628717490,0,1,0,593561713,3,2,1,3931035155777,0,2,2,1187123426,1,1187123426,5,2,1,3931035155777,-23557719972468,1,1,1187123426,7,3,1,4093158728297] ++ [0,2,5,-486370717560,3,-486370717560,9,2,1,3931035155777,-23557719972468,1,1,1187123426,11,3,1,3930441594064,0,2,9,1780685139,3,1780685139,13,3,1,3930441594064,-23557719972468,2,9,1780685139,5,1780685139,15,4,1,4875338952113,0,3,13,-3779589432196,11,-3779589432196,7,-3128720895264,23,4]) ++ ([1,4092565166584,0,1,7,2374246852,31,5,1,5087638208682,0,2,23,-4975365210490,15,-1061496282845,39,4,1,1694722562124,0,1,7,9593744664692,47,5,1,2476902785940,0,2,39,-3910901119080,15,11992180830865,55,5,1,1694129000411,0,2,39,2967808565,23,11992180830865,63,6,1,2689202042509] ++ [0,3,55,-5970438252588,47,-1273795539414,31,14390616997038,95,6,1,7209628667014,0,1,31,-12731942749992,127,7,1,4811192500841,0,2,95,16789053163211,63,-14853933208324,159,6,1,4347642533685,0,1,31,4439974049982,191,7,1,1949206367512,0,2,159,16789053163211,63,5179969724979,223,7,1,6469632992017])) ++ (([0,2,159,-14853933208324,95,5179969724979,255,8,1,4071196825844,0,3,223,19187489329384,191,-16975923666656,127,5919965399976,351,7,1,3915950626504,0,1,95,23055746283570,383,8,1,1517514460331,0,2,351,19187489329384,127,26349424324080,479,8,1,3175954951507,0,2,351,5919965399976,223,26349424324080,511,9] ++ [1,777518785334,0,3,479,21585925495557,383,6659961074973,255,29643102364590,527,5,1,4097820166779,0,1,15,3887593926670,543,6,1,4310119423348,0,2,527,-1273795539414,31,4665112712004,559,6,1,1699384000606,0,2,527,14390616997038,47,4665112712004,575,7,1,1911683257175,0,3,559,-1486094795983,543,16789053163211]) ++ ([63,5442631497338,607,7,1,6432109881680,0,2,543,-14853933208324,95,5442631497338,639,8,1,4033673715507,0,3,607,19187489329384,575,-16975923666656,127,6220150282672,671,7,1,3570123748351,0,2,543,5179969724979,159,5442631497338,703,8,1,1171687582178,0,3,671,19187489329384,575,5919965399976,191,6220150282672,735,8] ++ ([1,5692114206683,0,3,671,-16975923666656,607,5919965399976,223,6220150282672,767,9,1,3293678040510,0,4,735,21585925495557,703,-19097914124988,639,6659961074973,255,6997669068006,863,8,1,3138431841170,0,2,607,26349424324080,351,6220150282672,895,9,1,739995674997,0,3,863,21585925495557,639,29643102364590,383,6997669068006,991,9] ++ [1,2398436166173,0,3,863,6659961074973,735,29643102364590,479,6997669068006,1023,10,1,0,0,4,991,23984361661730,895,7399956749970,767,32936780405100,511,7775187853340]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,527,543,559,575,607,639,671,703,735,767,863,895,991,1023],40,1023,-38227911757679,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3932222279203,-23557719972468,28136103109300,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,527,543,559,575,607,639,671,703,735,767,863,895,991,1023]⟩] [⟨1,3931628717490,-23557719972468,28135509547587,[(0, 593561713)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,527,543,559,575,607,639,671,703,735,767,863,895,991,1023]⟩]) (HAppend.hAppend [⟨2,3931628717490,0,28135509547587,[(0, 593561713)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,527,543,559,575,607,639,671,703,735,767,863,895,991,1023]⟩] [⟨3,3931035155777,0,28134322424161,[(2, 1187123426),(1, 1187123426)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,527,543,559,575,607,639,671,703,735,767,863,895,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3931035155777,-23557719972468,28134322424161,[(1, 1187123426)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,527,543,559,575,607,639,671,703,735,767,863,895,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4093158728297,0,28620693141721,[(5, -486370717560),(3, -486370717560)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,527,543,559,575,607,639,671,703,735,767,863,895,991,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3931035155777,-23557719972468,31152221679917,[(1, 1187123426)],[9,11,13,15,31,47,63,95,127,159,191,223,255,351,383,479,511,527,543,559,575,607,639,671,703,735,767,863,895,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3930441594064,0,31150440994778,[(9, 1780685139),(3, 1780685139)],[11,15,31,47,63,95,127,159,191,223,255,351,383,479,511,527,543,559,575,607,639,671,703,735,767,863,895,991,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3930441594064,-23557719972468,31150440994778,[(9, 1780685139),(5, 1780685139)],[13,15,31,47,63,95,127,159,191,223,255,351,383,479,511,527,543,559,575,607,639,671,703,735,767,863,895,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4875338952113,0,34930030426974,[(13, -3779589432196),(11, -3779589432196),(7, -3128720895264)],[15,31,47,63,95,127,159,191,223,255,351,383,479,511,527,543,559,575,607,639,671,703,735,767,863,895,991,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4092565166584,0,31223205755703,[(7, 2374246852)],[23,31,55,63,95,127,159,191,223,255,351,383,479,511,543,575,607,639,671,703,735,767,863,895,991,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,5087638208682,0,39592080174464,[(23, -4975365210490),(15, -1061496282845)],[31,63,95,127,159,191,223,255,351,383,479,511,543,575,607,639,671,703,735,767,863,895,991,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,1694722562124,0,19026948477029,[(7, 9593744664692)],[39,47,55,63,127,191,255,383,511,559,575,639,703,767,895,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2476902785940,0,22937849596109,[(39, -3910901119080),(15, 11992180830865)],[47,63,127,191,255,383,511,559,575,639,703,767,895,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,1694129000411,0,19231024924838,[(39, 2967808565),(23, 11992180830865)],[55,63,127,191,255,383,511,575,639,703,767,895,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,2689202042509,0,25201463177426,[(55, -5970438252588),(47, -1273795539414),(31, 14390616997038)],[63,127,191,255,383,511,575,639,703,767,895,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,7209628667014,0,56640861430930,[(31, -12731942749992)],[95,127,223,255,351,383,479,511,607,639,735,767,863,895,991,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,4811192500841,0,40747050142056,[(95, 16789053163211),(63, -14853933208324)],[127,255,383,511,639,767,895,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4347642533685,0,36848069725995,[(31, 4439974049982)],[159,191,223,255,479,511,671,703,735,767,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,1949206367512,0,20059016562784,[(159, 16789053163211),(63, 5179969724979)],[191,255,511,703,767,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,6469632992017,0,55710537672977,[(159, -14853933208324),(95, 5179969724979)],[223,255,479,511,735,767,991,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,4071196825844,0,37418290217930,[(223, 19187489329384),(191, -16975923666656),(127, 5919965399976)],[255,511,767,1023]⟩]) (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨22,3915950626504,0,33585115147360,[(95, 23055746283570)],[351,383,479,511,863,895,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,1517514460331,0,14397625817976,[(351, 19187489329384),(127, 26349424324080)],[383,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 95 (default : Site)) (HAppend.hAppend [⟨24,3175954951507,0,29361113348897,[(351, 5919965399976),(223, 26349424324080)],[479,511,991,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨25,777518785334,0,7775187853340,[(479, 21585925495557),(383, 6659961074973),(255, 29643102364590)],[511,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨26,4097820166779,0,32663353881143,[(15, 3887593926670)],[527,543,559,575,607,639,671,703,735,767,863,895,991,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,4310119423348,0,36547884843299,[(527, -1273795539414),(31, 4665112712004)],[543,575,607,639,671,703,735,767,863,895,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,1699384000606,0,18272736884105,[(527, 14390616997038),(47, 4665112712004)],[559,575,639,703,767,895,1023]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨29,1911683257175,0,19758831680088,[(559, -1486094795983),(543, 16789053163211),(63, 5442631497338)],[575,639,703,767,895,1023]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,6432109881680,0,55335306569607,[(543, -14853933208324),(95, 5442631497338)],[607,639,735,767,863,895,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨31,4033673715507,0,37043059114560,[(607, 19187489329384),(575, -16975923666656),(127, 6220150282672)],[639,767,895,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,3570123748351,0,33026355609496,[(543, 5179969724979),(159, 5442631497338)],[671,703,735,767,991,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨33,1171687582178,0,13838866280112,[(671, 19187489329384),(575, 5919965399976),(191, 6220150282672)],[703,767,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,5692114206683,0,53627464026320,[(671, -16975923666656),(607, 5919965399976),(223, 6220150282672)],[735,767,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨35,3293678040510,0,32936780405100,[(735, 21585925495557),(703, -19097914124988),(639, 6659961074973),(255, 6997669068006)],[767,1023]⟩]) (HAppend.hAppend (List.replicate 95 (default : Site)) (HAppend.hAppend [⟨36,3138431841170,0,28985882245527,[(607, 26349424324080),(351, 6220150282672)],[863,895,991,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨37,739995674997,0,7399956749970,[(863, 21585925495557),(639, 29643102364590),(383, 6997669068006)],[895,1023]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨38,2398436166173,0,23984361661730,[(863, 6659961074973),(735, 29643102364590),(479, 6997669068006)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨39,0,0,0,[(991, 23984361661730),(895, 7399956749970),(767, 32936780405100),(511, 7775187853340)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,351,383,479,511,527,543,559,575,607,639,671,703,735,767,863,895,991]⟩
def initial : Sparse.Cells := [(39, 1017, 689343865262544),(38, 156, -2933273289989097),(37, 226, -1925934894881605),(36, 41, -1078533120294338),(35, 452, -14633330737262687),(34, 82, -3924924139257026),(33, 135, -2411583417662596),(32, 30, -1006372285784966),(31, 135, -5242087703524977),(30, 30, -1575907526317437),(29, 66, -1644780512660244),(28, 19, -476696335172990),(27, 19, -738408555902036),(26, 8, -304442615740717),(25, 183, -1542351977593587),(24, 33, -864531907652204),(23, 50, -842039289000077),(22, 11, -361529976808693),(21, 100, -3845424612502337),(20, 22, -1147808885373007),(19, 39, -969358876521530),(18, 11, -426252101128249),(17, 39, -1719199243453728),(16, 11, -615143185927963),(15, 28, -872825512488014),(14, 6, -167501208087678),(13, 11, -338694895240621),(12, 3, -87356271376224),(11, 11, -475091815678051),(10, 3, -116130382629744),(9, 8, -335543367154077),(8, 2, -123564140719738),(7, 3, -114673051162203),(6, 1, -61783851045008),(5, 3, -116137505370300),(4, 1, -61783851045008),(3, 2, -76452262145080),(2, 1, -38227318195966),(1, 1, -61785038168434),(0, 1, -61785631730147)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,36,[]⟩,⟨3,29,[]⟩]
def batchB002 : List Choice := [⟨5,91,[]⟩]
def batchB003 : List Choice := [⟨7,22,[]⟩,⟨9,52,[]⟩,⟨11,13,[]⟩]
def batchB006 : List Choice := [⟨13,18,[]⟩,⟨15,12,[]⟩,⟨23,10,[]⟩,⟨31,8,[]⟩,⟨39,40,[]⟩]
def batchB011 : List Choice := [⟨47,20,[]⟩,⟨55,14,[]⟩,⟨63,6,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,4,[]⟩,⟨191,2,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,3,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨527,6,[]⟩,⟨543,4,[]⟩,⟨559,5,[]⟩,⟨575,2,[]⟩,⟨607,0,[]⟩,⟨639,0,[]⟩,⟨671,2,[]⟩,⟨703,1,[]⟩,⟨735,0,[]⟩,⟨767,0,[]⟩,⟨863,0,[]⟩,⟨895,1,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 (HAppend.hAppend batchB006 batchB011)))⟩
end NOTTKernel.R06174

namespace NOTTKernel.R06174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06174

namespace NOTTKernel.R06174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06174

namespace NOTTKernel.R06174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06174

namespace NOTTKernel.R06174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06174

namespace NOTTKernel.R06174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06174

namespace NOTTKernel.R06174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06174

namespace NOTTKernel.R06174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06174

namespace NOTTKernel.R06174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06174

namespace NOTTKernel.R06174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 (Sparse.both passB006 passB011)))
end NOTTKernel.R06174

namespace NOTTKernel.R06174
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,31,95,15],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06174
