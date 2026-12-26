import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02529
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,5,103],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033727570343,[],[[128275641772700000,4,4,5],[39390497501360000,7,5,6],[21261164460200000000,1,7],[1817149250409000000000,5,6,7],[839144082000000,13,3,5,6],[42159462930000000,1,0],[42159462930000000,1,1],[42159462930000000,1,2],[42159462930000000,1,3],[42159462930000000,1,4],[42159462930000000,1,5],[42159462930000000,1,6]]⟩
def wire : List Int := (([8,2,-17102377840286,32,0,0,0,2155628070068,0,0,1,1,0,2151412123775,0,1,0,4215946293,2,1,1,2151412123775,0,1,0,4215946293,3,2,1,2240580844693,0,2,2,-178337441836,1,-178337441836,5,2,1,4943396243288,0,1,1,-5583968239026,7,3,1,5125949631417] ++ ([0,2,5,-547660164387,3,-8656106360172,9,2,1,1308052095482,0,1,1,1686720056586,11,3,1,1397220816400,0,2,9,-267506162754,3,2530080084879,13,3,1,4100036214995,0,2,9,-8375952358539,5,2530080084879,15,4,1,4282589603124,0,3,13,-730213552516,11,-11541475146896,7,3373440113172,19,3] ++ [1,860223813463,0,1,3,4141071093690,23,4,1,3745592600187,0,2,19,-11541475146896,7,5521428124920,27,4,1,16863785170,0,2,19,3373440113172,11,5521428124920,31,5,1,2902232571894,0,3,27,-14426843933620,23,4216800141465,15,6901785156150,39,4,1,2232148952109,0,1,7,11575202717232,47,5])) ++ (([1,1388788923816,0,2,39,4216800141465,15,14469003396540,55,5,1,851791920879,0,2,39,6901785156150,23,14469003396540,63,6,1,8431892586,0,3,55,5060160169758,47,8282142187380,31,17362804075848,69,3,1,5243931546313,0,1,5,-901605909075,71,4,1,5426484934442,0,2,69,-730213552516,7,-1202141212100] ++ [77,4,1,4400571518020,0,2,69,3373440113172,13,-1202141212100,79,5,1,4583124906149,0,3,77,-912766940645,71,4216800141465,15,-1502676515125,87,5,1,4046127903212,0,2,71,6901785156150,23,-1502676515125,95,6,1,3202767874919,0,3,87,5060160169758,79,8282142187380,31,-1803211818150,103,5,1,2532684255134]) ++ ([0,2,71,14469003396540,39,-1502676515125,111,6,1,1689324226841,0,3,103,5060160169758,79,17362804075848,47,-1803211818150,119,6,1,1152327223904,0,3,103,8282142187380,87,17362804075848,55,-1803211818150,127,7,1,308967195611,0,4,119,5903520198051,111,9662499218610,95,20256604755156,63,-2103747121175,231,6,1,2223717059523] ++ [0,1,103,1853803173666,239,7,1,1380357031230,0,2,231,5903520198051,111,2162770369277,247,7,1,843360028293,0,2,231,9662499218610,119,2162770369277,255,8,1,0,0,3,247,6746880226344,239,11042856249840,127,2471737564888])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,231,239,247,255],32,255,-17102377840286,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2155628070068,0,10248808550986,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend [⟨1,2151412123775,0,10244592604693,[(0, 4215946293)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,231,239,247,255]⟩] [⟨2,2151412123775,0,10640124350967,[(0, 4215946293)],[2,3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2240580844693,0,10818461792803,[(2, -178337441836),(1, -178337441836)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4943396243288,0,23357478322466,[(1, -5583968239026)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5125949631417,0,23905138486853,[(5, -547660164387),(3, -8656106360172)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,1308052095482,0,8557872548107,[(1, 1686720056586)],[9,11,13,15,27,31,47,63,77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1397220816400,0,8825378710861,[(9, -267506162754),(3, 2530080084879)],[11,15,27,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,4100036214995,0,22388922475117,[(9, -8375952358539),(5, 2530080084879)],[13,15,31,47,63,77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4282589603124,0,23119136027633,[(13, -730213552516),(11, -11541475146896),(7, 3373440113172)],[15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,860223813463,0,6677390699113,[(3, 4141071093690)],[19,23,27,31,55,63,87,95,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,3745592600187,0,19897154010011,[(19, -11541475146896),(7, 5521428124920)],[23,31,55,63,87,95,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,16863785170,0,3303950585941,[(19, 3373440113172),(11, 5521428124920)],[27,31,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2902232571894,0,17730794519561,[(27, -14426843933620),(23, 4216800141465),(15, 6901785156150)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2232148952109,0,12329935769621,[(7, 11575202717232)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1388788923816,0,8650132631093,[(39, 4216800141465),(15, 14469003396540)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,851791920879,0,5428150613471,[(39, 6901785156150),(23, 14469003396540)],[55,63,119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,8431892586,0,367990443713,[(55, 5060160169758),(47, 8282142187380),(31, 17362804075848)],[63,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,5243931546313,0,30396189794343,[(5, -901605909075)],[69,71,77,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,5426484934442,0,31126403346859,[(69, -730213552516),(7, -1202141212100)],[71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4400571518020,0,28584273918701,[(69, 3373440113172),(13, -1202141212100)],[77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨21,4583124906149,0,29497040859346,[(77, -912766940645),(71, 4216800141465),(15, -1502676515125)],[79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,4046127903212,0,25738061838787,[(71, 6901785156150),(23, -1502676515125)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,3202767874919,0,22728342320044,[(87, 5060160169758),(79, 8282142187380),(31, -1803211818150)],[95,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,2532684255134,0,16657399950319,[(71, 14469003396540),(39, -1502676515125)],[103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1689324226841,0,12134236783498,[(103, 5060160169758),(79, 17362804075848),(47, -1803211818150)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1152327223904,0,8375257762939,[(103, 8282142187380),(87, 17362804075848),(55, -1803211818150)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,308967195611,0,2471737564888,[(119, 5903520198051),(111, 9662499218610),(95, 20256604755156),(63, -2103747121175)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 103 (default : Site)) [⟨28,2223717059523,0,16409379444954,[(103, 1853803173666)],[231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,1380357031230,0,11042856249840,[(231, 5903520198051),(111, 2162770369277)],[239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,843360028293,0,6746880226344,[(231, 9662499218610),(119, 2162770369277)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,0,0,0,[(247, 6746880226344),(239, 11042856249840),(127, 2471737564888)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,231,239,247]⟩
def initial : Sparse.Cells := [(31, 207, 670332322426054),(30, 31, -93708111920159),(29, 40, -238103435839070),(28, 7, -77040162201583),(27, 136, 15120024350251),(26, 24, -136211933111494),(25, 33, -273759337209985),(24, 7, -90016784417245),(23, 42, -753145758719886),(22, 9, -190806140964061),(21, 15, -357632674536360),(20, 3, -66554022597208),(19, 4, -103015374920318),(18, 1, -23583736042094),(17, 37, -55248661808815),(16, 8, -55203545179280),(15, 11, -102137730582756),(14, 3, -40369393537712),(13, 18, -342022704831287),(12, 5, -48131478385235),(11, 5, -107884524092718),(10, 2, -26270856484278),(9, 8, -190170764641759),(8, 2, -43939444244086),(7, 3, -45171786502061),(6, 1, -15411441837407),(5, 3, -75095001689408),(4, 1, -22682130133019),(3, 2, -34552998671658),(2, 1, -17098161893993),(1, 1, -17098161893993),(0, 1, -17102377840286)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,20,[]⟩,⟨3,12,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,8,[]⟩,⟨11,4,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,8,[]⟩,⟨23,0,[]⟩,⟨27,3,[]⟩,⟨31,2,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R02529

namespace NOTTKernel.R02529
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02529

namespace NOTTKernel.R02529
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02529

namespace NOTTKernel.R02529
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02529

namespace NOTTKernel.R02529
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02529

namespace NOTTKernel.R02529
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R02529

namespace NOTTKernel.R02529
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,5,103],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02529
