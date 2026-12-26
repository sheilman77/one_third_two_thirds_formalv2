import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00522
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,18],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006690386745,[],[[331219821108300000,0,2,3],[606106002285300000,0,3,4],[2776687543800000,4,5,6],[29948744531300000000,25,6,20,157],[9557695350000000,1,0],[9557695350000000,1,1],[9557695350000000,1,2],[9557695350000000,1,3],[9557695350000000,1,4],[9557695350000000,1,5],[9557695350000000,1,6]]⟩
def wire : List Int := (([7,4,-7854871109181,26,0,0,0,605665277369,0,0,1,1,1,604709507834,0,1,0,955769535,2,1,1,604709507834,0,1,0,955769535,3,2,1,603753738299,0,2,2,1911539070,1,1911539070,5,2,1,603753738299,0,1,1,1911539070,7,3,1,604819397296] ++ ([0,2,5,-3196976991,3,-3196976991,9,2,1,603753738299,0,1,1,3314109750153,11,3,1,602797968764,0,2,9,2867308605,3,3315065519688,13,3,1,602797968764,0,2,9,2867308605,5,2867308605,15,4,1,603863627761,0,3,13,-4262635988,11,-4262635988,7,3823078140,18,2] ++ [1,605775166831,0,1,2,6058928704859,19,3,1,604819397296,0,2,18,2867308605,3,6057863045862,23,4,1,605885056293,0,2,19,-4262635988,7,6056797386865,27,4,1,603863627761,0,2,19,3316021289223,11,-4262635988,31,5,1,604929286758,0,3,27,-5328294985,23,4778847675,15,-5328294985])) ++ ([39,4,1,574075323792,0,1,7,122976294016,47,5,1,573119554257,0,2,39,4778847675,15,153720367520,55,5,1,575140982789,0,2,39,6055731727868,23,153720367520,63,6,1,574185213254,0,3,55,5734617210,47,-6393953982,31,184464441024,82,3,1,31589953577,0,1,18,1722555639762] ++ ([83,4,1,30634184042,0,2,82,3823078140,19,2296740853016,87,5,1,31699843039,0,2,83,-5328294985,23,2870926066270,91,5,1,29678414507,0,2,83,3316977058758,27,2870926066270,95,6,1,30744073504,0,3,91,-6393953982,87,5734617210,31,3445111279524,119,6,1,955769535,0,2] ++ [87,184464441024,55,3445111279524,127,7,1,0,0,3,119,6690386745,95,215208514528,63,4019296492778])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,82,83,87,91,95,119,127],26,127,-7854871109181,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,605665277369,0,3656463480289,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,82,83,87,91,95,119,127]⟩] [⟨1,604709507834,0,3655507710754,[(0, 955769535)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩]) (HAppend.hAppend [⟨2,604709507834,0,3657529139286,[(0, 955769535)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,82,83,87,91,95,119,127]⟩] (HAppend.hAppend [⟨3,603753738299,0,3655617600216,[(2, 1911539070),(1, 1911539070)],[3,7,11,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,603753738299,0,3653596171684,[(1, 1911539070)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,604819397296,0,3658814577207,[(5, -3196976991),(3, -3196976991)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,603753738299,0,3078345299433,[(1, 3314109750153)],[9,11,13,15,27,31,47,63,91,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,602797968764,0,3075477990828,[(9, 2867308605),(3, 3315065519688)],[11,15,27,31,47,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,602797968764,0,3650728863079,[(9, 2867308605),(5, 2867308605)],[13,15,31,47,63,95,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,603863627761,0,3654991499067,[(13, -4262635988),(11, -4262635988),(7, 3823078140)],[15,31,47,63,95,127]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,605775166831,0,1912205250686,[(2, 6058928704859)],[18,19,23,27,31,55,63,82,83,87,91,95,119,127]⟩] (HAppend.hAppend [⟨11,604819397296,0,2482567385800,[(18, 2867308605),(3, 6057863045862)],[19,23,27,31,55,63,83,87,91,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,605885056293,0,3062080894039,[(19, -4262635988),(7, 6056797386865)],[23,31,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,603863627761,0,3079740626816,[(19, 3316021289223),(11, -4262635988)],[27,31,63,91,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,604929286758,0,3660319794052,[(27, -5328294985),(23, 4778847675),(15, -5328294985)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,574075323792,0,4017681386471,[(7, 122976294016)],[39,47,55,63,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨16,573119554257,0,4012902538796,[(39, 4778847675),(15, 153720367520)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,575140982789,0,3451801666269,[(39, 6055731727868),(23, 153720367520)],[55,63,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,574185213254,0,4019296492778,[(55, 5734617210),(47, -6393953982),(31, 184464441024)],[63,127]⟩] (List.replicate 18 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨19,31589953577,0,189649610924,[(18, 1722555639762)],[82,83,87,91,95,119,127]⟩] (HAppend.hAppend [⟨20,30634184042,0,185826532784,[(82, 3823078140),(19, 2296740853016)],[83,87,91,95,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,31699843039,0,191154827769,[(83, -5328294985),(23, 2870926066270)],[87,95,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,29678414507,0,208814560546,[(83, 3316977058758),(27, 2870926066270)],[91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,30744073504,0,215208514528,[(91, -6393953982),(87, 5734617210),(31, 3445111279524)],[95,127]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨24,955769535,0,6690386745,[(87, 184464441024),(55, 3445111279524)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 6690386745),(95, 215208514528),(63, 4019296492778)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,82,83,87,91,95,119]⟩
def initial : Sparse.Cells := [(25, 99, 73275802648525),(24, 19, 25812149056900),(23, 40, 30168831480216),(22, 10, 22878738720636),(21, 10, 7857058108553),(20, 4, 1441213806553),(19, 1, -72430995025),(18, 40, -152212495528986),(17, 9, -14895554977609),(16, 11, -71524909861212),(15, 3, -23196673450653),(14, 20, -69462597571733),(13, 6, -9055939718569),(12, 6, -10788398915680),(11, 3, -5380400835610),(10, 1, -1794986634787),(9, 8, -49572335893744),(8, 2, -12386074772859),(7, 3, -13610814842664),(6, 1, -4539805589493),(5, 3, -23565602332701),(4, 1, -7852003800576),(3, 2, -15704007601152),(2, 1, -7853915339646),(1, 1, -7853915339646),(0, 1, -7854871109181)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,39,[]⟩,⟨2,24,[]⟩,⟨3,16,[]⟩]
def batchB003 : List Choice := [⟨5,24,[]⟩,⟨7,8,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,4,[]⟩,⟨15,2,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨82,0,[]⟩,⟨83,0,[]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R00522

namespace NOTTKernel.R00522
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00522

namespace NOTTKernel.R00522
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00522

namespace NOTTKernel.R00522
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00522

namespace NOTTKernel.R00522
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00522

namespace NOTTKernel.R00522
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00522

namespace NOTTKernel.R00522
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R00522

namespace NOTTKernel.R00522
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,18],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00522
