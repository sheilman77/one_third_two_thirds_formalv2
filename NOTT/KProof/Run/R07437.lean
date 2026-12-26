import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,3,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005188935332,[],[[866853816328400000,0,3,4],[30198112677150000,2,1,2],[6176866481500000,3,5,6,5],[33286545917900000000,25,6,20,157],[7412764760000000,1,0],[7412764760000000,1,1],[7412764760000000,1,2],[7412764760000000,1,3],[7412764760000000,1,4],[7412764760000000,1,5],[7412764760000000,1,6]]⟩
def wire : List Int := (([7,1,-7717791043384,19,0,0,0,670919853689,0,0,1,1,1,670178577213,0,1,0,741276476,2,1,1,66216323670,0,1,0,604703530019,3,2,1,71219533022,0,2,2,-10006418704,1,1197918088382,5,2,1,1273399554280,0,1,1,-1206441954134,7,3,1,674440510089] ++ [0,2,5,1796877132573,3,-1809662931201,13,3,1,1272658277804,0,1,5,2223829428,15,4,1,673699233613,0,2,13,2395836176764,7,2965105904,19,3,1,70478256546,0,1,3,8670761992712,23,4,1,673699233613,0,2,19,-2412883908268,7,8671503269188,31,5,1,672957957137,0,2]) ++ ([23,3706382380,15,3706382380,35,3,1,2965105904,0,1,3,204763281354,39,4,1,606186082971,0,2,35,-2412883908268,7,273017708472,47,5,1,605444806495,0,2,39,3706382380,15,341272135590,51,4,1,2223829428,0,2,35,8671503269188,19,273017708472,55,5,1,605444806495,0,3] ++ [51,-3016104885335,39,8672244545664,23,341272135590,63,6,1,604703530019,0,3,55,4447658856,47,4447658856,31,409526562708,95,6,1,68254427118,0,1,31,3628221180114,127,7,1,0,0,2,95,477780989826,63,4232924710133]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,35,39,47,51,55,63,95,127],19,127,-7717791043384,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,670919853689,0,2627655235770,[],[0,1,2,3,5,7,13,15,19,23,31,35,39,47,51,55,63,95,127]⟩] [⟨1,670178577213,0,3230876212837,[(0, 741276476)],[1,3,5,7,13,15,19,23,31,35,39,47,51,55,63,95,127]⟩]) (HAppend.hAppend [⟨2,66216323670,0,2022951705751,[(0, 604703530019)],[2,3,7,15,19,23,31,35,39,47,51,55,63,95,127]⟩] [⟨3,71219533022,0,2032958124455,[(2, -10006418704),(1, 1197918088382)],[3,7,15,19,23,31,35,39,47,51,55,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1273399554280,0,5909550790797,[(1, -1206441954134)],[5,7,13,15,23,31,39,47,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,674440510089,0,4112673658224,[(5, 1796877132573),(3, -1809662931201)],[7,15,23,31,39,47,55,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,1272658277804,0,6505544729084,[(5, 2223829428)],[13,15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,673699233613,0,4109708552320,[(13, 2395836176764),(7, 2965105904)],[15,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,70478256546,0,1494285192126,[(3, 8670761992712)],[19,23,31,51,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨9,673699233613,0,4109708552320,[(19, -2412883908268),(7, 8671503269188)],[23,31,55,63,95,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,672957957137,0,4106002169940,[(23, 3706382380),(15, 3706382380)],[31,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,2965105904,0,1828194843101,[(3, 204763281354)],[35,39,47,51,55,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,606186082971,0,4241078751369,[(35, -2412883908268),(7, 273017708472)],[39,47,55,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,605444806495,0,4237372368989,[(39, 3706382380),(15, 341272135590)],[47,63,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2223829428,0,1221267483654,[(35, 8671503269188),(19, 273017708472)],[51,55,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,605444806495,0,4237372368989,[(51, -3016104885335),(39, 8672244545664),(23, 341272135590)],[55,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,604703530019,0,4232924710133,[(55, 4447658856),(47, 4447658856),(31, 409526562708)],[63,127]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,68254427118,0,477780989826,[(31, 3628221180114)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(95, 477780989826),(63, 4232924710133)],[127]⟩]))))))).toArray,[1,2,3,5,7,13,15,19,23,31,35,39,47,51,55,63,95]⟩
def initial : Sparse.Cells := [(18, 41, 44535141892483),(17, 9, 2282519908233),(16, 32, -97500997648440),(15, 14, 231099651110),(14, 4, 8355641282262),(13, 9, -71148661804817),(12, 5, -41627579800473),(11, 2, -13232699047887),(10, 9, -30371470712793),(9, 5, 499874304391),(8, 2, 3699298374829),(7, 4, -30904702458604),(6, 1, -8921267891614),(5, 3, -24388166061466),(4, 1, -8923491721042),(3, 2, -13642225610595),(2, 1, -7113087513365),(1, 1, -7717049766908),(0, 1, -7717791043384)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,87,[]⟩]
def batchB001 : List Choice := [⟨2,90,[]⟩]
def batchB002 : List Choice := [⟨3,39,[]⟩,⟨5,20,[]⟩,⟨7,12,[]⟩,⟨13,6,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]
def batchB010 : List Choice := [⟨35,8,[]⟩,⟨39,4,[]⟩,⟨47,1,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB010))⟩
end NOTTKernel.R07437

namespace NOTTKernel.R07437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07437

namespace NOTTKernel.R07437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07437

namespace NOTTKernel.R07437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07437

namespace NOTTKernel.R07437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07437

namespace NOTTKernel.R07437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07437

namespace NOTTKernel.R07437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07437

namespace NOTTKernel.R07437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07437

namespace NOTTKernel.R07437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB010))
end NOTTKernel.R07437

namespace NOTTKernel.R07437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,3,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07437
