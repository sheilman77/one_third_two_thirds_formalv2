import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03529
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,29,47],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004839371496,[],[[298370938966600000,0,1,2],[499665627929200000,0,4,5],[70111665580800000,0,6,7],[65925883761700000,4,1,2],[659258837617000000,27,8688],[6049214370000000,1,0],[6049214370000000,1,1],[6049214370000000,1,2],[6049214370000000,1,3],[6049214370000000,1,4],[6049214370000000,1,5],[6049214370000000,1,6],[6049214370000000,1,7]]⟩
def wire : List Int := (([8,6,-8396624398014,24,0,0,0,712092252490,-3955553025702,0,1,1,0,759481374432,-3955553025702,1,0,-47389121942,2,1,1,4234450058,0,1,0,707857802432,3,2,1,51623572000,0,2,2,-94778243884,1,1415715604864,5,2,1,1370141247234,-3955553025702,1,1,1762389644062,7,3,1,662283444802] ++ [0,2,5,2123573407296,3,-1831979618406,9,2,1,758876452995,-3955553025702,1,1,1209842874,11,3,1,51018650563,0,2,9,2123573407296,3,1814764311,13,3,1,1369536325797,-3955553025702,2,9,1151729771260,5,1814764311,15,4,1,661678523365,0,3,13,2831431209728,11,-2442639491208,7,2419685748,21,3]) ++ ([1,1369536325797,-3955553025702,1,5,1814764311,23,4,1,661678523365,0,2,21,2831431209728,7,2419685748,29,4,1,1368931404360,-3955553025702,2,21,2419685748,13,2419685748,31,5,1,661073601928,0,3,29,3539289012160,23,3024607185,15,3024607185,39,4,1,661678523365,0,1,7,4999075965040,47,5] ++ ([1,661073601928,0,2,39,3024607185,15,4999680886477,55,5,1,661073601928,0,2,39,3024607185,23,3024607185,63,6,1,660468680491,0,3,55,3629528622,47,3629528622,31,3629528622,93,5,1,1368326482923,-3955553025702,1,29,3024607185,95,6,1,660468680491,0,2,93,4247146814592,31,3629528622] ++ [127,7,1,659863759054,0,2,95,4234450059,63,4234450059,175,6,1,1209842874,0,1,47,4660299210132,191,7,1,604921437,0,2,175,4234450059,63,5320162969186,255,8,1,0,0,2,191,4839371496,127,5278910072432])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,175,191,255],24,255,-8396624398014,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,712092252490,-3955553025702,3462053489949,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,175,191,255]⟩] [⟨1,759481374432,-3955553025702,4264689536265,[(0, -47389121942)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,175,191,255]⟩]) (HAppend.hAppend [⟨2,4234450058,0,2754195687517,[(0, 707857802432)],[2,3,7,11,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (HAppend.hAppend [⟨3,51623572000,0,2848973931401,[(2, -94778243884),(1, 1415715604864)],[3,7,11,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1370141247234,-3955553025702,7415791751342,[(1, 1762389644062)],[5,7,13,15,21,23,29,31,39,47,55,63,93,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,662283444802,0,5292218344046,[(5, 2123573407296),(3, -1831979618406)],[7,15,23,31,39,47,55,63,95,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,758876452995,-3955553025702,4970732574386,[(1, 1209842874)],[9,11,13,15,29,31,47,63,93,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,51018650563,0,2847159167090,[(9, 2123573407296),(3, 1814764311)],[11,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1369536325797,-3955553025702,8121229868026,[(9, 1151729771260),(5, 1814764311)],[13,15,29,31,47,63,93,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,661678523365,0,5289798658298,[(13, 2831431209728),(11, -2442639491208),(7, 2419685748)],[15,31,47,63,95,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨10,1369536325797,-3955553025702,8121229868026,[(5, 1814764311)],[21,23,29,31,55,63,93,95,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨11,661678523365,0,5289798658298,[(21, 2831431209728),(7, 2419685748)],[23,31,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,1368931404360,-3955553025702,8826063063273,[(21, 2419685748),(13, 2419685748)],[29,31,63,93,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,661073601928,0,5286774051113,[(29, 3539289012160),(23, 3024607185),(15, 3024607185)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,661678523365,0,4672397638872,[(7, 4999075965040)],[39,47,55,63,127,175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,661073601928,0,4669373031687,[(39, 3024607185),(15, 4999680886477)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,661073601928,0,5286774051113,[(39, 3024607185),(23, 3024607185)],[55,63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,660468680491,0,5283144522491,[(55, 3629528622),(47, 3629528622),(31, 3629528622)],[63,127,191,255]⟩] (List.replicate 29 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,1368326482923,-3955553025702,9530291337083,[(29, 3024607185)],[93,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,660468680491,0,5283144522491,[(93, 4247146814592),(31, 3629528622)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,659863759054,0,5278910072432,[(95, 4234450059),(63, 4234450059)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨21,1209842874,0,9073821555,[(47, 4660299210132)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,604921437,0,4839371496,[(175, 4234450059),(63, 5320162969186)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(191, 4839371496),(127, 5278910072432)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,175,191]⟩
def initial : Sparse.Cells := [(23, 95, 45725884076395),(22, 44, 39810221803999),(21, 11, 23443211689956),(20, 51, -263521683767460),(19, 18, -104492693900725),(18, 3, -32501018327295),(17, 33, -159244946819744),(16, 7, -34890423619132),(15, 11, -27820079621496),(14, 3, -8036624564848),(13, 15, -96654218023642),(12, 3, -32510092148850),(11, 4, -26874971304579),(10, 1, -10635362137285),(9, 8, -59789975970019),(8, 2, -21881989068809),(7, 3, -21127443495722),(6, 1, -12398356702784),(5, 3, -23033852459968),(4, 1, -10637176901596),(3, 2, -14811842754558),(2, 1, -7688766595582),(1, 1, -12399566545658),(0, 1, -12352177423716)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,118,[]⟩]
def batchB001 : List Choice := [⟨3,50,[]⟩,⟨5,10,[]⟩,⟨7,5,[]⟩,⟨9,23,[]⟩]
def batchB005 : List Choice := [⟨11,11,[]⟩,⟨13,6,[]⟩,⟨15,3,[]⟩,⟨21,6,[]⟩,⟨23,3,[]⟩,⟨29,4,[]⟩,⟨31,2,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB005))⟩
end NOTTKernel.R03529

namespace NOTTKernel.R03529
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03529

namespace NOTTKernel.R03529
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03529

namespace NOTTKernel.R03529
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03529

namespace NOTTKernel.R03529
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 16, 268089419620337644344716710786840161648662019805745451267840834454331713214680892844470374331821835676128425771372549474613052541338733459404375538419908390501061274325125429632074264068328562010795809366624820285035209758714589839774227313050817343856017549481736888863935337132185851348742208643601373886257044015240026202303574602703045081341679258809082827178523892685481332786314125104966471472228285846103702578438570893780589350712840535554015206908370950224376070682309929446372241278290322180752364173288168955187281081500777026398504446394391)] 8 14358282333115170179520514)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(9007199254740992, 13, 64902104570803537580677340345492197441943771402692973556733801726494168846674117110563596781156735882530256557663155062564272156215606459223205506023970456306662717753369160269206848119260419549431479571183526071444150634496261711631206617017547833623268335524400142047680592781479170800752991233963577722039585460306706913296383422927241491693204840005153687135332378383582104364074470958683874118670662355306146702616506340520944890649181377958116249623)] 5 1671524058691591),(Sparse.frame 127 [(4503599627370496, 16, 268089419620337644344716710786840161648662019805745451267840834454331713214680892844470374331821835676128425771372549474613052541338733459404375538419908390501061274325125429632074264068328562010795809366624820285035209758714589839774227313050817343856017549481736888863935337132185851348742208643601373886257044015240026202303574602703045081341679258809082827178523892685481332786314125104966471472228285846103702578438570893780589350712840535554015206908370950224376070682309929446372241278290322180752364173288168955187281081500777026398504446394391)] 5 1671524058691595)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 118 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 22 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03529

namespace NOTTKernel.R03529
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03529

namespace NOTTKernel.R03529
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03529

namespace NOTTKernel.R03529
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03529

namespace NOTTKernel.R03529
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB005))
end NOTTKernel.R03529

namespace NOTTKernel.R03529
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,29,47],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03529
