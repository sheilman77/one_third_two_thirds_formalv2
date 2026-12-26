import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,31,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10057144683638,[],[[45574117440440000,7,5,6],[8915259212060000000,1,7],[35489449667160000000,1,8],[1014816186621000000000,5,6,8],[63494092930000000,1,0],[63494092930000000,1,1],[63494092930000000,1,2],[63494092930000000,1,3],[63494092930000000,1,4],[63494092930000000,1,5],[63494092930000000,1,6]]⟩
def wire : List Int := (([9,7,-43831680601869,29,0,0,0,4484916752972,0,0,1,1,0,4478567343679,0,1,0,6349409293,2,1,0,4478567343679,0,1,0,6349409293,3,2,1,4472217934386,0,2,2,12698818586,1,12698818586,5,2,1,6619778809990,0,1,1,-4282422932622,7,3,1,6613429400697] ++ ([0,2,5,19048227879,3,-6423634398933,11,3,1,4465868525093,0,1,3,19048227879,15,4,1,6607079991404,0,2,11,-8564845865244,7,25397637172,21,3,1,6613429400697,0,1,5,19048227879,23,4,1,6607079991404,0,2,21,25397637172,7,25397637172,31,5,1,6600730582111,0,2] ++ [23,31747046465,15,31747046465,47,5,1,910574149085,0,1,15,28482529211595,63,6,1,904224739792,0,2,47,38096455758,31,34179035053914,69,3,1,9141208771499,0,1,5,-7564289884527,71,4,1,9134859362206,0,2,69,25397637172,7,-10085719846036,79,5,1,9128509952913,0,2,71,31747046465])) ++ ([15,-12607149807545,85,4,1,9134859362206,0,2,69,25397637172,21,-10085719846036,87,5,1,9128509952913,0,3,85,31747046465,71,31747046465,23,-12607149807545,95,6,1,9122160543620,0,3,87,38096455758,79,38096455758,31,-15128579769054,111,6,1,3432004110594,0,2,79,34179035053914,47,-15128579769054,127,7] ++ ([1,3425654701301,0,3,111,44445865051,95,39875540896233,63,-17650009730563,159,6,1,5709204660905,0,1,31,5349155527236,191,7,1,12698818586,0,2,159,39875540896233,63,6240681448442,223,7,1,8230634622414,0,2,159,-17650009730563,95,6240681448442,255,8,1,2534128780095,0,3,223,45572046738552,191,-20171439692072] ++ [127,7132207369648,351,7,1,6588031763525,0,1,95,17738901460665,383,8,1,891525921206,0,2,351,45572046738552,127,20273030240760,479,8,1,5696505842319,0,2,351,7132207369648,223,20273030240760,511,9,1,0,0,3,479,51268552580871,383,8023733290854,255,22807159020855])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,351,383,479,511],29,511,-43831680601869,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4484916752972,0,28870277035092,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend [⟨1,4478567343679,0,28863927625799,[(0, 6349409293)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,351,383,479,511]⟩] [⟨2,4478567343679,0,28863927625799,[(0, 6349409293)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,351,383,479,511]⟩])) (HAppend.hAppend [⟨3,4472217934386,0,28851228807213,[(2, 12698818586),(1, 12698818586)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6619778809990,0,37441472309629,[(1, -4282422932622)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6613429400697,0,37422424081750,[(5, 19048227879),(3, -6423634398933)],[7,15,23,31,47,63,71,79,87,95,111,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4465868525093,0,28832180579334,[(3, 19048227879)],[11,15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,6607079991404,0,37397026444578,[(11, -8564845865244),(7, 25397637172)],[15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,6613429400697,0,43112580514776,[(5, 19048227879)],[21,23,31,63,85,87,95,127,159,191,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6607079991404,0,43087182877604,[(21, 25397637172),(7, 25397637172)],[23,31,63,87,95,127,159,191,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6600730582111,0,43055435831139,[(23, 31747046465),(15, 31747046465)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,910574149085,0,8914497232983,[(15, 28482529211595)],[47,63,111,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,904224739792,0,8876400777225,[(47, 38096455758),(31, 34179035053914)],[63,127,191,255,383,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,9141208771499,0,62577389134216,[(5, -7564289884527)],[69,71,79,85,87,95,111,127,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,9134859362206,0,62551991497044,[(69, 25397637172),(7, -10085719846036)],[71,79,87,95,111,127,223,255,351,383,479,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,9128509952913,0,62520244450579,[(71, 31747046465),(15, -12607149807545)],[79,95,111,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,9134859362206,0,68242147930070,[(69, 25397637172),(21, -10085719846036)],[85,87,95,127,223,255,351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,9128509952913,0,68210400883605,[(85, 31747046465),(71, 31747046465),(23, -12607149807545)],[87,95,127,223,255,351,383,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,9122160543620,0,68172304427847,[(87, 38096455758),(79, 38096455758),(31, -15128579769054)],[95,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,3432004110594,0,28341209396665,[(79, 34179035053914),(47, -15128579769054)],[111,127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,3425654701301,0,28296763531614,[(111, 44445865051),(95, 39875540896233),(63, -17650009730563)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,5709204660905,0,42511260225016,[(31, 5349155527236)],[159,191,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,12698818586,0,2635719328783,[(159, 39875540896233),(63, 6240681448442)],[191,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,8230634622414,0,68379205759407,[(159, -17650009730563),(95, 6240681448442)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,2534128780095,0,22807159020855,[(223, 45572046738552),(191, -20171439692072),(127, 7132207369648)],[255,511]⟩] (List.replicate 95 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,6588031763525,0,53595780029406,[(95, 17738901460665)],[351,383,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,891525921206,0,8023733290854,[(351, 45572046738552),(127, 20273030240760)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨27,5696505842319,0,51268552580871,[(351, 7132207369648),(223, 20273030240760)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,0,0,0,[(479, 51268552580871),(383, 8023733290854),(255, 22807159020855)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,159,191,223,255,351,383,479]⟩
def initial : Sparse.Cells := [(28, 265, 1642904614455070),(27, 65, -2400032429370701),(26, 84, -364907513564872),(25, 28, -1233856984264404),(24, 116, -2244235403216888),(23, 37, -2115979370364561),(22, 23, -207524730498899),(21, 9, -401322138182846),(20, 56, -1542357531462484),(19, 14, -429396556616478),(18, 28, -1730546225163024),(17, 10, -595072589212920),(16, 2, -113821072115908),(15, 9, -550575712760050),(14, 4, -234465045353826),(13, 1, -55672044009725),(12, 14, -252452000660338),(11, 5, -110789260496384),(10, 9, -449464537927970),(9, 4, -196548354791796),(8, 1, -48088705897319),(7, 5, -253201906554359),(6, 2, -87587168292222),(5, 3, -148561239443165),(4, 1, -48107754125198),(3, 2, -87625264747980),(2, 1, -43825331192576),(1, 1, -43825331192576),(0, 1, -43831680601869)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,28,[]⟩,⟨5,20,[]⟩,⟨7,18,[]⟩,⟨11,20,[]⟩]
def batchB004 : List Choice := [⟨15,16,[]⟩,⟨21,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,14,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R09055

namespace NOTTKernel.R09055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09055

namespace NOTTKernel.R09055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09055

namespace NOTTKernel.R09055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09055

namespace NOTTKernel.R09055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09055

namespace NOTTKernel.R09055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09055

namespace NOTTKernel.R09055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R09055

namespace NOTTKernel.R09055
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,31,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09055
