import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,13,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020511489138,[],[[42335807626090000,7,2,3],[2500000000000000000000,5,3,5],[766419237391000,12,1,3],[125000000000000000000,25,6,20,157],[29302127340000000,1,0],[29302127340000000,1,1],[29302127340000000,1,2],[29302127340000000,1,3],[29302127340000000,1,4],[29302127340000000,1,5],[29302127340000000,1,6]]⟩
def wire : List Int := (([7,4,-17278668469394,18,0,0,0,2520511489137,0,0,1,1,1,6069837774950,0,1,0,-3549326285813,2,1,1,1751162039012,0,1,0,769349450125,3,2,1,5300488324825,0,2,2,-7098652571626,1,1538698900250,5,2,1,781070301061,0,1,1,10577534947778,7,3,1,11720850936] ++ [0,2,5,2308048350375,3,15866302421667,9,2,1,6066907562216,0,1,1,5860425468,11,3,1,5297558112091,0,2,9,2308048350375,3,8790638202,13,3,1,778140088327,0,2,9,15866302421667,5,8790638202,15,4,1,8790638202,0,3,13,3077397800500,11,21155069895556,7,11720850936,19,3]) ++ ([1,5297558112091,0,1,3,8790638202,23,4,1,8790638202,0,2,19,21155069895556,7,11720850936,27,4,1,5294627899357,0,2,19,11720850936,11,11720850936,31,5,1,5860425468,0,3,27,26443837369445,23,14651063670,15,14651063670,45,4,1,3275209875593,0,1,13,-9988279149064,47,5] ++ [1,2505860425468,0,2,45,3846747250625,15,-12485348936330,63,6,1,2502930212734,0,2,47,17581276404,31,-14982418723596,127,7,1,0,0,1,63,17520511489138]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,127],18,127,-17278668469394,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2520511489137,0,11900721692488,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,127]⟩] [⟨1,6069837774950,0,15450047978301,[(0, -3549326285813)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,127]⟩]) (HAppend.hAppend [⟨2,1751162039012,0,11332114530189,[(0, 769349450125)],[2,3,7,11,15,19,23,27,31,47,63,127]⟩] [⟨3,5300488324825,0,18430767101815,[(2, -7098652571626),(1, 1538698900250)],[3,7,11,15,19,23,27,31,47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,781070301061,0,4872513030523,[(1, 10577534947778)],[5,7,13,15,23,31,45,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,11720850936,0,2564464680148,[(5, 2308048350375),(3, 15866302421667)],[7,15,23,31,47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,6066907562216,0,21496444051379,[(1, 5860425468)],[9,11,13,15,27,31,45,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5297558112091,0,23707813724768,[(9, 2308048350375),(3, 8790638202)],[11,15,27,31,47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,778140088327,0,5630141629712,[(9, 15866302421667),(5, 8790638202)],[13,15,31,45,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,8790638202,0,2552743829212,[(13, 3077397800500),(11, 21155069895556),(7, 11720850936)],[15,31,47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,5297558112091,0,23707813724768,[(3, 8790638202)],[19,23,27,31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,8790638202,0,2552743829212,[(19, 21155069895556),(7, 11720850936)],[23,31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,5294627899357,0,28981930134987,[(19, 11720850936),(11, 11720850936)],[27,31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,5860425468,0,2538092765542,[(27, 26443837369445),(23, 14651063670),(15, 14651063670)],[31,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨14,3275209875593,0,21384840016167,[(13, -9988279149064)],[45,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,2505860425468,0,17538092765542,[(45, 3846747250625),(15, -12485348936330)],[47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,2502930212734,0,17520511489138,[(47, 17581276404),(31, -14982418723596)],[63,127]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,0,0,0,[(63, 17520511489138)],[127]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63]⟩
def initial : Sparse.Cells := [(17, 28, 50170220906200),(16, 28, -440404100789664),(15, 10, -153406535810024),(14, 2, -35174059375427),(13, 18, -17489840718952),(12, 5, -104214854063580),(11, 5, -19641457885100),(10, 2, -42879686169448),(9, 8, -26043179445207),(8, 2, -15197501077299),(7, 3, -61393772148812),(6, 1, -20822134329739),(5, 3, -19107074059572),(4, 1, -10250459807429),(3, 2, -42897267445852),(2, 1, -16509319019269),(1, 1, -20827994755207),(0, 1, -17278668469394)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,37,[]⟩,⟨2,14,[]⟩,⟨3,13,[]⟩]
def batchB003 : List Choice := [⟨5,78,[]⟩]
def batchB004 : List Choice := [⟨7,20,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,9,[]⟩,⟨15,3,[]⟩,⟨19,0,[]⟩,⟨23,3,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R00709

namespace NOTTKernel.R00709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00709

namespace NOTTKernel.R00709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00709

namespace NOTTKernel.R00709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00709

namespace NOTTKernel.R00709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00709

namespace NOTTKernel.R00709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00709

namespace NOTTKernel.R00709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00709

namespace NOTTKernel.R00709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB004))
end NOTTKernel.R00709

namespace NOTTKernel.R00709
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,13,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00709
