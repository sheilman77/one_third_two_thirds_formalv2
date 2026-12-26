import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07909
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028639244976,[],[[20783290648210000,7,4,5],[29264313043180000,7,5,6],[24367426659980000,7,6,7],[127924848243150000000,25,7,20,173],[35799056220000000,1,0],[35799056220000000,1,1],[35799056220000000,1,2],[35799056220000000,1,3],[35799056220000000,1,4],[35799056220000000,1,5],[35799056220000000,1,6],[35799056220000000,1,7]]⟩
def wire : List Int := (([8,1,-19312114498170,23,0,0,0,2587136209836,0,0,1,1,1,2583556304214,0,1,0,3579905622,2,1,1,2583556304214,0,1,0,3579905622,3,2,1,2579976398592,0,2,2,7159811244,1,7159811244,5,2,1,2579976398592,0,1,1,7159811244,7,3,1,3182048882604] ++ [0,2,5,-1806217452036,3,-1806217452036,15,4,1,4422402166733,0,1,7,-4961413136516,31,5,1,1823924507229,0,1,15,12992388297520,47,5,1,2843355520926,0,1,15,7895233229035,63,6,1,244877861422,0,2,47,15590865957024,31,9474279874842,79,5,1,4302858509798,0,1,15,597718284675]) ++ ([95,6,1,1704380850294,0,2,79,15590865957024,31,717261941610,111,6,1,2723811863991,0,2,79,9474279874842,47,717261941610,127,7,1,125334204487,0,3,111,18189343616528,95,11053326520649,63,836805598545,135,4,1,3056714678117,0,1,7,501336817948,143,5,1,4297067962246,0,2,135,-6201766420645] ++ ([15,626671022435,159,6,1,1698590302742,0,2,143,15590865957024,31,752005226922,175,6,1,2718021316439,0,2,143,9474279874842,47,752005226922,191,7,1,119543656935,0,3,175,18189343616528,159,11053326520649,63,877339431409,207,6,1,4177524305311,0,2,143,717261941610,79,752005226922,223,7,1,1579046645807] ++ [0,3,207,18189343616528,159,836805598545,95,877339431409,239,7,1,2598477659504,0,3,207,11053326520649,175,836805598545,111,877339431409,255,8,1,0,0,4,239,20787821276032,223,12632373166456,191,956349255480,127,1002673635896])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,135,143,159,175,191,207,223,239,255],23,255,-19312114498170,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2587136209836,0,17543465987565,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,135,143,159,175,191,207,223,239,255]⟩] [⟨1,2583556304214,0,17539886081943,[(0, 3579905622)],[1,3,5,7,15,31,47,63,79,95,111,127,135,143,159,175,191,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,2583556304214,0,17539886081943,[(0, 3579905622)],[2,3,7,15,31,47,63,79,95,111,127,135,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend [⟨3,2579976398592,0,17532726270699,[(2, 7159811244),(1, 7159811244)],[3,7,15,31,47,63,79,95,111,127,135,143,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2579976398592,0,17532726270699,[(1, 7159811244)],[5,7,15,31,47,63,79,95,111,127,135,143,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3182048882604,0,19338943722735,[(5, -1806217452036),(3, -1806217452036)],[7,15,31,47,63,79,95,111,127,135,143,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4422402166733,0,24300356859251,[(7, -4961413136516)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,1823924507229,0,11307968561731,[(15, 12992388297520)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,2843355520926,0,17424554643913,[(15, 7895233229035)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,244877861422,0,1833688686889,[(47, 15590865957024),(31, 9474279874842)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4302858509798,0,27646866113569,[(15, 597718284675)],[79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,1704380850294,0,12056000156545,[(79, 15590865957024),(31, 717261941610)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,2723811863991,0,19192017252424,[(79, 9474279874842),(47, 717261941610)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,125334204487,0,1002673635896,[(111, 18189343616528),(95, 11053326520649),(63, 836805598545)],[127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,3056714678117,0,21398775312508,[(7, 501336817948)],[135,143,159,175,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,4297067962246,0,27600541733153,[(135, -6201766420645),(15, 626671022435)],[143,159,175,191,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,1698590302742,0,12009675776129,[(143, 15590865957024),(31, 752005226922)],[159,191,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,2718021316439,0,19145692872008,[(143, 9474279874842),(47, 752005226922)],[175,191,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,119543656935,0,956349255480,[(175, 18189343616528),(159, 11053326520649),(63, 877339431409)],[191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,4177524305311,0,30821716782984,[(143, 717261941610),(79, 752005226922)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,1579046645807,0,12632373166456,[(207, 18189343616528),(159, 836805598545),(95, 877339431409)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,2598477659504,0,20787821276032,[(207, 11053326520649),(175, 836805598545),(111, 877339431409)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(239, 20787821276032),(223, 12632373166456),(191, 956349255480),(127, 1002673635896)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,79,95,111,127,135,143,159,175,191,207,223,239]⟩
def initial : Sparse.Cells := [(22, 90, 251601997595742),(21, 24, -366861359085960),(20, 24, -217005000072501),(19, 9, -226605342475491),(18, 24, -2458060708317),(17, 9, -152170690043019),(16, 9, -100179708344472),(15, 6, -156751068550374),(14, 3, -61818766246176),(13, 18, -5158756734840),(12, 6, -100360552228650),(11, 6, -66719328776649),(10, 3, -76413861255543),(9, 6, -18555730143873),(8, 3, -54521316422463),(7, 3, -39229851217008),(6, 3, -78207016109568),(5, 3, -63322776700020),(4, 1, -19301374781304),(3, 2, -38602749562608),(2, 1, -19308534592548),(1, 1, -19308534592548),(0, 1, -19312114498170)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,2,[1]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07909

namespace NOTTKernel.R07909
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07909

namespace NOTTKernel.R07909
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07909

namespace NOTTKernel.R07909
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07909

namespace NOTTKernel.R07909
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07909

namespace NOTTKernel.R07909
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07909

namespace NOTTKernel.R07909
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07909
