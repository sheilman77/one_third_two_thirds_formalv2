import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,23,63,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002655026821,[],[[667188920588700000,0,3,4],[171498353763900000,0,6,7],[63897559178800000,0,7,8],[4310281424700000,7,7,8],[5431235222170000000,32,8,100,997,9970,5],[2950029800000000,1,0],[2950029800000000,1,1],[2950029800000000,1,2],[2950029800000000,1,3],[2950029800000000,1,4],[2950029800000000,1,5],[2950029800000000,1,6],[2950029800000000,1,7],[2950029800000000,1,8]]⟩
def wire : List Int := (([9,7,-8210372898836,29,0,0,0,545778549036,0,0,1,1,0,545483546056,0,1,0,295002980,2,1,0,545483546056,0,1,0,295002980,3,2,1,545188543076,0,2,2,590005960,1,590005960,5,2,1,545188543076,0,1,1,590005960,7,3,1,652025584907] ++ ([0,2,5,-320511125493,3,-320511125493,11,3,1,544893540096,0,1,3,885008940,15,4,1,651730581927,0,2,11,-427348167324,7,1180011920,21,3,1,544893540096,0,1,5,6672774214827,23,4,1,651730581927,0,2,21,-427348167324,7,6673069217807,31,5,1,651435578947,0,2] ++ [23,1475014900,15,1475014900,47,5,1,651435578947,0,1,15,1475014900,63,6,1,651140575967,0,2,47,1770017880,31,1770017880,87,5,1,651435578947,0,1,23,1475014900,95,6,1,651140575967,0,2,87,1770017880,31,1770017880,127,7,1,650845572987,0,2,95,2065020860])) ++ ([63,2065020860,191,7,1,112685385707,0,1,63,5484169869459,255,8,1,112390382727,0,2,191,2360023840,127,4307641522080,263,4,1,539635202180,0,1,7,1088537122696,271,5,1,539340199200,0,2,263,1475014900,15,1200927505423,279,5,1,539340199200,0,2,263,6673364220787,23,1200927505423] ++ ([287,6,1,539045196220,0,3,279,1770017880,271,1770017880,31,1313317888150,303,6,1,539045196220,0,2,271,1770017880,47,1313317888150,319,7,1,538750193240,0,3,303,2065020860,287,2065020860,63,1425708270877,343,6,1,539045196220,0,2,279,1770017880,87,1313317888150,351,7,1,538750193240] ++ [0,3,343,2065020860,287,2065020860,95,1425708270877,383,8,1,538455190260,0,3,351,2360023840,319,2360023840,127,1538098653604,447,8,1,295002980,0,2,319,6022625059719,191,899123061816,511,9,1,0,0,3,447,2655026820,383,4846096712340,255,1011513444543])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,191,255,263,271,279,287,303,319,343,351,383,447,511],29,511,-8210372898836,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,545778549036,0,4898886870819,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,191,255,263,271,279,287,303,319,343,351,383,447,511]⟩] (HAppend.hAppend [⟨1,545483546056,0,4898591867839,[(0, 295002980)],[1,3,5,7,11,15,21,23,31,47,63,87,95,127,191,255,263,271,279,287,303,319,343,351,383,447,511]⟩] [⟨2,545483546056,0,4898591867839,[(0, 295002980)],[2,3,7,11,15,23,31,47,63,87,95,127,191,255,263,271,279,287,303,319,343,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,545188543076,0,4898001861879,[(2, 590005960),(1, 590005960)],[3,7,11,15,23,31,47,63,87,95,127,191,255,263,271,279,287,303,319,343,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,545188543076,0,5005133906690,[(1, 590005960)],[5,7,15,21,23,31,47,63,87,95,127,191,255,263,271,279,287,303,319,343,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,652025584907,0,5325645032183,[(5, -320511125493),(3, -320511125493)],[7,15,23,31,47,63,87,95,127,191,255,263,271,279,287,303,319,343,351,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,544893540096,0,4897116852939,[(3, 885008940)],[11,15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,651730581927,0,5324465020263,[(11, -427348167324),(7, 1180011920)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,544893540096,0,4897116852939,[(5, 6672774214827)],[21,23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,651730581927,0,5324465020263,[(21, -427348167324),(7, 6673069217807)],[23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,651435578947,0,5322990005363,[(23, 1475014900),(15, 1475014900)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,651435578947,0,5322990005363,[(15, 1475014900)],[47,63,127,191,255,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,651140575967,0,5321219987483,[(47, 1770017880),(31, 1770017880)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,651435578947,0,5322990005363,[(23, 1475014900)],[87,95,127,255,343,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,651140575967,0,5321219987483,[(87, 1770017880),(31, 1770017880)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,650845572987,0,5319154966623,[(95, 2065020860),(63, 2065020860)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,112685385707,0,901778088636,[(63, 5484169869459)],[191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,112390382727,0,1011513444543,[(191, 2360023840),(127, 4307641522080)],[255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,539635202180,0,4853766789820,[(7, 1088537122696)],[263,271,279,287,303,319,343,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,539340199200,0,4852291774920,[(263, 1475014900),(15, 1200927505423)],[271,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,539340199200,0,4852291774920,[(263, 6673364220787),(23, 1200927505423)],[279,287,319,343,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,539045196220,0,4850521757040,[(279, 1770017880),(271, 1770017880),(31, 1313317888150)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,539045196220,0,4850521757040,[(271, 1770017880),(47, 1313317888150)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,538750193240,0,4848456736180,[(303, 2065020860),(287, 2065020860),(63, 1425708270877)],[319,383,447,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨24,539045196220,0,4850521757040,[(279, 1770017880),(87, 1313317888150)],[343,351,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,538750193240,0,4848456736180,[(343, 2065020860),(287, 2065020860),(95, 1425708270877)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,538455190260,0,4846096712340,[(351, 2360023840),(319, 2360023840),(127, 1538098653604)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,295002980,0,2655026820,[(319, 6022625059719),(191, 899123061816)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 2655026820),(383, 4846096712340),(255, 1011513444543)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,87,95,127,191,255,263,271,279,287,303,319,343,351,383,447]⟩
def initial : Sparse.Cells := [(28, 232, 103134535312324),(27, 65, 31957465616551),(26, 126, -529951085062785),(25, 48, -149320757015400),(24, 11, -7298723726944),(23, 51, -271356374476815),(22, 13, -95443916661908),(21, 24, -102742640388852),(20, 7, -5035434229165),(19, 8, -59173682213231),(18, 3, -22324385678079),(17, 41, -51124658965845),(16, 14, -16427760817727),(15, 27, -151036259578038),(14, 13, -57885876151105),(13, 4, -7528951175539),(12, 14, -93206138990153),(11, 5, -42850984032467),(10, 9, -50379935208006),(9, 4, -7534851235139),(8, 1, -1536713675069),(7, 5, -42858359106967),(6, 2, -16417205761912),(5, 3, -25589997046167),(4, 1, -8209487889896),(3, 2, -16418975779792),(2, 1, -8210077895856),(1, 1, -8210077895856),(0, 1, -8210372898836)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,46,[]⟩,⟨5,33,[]⟩]
def batchB002 : List Choice := [⟨7,24,[]⟩,⟨11,44,[33,34,36,38,39]⟩,⟨15,21,[13,16]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩]
def batchB007 : List Choice := [⟨31,2,[]⟩,⟨47,10,[4,7]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,3,[1]⟩,⟨255,2,[1]⟩,⟨263,8,[]⟩,⟨271,6,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,2,[]⟩,⟨319,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB007))⟩
end NOTTKernel.R09429

namespace NOTTKernel.R09429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09429

namespace NOTTKernel.R09429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09429

namespace NOTTKernel.R09429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09429

namespace NOTTKernel.R09429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09429

namespace NOTTKernel.R09429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09429

namespace NOTTKernel.R09429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09429

namespace NOTTKernel.R09429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB007))
end NOTTKernel.R09429

namespace NOTTKernel.R09429
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,23,63,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09429
