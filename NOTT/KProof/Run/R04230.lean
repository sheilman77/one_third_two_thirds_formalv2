import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,5,111],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10072985714023,[],[[35898661703160000,7,4,5],[330629268390100000,4,5,6],[18456532414620000000,1,7],[1267311118573000000000,5,6,7],[91232142530000000,1,0],[91232142530000000,1,1],[91232142530000000,1,2],[91232142530000000,1,3],[91232142530000000,1,4],[91232142530000000,1,5],[91232142530000000,1,6]]⟩
def wire : List Int := (([8,2,-15135836209520,30,0,0,0,1909515741230,0,0,1,1,0,1900392526977,0,1,0,9123214253,2,1,1,1900392526977,0,1,0,9123214253,3,2,1,3024228656745,0,2,2,-2247672259536,1,-2247672259536,5,2,1,3399278538685,0,1,1,-2997772023416,7,3,1,4523114668453] ++ ([0,2,5,-3371508389304,3,-4496658035124,9,2,1,1891269312724,0,1,1,18246428506,11,3,1,3015105442492,0,2,9,-3371508389304,3,27369642759,13,3,1,3390155324432,0,2,9,-4496658035124,5,27369642759,15,4,1,4513991454200,0,3,13,-4495344519072,11,-5995544046832,7,36492857012,23,4] ++ [1,31864047252,0,1,7,17965002484804,31,5,1,22740832999,0,2,23,45616071265,15,22456253106005,35,3,1,3057980821520,0,1,3,-101256494325,39,4,1,4556866833228,0,2,35,-5995544046832,7,-135008659100,43,4,1,3048857607267,0,2,35,36492857012,11,-135008659100,47,5,1,4547743618975])) ++ (([0,3,43,-7494430058540,39,45616071265,15,-168760823875,55,5,1,65616212027,0,2,39,22456253106005,23,-168760823875,63,6,1,56492997774,0,3,55,54739285518,47,26947503727206,31,-202512988650,69,3,1,3921127663800,0,1,5,-1565547375345,71,4,1,5044963793568,0,2,69,-4495344519072,7,-2087396500460] ++ [77,4,1,3912004449547,0,2,69,36492857012,13,-2087396500460,79,5,1,5035840579315,0,3,77,-5619180648840,71,45616071265,15,-2609245625575,87,5,1,553713172367,0,2,71,22456253106005,23,-2609245625575,95,6,1,544589958114,0,3,87,54739285518,79,26947503727206,31,-3131094750690,103,5,1,5078715958343]) ++ ([0,2,71,-168760823875,39,-2609245625575,111,6,1,5069592744090,0,3,103,54739285518,79,-202512988650,47,-3131094750690,119,6,1,587465337142,0,3,103,26947503727206,87,-202512988650,55,-3131094750690,127,7,1,578342122889,0,4,119,63862499771,111,31438754348407,95,-236265153425,63,-3652943875805,239,7,1,4491250621201] ++ [0,1,111,4048394860223,255,8,1,0,0,2,239,35930004969608,127,4626736983112])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,239,255],30,255,-15135836209520,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1909515741230,0,12046691594319,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend [⟨1,1900392526977,0,12037568380066,[(0, 9123214253)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,239,255]⟩] [⟨2,1900392526977,0,12037568380066,[(0, 9123214253)],[2,3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3024228656745,0,14285240639602,[(2, -2247672259536),(1, -2247672259536)],[3,7,11,15,23,31,35,39,43,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3399278538685,0,15410390285422,[(1, -2997772023416)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4523114668453,0,18781898674726,[(5, -3371508389304),(3, -4496658035124)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1891269312724,0,13860480788526,[(1, 18246428506)],[9,11,13,15,31,43,47,63,77,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3015105442492,0,17231989177830,[(9, -3371508389304),(3, 27369642759)],[11,15,31,43,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3390155324432,0,18732188705590,[(9, -4496658035124),(5, 27369642759)],[13,15,31,47,63,77,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4513991454200,0,23227533224662,[(13, -4495344519072),(11, -5995544046832),(7, 36492857012)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,31864047252,0,816896189922,[(7, 17965002484804)],[23,31,55,63,87,95,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,22740832999,0,771280118657,[(23, 45616071265),(15, 22456253106005)],[31,63,95,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,3057980821520,0,17489241451998,[(3, -101256494325)],[35,39,43,47,55,63,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,4556866833228,0,23484785498830,[(35, -5995544046832),(7, -135008659100)],[39,47,55,63,103,111,119,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,3048857607267,0,20426866775973,[(35, 36492857012),(11, -135008659100)],[43,47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4547743618975,0,27921296834513,[(43, -7494430058540),(39, 45616071265),(15, -168760823875)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,65616212027,0,1028532392825,[(39, 22456253106005),(23, -168760823875)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,56492997774,0,973793107307,[(55, 54739285518),(47, 26947503727206),(31, -202512988650)],[63,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨18,3921127663800,0,22406119702138,[(5, -1565547375345)],[69,71,77,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5044963793568,0,26901464221210,[(69, -4495344519072),(7, -2087396500460)],[71,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,3912004449547,0,25718794908053,[(69, 36492857012),(13, -2087396500460)],[77,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,5035840579315,0,31337975556893,[(77, -5619180648840),(71, 45616071265),(15, -2609245625575)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,553713172367,0,4445211115205,[(71, 22456253106005),(23, -2609245625575)],[87,95,119,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,544589958114,0,4390471829687,[(87, 54739285518),(79, 26947503727206),(31, -3131094750690)],[95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,5078715958343,0,31638103210089,[(71, -168760823875),(39, -2609245625575)],[103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,5069592744090,0,36065491331519,[(103, 54739285518),(79, -202512988650),(47, -3131094750690)],[111,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,587465337142,0,4690599482883,[(103, 26947503727206),(87, -202512988650),(55, -3131094750690)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,578342122889,0,4626736983112,[(119, 63862499771),(111, 31438754348407),(95, -236265153425),(63, -3652943875805)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨28,4491250621201,0,35930004969608,[(111, 4048394860223)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 35930004969608),(127, 4626736983112)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,69,71,77,79,87,95,103,111,119,127,239]⟩
def initial : Sparse.Cells := [(29, 178, 1268480817146972),(28, 42, -911231121142960),(27, 136, 41415499863164),(26, 24, -43116221184518),(25, 42, -1081263705272326),(24, 9, -221992395382757),(23, 33, -47163553301863),(22, 7, -25031443388455),(21, 15, -377747430337533),(20, 3, -61530572515745),(19, 4, -95685646402321),(18, 1, -19690032394028),(17, 37, 33954270462083),(16, 8, -12153567032090),(15, 18, -422619132779528),(14, 5, -88457329941685),(13, 5, -112585477557061),(12, 2, -34951283498256),(11, 11, -14538368225001),(10, 3, -11343072533429),(9, 8, -182982168753407),(8, 2, -37702239977809),(7, 3, -53174006180153),(6, 1, -15108466566761),(5, 3, -65238079987841),(4, 1, -18124485018683),(3, 2, -34748770509606),(2, 1, -15126712995267),(1, 1, -15126712995267),(0, 1, -15135836209520)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,11,[]⟩,⟨3,6,[]⟩,⟨5,6,[]⟩,⟨7,9,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,20,[]⟩,⟨31,3,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,3,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R04230

namespace NOTTKernel.R04230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04230

namespace NOTTKernel.R04230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04230

namespace NOTTKernel.R04230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04230

namespace NOTTKernel.R04230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04230

namespace NOTTKernel.R04230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R04230

namespace NOTTKernel.R04230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,5,111],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04230
