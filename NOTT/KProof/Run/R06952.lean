import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,31,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017150818983,[],[[345639783658700000,4,3,4],[62928443143200000,3,5,6,5],[377658668928000000000,5,4,6],[27683295315260000,7,6,7],[138416476576300000000,25,7,20,173],[21438523730000000,1,0],[21438523730000000,1,1],[21438523730000000,1,2],[21438523730000000,1,3],[21438523730000000,1,4],[21438523730000000,1,5],[21438523730000000,1,6],[21438523730000000,1,7]]⟩
def wire : List Int := (([8,1,-20925557108550,29,0,0,0,2785480350506,0,0,1,1,1,2783336498133,0,1,0,2143852373,2,1,1,2783336498133,0,1,0,2143852373,3,2,1,3720886713325,0,2,2,-1875100430384,1,-1875100430384,5,2,1,3410477077192,0,1,1,-1254281158118,7,3,1,4406550744508] ++ ([0,2,5,-2988221001948,3,-2056992093549,11,3,1,10719261862,0,1,3,11130502354389,15,4,1,696383293045,0,2,11,-2742656124732,7,14840669805852,21,3,1,5857787961047,0,1,5,-7341932651565,23,4,1,6853861628363,0,2,21,-3984294669264,7,-9789243535420,31,5,1,3143694176900,0,2] ++ [23,18550837257315,15,-12236554419275,39,4,1,3716599008580,0,1,7,2759806943712,47,5,1,6431557117,0,2,39,18550837257315,15,3449758679640,55,5,1,6163909892435,0,2,39,-12236554419275,23,3449758679640,63,6,1,2453742440972,0,3,55,22261004708778,47,-14683865303130,31,4139710415568,95,6,1,692095588301])) ++ (([0,1,31,14709591531594,127,7,1,2143852373,0,2,95,4829662151496,63,17161190120193,131,3,1,3718742860952,0,1,3,6431557119,135,4,1,4404406892135,0,2,131,-2742656124732,7,8575409492,139,4,1,8575409489,0,2,131,14840669805852,11,8575409492,143,5,1,694239440672,0,3] ++ [139,-3428320155915,135,18550837257315,15,10719261865,151,5,1,6851717775990,0,2,135,-12236554419275,23,10719261865,159,6,1,3141550324527,0,3,151,22261004708778,143,-14683865303130,31,12863114238,167,5,1,3714455156207,0,2,135,3449758679640,39,10719261865,175,6,1,4287704744,0,3,167,22261004708778,143,4139710415568]) ++ ([47,12863114238,183,6,1,6161766040062,0,3,167,-14683865303130,151,4139710415568,55,12863114238,191,7,1,2451598588599,0,4,183,25971172160241,175,-17131176186985,159,4829662151496,63,15006966611,223,7,1,689951735928,0,2,159,17161190120193,95,15006966611,255,8,1,0,0,3,223,5519613887424,191,19612788708792] ++ [127,17150818984])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255],29,255,-20925557108550,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2785480350506,0,12459123967330,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend [⟨1,2783336498133,0,12456980114957,[(0, 2143852373)],[1,3,5,7,11,15,21,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩] [⟨2,2783336498133,0,12456980114957,[(0, 2143852373)],[2,3,7,11,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩])) (HAppend.hAppend [⟨3,3720886713325,0,14332080545341,[(2, -1875100430384),(1, -1875100430384)],[3,7,11,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3410477077192,0,17796683119589,[(1, -1254281158118)],[5,7,15,21,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4406550744508,0,20784904121537,[(5, -2988221001948),(3, -2056992093549)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,10719261862,0,3201578190952,[(3, 11130502354389)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,696383293045,0,5944234315685,[(11, -2742656124732),(7, 14840669805852)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,5857787961047,0,34122947090125,[(5, -7341932651565)],[21,23,31,55,63,95,127,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6853861628363,0,38107241759389,[(21, -3984294669264),(7, -9789243535420)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3143694176900,0,19556404502074,[(23, 18550837257315),(15, -12236554419275)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3716599008580,0,21045312893360,[(7, 2759806943712)],[39,47,55,63,127,167,175,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,6431557117,0,2494475636045,[(39, 18550837257315),(15, 3449758679640)],[47,63,127,175,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6163909892435,0,39439345647955,[(39, -12236554419275),(23, 3449758679640)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,2453742440972,0,17178340939177,[(55, 22261004708778),(47, -14683865303130),(31, 4139710415568)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,692095588301,0,4846812970480,[(31, 14709591531594)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,2143852373,0,17150818984,[(95, 4829662151496),(63, 17161190120193)],[127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,3718742860952,0,18033672587312,[(3, 6431557119)],[131,135,139,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4404406892135,0,25172160194690,[(131, -2742656124732),(7, 8575409492)],[135,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,8575409489,0,3193002781460,[(131, 14840669805852),(11, 8575409492)],[139,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,694239440672,0,6621322937375,[(139, -3428320155915),(135, 18550837257315),(15, 10719261865)],[143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,6851717775990,0,44941808716395,[(135, -12236554419275),(23, 10719261865)],[151,159,183,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,3141550324527,0,22680804007617,[(151, 22261004708778),(143, -14683865303130),(31, 12863114238)],[159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,3714455156207,0,24742617230585,[(135, 3449758679640),(39, 10719261865)],[167,175,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,4287704744,0,2481612521807,[(167, 22261004708778),(143, 4139710415568),(47, 12863114238)],[175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,6161766040062,0,45583960869033,[(167, -14683865303130),(151, 4139710415568),(55, 12863114238)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,2451598588599,0,19612788708792,[(183, 25971172160241),(175, -17131176186985),(159, 4829662151496),(63, 15006966611)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,689951735928,0,5519613887424,[(159, 17161190120193),(95, 15006966611)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,0,0,0,[(223, 5519613887424),(191, 19612788708792),(127, 17150818984)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223]⟩
def initial : Sparse.Cells := [(28, 184, 510604901869566),(27, 41, -161271619094456),(26, 110, -1727798056557224),(25, 24, -807426584728665),(24, 30, -137186921513034),(23, 8, -175237232217867),(22, 32, -659046834566800),(21, 9, -324809151623097),(20, 14, -145224124249350),(19, 4, -39221696492540),(18, 5, -125920677256335),(17, 2, -45584164258884),(16, 33, 15397673143270),(15, 9, -51517931073331),(14, 24, -388419918031495),(13, 7, -227256714002439),(12, 8, -52872453447897),(11, 3, -66597506145327),(10, 9, -183904254857677),(9, 4, -137748579317847),(8, 1, -29519627065860),(7, 5, -59176252472715),(6, 2, -23336022664344),(5, 3, -74876926976463),(4, 1, -22177694414295),(3, 2, -45597027373122),(2, 1, -20923413256177),(1, 1, -20923413256177),(0, 1, -20925557108550)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,89,[]⟩]
def batchB001 : List Choice := [⟨2,95,[]⟩]
def batchB002 : List Choice := [⟨3,82,[]⟩]
def batchB003 : List Choice := [⟨5,17,[]⟩,⟨7,16,[]⟩]
def batchB005 : List Choice := [⟨11,83,[]⟩]
def batchB006 : List Choice := [⟨15,22,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,6,[]⟩,⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨131,16,[]⟩,⟨135,4,[]⟩,⟨139,13,[]⟩,⟨143,4,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨167,2,[]⟩,⟨175,1,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB006)))⟩
end NOTTKernel.R06952

namespace NOTTKernel.R06952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06952

namespace NOTTKernel.R06952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06952

namespace NOTTKernel.R06952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06952

namespace NOTTKernel.R06952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06952

namespace NOTTKernel.R06952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06952

namespace NOTTKernel.R06952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06952

namespace NOTTKernel.R06952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06952

namespace NOTTKernel.R06952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06952

namespace NOTTKernel.R06952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06952

namespace NOTTKernel.R06952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB005 passB006)))
end NOTTKernel.R06952

namespace NOTTKernel.R06952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,31,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06952
