import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00405
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,1,7,25],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018668515284,[],[[56097299689600000,4,1,2],[24821217249160000,7,2,3],[34339516097620000,7,3,4],[916689894180000000,1,5],[19129484959480000000,1,6],[1523670044569000000000,5,4,6],[26669307550000000,1,0],[26669307550000000,1,1],[26669307550000000,1,2],[26669307550000000,1,3],[26669307550000000,1,4]]⟩
def wire : List Int := (([7,3,-14535970058779,27,0,0,0,2058790973312,0,0,1,1,1,5091072948636,0,1,0,-3032281975324,2,1,1,1454312211487,0,1,0,604478761825,3,2,1,4486594186811,0,2,2,-6064563950648,1,1208957523650,5,2,1,2509487100960,0,1,1,5163171695352,7,3,1,1905008339135] ++ ([0,2,5,1813436285475,3,7744757543028,9,2,1,3283067460429,0,1,1,3616010976414,11,3,1,2678588698604,0,2,9,1813436285475,3,5424016464621,13,3,1,701481612753,0,2,9,7744757543028,5,5424016464621,15,4,1,97002850928,0,3,13,2417915047300,11,10326343390704,7,7232021952828,17,2] ++ [1,5475017538505,0,1,1,-767889179738,19,3,1,4870538776680,0,2,17,1813436285475,3,-1151833769607,21,3,1,2893431690829,0,2,17,7744757543028,5,-1151833769607,23,4,1,2288952929004,0,3,21,2417915047300,19,10326343390704,7,-1535778359476,25,3,1,3667012050298,0,2,17,5424016464621,9,-1151833769607])) ++ ([27,4,1,3062533288473,0,3,25,2417915047300,19,7232021952828,11,-1535778359476,29,4,1,1085426202622,0,3,25,10326343390704,21,7232021952828,13,-1535778359476,31,5,1,480947440797,0,4,29,3022393809125,27,12907929238380,23,9040027441035,15,-1919722949345,39,4,1,1813339349717,0,1,7,366675957672,47,5] ++ ([1,5333861510,0,2,39,9040027441035,15,458344947090,55,5,1,2197283939586,0,2,39,-1919722949345,23,458344947090,63,6,1,389278451379,0,3,55,10848032929242,47,-2303667539214,31,550013936508,89,4,1,3277733598919,0,1,25,1557113805516,91,5,1,2673254837094,0,2,89,3022393809125,27,1946392256895] ++ [93,5,1,696147751243,0,2,89,12907929238380,29,1946392256895,95,6,1,91668989418,0,3,93,3626872570950,91,15489515086056,31,2335670708274,127,7,1,0,0,2,95,641682925926,63,2724949159653])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,39,47,55,63,89,91,93,95,127],27,127,-14535970058779,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2058790973312,0,10396320874562,[],[0,1,2,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,39,47,55,63,89,91,93,95,127]⟩] (HAppend.hAppend [⟨1,5091072948636,0,13884729774802,[(0, -3032281975324)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,39,47,55,63,89,91,93,95,127]⟩] [⟨2,1454312211487,0,9791842112737,[(0, 604478761825)],[2,3,7,11,15,19,23,27,31,39,47,55,63,91,95,127]⟩])) (HAppend.hAppend [⟨3,4486594186811,0,15856406063385,[(2, -6064563950648),(1, 1208957523650)],[3,7,11,15,19,23,27,31,39,47,55,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2509487100960,0,8721558079450,[(1, 5163171695352)],[5,7,13,15,21,23,29,31,39,47,55,63,93,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1905008339135,0,8111648520357,[(5, 1813436285475),(3, 7744757543028)],[7,15,23,31,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3283067460429,0,11042299157857,[(1, 3616010976414)],[9,11,13,15,25,27,29,31,47,63,89,91,93,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2678588698604,0,11205969958233,[(9, 1813436285475),(3, 5424016464621)],[11,15,27,31,47,63,91,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,701481612753,0,3297541614829,[(9, 7744757543028),(5, 5424016464621)],[13,15,29,31,47,63,93,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,97002850928,0,879626567529,[(13, 2417915047300),(11, 10326343390704),(7, 7232021952828)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,5475017538505,0,20976526939181,[(1, -767889179738)],[17,19,21,23,25,27,29,31,55,63,89,91,93,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,4870538776680,0,22343724465939,[(17, 1813436285475),(3, -1151833769607)],[19,23,27,31,55,63,91,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2893431690829,0,13231769396153,[(17, 7744757543028),(5, -1151833769607)],[21,23,29,31,55,63,93,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,2288952929004,0,12017381075235,[(21, 2417915047300),(19, 10326343390704),(7, -1535778359476)],[23,31,55,63,95,127]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3667012050298,0,16326090834029,[(17, 5424016464621),(9, -1151833769607)],[25,27,29,31,63,89,91,93,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,3062533288473,0,15885282872580,[(25, 2417915047300),(19, 7232021952828),(11, -1535778359476)],[27,31,63,91,95,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,1085426202622,0,5999747443325,[(25, 10326343390704),(21, 7232021952828),(13, -1535778359476)],[29,31,63,93,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,480947440797,0,2977353634200,[(29, 3022393809125),(27, 12907929238380),(23, 9040027441035),(15, -1919722949345)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,1813339349717,0,9461309061474,[(7, 366675957672)],[39,47,55,63,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,5333861510,0,421281620439,[(39, 9040027441035),(15, 458344947090)],[47,63,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,2197283939586,0,13572982088895,[(39, -1919722949345),(23, 458344947090)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,389278451379,0,2724949159653,[(55, 10848032929242),(47, -2303667539214),(31, 550013936508)],[63,127]⟩])) (HAppend.hAppend (List.replicate 25 (default : Site)) (HAppend.hAppend [⟨22,3277733598919,0,17176484735256,[(25, 1557113805516)],[89,91,93,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,2673254837094,0,16131198011982,[(89, 3022393809125),(27, 1946392256895)],[91,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨24,696147751243,0,4268555496876,[(89, 12907929238380),(29, 1946392256895)],[93,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,91668989418,0,641682925926,[(93, 3626872570950),(91, 15489515086056),(31, 2335670708274)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(95, 641682925926),(63, 2724949159653)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,39,47,55,63,89,91,93,95]⟩
def initial : Sparse.Cells := [(26, 100, 161207371573770),(25, 48, 72830777390792),(24, 8, -20715630723720),(23, 10, -102205528820596),(22, 2, -24901971965484),(21, 52, -84121542563426),(20, 11, -112029833665371),(19, 11, -24351830542331),(18, 3, -30357450852259),(17, 30, -58228315741272),(16, 6, -33307870776366),(15, 8, -98919482528522),(14, 2, -28016199576516),(13, 8, -79579973541797),(12, 2, -24148297779171),(11, 3, -55181722225635),(10, 1, -18336141213841),(9, 8, -24781221589897),(8, 2, -13188547388791),(7, 3, -37646121601027),(6, 1, -13952241057689),(5, 3, -31457478725275),(4, 1, -12405080338751),(3, 2, -36355349758055),(2, 1, -13931491296954),(1, 1, -17568252034103),(0, 1, -14535970058779)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,4,[]⟩,⟨2,9,[]⟩,⟨3,8,[]⟩,⟨5,16,[]⟩,⟨7,6,[]⟩,⟨9,12,[]⟩,⟨11,5,[]⟩,⟨13,13,[]⟩,⟨15,4,[]⟩,⟨17,0,[]⟩,⟨19,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨25,0,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩]
def batchB017 : List Choice := [⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨89,0,[]⟩,⟨91,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB017)⟩
end NOTTKernel.R00405

namespace NOTTKernel.R00405
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00405

namespace NOTTKernel.R00405
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00405

namespace NOTTKernel.R00405
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00405

namespace NOTTKernel.R00405
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00405

namespace NOTTKernel.R00405
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00405

namespace NOTTKernel.R00405
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB017)
end NOTTKernel.R00405

namespace NOTTKernel.R00405
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,1,7,25],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00405
