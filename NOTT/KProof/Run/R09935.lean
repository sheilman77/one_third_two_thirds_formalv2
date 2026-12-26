import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09935
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,7,3,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001989237649,[],[[161542913131800000,0,1,2],[224821331153000000,0,3,4],[319143807749200000,0,4,5],[236338742134500000,0,5,6],[540150410270000,7,4,5],[3782709459270000000,1,6],[1495302481680000,7,5,6],[2841768070000000,1,0],[2841768070000000,1,1],[2841768070000000,1,2],[2841768070000000,1,3],[2841768070000000,1,4],[2841768070000000,1,5]]⟩
def wire : List Int := (([7,7,-6245763352689,25,0,0,0,379976006767,0,0,1,1,0,379691829960,0,1,0,284176807,2,1,0,379691829960,0,1,0,284176807,3,2,1,429998834784,0,2,2,-100614009648,1,-100614009648,5,2,1,379407653153,0,1,1,1615997484932,7,3,1,429714657977] ++ ([0,2,5,-150921014472,3,852530421,13,3,1,379123476346,0,1,5,852530421,15,4,1,429430481170,0,2,13,-201228019296,7,1136707228,23,4,1,361990001696,0,1,7,2519111936654,31,5,1,361705824889,0,2,23,1420884035,15,338623281405,35,3,1,297033707654,0,1] ++ [3,3590333458882,39,4,1,296749530847,0,2,35,1136707228,7,3723298586012,47,5,1,296465354040,0,2,39,1420884035,15,3856263713142,55,5,1,229024874566,0,2,39,2586836592935,23,664825635650,63,6,1,228740697759,0,3,55,1705060842,47,406347937686,31,797790762780,67,3,1,201258137025])) ++ ([0,1,3,3049609514622,71,4,1,200973960218,0,2,67,1136707228,7,3278350212381,79,5,1,200689783411,0,2,71,1420884035,15,3507090910140,87,5,1,133249303937,0,2,71,2586836592935,23,3507090910140,95,6,1,132965127130,0,3,87,1705060842,79,406347937686,31,3735831607899,99,4] ++ ([1,68293009895,0,2,67,3723298586012,35,914962791036,103,5,1,68008833088,0,3,99,1420884035,71,3856263713142,39,1143703488795,111,6,1,67724656281,0,3,103,1705060842,79,3989228840272,47,1372444186554,119,6,1,284176807,0,3,103,2654561249216,87,797790762780,55,1372444186554,127,7,1,0] ++ [0,4,119,1989237649,111,474072593967,95,930755889910,63,1601184884313])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,35,39,47,55,63,67,71,79,87,95,99,103,111,119,127],25,127,-6245763352689,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,379976006767,0,2639258333306,[],[0,1,2,3,5,7,13,15,23,31,35,39,47,55,63,67,71,79,87,95,99,103,111,119,127]⟩] [⟨1,379691829960,0,2638974156499,[(0, 284176807)],[1,3,5,7,13,15,23,31,35,39,47,55,63,67,71,79,87,95,99,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,379691829960,0,2638974156499,[(0, 284176807)],[2,3,7,15,23,31,35,39,47,55,63,67,71,79,87,95,99,103,111,119,127]⟩] (HAppend.hAppend [⟨3,429998834784,0,2739588166147,[(2, -100614009648),(1, -100614009648)],[3,7,15,23,31,35,39,47,55,63,67,71,79,87,95,99,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,379407653153,0,2537223439623,[(1, 1615997484932)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,429714657977,0,2738735635726,[(5, -150921014472),(3, 852530421)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨6,379123476346,0,2536370909202,[(5, 852530421)],[13,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,429430481170,0,2737598928498,[(13, -201228019296),(7, 1136707228)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,361990001696,0,2039259059853,[(7, 2519111936654)],[23,31,55,63,87,95,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,361705824889,0,2398975647093,[(23, 1420884035),(15, 338623281405)],[31,63,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,297033707654,0,1392161329880,[(3, 3590333458882)],[35,39,47,55,63,99,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,296749530847,0,1619481143604,[(35, 1136707228),(7, 3723298586012)],[39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,296465354040,0,1846516780521,[(39, 1420884035),(15, 3856263713142)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,229024874566,0,1374433424203,[(39, 2586836592935),(23, 664825635650)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,228740697759,0,1601184884313,[(55, 1705060842),(47, 406347937686),(31, 797790762780)],[63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,201258137025,0,1339661418859,[(3, 3049609514622)],[67,71,79,87,95,99,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,200973960218,0,1338524711631,[(67, 1136707228),(7, 3278350212381)],[71,79,87,95,103,111,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,200689783411,0,1337103827596,[(71, 1420884035),(15, 3507090910140)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,133249303937,0,799780000429,[(71, 2586836592935),(23, 3507090910140)],[87,95,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,132965127130,0,930755889910,[(87, 1705060842),(79, 406347937686),(31, 3735831607899)],[95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨20,68293009895,0,477198538844,[(67, 3723298586012),(35, 914962791036)],[99,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,68008833088,0,475777654809,[(99, 1420884035),(71, 3856263713142),(39, 1143703488795)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,67724656281,0,474072593967,[(103, 1705060842),(79, 3989228840272),(47, 1372444186554)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,284176807,0,1989237649,[(103, 2654561249216),(87, 797790762780),(55, 1372444186554)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,0,0,0,[(119, 1989237649),(111, 474072593967),(95, 930755889910),(63, 1601184884313)],[127]⟩]))))))).toArray,[3,5,7,13,15,23,31,35,39,47,55,63,67,71,79,87,95,99,103,111,119]⟩
def initial : Sparse.Cells := [(24, 110, 51168407416161),(23, 30, 43186788539267),(22, 32, 3255925579345),(21, 14, -3859206097492),(20, 4, -2827964041016),(19, 24, -24203540455874),(18, 8, -684619816440),(17, 9, -22488390318903),(16, 5, -14226527305857),(15, 2, -6592967341816),(14, 24, -47067344964343),(13, 8, -6795122630497),(12, 9, -18675406097482),(11, 5, -11810234296444),(10, 2, -5511519453296),(9, 7, -30852123501734),(8, 3, -9913548205678),(7, 4, -22297331073781),(6, 1, -4628629160529),(5, 3, -17470884015640),(4, 1, -4629481690950),(3, 2, -12692186371060),(2, 1, -6245479175882),(1, 1, -6245479175882),(0, 1, -6245763352689)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,43,[23,42]⟩,⟨5,31,[]⟩]
def batchB002 : List Choice := [⟨7,23,[22]⟩,⟨13,18,[8,12,15]⟩,⟨15,16,[6,8,11]⟩,⟨23,5,[4]⟩,⟨31,7,[1,3,5,6]⟩,⟨35,16,[]⟩,⟨39,2,[]⟩]
def batchB009 : List Choice := [⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨67,18,[10,11,13,15]⟩,⟨71,10,[4]⟩,⟨79,6,[1,3,5]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨99,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB009))⟩
end NOTTKernel.R09935

namespace NOTTKernel.R09935
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09935

namespace NOTTKernel.R09935
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09935

namespace NOTTKernel.R09935
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09935

namespace NOTTKernel.R09935
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09935

namespace NOTTKernel.R09935
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09935

namespace NOTTKernel.R09935
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09935

namespace NOTTKernel.R09935
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB009))
end NOTTKernel.R09935

namespace NOTTKernel.R09935
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,7,3,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09935
