import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003261946809,[],[[314952088230000000,0,4,5],[638944133068200000,0,5,6],[4614455303700000000,1,7],[4077433510000000,1,0],[4077433510000000,1,1],[4077433510000000,1,2],[4077433510000000,1,3],[4077433510000000,1,4],[4077433510000000,1,5],[4077433510000000,1,6]]⟩
def wire : List Int := (([8,7,-7517580395269,17,0,0,0,464299733827,0,0,1,1,0,463891990476,0,1,0,407743351,2,1,0,463891990476,0,1,0,407743351,3,2,1,463484247125,0,2,2,815486702,1,815486702,5,2,1,463484247125,0,1,1,815486702,7,3,1,463076503774] ++ [0,2,5,1223230053,3,1223230053,15,4,1,462668760423,0,1,7,1630973404,23,4,1,462668760423,0,1,7,1630973404,31,5,1,462261017072,0,2,23,2038716755,15,2038716755,47,5,1,462261017072,0,1,15,3151559599055,63,6,1,461853273721,0,2,47,2446460106]) ++ ([31,2446460106,79,5,1,462261017072,0,1,15,6391480047437,95,6,1,461853273721,0,2,79,2446460106,31,6391887790788,111,6,1,461853273721,0,2,79,3151967342406,47,2446460106,127,7,1,461445530370,0,3,111,2854203457,95,2854203457,63,2854203457,239,7,1,407743351,0,1] ++ [111,3230118712590,255,8,1,0,0,2,239,3261946808,127,3691564242960]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,239,255],17,255,-7517580395269,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,464299733827,0,3702981056788,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨1,463891990476,0,3702573313437,[(0, 407743351)],[1,3,5,7,15,23,31,47,63,79,95,111,127,239,255]⟩] [⟨2,463891990476,0,3702573313437,[(0, 407743351)],[2,3,7,15,23,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,463484247125,0,3701757826735,[(2, 815486702),(1, 815486702)],[3,7,15,23,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,463484247125,0,3701757826735,[(1, 815486702)],[5,7,15,23,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,463076503774,0,3700534596682,[(5, 1223230053),(3, 1223230053)],[7,15,23,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,462668760423,0,3698903623278,[(7, 1630973404)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,462668760423,0,3698903623278,[(7, 1630973404)],[23,31,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,462261017072,0,3696864906523,[(23, 2038716755),(15, 2038716755)],[31,63,95,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,462261017072,0,3235827119504,[(15, 3151559599055)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,461853273721,0,3694418446417,[(47, 2446460106),(31, 2446460106)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,462261017072,0,3696864906523,[(15, 6391480047437)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,461853273721,0,3694418446417,[(79, 2446460106),(31, 6391887790788)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,461853273721,0,3233380659398,[(79, 3151967342406),(47, 2446460106)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,461445530370,0,3691564242960,[(111, 2854203457),(95, 2854203457),(63, 2854203457)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨15,407743351,0,3261946808,[(111, 3230118712590)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,0,0,0,[(239, 3261946808),(127, 3691564242960)],[255]⟩])))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(16, 30, 25880226318186),(15, 6, 12392054851998),(14, 24, -75128942045700),(13, 6, -6988657423542),(12, 9, -10076188087944),(11, 3, -3366068742966),(10, 9, -58132597417182),(9, 3, -13085830088112),(8, 6, -45068785470024),(7, 3, -22540508885277),(6, 3, -22540508885277),(5, 3, -22545401805489),(4, 1, -7516357165216),(3, 2, -15032714330432),(2, 1, -7517172651918),(1, 1, -7517172651918),(0, 1, -7517580395269)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,68,[]⟩]
def batchB001 : List Choice := [⟨5,68,[]⟩]
def batchB002 : List Choice := [⟨7,28,[]⟩,⟨15,10,[]⟩,⟨23,9,[8]⟩,⟨31,5,[4]⟩,⟨47,2,[]⟩,⟨63,3,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R10332

namespace NOTTKernel.R10332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10332

namespace NOTTKernel.R10332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10332

namespace NOTTKernel.R10332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10332

namespace NOTTKernel.R10332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10332

namespace NOTTKernel.R10332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10332

namespace NOTTKernel.R10332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10332

namespace NOTTKernel.R10332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R10332

namespace NOTTKernel.R10332
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10332
