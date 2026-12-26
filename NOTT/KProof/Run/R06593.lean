import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,63,2],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008728654817,[],[[33845172047120000,7,2,3],[32309655905770000,7,6,7],[338451720471200000,6,7],[10910818520000000,1,0],[10910818520000000,1,1],[10910818520000000,1,2],[10910818520000000,1,3],[10910818520000000,1,4],[10910818520000000,1,5],[10910818520000000,1,6],[10910818520000000,1,7]]⟩
def wire : List Int := (([8,2,-30070177012162,23,0,0,0,3393245859525,0,0,1,1,0,4233376528905,0,1,0,-840130669380,2,1,1,4509971375250,0,1,0,-1116725515725,3,2,1,5350102044630,0,2,2,-1680261338760,1,-2233451031450,5,2,1,6546491110,0,1,1,8453660075590,7,3,1,1123272006835] ++ [0,2,5,-3350176547175,3,12680490113385,9,2,1,7616802651765,0,1,1,-6766852245720,11,3,1,8733528167490,0,2,9,-3350176547175,3,-10150278368580,13,3,1,3389972613970,0,2,9,12680490113385,5,-10150278368580,15,4,1,4506698129695,0,3,13,-4466902062900,11,16907320151180,7,-13533704491440,23,4]) ++ ([1,1122180924983,0,1,7,4364327408,31,5,1,4505607047843,0,2,23,-16917130614300,15,5455409260,63,6,1,4504515965991,0,1,31,6546491112,127,7,1,469402796025,0,1,63,28245792189762,130,2,1,4040568579225,0,1,2,938805592050,131,3,1,4880699248605,0,2,130,-2520392008140] ++ ([3,1408208388075,135,4,1,653869210810,0,2,131,16907320151180,7,1877611184100,139,4,1,8264125371465,0,2,131,-13533704491440,11,1877611184100,143,5,1,4037295333670,0,3,139,21134150188975,135,-16917130614300,15,2347013980125,151,5,1,652778128958,0,2,135,5455409260,23,2347013980125,159,6,1,4036204251818] ++ [0,3,151,-20300556737160,143,6546491112,31,2816416776150,191,7,1,4035113169966,0,2,159,7637572964,63,3285819572175,255,8,1,0,0,2,191,32280905359728,127,3755222368200])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,127,130,131,135,139,143,151,159,191,255],23,255,-30070177012162,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3393245859525,0,18134405647927,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,127,130,131,135,139,143,151,159,191,255]⟩] [⟨1,4233376528905,0,18974536317307,[(0, -840130669380)],[1,3,5,7,9,11,13,15,23,31,63,127,131,135,139,143,151,159,191,255]⟩]) (HAppend.hAppend [⟨2,4509971375250,0,24871281563517,[(0, -1116725515725)],[2,3,7,11,15,23,31,63,127,130,131,135,139,143,151,159,191,255]⟩] (HAppend.hAppend [⟨3,5350102044630,0,26551542902277,[(2, -1680261338760),(1, -2233451031450)],[3,7,11,15,23,31,63,127,131,135,139,143,151,159,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6546491110,0,10520876241717,[(1, 8453660075590)],[5,7,13,15,23,31,63,127,135,143,151,159,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,1123272006835,0,13871052788892,[(5, -3350176547175),(3, 12680490113385)],[7,15,23,31,63,127,135,143,151,159,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,7616802651765,0,40226604508819,[(1, -6766852245720)],[9,11,13,15,31,63,127,139,143,159,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,8733528167490,0,48920336609514,[(9, -3350176547175),(3, -10150278368580)],[11,15,31,63,127,139,143,159,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,3389972613970,0,27546114395434,[(9, 12680490113385),(5, -10150278368580)],[13,15,31,63,127,143,159,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4506698129695,0,32013016458334,[(13, -4466902062900),(11, 16907320151180),(7, -13533704491440)],[15,31,63,127,143,159,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,1122180924983,0,14335000175657,[(7, 4364327408)],[23,31,63,127,151,159,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4505607047843,0,32007561049074,[(23, -16917130614300),(15, 5455409260)],[31,63,127,159,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,4504515965991,0,32001014557962,[(31, 6546491112)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨13,469402796025,0,3755222368200,[(63, 28245792189762)],[127,255]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,4040568579225,0,26380369747832,[(2, 938805592050)],[130,131,135,139,143,151,159,191,255]⟩] [⟨15,4880699248605,0,28900761755972,[(130, -2520392008140),(3, 1408208388075)],[131,135,139,143,151,159,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,653869210810,0,11993441604792,[(131, 16907320151180),(7, 1877611184100)],[135,143,151,159,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,8264125371465,0,53429239612779,[(131, -13533704491440),(11, 1877611184100)],[139,143,159,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,4037295333670,0,32295089423804,[(139, 21134150188975),(135, -16917130614300),(15, 2347013980125)],[143,159,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,652778128958,0,11987986195532,[(135, 5455409260),(23, 2347013980125)],[151,159,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,4036204251818,0,32288542932692,[(151, -20300556737160),(143, 6546491112),(31, 2816416776150)],[159,191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,4035113169966,0,32280905359728,[(159, 7637572964),(63, 3285819572175)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 32280905359728),(127, 3755222368200)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,127,130,131,135,139,143,151,159,191]⟩
def initial : Sparse.Cells := [(22, 62, 45342876224696),(21, 51, -1585702911336433),(20, 40, -1254860883626337),(19, 9, -165434866375459),(18, 20, -570468963651515),(17, 6, -258270090460722),(16, 6, -106064967247622),(15, 3, -95962994747466),(14, 1, -30248096935837),(13, 11, -56587831835199),(12, 11, -367291545922581),(11, 11, -367363557324813),(10, 3, -66443673523772),(9, 8, -250212135232221),(8, 2, -57603595788409),(7, 3, -127338815791236),(6, 1, -37677159927262),(5, 3, -66456766505996),(4, 1, -22456647605952),(3, 2, -66010922579639),(2, 1, -31186902527887),(1, 1, -30910307681542),(0, 1, -30070177012162)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,16,[]⟩,⟨3,20,[]⟩,⟨5,38,[]⟩,⟨7,12,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def batchB008 : List Choice := [⟨23,4,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,2,[1]⟩,⟨130,6,[]⟩,⟨131,5,[]⟩,⟨135,4,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R06593

namespace NOTTKernel.R06593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06593

namespace NOTTKernel.R06593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06593

namespace NOTTKernel.R06593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06593

namespace NOTTKernel.R06593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06593

namespace NOTTKernel.R06593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06593

namespace NOTTKernel.R06593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R06593

namespace NOTTKernel.R06593
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,63,2],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06593
