import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,2,59],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10068820826095,[],[[13526755612830000,7,4,5],[967962320311000000000,5,5,6],[3647324438717000,12,2,5],[201601883984450000000,25,6,20,157],[98315465850000000,1,0],[98315465850000000,1,1],[98315465850000000,1,2],[98315465850000000,1,3],[98315465850000000,1,4],[98315465850000000,1,5],[98315465850000000,1,6]]⟩
def wire : List Int := (([7,4,-23343920753617,25,0,0,0,4100858505783,0,0,1,1,1,4091026959198,0,1,0,9831546585,2,1,1,5395196790266,0,1,0,-1294338284483,3,2,1,5385365243681,0,2,2,19663093170,1,-2588676568966,5,2,1,433870973896,0,1,1,7314311970604,7,3,1,1728209258379] ++ ([0,2,5,-3883014853449,3,10971467955906,9,2,1,4081195412613,0,1,1,19663093170,11,3,1,5375533697096,0,2,9,-3883014853449,3,29494639755,13,3,1,424039427311,0,2,9,10971467955906,5,29494639755,15,4,1,1718377711794,0,3,13,-5177353137932,11,14628623941208,7,39326186340,19,3] ++ [1,3686650625057,0,1,3,5096143855872,23,4,1,29494639755,0,2,19,14628623941208,7,6794858474496,27,4,1,3676819078472,0,2,19,39326186340,11,6794858474496,31,5,1,19663093170,0,3,27,18285779926510,23,49157732925,15,8493573093120,34,2,1,8449440603059,0,1,2,-6108487625586,35,3])) ++ ([1,8439609056474,0,2,34,29494639755,3,-9162731438379,39,4,1,4782453071172,0,2,35,14628623941208,7,-12216975251172,43,4,1,8429777509889,0,2,35,39326186340,11,-12216975251172,47,5,1,4772621524587,0,3,43,18285779926510,39,49157732925,15,-15271219063965,51,4,1,6740894437850,0,2,35,6794858474496] ++ ([19,-12216975251172,55,5,1,3083738452548,0,3,51,18285779926510,39,8493573093120,23,-15271219063965,59,5,1,6731062891265,0,3,51,49157732925,43,8493573093120,27,-15271219063965,63,6,1,3073906905963,0,4,59,21942935911812,55,58989279510,47,10192287711744,31,-18325462876758,123,6,1,3657155985302,0,1,59,18443441435778] ++ [127,7,1,0,0,2,123,25600091897114,63,21517348341741])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,123,127],25,127,-23343920753617,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4100858505783,0,13477030336144,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,123,127]⟩] [⟨1,4091026959198,0,13467198789559,[(0, 9831546585)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,123,127]⟩]) (HAppend.hAppend [⟨2,5395196790266,0,21027032721480,[(0, -1294338284483)],[2,3,7,11,15,19,23,27,31,34,35,39,43,47,51,55,59,63,123,127]⟩] (HAppend.hAppend [⟨3,5385365243681,0,21007369628310,[(2, 19663093170),(1, -2588676568966)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,123,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,433870973896,0,6152886818955,[(1, 7314311970604)],[5,7,13,15,23,31,39,47,55,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1728209258379,0,10035901672404,[(5, -3883014853449),(3, 10971467955906)],[7,15,23,31,39,47,55,63,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,4081195412613,0,17479573376077,[(1, 19663093170)],[9,11,13,15,27,31,43,47,59,63,123,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5375533697096,0,26314082499311,[(9, -3883014853449),(3, 29494639755)],[11,15,27,31,43,47,59,63,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,424039427311,0,6508105420171,[(9, 10971467955906),(5, 29494639755)],[13,15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1718377711794,0,11685458558103,[(13, -5177353137932),(11, 14628623941208),(7, 39326186340)],[15,31,47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,3686650625057,0,17869667139116,[(3, 5096143855872)],[19,23,27,31,51,55,59,63,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨11,29494639755,0,3241043197908,[(19, 14628623941208),(7, 6794858474496)],[23,31,55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,3676819078472,0,21477665391493,[(19, 39326186340),(11, 6794858474496)],[27,31,59,63,123,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,19663093170,0,3191885464983,[(27, 18285779926510),(23, 49157732925),(15, 8493573093120)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨14,8449440603059,0,44728029295334,[(2, -6108487625586)],[34,35,39,43,47,51,55,59,63,123,127]⟩] [⟨15,8439609056474,0,44698534655579,[(34, 29494639755),(3, -9162731438379)],[35,39,43,47,51,55,59,63,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,4782453071172,0,30069910714371,[(35, 14628623941208),(7, -12216975251172)],[39,47,55,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨17,8429777509889,0,49995415979995,[(35, 39326186340),(11, -12216975251172)],[43,47,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,4772621524587,0,31709636053485,[(43, 18285779926510),(39, 49157732925),(15, -15271219063965)],[47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,6740894437850,0,39862117547761,[(35, 6794858474496),(19, -12216975251172)],[51,55,59,63,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨20,3083738452548,0,21576337621251,[(51, 18285779926510),(39, 8493573093120),(23, -15271219063965)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,6731062891265,0,43460284253553,[(51, 49157732925),(43, 8493573093120),(27, -15271219063965)],[59,63,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,3073906905963,0,21517348341741,[(59, 21942935911812),(55, 58989279510),(47, 10192287711744),(31, -18325462876758)],[63,127]⟩] (List.replicate 59 (default : Site)))) (HAppend.hAppend [⟨23,3657155985302,0,25600091897114,[(59, 18443441435778)],[123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,0,0,0,[(123, 25600091897114),(63, 21517348341741)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,123]⟩
def initial : Sparse.Cells := [(24, 86, 632245838242616),(23, 16, -185398827680276),(22, 70, -1098171188352802),(21, 16, -480493890652724),(20, 16, -258007099890987),(19, 5, -143982525709657),(18, 20, -487672440186025),(17, 6, -213796837224842),(16, 6, -140850348450502),(15, 3, -99584076621617),(14, 1, -30746746663686),(13, 18, -98015983137454),(12, 5, -97565659621745),(11, 5, -39208468602273),(10, 2, -40349074009184),(9, 8, -120865127955571),(8, 2, -28333240754629),(7, 3, -77679813408729),(6, 1, -23314426113862),(5, 3, -48501217898993),(4, 1, -16019777236428),(3, 2, -50541361720928),(2, 1, -24638259038100),(1, 1, -23334089207032),(0, 1, -23343920753617)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,30,[]⟩,⟨2,7,[]⟩,⟨3,10,[]⟩,⟨5,42,[]⟩]
def batchB004 : List Choice := [⟨7,14,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,8,[]⟩,⟨15,2,[]⟩,⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R00592

namespace NOTTKernel.R00592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00592

namespace NOTTKernel.R00592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00592

namespace NOTTKernel.R00592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00592

namespace NOTTKernel.R00592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00592

namespace NOTTKernel.R00592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00592

namespace NOTTKernel.R00592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R00592

namespace NOTTKernel.R00592
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,2,59],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00592
