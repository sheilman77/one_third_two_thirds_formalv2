import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10412
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,31,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009583190434,[],[[470262813058300000,0,6,7],[138832025493900000,4,4,5],[128627871620100000,4,6,7],[13477522413640000,7,7,8],[127502065691400000,6,8],[10647989370000000,1,0],[10647989370000000,1,1],[10647989370000000,1,2],[10647989370000000,1,3],[10647989370000000,1,4],[10647989370000000,1,5],[10647989370000000,1,6],[10647989370000000,1,7],[10647989370000000,1,8]]⟩
def wire : List Int := (([9,7,-13500772865950,28,0,0,0,1284603847342,0,0,1,1,0,1283539048405,0,1,0,1064798937,2,1,0,1283539048405,0,1,0,1064798937,3,2,1,1282474249468,0,2,2,2129597874,1,2129597874,5,2,1,1736034990153,0,1,1,-904991883496,7,3,1,1836039905776] ++ ([0,2,5,-300014746869,3,-1660696968924,15,4,1,1936044821399,0,1,7,-400019662492,23,4,1,345585137341,0,1,7,5961819073740,31,5,1,539231143504,0,2,23,-968230030815,15,6984068389475,47,5,1,3315871653382,0,1,15,-6899134159915,63,6,1,1919057975487,0,2,47,8380882067370] ++ [31,-8278960991898,111,6,1,1934887047705,0,1,47,8285907634062,127,7,1,538073369810,0,2,111,9777695745265,63,9666892239739,159,6,1,48067909274,0,1,31,7649607535963,191,7,1,1427894741257,0,2,159,-9658787823881,63,8140770770193,255,8,1,46910135580,0,2,191,11047876845416,127,3929305873840])) ++ ([261,3,1,1689124854573,0,1,5,140730406740,263,4,1,1789129770196,0,2,261,-400019662492,7,187640542320,271,5,1,1889134685819,0,2,263,-500024578115,15,234550677900,279,5,1,298675001761,0,2,263,7452273842175,23,234550677900,287,6,1,492321007924,0,3,279,-1161876036978,271,8380882067370] ++ ([31,281460813480,303,6,1,3268961517802,0,2,271,-8278960991898,47,281460813480,319,7,1,1872147839907,0,3,303,9777695745265,287,-9658787823881,63,328370949060,367,7,1,1887976912125,0,2,303,9666892239739,111,328370949060,383,8,1,491163234230,0,3,367,11174509423160,319,11047876845416,127,375281084640,415,7] ++ [1,1157773694,0,2,287,8140770770193,159,328370949060,447,8,1,1380984605677,0,3,415,-11038614655864,319,8631934004423,191,375281084640,511,9,1,0,0,3,447,12428861451093,383,4420469108070,255,422191220220])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,159,191,255,261,263,271,279,287,303,319,367,383,415,447,511],28,511,-13500772865950,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1284603847342,0,9075514812713,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,159,191,255,261,263,271,279,287,303,319,367,383,415,447,511]⟩] (HAppend.hAppend [⟨1,1283539048405,0,9074450013776,[(0, 1064798937)],[1,3,5,7,15,23,31,47,63,111,127,159,191,255,261,263,271,279,287,303,319,367,383,415,447,511]⟩] [⟨2,1283539048405,0,9074450013776,[(0, 1064798937)],[2,3,7,15,23,31,47,63,111,127,159,191,255,263,271,279,287,303,319,367,383,415,447,511]⟩])) (HAppend.hAppend [⟨3,1282474249468,0,9072320415902,[(2, 2129597874),(1, 2129597874)],[3,7,15,23,31,47,63,111,127,159,191,255,263,271,279,287,303,319,367,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1736034990153,0,10433002637957,[(1, -904991883496)],[5,7,15,23,31,47,63,111,127,159,191,255,261,263,271,279,287,303,319,367,383,415,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1836039905776,0,10733017384826,[(5, -300014746869),(3, -1660696968924)],[7,15,23,31,47,63,111,127,159,191,255,263,271,279,287,303,319,367,383,415,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1936044821399,0,12723496731376,[(7, -400019662492)],[15,31,47,63,111,127,159,191,255,271,287,303,319,367,383,415,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,345585137341,0,4771198311086,[(7, 5961819073740)],[23,31,63,127,159,191,255,279,287,319,383,415,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,539231143504,0,5739428341901,[(23, -968230030815),(15, 6984068389475)],[31,63,127,159,191,255,287,319,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,3315871653382,0,22399271401169,[(15, -6899134159915)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,1919057975487,0,14018389333799,[(47, 8380882067370),(31, -8278960991898)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,1934887047705,0,14129192839325,[(47, 8285907634062)],[111,127,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,538073369810,0,4351497094060,[(111, 9777695745265),(63, 9666892239739)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,48067909274,0,1718617744289,[(31, 7649607535963)],[159,191,255,415,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,1427894741257,0,11470068065636,[(159, -9658787823881),(63, 8140770770193)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨15,46910135580,0,422191220220,[(191, 11047876845416),(127, 3929305873840)],[255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨16,1689124854573,0,11699936272310,[(5, 140730406740)],[261,263,271,279,287,303,319,367,383,415,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,1789129770196,0,12099955934802,[(261, -400019662492),(7, 187640542320)],[263,271,279,287,303,319,367,383,415,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,1889134685819,0,14190440196975,[(263, -500024578115),(15, 234550677900)],[271,287,303,319,367,383,415,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,298675001761,0,4647682092627,[(263, 7452273842175),(23, 234550677900)],[279,287,319,383,415,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,492321007924,0,5809558129605,[(279, -1161876036978),(271, 8380882067370),(31, 281460813480)],[287,319,383,415,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,3268961517802,0,25246041698751,[(271, -8278960991898),(47, 281460813480)],[303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,1872147839907,0,15468345953486,[(303, 9777695745265),(287, -9658787823881),(63, 328370949060)],[319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨23,1887976912125,0,15594978531230,[(303, 9666892239739),(111, 328370949060)],[367,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,491163234230,0,4420469108070,[(367, 11174509423160),(319, 11047876845416),(127, 375281084640)],[383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,1157773694,0,1390246795229,[(287, 8140770770193),(159, 328370949060)],[415,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,1380984605677,0,12428861451093,[(415, -11038614655864),(319, 8631934004423),(191, 375281084640)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(447, 12428861451093),(383, 4420469108070),(255, 422191220220)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,111,127,159,191,255,261,263,271,279,287,303,319,367,383,415,447]⟩
def initial : Sparse.Cells := [(27, 171, 254852017965634),(26, 80, -731029615718616),(25, 26, -10099640362180),(24, 64, -302263712800208),(23, 13, -175074144430085),(22, 39, -635343409485727),(21, 10, -230667175536116),(20, 20, -165473308838894),(19, 7, -55745394102689),(18, 7, -106640103992545),(17, 4, -59122333152805),(16, 1, -14263969543769),(15, 27, -472755465402),(14, 15, -140857227260342),(13, 6, -9411972621506),(12, 12, -72485351372380),(11, 3, -42061004138539),(10, 9, -146759464627287),(9, 3, -66918727040725),(8, 6, -55309617837284),(7, 3, -27135808352284),(6, 3, -46221324560980),(5, 3, -45021265573504),(4, 1, -14404699950509),(3, 2, -26995156938278),(2, 1, -13499708067013),(1, 1, -13499708067013),(0, 1, -13500772865950)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,32,[]⟩,⟨5,21,[]⟩,⟨7,22,[]⟩,⟨15,6,[]⟩]
def batchB004 : List Choice := [⟨23,23,[14,15]⟩,⟨31,7,[3]⟩,⟨47,0,[]⟩,⟨63,3,[2]⟩,⟨111,2,[]⟩,⟨127,6,[1,3,4]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨261,7,[]⟩,⟨263,6,[]⟩,⟨271,2,[]⟩,⟨279,6,[]⟩,⟨287,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R10412

namespace NOTTKernel.R10412
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10412

namespace NOTTKernel.R10412
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10412

namespace NOTTKernel.R10412
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10412

namespace NOTTKernel.R10412
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10412

namespace NOTTKernel.R10412
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10412

namespace NOTTKernel.R10412
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R10412

namespace NOTTKernel.R10412
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,31,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10412
