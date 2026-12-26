import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,31,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003835132271,[],[[694938153551900000,0,3,4],[228884296246000000,0,5,6],[38088775101000000000,25,7,20,173],[4793915340000000,1,0],[4793915340000000,1,1],[4793915340000000,1,2],[4793915340000000,1,3],[4793915340000000,1,4],[4793915340000000,1,5],[4793915340000000,1,6],[4793915340000000,1,7]]⟩
def wire : List Int := (([8,1,-9694627492567,19,0,0,0,765610634292,0,0,1,1,1,765131242758,0,1,0,479391534,2,1,1,765131242758,0,1,0,479391534,3,2,1,764651851224,0,2,2,958783068,1,958783068,5,2,1,764651851224,0,1,1,958783068,7,3,1,764172459690] ++ [0,2,5,1438174602,3,1438174602,11,3,1,764172459690,0,1,3,1438174602,15,4,1,763693068156,0,2,11,1917566136,7,1917566136,21,3,1,764172459690,0,1,5,6950819710121,23,4,1,763693068156,0,2,21,1917566136,7,6951299101655,31,5,1,763213676622,0,2]) ++ ([23,2396957670,15,2396957670,39,4,1,763693068156,0,1,7,1917566136,47,5,1,763213676622,0,2,39,2396957670,15,2396957670,55,5,1,763213676622,0,2,39,6951778493189,23,2396957670,63,6,1,762734285088,0,3,55,2876349204,47,2876349204,31,2876349204,95,6,1,762734285088] ++ [0,1,31,2291719311664,127,7,1,762254893554,0,2,95,3355740738,63,3355740738,223,7,1,479391534,0,1,95,5335784254878,255,8,1,0,0,2,223,3835132272,127,6098039148432]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,223,255],19,255,-9694627492567,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,765610634292,0,6111462111384,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,223,255]⟩] [⟨1,765131242758,0,6110982719850,[(0, 479391534)],[1,3,5,7,11,15,21,23,31,39,47,55,63,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,765131242758,0,6110982719850,[(0, 479391534)],[2,3,7,11,15,23,31,39,47,55,63,95,127,223,255]⟩] [⟨3,764651851224,0,6110023936782,[(2, 958783068),(1, 958783068)],[3,7,11,15,23,31,39,47,55,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,764651851224,0,6110023936782,[(1, 958783068)],[5,7,15,21,23,31,39,47,55,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,764172459690,0,6108585762180,[(5, 1438174602),(3, 1438174602)],[7,15,23,31,39,47,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,764172459690,0,6108585762180,[(3, 1438174602)],[11,15,31,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,763693068156,0,6106668196044,[(11, 1917566136),(7, 1917566136)],[15,31,47,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,764172459690,0,6108585762180,[(5, 6950819710121)],[21,23,31,55,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,763693068156,0,6106668196044,[(21, 1917566136),(7, 6951299101655)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,763213676622,0,6104271238374,[(23, 2396957670),(15, 2396957670)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,763693068156,0,6106668196044,[(7, 1917566136)],[39,47,55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,763213676622,0,6104271238374,[(39, 2396957670),(15, 2396957670)],[47,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,763213676622,0,6104271238374,[(39, 6951778493189),(23, 2396957670)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,762734285088,0,6101394889170,[(55, 2876349204),(47, 2876349204),(31, 2876349204)],[63,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,762734285088,0,5339619387150,[(31, 2291719311664)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,762254893554,0,6098039148432,[(95, 3355740738),(63, 3355740738)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨17,479391534,0,3835132272,[(95, 5335784254878)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(223, 3835132272),(127, 6098039148432)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,223]⟩
def initial : Sparse.Cells := [(18, 42, 15888496971275),(17, 9, 9258128664941),(16, 33, -194639439782370),(15, 9, -38763929628961),(14, 24, -155986249597763),(13, 7, -19166385588266),(12, 8, -77499492956456),(11, 3, -29069500731681),(10, 9, -59389403433937),(9, 4, -10961808166832),(8, 1, -2742369607844),(7, 5, -48449167886135),(6, 2, -19383502286726),(5, 3, -29075253430089),(4, 1, -9693189317965),(3, 2, -19386378635930),(2, 1, -9694148101033),(1, 1, -9694148101033),(0, 1, -9694627492567)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,40,[]⟩,⟨2,35,[]⟩]
def batchB002 : List Choice := [⟨3,25,[]⟩,⟨5,16,[]⟩,⟨7,8,[]⟩,⟨11,14,[]⟩,⟨15,8,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R06964

namespace NOTTKernel.R06964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06964

namespace NOTTKernel.R06964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06964

namespace NOTTKernel.R06964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06964

namespace NOTTKernel.R06964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06964

namespace NOTTKernel.R06964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06964

namespace NOTTKernel.R06964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R06964

namespace NOTTKernel.R06964
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,31,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06964
