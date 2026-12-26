import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1222224523255152034578494,[],[[24613197725216480585942200000,4,1,2],[2183958573455401414264200000,4,3,4],[4616575190323202367210910000,7,4,5],[399339744178500000,24,5,1214711769170000,7714446721778647],[12521256808586724297490000000,1,0],[12521256808586724297490000000,1,1],[12521256808586724297490000000,1,2],[12521256808586724297490000000,1,3],[12521256808586724297490000000,1,4],[12521256808586724297490000000,1,5]]⟩
def wire : List Int := (([6,0,-21954634575675,28,0,0,1,5147384271763,0,0,1,1,1,5297676749107,0,1,0,-150292477344,2,1,1,2963306389170,0,1,0,2184077882593,3,2,1,3113598866514,0,2,2,-300584954688,1,4368155765186,5,2,1,7179204295556,0,1,1,-3763055092898,7,3,1,4995126412963] ++ ([0,2,5,6552233647779,3,-5644582639347,9,2,1,5094487532675,0,1,1,406378432864,11,3,1,2910409650082,0,2,9,6552233647779,3,609567649296,13,3,1,6976015079124,0,2,9,-5644582639347,5,609567649296,15,4,1,4791937196531,0,3,13,8736311530372,11,-7526110185796,7,812756865728,21,3] ++ [1,2590420591284,0,1,5,13766351112816,23,4,1,406342708691,0,2,21,8736311530372,7,18355134817088,29,4,1,2387231374852,0,2,21,812756865728,13,18355134817088,31,5,1,203153492259,0,3,29,10920389412965,23,1015946082160,15,22943918521360,32,1,1,4944230779504,0,1,0,203153492259,33,2])) ++ (([1,5094523256848,0,2,32,-300584954688,1,406306984518,34,2,1,2760152896911,0,2,32,4368155765186,2,406306984518,35,3,1,2910445374255,0,3,34,-450877432032,33,6552233647779,3,609460476777,37,3,1,6976050803297,0,2,33,-5644582639347,5,609460476777,39,4,1,4791972920704,0,3,37,8736311530372] ++ [35,-7526110185796,7,812613969036,41,3,1,4891334040416,0,2,33,609567649296,9,609460476777,43,4,1,2707256157823,0,3,41,8736311530372,35,812756865728,11,812613969036,45,4,1,6772861586865,0,3,41,-7526110185796,37,812756865728,13,812613969036,47,5,1,4588783704272,0,4,45,10920389412965,43,-9407637732245]) ++ ([39,1015946082160,15,1015767461295,53,4,1,2387267099025,0,2,37,18355134817088,21,812613969036,55,5,1,203189216432,0,3,53,10920389412965,39,22943918521360,23,1015767461295,61,5,1,2184077882593,0,3,53,1015946082160,45,22943918521360,29,1015767461295,63,6,1,0,0,4,61,13104467295558,55,1219135298592] ++ [47,27532702225632,31,1218920953554])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,32,33,34,35,37,39,41,43,45,47,53,55,61,63],28,63,-21954634575675,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5147384271763,0,16828912141360,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,32,33,34,35,37,39,41,43,45,47,53,55,61,63]⟩] (HAppend.hAppend [⟨1,5297676749107,0,19313574978641,[(0, -150292477344)],[1,3,5,7,9,11,13,15,21,23,29,31,33,35,37,39,41,43,45,47,53,55,61,63]⟩] [⟨2,2963306389170,0,14644834258767,[(0, 2184077882593)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63]⟩])) (HAppend.hAppend [⟨3,3113598866514,0,14945419213455,[(2, -300584954688),(1, 4368155765186)],[3,7,11,15,23,31,35,39,43,47,55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,7179204295556,0,24737529678902,[(1, -3763055092898)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4995126412963,0,20590001852802,[(5, 6552233647779),(3, -5644582639347)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,5094487532675,0,23188962936897,[(1, 406378432864)],[9,11,13,15,29,31,41,43,45,47,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2910409650082,0,16636729289118,[(9, 6552233647779),(3, 609567649296)],[11,15,31,43,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,6976015079124,0,30494445183607,[(9, -5644582639347),(5, 609567649296)],[13,15,29,31,45,47,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4791937196531,0,24162839474914,[(13, 8736311530372),(11, -7526110185796),(7, 812756865728)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,2590420591284,0,10971178566086,[(5, 13766351112816)],[21,23,29,31,53,55,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,406342708691,0,2234867035714,[(21, 8736311530372),(7, 18355134817088)],[23,31,55,63]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,2387231374852,0,12139310366519,[(21, 812756865728),(13, 18355134817088)],[29,31,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,203153492259,0,1218920953554,[(29, 10920389412965),(23, 1015946082160),(15, 22943918521360)],[31,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,4944230779504,0,20554221967310,[(0, 203153492259)],[32,33,34,35,37,39,41,43,45,47,53,55,61,63]⟩] (HAppend.hAppend [⟨15,5094523256848,0,23189177281935,[(32, -300584954688),(1, 406306984518)],[33,35,37,39,41,43,45,47,53,55,61,63]⟩] [⟨16,2760152896911,0,16186066202124,[(32, 4368155765186),(2, 406306984518)],[34,35,39,43,47,55,63]⟩])) (HAppend.hAppend [⟨17,2910445374255,0,16636943634156,[(34, -450877432032),(33, 6552233647779),(3, 609460476777)],[35,39,43,47,55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,6976050803297,0,30494659528645,[(33, -5644582639347),(5, 609460476777)],[37,39,45,47,53,55,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,4791972920704,0,24163053819952,[(37, 8736311530372),(35, -7526110185796),(7, 812613969036)],[39,47,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨20,4891334040416,0,26861376023759,[(33, 609567649296),(9, 609460476777)],[41,43,45,47,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,2707256157823,0,18125064493387,[(41, 8736311530372),(35, 812756865728),(11, 812613969036)],[43,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨22,6772861586865,0,36048385816918,[(41, -7526110185796),(37, 812756865728),(13, 812613969036)],[45,47,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨23,4588783704272,0,27532702225632,[(45, 10920389412965),(43, -9407637732245),(39, 1015946082160),(15, 1015767461295)],[47,63]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨24,2387267099025,0,12139524711557,[(37, 18355134817088),(21, 812613969036)],[53,55,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨25,203189216432,0,1219135298592,[(53, 10920389412965),(39, 22943918521360),(23, 1015767461295)],[55,63]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨26,2184077882593,0,13104467295558,[(53, 1015946082160),(45, 22943918521360),(29, 1015767461295)],[61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,0,0,0,[(61, 13104467295558),(55, 1219135298592),(47, 27532702225632),(31, 1218920953554)],[63]⟩]))))))).toArray,[0,1,2,3,5,7,9,11,13,15,21,23,29,31,32,33,34,35,37,39,41,43,45,47,53,55,61]⟩
def initial : Sparse.Cells := [(27, 90, 400778415651240),(26, 15, -88075090857240),(25, 20, -268702745160),(24, 4, -36521985667240),(23, 40, -852485916187950),(22, 8, -215035389784085),(21, 12, -186716954552140),(20, 3, -63620638951391),(19, 12, -270105625067380),(18, 3, -80298373054439),(17, 6, -104884540683954),(16, 2, -36747575026794),(15, 2, -43750686106605),(14, 1, -21751481083416),(13, 15, 1066506707790),(12, 3, -27180150289320),(11, 4, -16712741763900),(10, 1, -12101631033101),(9, 8, -175416901977405),(8, 2, -52601545756123),(7, 3, -51735092609387),(6, 1, -21698548620155),(5, 3, -68412826712435),(4, 1, -25867982145917),(3, 2, -37807912935603),(2, 1, -19770556693082),(1, 1, -22104927053019),(0, 1, -21954634575675)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,2,[]⟩,⟨1,0,[]⟩,⟨2,4,[]⟩,⟨3,1,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,3,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨32,0,[]⟩,⟨33,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨41,0,[]⟩,⟨43,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00209

namespace NOTTKernel.R00209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00209

namespace NOTTKernel.R00209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00209

namespace NOTTKernel.R00209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00209

namespace NOTTKernel.R00209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00209

namespace NOTTKernel.R00209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00209

namespace NOTTKernel.R00209
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00209
