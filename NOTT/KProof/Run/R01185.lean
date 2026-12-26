import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01185
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,23,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004451743944,[],[[393091643239700000,0,7,8],[18109966139300000,7,6,7],[168810273483500000,4,7,8],[128499210941900000000,26,8,20,177],[4946382160000000,1,0],[4946382160000000,1,1],[4946382160000000,1,2],[4946382160000000,1,3],[4946382160000000,1,4],[4946382160000000,1,5],[4946382160000000,1,6],[4946382160000000,1,7],[4946382160000000,1,8]]⟩
def wire : List Int := (([9,4,-22824583576188,29,0,0,0,2574435962779,0,0,1,1,1,2573941324563,0,1,0,494638216,2,1,1,2573941324563,0,1,0,494638216,3,2,1,2573446686347,0,2,2,989276432,1,989276432,5,2,1,2573446686347,0,1,1,989276432,7,3,1,2572952048131] ++ ([0,2,5,1483914648,3,1483914648,9,2,1,2573446686347,0,1,1,989276432,11,3,1,2572952048131,0,2,9,1483914648,3,1483914648,13,3,1,2572952048131,0,2,9,1483914648,5,1483914648,15,4,1,2572457409915,0,3,13,1978552864,11,1978552864,7,1978552864,23,4] ++ [1,3145474497404,0,1,7,-2290089797092,31,5,1,3144979859188,0,2,23,2473191080,15,-2862612246365,39,4,1,2572457409915,0,1,7,1978552864,47,5,1,2694856650795,0,2,39,-611996204400,15,-611996204400,55,5,1,3144979859188,0,2,39,-2862612246365,23,2473191080,63,6,1,3267379100068])) ++ ([0,3,55,-734395445280,47,-3435134695638,31,-734395445280,95,6,1,883365398650,0,1,31,13569686763228,127,7,1,1005764639530,0,2,95,-856794686160,63,15831301223766,151,5,1,3144979859188,0,1,23,2473191080,159,6,1,3144485220972,0,2,151,2967829296,31,2967829296,183,6,1,3144485220972] ++ ([0,2,151,2967829296,55,2967829296,191,7,1,3266884461852,0,3,183,-856794686160,159,-856794686160,63,3462467512,223,7,1,882870760434,0,2,159,15831301223766,95,3462467512,255,8,1,1005270001314,0,3,223,-979193927040,191,18092915684304,127,3957105728,303,6,1,1689586649481,0,1,47,9962536440281] ++ [319,7,1,2262109098754,0,2,303,-4007657144911,63,10967806441595,383,8,1,494638216,0,2,319,18092915684304,127,11973076442909,447,8,1,2261614460538,0,2,319,3957105728,191,8042160010512,511,9,1,0,0,3,447,20354530144842,383,4451743944,255,9047430011826])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,303,319,383,447,511],29,511,-22824583576188,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2574435962779,0,18783719451321,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,303,319,383,447,511]⟩] (HAppend.hAppend [⟨1,2573941324563,0,18783224813105,[(0, 494638216)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,303,319,383,447,511]⟩] [⟨2,2573941324563,0,18783224813105,[(0, 494638216)],[2,3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,303,319,383,447,511]⟩])) (HAppend.hAppend [⟨3,2573446686347,0,18782235536673,[(2, 989276432),(1, 989276432)],[3,7,11,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2573446686347,0,18782235536673,[(1, 989276432)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2572952048131,0,18780751622025,[(5, 1483914648),(3, 1483914648)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2573446686347,0,18782235536673,[(1, 989276432)],[9,11,13,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2572952048131,0,18780751622025,[(9, 1483914648),(3, 1483914648)],[11,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2572952048131,0,18780751622025,[(9, 1483914648),(5, 1483914648)],[13,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2572457409915,0,18778773069161,[(13, 1978552864),(11, 1978552864),(7, 1978552864)],[15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3145474497404,0,21643858506606,[(7, -2290089797092)],[23,31,55,63,95,127,151,159,183,191,223,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3144979859188,0,21641385315526,[(23, 2473191080),(15, -2862612246365)],[31,63,95,127,159,191,223,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,2572457409915,0,20835557441282,[(7, 1978552864)],[39,47,55,63,127,183,191,255,303,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2694856650795,0,21447553645682,[(39, -611996204400),(15, -611996204400)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,3144979859188,0,24148292896040,[(39, -2862612246365),(23, 2473191080)],[55,63,127,183,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,3267379100068,0,24882688341320,[(55, -734395445280),(47, -3435134695638),(31, -734395445280)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,883365398650,0,8071698552298,[(31, 13569686763228)],[95,127,223,255,383,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,1005764639530,0,9051387117554,[(95, -856794686160),(63, 15831301223766)],[127,255,383,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3144979859188,0,23902505137848,[(23, 2473191080)],[151,159,183,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,3144485220972,0,23899537308552,[(151, 2967829296),(31, 2967829296)],[159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,3144485220972,0,26283551009970,[(151, 2967829296),(55, 2967829296)],[183,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,3266884461852,0,27140345696130,[(183, -856794686160),(159, -856794686160),(63, 3462467512)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,882870760434,0,8068236084786,[(159, 15831301223766),(95, 3462467512)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,1005270001314,0,9047430011826,[(223, -979193927040),(191, 18092915684304),(127, 3957105728)],[255,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨24,1689586649481,0,14089710283337,[(47, 9962536440281)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,2262109098754,0,18097367428248,[(303, -4007657144911),(63, 10967806441595)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,494638216,0,4451743944,[(319, 18092915684304),(127, 11973076442909)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,2261614460538,0,20354530144842,[(319, 3957105728),(191, 8042160010512)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 20354530144842),(383, 4451743944),(255, 9047430011826)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,303,319,383,447]⟩
def initial : Sparse.Cells := [(28, 283, 268670706683605),(27, 90, -1560556446938647),(26, 78, 107401913591203),(25, 39, -626325024335211),(24, 11, -148160066539617),(23, 115, -1150884160392353),(22, 25, -265914673941416),(21, 51, -1344535910262940),(20, 9, -227675431974939),(19, 14, -356071840030424),(18, 3, -75327697058712),(17, 39, -438846755034893),(16, 11, -131519138186348),(15, 28, -741179309566233),(14, 6, -152374445379891),(13, 11, -257747967382708),(12, 3, -68458911582084),(11, 11, -280785692581856),(10, 3, -75335116631952),(9, 8, -182557097552224),(8, 2, -45643231493784),(7, 3, -68464847240676),(6, 1, -22823099661540),(5, 3, -68464847240676),(4, 1, -22823099661540),(3, 2, -45646199323080),(2, 1, -22824088937972),(1, 1, -22824088937972),(0, 1, -22824583576188)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,14,[]⟩,⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩,⟨9,11,[]⟩,⟨11,9,[]⟩,⟨13,9,[]⟩]
def batchB008 : List Choice := [⟨15,8,[]⟩,⟨23,6,[]⟩,⟨31,6,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,2,[]⟩,⟨151,3,[]⟩,⟨159,2,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,2,[]⟩,⟨255,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R01185

namespace NOTTKernel.R01185
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01185

namespace NOTTKernel.R01185
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01185

namespace NOTTKernel.R01185
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01185

namespace NOTTKernel.R01185
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01185

namespace NOTTKernel.R01185
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01185

namespace NOTTKernel.R01185
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R01185

namespace NOTTKernel.R01185
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,23,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01185
