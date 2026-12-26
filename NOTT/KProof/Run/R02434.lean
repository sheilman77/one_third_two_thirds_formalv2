import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,15,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001788945496,[],[[316263143088300000,0,2,3],[249508598901400000,0,3,4],[292497332806200000,0,4,5],[123593438131300000,0,5,6],[1815984889150000000,1,7],[2236181870000000,1,0],[2236181870000000,1,1],[2236181870000000,1,2],[2236181870000000,1,3],[2236181870000000,1,4],[2236181870000000,1,5],[2236181870000000,1,6]]⟩
def wire : List Int := (([8,2,-4984627226261,25,0,0,0,183163816224,0,0,1,1,0,182940198037,0,1,0,223618187,2,1,1,182940198037,0,1,0,223618187,3,2,1,182716579850,0,2,2,447236374,1,447236374,5,2,1,182716579850,0,1,1,447236374,7,3,1,182492961663] ++ ([0,2,5,670854561,3,670854561,9,2,1,182716579850,0,1,1,3163078667257,11,3,1,182492961663,0,2,9,670854561,3,3163302285444,13,3,1,182492961663,0,2,9,670854561,5,670854561,15,4,1,182269343476,0,3,13,894472748,11,894472748,7,894472748,19,3] ++ [1,182492961663,0,1,3,2495756843575,23,4,1,182269343476,0,2,19,894472748,7,2495980461762,27,4,1,182269343476,0,2,19,3163525903631,11,894472748,31,5,1,182045725289,0,3,27,1118090935,23,1118090935,15,1118090935,37,3,1,182492961663,0,1,5,2925644182623,39,4])) ++ ([1,182269343476,0,2,37,894472748,7,2925867800810,45,4,1,182269343476,0,2,37,894472748,13,2925867800810,47,5,1,182045725289,0,3,45,1118090935,39,1118090935,15,2926091418997,55,5,1,182045725289,0,2,39,2496204079949,23,1118090935,63,6,1,181822107102,0,3,55,1341709122] ++ ([47,1341709122,31,1341709122,79,5,1,182045725289,0,1,15,1237052472248,95,6,1,181822107102,0,2,79,1341709122,31,1237276090435,111,6,1,181822107102,0,2,79,2926315037184,47,1341709122,127,7,1,181598488915,0,3,111,1565327309,95,1565327309,63,1565327309,255,8,1,0] ++ [0,1,127,1452787911320])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,79,95,111,127,255],25,255,-4984627226261,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,183163816224,0,1459049220556,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,79,95,111,127,255]⟩] [⟨1,182940198037,0,1458825602369,[(0, 223618187)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,182940198037,0,1458825602369,[(0, 223618187)],[2,3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend [⟨3,182716579850,0,1458378365995,[(2, 447236374),(1, 447236374)],[3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,182716579850,0,1458378365995,[(1, 447236374)],[5,7,13,15,23,31,37,39,45,47,55,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,182492961663,0,1457707511434,[(5, 670854561),(3, 670854561)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,182716579850,0,1458378365995,[(1, 3163078667257)],[9,11,13,15,27,31,45,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,182492961663,0,1457707511434,[(9, 670854561),(3, 3163302285444)],[11,15,27,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,182492961663,0,1457707511434,[(9, 670854561),(5, 670854561)],[13,15,31,45,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,182269343476,0,1456813038686,[(13, 894472748),(11, 894472748),(7, 894472748)],[15,31,47,63,79,95,111,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,182492961663,0,1457707511434,[(3, 2495756843575)],[19,23,27,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,182269343476,0,1456813038686,[(19, 894472748),(7, 2495980461762)],[23,31,55,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,182269343476,0,1456813038686,[(19, 3163525903631),(11, 894472748)],[27,31,63,95,127,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,182045725289,0,1455694947751,[(27, 1118090935),(23, 1118090935),(15, 1118090935)],[31,63,95,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,182492961663,0,1457707511434,[(5, 2925644182623)],[37,39,45,47,55,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,182269343476,0,1456813038686,[(37, 894472748),(7, 2925867800810)],[39,47,55,63,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,182269343476,0,1456813038686,[(37, 894472748),(13, 2925867800810)],[45,47,63,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨17,182045725289,0,1455694947751,[(45, 1118090935),(39, 1118090935),(15, 2926091418997)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,182045725289,0,1455694947751,[(39, 2496204079949),(23, 1118090935)],[55,63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,181822107102,0,1454353238629,[(55, 1341709122),(47, 1341709122),(31, 1341709122)],[63,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,182045725289,0,1455694947751,[(15, 1237052472248)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,181822107102,0,1454353238629,[(79, 1341709122),(31, 1237276090435)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,181822107102,0,1454353238629,[(79, 2926315037184),(47, 1341709122)],[111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,181598488915,0,1452787911320,[(111, 1565327309),(95, 1565327309),(63, 1565327309)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨24,0,0,0,[(127, 1452787911320)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,79,95,111,127]⟩
def initial : Sparse.Cells := [(24, 91, 15284759483201),(23, 91, -116918940446919),(22, 23, -8912874145805),(21, 26, -38764107913969),(20, 8, -17312182853612),(19, 42, -69384403172264),(18, 9, -10675789367730),(17, 15, -15031337226495),(16, 3, -3009621718104),(15, 4, -8229670865316),(14, 1, -2058312189077),(13, 18, -43733628361163),(12, 5, -4108626089512),(11, 5, -12436525276885),(10, 2, -4976399056250),(9, 8, -27208602631596),(8, 2, -6803939603395),(7, 3, -5461962258768),(6, 1, -1821324940817),(5, 3, -14949856551417),(4, 1, -4983956371700),(3, 2, -9967912743400),(2, 1, -4984403608074),(1, 1, -4984403608074),(0, 1, -4984627226261)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,89,[]⟩]
def batchB001 : List Choice := [⟨3,62,[]⟩]
def batchB002 : List Choice := [⟨5,88,[]⟩]
def batchB003 : List Choice := [⟨7,36,[]⟩,⟨9,22,[]⟩,⟨11,11,[]⟩,⟨13,17,[]⟩]
def batchB007 : List Choice := [⟨15,10,[]⟩,⟨19,11,[]⟩,⟨23,8,[]⟩,⟨27,3,[]⟩,⟨31,4,[]⟩,⟨37,2,[]⟩,⟨39,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨79,2,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB007)))⟩
end NOTTKernel.R02434

namespace NOTTKernel.R02434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02434

namespace NOTTKernel.R02434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02434

namespace NOTTKernel.R02434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02434

namespace NOTTKernel.R02434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02434

namespace NOTTKernel.R02434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02434

namespace NOTTKernel.R02434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02434

namespace NOTTKernel.R02434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02434

namespace NOTTKernel.R02434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02434

namespace NOTTKernel.R02434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB007)))
end NOTTKernel.R02434

namespace NOTTKernel.R02434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,15,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02434
