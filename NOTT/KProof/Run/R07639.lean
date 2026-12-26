import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,3,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010346655732,[],[[221821850238900000,0,4,5],[21970074614720000,7,3,4],[18716722639130000,7,4,5],[18510946379680000,7,5,6],[186200713425800000,6,6],[14780936760000000,1,0],[14780936760000000,1,1],[14780936760000000,1,2],[14780936760000000,1,3],[14780936760000000,1,4],[14780936760000000,1,5],[14780936760000000,1,6]]⟩
def wire : List Int := (([7,3,-15429629195997,26,0,0,0,1872353789986,0,0,1,1,1,2504131932063,0,1,0,-631778142077,2,1,1,1870875696310,0,1,0,1478093676,3,2,1,2967857979583,0,2,2,-2193964566546,1,-927452095040,5,2,1,2502653838387,0,1,1,2956187352,7,3,1,3512446090456] ++ ([0,2,5,-3029376756207,3,-1633764332619,15,4,1,767894330760,0,1,7,10978207038784,23,4,1,3371099053144,0,1,7,565388149248,31,5,1,626547293448,0,2,23,13722758798480,15,706735186560,35,3,1,2526867939586,0,1,3,3541188622380,39,4,1,3071456050459,0,2,35,-2178352443492] ++ [7,3982178662377,47,5,1,326904290763,0,2,39,13722758798480,15,4423168702374,55,5,1,2930109013147,0,2,39,706735186560,23,2204950199985,63,6,1,185557253451,0,3,55,16467310558176,47,848082223872,31,2645940239982,65,2,1,2318574678612,0,1,1,371114506902,67,3,1,2782300726132,0,2])) ++ ([65,-1391178142560,3,556671760353,69,3,1,2317096584936,0,2,65,4434281028,5,556671760353,71,4,1,3326888837005,0,3,69,-4039169008276,67,-2178352443492,7,742229013804,79,5,1,582337077309,0,2,71,13722758798480,15,927786267255,87,5,1,3185541799693,0,2,71,706735186560,23,927786267255,95,6] ++ ([1,440990039997,0,3,87,16467310558176,79,848082223872,31,1113343520706,99,4,1,2341310686135,0,2,67,3982178662377,35,742229013804,103,5,1,2885898797008,0,3,99,-2722940554365,71,4423168702374,39,927786267255,111,6,1,141347037312,0,3,103,16467310558176,79,4864158742371,47,1113343520706,119,6,1,2744551759696] ++ [0,3,103,848082223872,87,2645940239982,55,1113343520706,127,7,1,0,0,4,119,19211862317872,111,989429261184,95,3086930279979,63,1298900774157])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,35,39,47,55,63,65,67,69,71,79,87,95,99,103,111,119,127],26,127,-15429629195997,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1872353789986,0,11803532433994,[],[0,1,2,3,5,7,15,23,31,35,39,47,55,63,65,67,69,71,79,87,95,99,103,111,119,127]⟩] (HAppend.hAppend [⟨1,2504131932063,0,12603362670628,[(0, -631778142077)],[1,3,5,7,15,23,31,35,39,47,55,63,65,67,69,71,79,87,95,99,103,111,119,127]⟩] [⟨2,1870875696310,0,11802054340318,[(0, 1478093676)],[2,3,7,15,23,31,35,39,47,55,63,67,71,79,87,95,99,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,2967857979583,0,13996018906864,[(2, -2193964566546),(1, -927452095040)],[3,7,15,23,31,35,39,47,55,63,67,71,79,87,95,99,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2502653838387,0,12600406483276,[(1, 2956187352)],[5,7,15,23,31,39,47,55,63,69,71,79,87,95,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3512446090456,0,15629783239483,[(5, -3029376756207),(3, -1633764332619)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,767894330760,0,4651576200699,[(7, 10978207038784)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,3371099053144,0,17667599812619,[(7, 565388149248)],[23,31,55,63,87,95,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,626547293448,0,3944841014139,[(23, 13722758798480),(15, 706735186560)],[31,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨9,2526867939586,0,13647179136878,[(3, 3541188622380)],[35,39,47,55,63,99,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,3071456050459,0,15825531580370,[(35, -2178352443492),(7, 3982178662377)],[39,47,55,63,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,326904290763,0,2102772781890,[(39, 13722758798480),(15, 4423168702374)],[47,63,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,2930109013147,0,17766211332333,[(39, 706735186560),(23, 2204950199985)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,185557253451,0,1298900774157,[(55, 16467310558176),(47, 848082223872),(31, 2645940239982)],[63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,2318574678612,0,13623036575083,[(1, 371114506902)],[65,67,69,71,79,87,95,99,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,2782300726132,0,15479418858839,[(65, -1391178142560),(3, 556671760353)],[67,71,79,87,95,99,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,2317096584936,0,13618602294055,[(65, 4434281028),(5, 556671760353)],[69,71,79,87,95,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,3326888837005,0,17657771302331,[(69, -4039169008276),(67, -2178352443492),(7, 742229013804)],[71,79,87,95,103,111,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,582337077309,0,3935012503851,[(71, 13722758798480),(15, 927786267255)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,3185541799693,0,19554240838155,[(71, 706735186560),(23, 927786267255)],[87,95,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,440990039997,0,3086930279979,[(87, 16467310558176),(79, 848082223872),(31, 1113343520706)],[95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,2341310686135,0,14733799264995,[(67, 3982178662377),(35, 742229013804)],[99,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,2885898797008,0,17456739819360,[(99, -2722940554365),(71, 4423168702374),(39, 927786267255)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,141347037312,0,989429261184,[(103, 16467310558176),(79, 4864158742371),(47, 1113343520706)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,2744551759696,0,19211862317872,[(103, 848082223872),(87, 2645940239982),(55, 1113343520706)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 19211862317872),(111, 989429261184),(95, 3086930279979),(63, 1298900774157)],[127]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,35,39,47,55,63,65,67,69,71,79,87,95,99,103,111,119]⟩
def initial : Sparse.Cells := [(25, 124, 218258633503185),(24, 37, -532993882817721),(23, 37, 10892506525373),(22, 18, -266292007120553),(21, 5, -64676706397489),(20, 28, -99402783353234),(19, 11, -197952707407443),(18, 11, -62586061843475),(17, 8, -151119780475284),(16, 2, -31187637940513),(15, 3, -50579102555007),(14, 1, -15690292831172),(13, 22, -22694860147171),(12, 8, -122026739124871),(11, 8, -19053508889496),(10, 5, -76905098431222),(9, 2, -27528597857221),(8, 6, -36013395829080),(7, 3, -55270167226404),(6, 3, -24031710557796),(5, 3, -56966331674148),(4, 1, -16058451150722),(3, 2, -34610975101981),(2, 1, -15428151102321),(1, 1, -16061407338074),(0, 1, -15429629195997)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,5,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨15,24,[1,3,8,11,13,14,17,23]⟩,⟨23,2,[]⟩,⟨31,2,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,2,[]⟩,⟨87,0,[]⟩,⟨95,1,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07639

namespace NOTTKernel.R07639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07639

namespace NOTTKernel.R07639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07639

namespace NOTTKernel.R07639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07639

namespace NOTTKernel.R07639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07639

namespace NOTTKernel.R07639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07639

namespace NOTTKernel.R07639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,3,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07639
