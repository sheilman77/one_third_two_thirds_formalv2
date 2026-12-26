import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,15,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003773789096,[],[[343636352898100000,0,3,4],[610309919795900000,0,4,5],[4610089966970000000,1,7],[4717236370000000,1,0],[4717236370000000,1,1],[4717236370000000,1,2],[4717236370000000,1,3],[4717236370000000,1,4],[4717236370000000,1,5],[4717236370000000,1,6]]⟩
def wire : List Int := (([8,7,-7516062001928,25,0,0,0,464311062156,0,0,1,1,0,463839338519,0,1,0,471723637,2,1,0,463839338519,0,1,0,471723637,3,2,1,463367614882,0,2,2,943447274,1,943447274,5,2,1,463367614882,0,1,1,943447274,7,3,1,462895891245] ++ ([0,2,5,1415170911,3,1415170911,11,3,1,462895891245,0,1,3,1415170911,15,4,1,462424167608,0,2,11,1886894548,7,1886894548,21,3,1,462895891245,0,1,5,3437778699892,23,4,1,462424167608,0,2,21,1886894548,7,3438250423529,31,5,1,461952443971,0,2] ++ [23,2358618185,15,2358618185,39,4,1,462424167608,0,1,7,6104986092507,47,5,1,461952443971,0,2,39,2358618185,15,6105457816144,55,5,1,461952443971,0,2,39,3438722147166,23,2358618185,63,6,1,461480720334,0,3,55,2830341822,47,2830341822,31,2830341822,79,5,1,461952443971])) ++ ([0,1,15,2358618185,95,6,1,461480720334,0,2,79,2830341822,31,2830341822,111,6,1,461480720334,0,2,79,6105929539781,47,2830341822,127,7,1,461008996697,0,3,111,3302065459,95,3302065459,63,3302065459,167,5,1,1415170911,0,1,39,2305044983485,175,6,1,943447274] ++ ([0,2,167,2830341822,47,2766053980182,183,6,1,943447274,0,2,167,3439193870803,55,2766053980182,191,7,1,471723637,0,3,183,3302065459,175,3302065459,63,3227062976879,239,7,1,471723637,0,2,175,3302065459,111,3227062976879,255,8,1,0,0,3,239,3773789096,191,3773789096] ++ [127,3688071973576])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255],25,255,-7516062001928,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,464311062156,0,3240742962352,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] [⟨1,463839338519,0,3240271238715,[(0, 471723637)],[1,3,5,7,11,15,21,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩]) (HAppend.hAppend [⟨2,463839338519,0,3240271238715,[(0, 471723637)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend [⟨3,463367614882,0,3239327791441,[(2, 943447274),(1, 943447274)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,463367614882,0,3239327791441,[(1, 943447274)],[5,7,15,21,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,462895891245,0,3237912620530,[(5, 1415170911),(3, 1415170911)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,462895891245,0,3237912620530,[(3, 1415170911)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,462424167608,0,3236025725982,[(11, 1886894548),(7, 1886894548)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,462895891245,0,2777375347470,[(5, 3437778699892)],[21,23,31,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,462424167608,0,2775488452922,[(21, 1886894548),(7, 3438250423529)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,461952443971,0,3233667107797,[(23, 2358618185),(15, 2358618185)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,462424167608,0,2314951179862,[(7, 6104986092507)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,461952443971,0,2773129834737,[(39, 2358618185),(15, 6105457816144)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,461952443971,0,2773129834737,[(39, 3438722147166),(23, 2358618185)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,461480720334,0,3230836765975,[(55, 2830341822),(47, 2830341822),(31, 2830341822)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,461952443971,0,3694204380857,[(15, 2358618185)],[79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,461480720334,0,3691374039035,[(79, 2830341822),(31, 2830341822)],[95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,461480720334,0,3230836765975,[(79, 6105929539781),(47, 2830341822)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,461008996697,0,3688071973576,[(111, 3302065459),(95, 3302065459),(63, 3302065459)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 39 (default : Site)) (HAppend.hAppend [⟨19,1415170911,0,9906196377,[(39, 2305044983485)],[167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,943447274,0,7075854555,[(167, 2830341822),(47, 2766053980182)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,943447274,0,7075854555,[(167, 3439193870803),(55, 2766053980182)],[183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,471723637,0,3773789096,[(183, 3302065459),(175, 3302065459),(63, 3227062976879)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨23,471723637,0,3773789096,[(175, 3302065459),(111, 3227062976879)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 3773789096),(191, 3773789096),(127, 3688071973576)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239]⟩
def initial : Sparse.Cells := [(24, 120, 79111714069680),(23, 24, 37328631040048),(22, 45, 38056727988593),(21, 10, 22171296986474),(20, 11, 13580225519268),(19, 3, 2690398247658),(18, 51, -184625707058961),(17, 13, -18239735898696),(16, 14, -91340727161790),(15, 5, -37544930736865),(14, 24, -75213649336884),(13, 7, -10199060734867),(12, 8, -11247095595312),(11, 3, -4224736702797),(10, 9, -53835421210433),(9, 4, -16299924946308),(8, 1, -4076868131125),(7, 5, -37556723827790),(6, 2, -15026463320212),(5, 3, -22539694980318),(4, 1, -7514646831017),(3, 2, -15029293662034),(2, 1, -7515590278291),(1, 1, -7515590278291),(0, 1, -7516062001928)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,83,[]⟩]
def batchB001 : List Choice := [⟨5,52,[]⟩,⟨7,28,[]⟩]
def batchB003 : List Choice := [⟨11,33,[21,22]⟩,⟨15,18,[6,7]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,13,[1,2,10]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,6,[]⟩,⟨95,4,[1]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩]
def batchB018 : List Choice := [⟨183,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB018))⟩
end NOTTKernel.R08503

namespace NOTTKernel.R08503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08503

namespace NOTTKernel.R08503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08503

namespace NOTTKernel.R08503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08503

namespace NOTTKernel.R08503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08503

namespace NOTTKernel.R08503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08503

namespace NOTTKernel.R08503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08503

namespace NOTTKernel.R08503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08503

namespace NOTTKernel.R08503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB018))
end NOTTKernel.R08503

namespace NOTTKernel.R08503
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,15,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08503
