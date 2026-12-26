import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,5,79],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035135056247,[],[[90551855884600000,4,4,5],[38363671210650000,7,5,6],[23316576399000000000,1,7],[1509101363196000000000,5,6,7],[1421747199023000,13,3,5,6],[43918820310000000,1,0],[43918820310000000,1,1],[43918820310000000,1,2],[43918820310000000,1,3],[43918820310000000,1,4],[43918820310000000,1,5],[43918820310000000,1,6]]⟩
def wire : List Int := (([8,2,-18418740831598,33,0,0,0,2362400814115,0,0,1,1,0,2358008932084,0,1,0,4391882031,2,1,1,2423930683168,0,1,0,-61529869053,3,2,1,2419538801137,0,2,2,8783764062,1,-123059738106,5,2,1,4816247461190,0,1,1,-4916477058212,7,3,1,4943699081327] ++ ([0,2,5,-382354860411,3,-7572480840570,9,2,1,931869851030,0,1,1,2852278162108,11,3,1,993399720083,0,2,9,-184589607159,3,4278417243162,13,3,1,3390108380136,0,2,9,-7374715587318,5,4278417243162,15,4,1,3517560000273,0,3,13,-509806480548,11,-10096641120760,7,5704556324216,18,2] ++ [1,1448098491208,0,1,2,1951664383920,19,3,1,1443706609177,0,2,18,13175646093,3,2927496575880,23,4,1,3967866889367,0,2,19,-10096641120760,7,3903328767840,27,4,1,17567528123,0,2,19,5704556324216,11,3903328767840,31,5,1,2541727808313,0,3,27,-12620801400950,23,7130695405270,15,4879160959800])) ++ (([39,4,1,2410755037076,0,1,7,10131776177004,47,5,1,984615956022,0,2,39,7130695405270,15,12664720221255,55,5,1,1434922845116,0,2,39,4879160959800,23,12664720221255,63,6,1,8783764062,0,3,55,8556834486324,47,5854993151760,31,15197664265506,69,3,1,5630019973832,0,1,5,-2441317537926] ++ [71,4,1,5757471593969,0,2,69,-509806480548,7,-3255090050568,77,4,1,4203880892778,0,2,69,5704556324216,13,-3255090050568,79,5,1,4331332512915,0,3,77,-637258100685,71,7130695405270,15,-4068862563210,87,5,1,4781639402009,0,2,71,4879160959800,23,-4068862563210,95,6,1,3355500320955,0,3]) ++ ([87,8556834486324,79,5854993151760,31,-4882635075852,103,5,1,3224527549718,0,2,71,12664720221255,39,-4068862563210,111,6,1,1798388468664,0,3,103,8556834486324,79,15197664265506,47,-4882635075852,119,6,1,2248695357758,0,3,103,5854993151760,87,15197664265506,55,-4882635075852,127,7,1,822556276704,0,4,119,9982973567378] ++ [111,6830825343720,95,17730608309757,63,-5696407588494,207,6,1,3508776236211,0,1,79,4935337660224,223,7,1,2532944044251,0,2,207,6830825343720,95,5757893936928,239,7,1,975832191960,0,2,207,17730608309757,111,5757893936928,255,8,1,0,0,3,239,7806657535680,223,20263552354008,127,6580450213632])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,207,223,239,255],33,255,-18418740831598,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2362400814115,0,10036314694514,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,2358008932084,0,10031922812483,[(0, 4391882031)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,207,223,239,255]⟩] [⟨2,2423930683168,0,11130301843923,[(0, -61529869053)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2419538801137,0,11642651500696,[(2, 8783764062),(1, -123059738106)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4816247461190,0,23172366760767,[(1, -4916477058212)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4943699081327,0,24001507359172,[(5, -382354860411),(3, -7572480840570)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,931869851030,0,7179644650375,[(1, 2852278162108)],[9,11,13,15,27,31,47,63,77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,993399720083,0,7364234257534,[(9, -184589607159),(3, 4278417243162)],[11,15,27,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3390108380136,0,18893949517605,[(9, -7374715587318),(5, 4278417243162)],[13,15,31,47,63,77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,3517560000273,0,19403755998153,[(13, -509806480548),(11, -10096641120760),(7, 5704556324216)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,1448098491208,0,9178637460003,[(2, 1951664383920)],[18,19,23,27,31,55,63,87,95,119,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨11,1443706609177,0,9165461813910,[(18, 13175646093),(3, 2927496575880)],[19,23,27,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,3967866889367,0,22105597332717,[(19, -10096641120760),(7, 3903328767840)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,17567528123,0,3460905489694,[(19, 5704556324216),(11, 3903328767840)],[27,31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,2541727808313,0,16081706890644,[(27, -12620801400950),(23, 7130695405270),(15, 4879160959800)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,2410755037076,0,13869731182168,[(7, 10131776177004)],[39,47,55,63,103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,984615956022,0,6739035776898,[(39, 7130695405270),(15, 12664720221255)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,1434922845116,0,9440877111462,[(39, 4879160959800),(23, 12664720221255)],[55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,8783764062,0,884042625138,[(55, 8556834486324),(47, 5854993151760),(31, 15197664265506)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨19,5630019973832,0,33676238046389,[(5, -2441317537926)],[69,71,77,79,87,95,103,111,119,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,5757471593969,0,34632830264931,[(69, -509806480548),(7, -3255090050568)],[71,79,87,95,103,111,119,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨21,4203880892778,0,27971681722173,[(69, 5704556324216),(13, -3255090050568)],[77,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,4331332512915,0,28608939822858,[(77, -637258100685),(71, 7130695405270),(15, -4068862563210)],[79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,4781639402009,0,31761088046516,[(71, 4879160959800),(23, -4068862563210)],[87,95,119,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3355500320955,0,24311058523389,[(87, 8556834486324),(79, 5854993151760),(31, -4882635075852)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,3224527549718,0,21968110043676,[(71, 12664720221255),(39, -4068862563210)],[103,111,119,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1798388468664,0,13411275557352,[(103, 8556834486324),(79, 15197664265506),(47, -4882635075852)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,2248695357758,0,16563423781010,[(103, 5854993151760),(87, 15197664265506),(55, -4882635075852)],[119,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,822556276704,0,6580450213632,[(119, 9982973567378),(111, 6830825343720),(95, 17730608309757),(63, -5696407588494)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨29,3508776236211,0,25537265845437,[(79, 4935337660224)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,2532944044251,0,20263552354008,[(207, 6830825343720),(95, 5757893936928)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,975832191960,0,7806657535680,[(207, 17730608309757),(111, 5757893936928)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨32,0,0,0,[(239, 7806657535680),(223, 20263552354008),(127, 6580450213632)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,207,223,239]⟩
def initial : Sparse.Cells := [(32, 252, 846353784281888),(31, 48, -179136722023900),(30, 60, -848251636083537),(29, 15, -288641871293133),(28, 144, -664375391326803),(27, 26, -325805107842270),(26, 33, -346464475295746),(25, 7, -118933674798739),(24, 45, -921177372107964),(23, 10, -258927098267101),(22, 15, -362671936196493),(21, 3, -68566962462019),(20, 4, -111914258351549),(19, 1, -25772143545705),(18, 40, -125924055574716),(17, 9, -96962213811142),(16, 11, -99012683853000),(15, 3, -45471709642580),(14, 20, -375318878266970),(13, 6, -63044399399528),(12, 6, -142116308375492),(11, 3, -47669333143140),(10, 1, -16528606316731),(9, 8, -176250822196270),(8, 2, -41989195139394),(7, 3, -44198721532556),(6, 1, -15562070787459),(5, 3, -75867038173592),(4, 1, -23330826007779),(3, 2, -37008895624262),(2, 1, -18480270700651),(1, 1, -18414348949567),(0, 1, -18418740831598)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,31,[]⟩,⟨3,20,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,21,[]⟩,⟨11,11,[]⟩,⟨13,5,[]⟩]
def batchB007 : List Choice := [⟨15,4,[]⟩,⟨18,15,[]⟩,⟨19,11,[]⟩,⟨23,4,[]⟩,⟨27,6,[]⟩,⟨31,2,[]⟩,⟨39,4,[]⟩,⟨47,4,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R01992

namespace NOTTKernel.R01992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01992

namespace NOTTKernel.R01992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01992

namespace NOTTKernel.R01992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01992

namespace NOTTKernel.R01992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01992

namespace NOTTKernel.R01992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01992

namespace NOTTKernel.R01992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R01992

namespace NOTTKernel.R01992
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,5,79],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01992
