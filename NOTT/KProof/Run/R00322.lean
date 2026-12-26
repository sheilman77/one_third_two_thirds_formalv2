import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,2],0)
def packet : Insertion.Rows.Replay.Packet := ⟨15305368291542000000000,153153287966710708360033140,[1,1,1,2,1,3,3,1,3,6,9],[[6165456717354186310107550200000,0,0,1],[105378825504914540163164160000,7,0,1],[77354216354039190832598220000,7,3,4],[2235283178767546777965423000000000,10,0],[8675212357324800000,24,4,1214711769170000,6827272709332647],[199210102581416720066280000000,1,0],[199210102581416720066280000000,1,1],[199210102581416720066280000000,1,2],[199210102581416720066280000000,1,3],[199210102581416720066280000000,1,4],[1,33,0,1,2235283178767546777965423000000000],[1,34,0,1,60352645826723763005066421000000000],[1,33,1,1,2235283178767546777965423000000000],[1,34,1,0,2235283178767546777965423000000000],[1,33,2,1,2235283178767546777965423000000000],[1,34,2,0,2235283178767546777965423000000000],[1,33,3,1,4470566357535093555930846000000000],[1,34,3,0,2235283178767546777965423000000000],[1,33,5,1,2235283178767546777965423000000000],[1,34,5,0,2235283178767546777965423000000000],[1,33,7,1,6705849536302640333896269000000000],[1,34,7,0,2235283178767546777965423000000000],[1,33,15,1,6705849536302640333896269000000000],[1,34,15,0,2235283178767546777965423000000000],[1,33,18,1,2235283178767546777965423000000000],[1,34,18,0,2235283178767546777965423000000000],[1,33,19,1,6705849536302640333896269000000000],[1,34,19,0,2235283178767546777965423000000000],[1,33,23,1,13411699072605280667792538000000000],[1,34,23,0,2235283178767546777965423000000000],[1,33,31,1,20117548608907921001688807000000000],[1,34,31,0,2235283178767546777965423000000000]]⟩
def wire : List Int := ([5,0,-4844620208772,11,0,0,1,866145659298,-3943233816862,0,1,1,1,5206280535,146045696920,1,0,860939378763,2,1,1,1678971613613,146045696920,1,0,3215470915066,3,2,1,818032234850,146045696920,2,2,1721878757526,1,-1625651908630,5,2,1,3904710401,146045696920,1,1,2603140268,7,3,1,816730664716] ++ ([146045696920,2,5,-2438477862945,3,3904710402,15,4,1,184404705041,146045696920,1,7,2529303838700,18,2,1,1494566908572,146045696920,1,2,368809410082,19,3,1,633627529809,146045696920,2,18,2582818136289,3,553214115123,23,4,1,632325959675,146045696920,2,19,5206280536,7,737618820164,31,5,1,0,146045696920,2] ++ [23,3161629798375,15,922023525205]))
def view : Image := ⟨[0,1,2,3,5,7,15,18,19,23,31],11,31,-4844620208772,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,866145659298,-3943233816862,1876392019991,[],[0,1,2,3,5,7,15,18,19,23,31]⟩] [⟨1,5206280535,146045696920,1015452641228,[(0, 860939378763)],[1,3,5,7,15,19,23,31]⟩]) (HAppend.hAppend [⟨2,1678971613613,146045696920,5177110831833,[(0, 3215470915066)],[2,3,7,15,18,19,23,31]⟩] [⟨3,818032234850,146045696920,3455232074307,[(2, 1721878757526),(1, -1625651908630)],[3,7,15,19,23,31]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3904710401,146045696920,1012849500960,[(1, 2603140268)],[5,7,15,23,31]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,816730664716,146045696920,3451327363905,[(5, -2438477862945),(3, 3904710402)],[7,15,23,31]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,184404705041,146045696920,922023525205,[(7, 2529303838700)],[15,31]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨7,1494566908572,146045696920,5749654215200,[(2, 368809410082)],[18,19,23,31]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨8,633627529809,146045696920,3166836078911,[(18, 2582818136289),(3, 553214115123)],[19,23,31]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨9,632325959675,146045696920,3161629798375,[(19, 5206280536),(7, 737618820164)],[23,31]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,0,146045696920,0,[(23, 3161629798375),(15, 922023525205)],[31]⟩])))))).toArray,[0,1,2,3,5,7,15,18,19,23]⟩
def initial : Sparse.Cells := [(10, 9, 5922251851035),(9, 6, -11911296714989),(8, 3, -2649559701148),(7, 1, -1114294186704),(6, 3, -3902300799841),(5, 3, -11490212315941),(4, 1, -3835031992821),(3, 2, -5224511880979),(2, 1, -1483103596786),(1, 1, -3837635133089),(0, 1, -8787854025634)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,19,21,22,29,37,38,42,48,49,52,53,55,56,57,64,65,68,71,72,75,76,77,80,86,87,90,91,92,96]
def hB000P00000_2 : List Nat := [97,100,101,104,105,108,109,110]
def batchB000 : List Choice := [⟨0,111,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨1,14,[13]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[3]⟩,⟨7,0,[]⟩,⟨15,2,[1]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R00322

namespace NOTTKernel.R00322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00322

namespace NOTTKernel.R00322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00322

namespace NOTTKernel.R00322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00322

namespace NOTTKernel.R00322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(140737488355328, 11, 55091429486344822097297811591372088221961357140400014234660875888831523351500132949428906372784966293372189997250485624187726063348812203119399669461059797216197549018747028704172119946152701106019606552362372133332787117721071059517302876422154677507965069428438697625086227200319394837314052518170924491890726060923424704772066050151284031578122)] 7 1107056933988414261248)]
theorem rootB000 : Sparse.beginGate view 0 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(281474976710656, 5, 11753681749727720470150470826216362884814140844843518782637603993406666450325781180468883245253158368807426109799064354246176411421763961745912403565077282164746)] 3 62928901),(Sparse.frame 127 [(140737488355328, 11, 55091429486344822097297811591372088221961357140400014234660875888831523351500132949428906372784966293372189997250485624187726063348812203119399669461059797216197549018747028704172119946152701106019606552362372133332787117721071059517302876422154677507965069428438697625086227200319394837314052518170924491890726060923424704772066050151284031578122)] 2 30727)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 111 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 15 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00322

namespace NOTTKernel.R00322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 0 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00322

namespace NOTTKernel.R00322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00322

namespace NOTTKernel.R00322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R00322

namespace NOTTKernel.R00322
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,2],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00322
