import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07627
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,1,7],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003920954549,[],[[252365352823600000,0,3,4],[292800667744600000,0,4,5],[387817430490700000,0,5,6],[1208365384540000,7,4,5],[4373364248270000000,1,6],[11255266249500000,4,5,6],[5601363640000000,1,0],[5601363640000000,1,1],[5601363640000000,1,2],[5601363640000000,1,3],[5601363640000000,1,4],[5601363640000000,1,5]]⟩
def wire : List Int := (([7,3,-6676633199926,24,0,0,0,440697243008,0,0,1,1,1,478364862107,0,1,0,-37667619099,2,1,1,440137106644,0,1,0,560136364,3,2,1,477804725743,0,2,2,-75335238198,1,1120272728,5,2,1,477804725743,0,1,1,1120272728,7,3,1,485438423209] ++ [0,2,5,-22901092398,3,-22901092398,15,4,1,484878286845,0,1,7,2240545456,23,4,1,334007826759,0,1,7,3129375914036,31,5,1,333447690395,0,2,23,2800681820,15,757152982250,33,2,1,477894767873,0,1,1,2928946865914,35,3,1,477334631509,0,2,33,1680409092]) ++ ([3,2929416960148,37,3,1,477334631509,0,2,33,1680409092,5,2929416960148,39,4,1,484968328975,0,3,37,-30534789864,35,-30534789864,7,2929887054382,47,5,1,484408192611,0,2,39,2800681820,15,2930357148616,55,5,1,333537732525,0,2,39,3280806510486,23,2350471170,63,6,1,332977596161] ++ ([0,3,55,3360818184,47,908583578700,31,2820565404,71,4,1,152460827048,0,1,7,5210084689551,79,5,1,151900690684,0,2,71,2800681820,15,5543062285712,87,5,1,1030230598,0,2,71,3280806510486,23,5543062285712,95,6,1,470094234,0,3,87,3360818184,79,908583578700,31,5876039881873] ++ [103,5,1,151990732814,0,2,71,2930357148616,39,1664887980805,111,6,1,151430596450,0,3,103,3360818184,79,2930827242850,47,1997865576966,119,6,1,560136364,0,3,103,3432237106936,87,2820565404,55,1997865576966,127,7,1,0,0,4,119,3920954548,111,1060014175150,95,3290659638,63,2330843173127])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,33,35,37,39,47,55,63,71,79,87,95,103,111,119,127],24,127,-6676633199926,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,440697243008,0,2995381072005,[],[0,1,2,3,5,7,15,23,31,33,35,37,39,47,55,63,71,79,87,95,103,111,119,127]⟩] [⟨1,478364862107,0,3071276446567,[(0, -37667619099)],[1,3,5,7,15,23,31,33,35,37,39,47,55,63,71,79,87,95,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,440137106644,0,2994820935641,[(0, 560136364)],[2,3,7,15,23,31,35,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨3,477804725743,0,3070156173839,[(2, -75335238198),(1, 1120272728)],[3,7,15,23,31,35,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,477804725743,0,3070156173839,[(1, 1120272728)],[5,7,15,23,31,37,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,485438423209,0,3093057266237,[(5, -22901092398),(3, -22901092398)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,484878286845,0,3090816720781,[(7, 2240545456)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,334007826759,0,2004137002684,[(7, 3129375914036)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,333447690395,0,2333663738531,[(23, 2800681820),(15, 757152982250)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,477894767873,0,2699408593367,[(1, 2928946865914)],[33,35,37,39,47,55,63,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨10,477334631509,0,2697728184275,[(33, 1680409092),(3, 2929416960148)],[35,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨11,477334631509,0,2697728184275,[(33, 1680409092),(5, 2929416960148)],[37,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,484968328975,0,2728262974139,[(37, -30534789864),(35, -30534789864),(7, 2929887054382)],[39,47,55,63,103,111,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,484408192611,0,3057879752116,[(39, 2800681820),(15, 2930357148616)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,333537732525,0,2001786531514,[(39, 3280806510486),(23, 2350471170)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,332977596161,0,2330843173127,[(55, 3360818184),(47, 908583578700),(31, 2820565404)],[63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,152460827048,0,914674920158,[(7, 5210084689551)],[71,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,151900690684,0,911874238338,[(71, 2800681820),(15, 5543062285712)],[79,95,111,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,1030230598,0,6651477822,[(71, 3280806510486),(23, 5543062285712)],[87,95,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,470094234,0,3290659638,[(87, 3360818184),(79, 908583578700),(31, 5876039881873)],[95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,151990732814,0,1063374993334,[(71, 2930357148616),(39, 1664887980805)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,151430596450,0,1060014175150,[(103, 3360818184),(79, 2930827242850),(47, 1997865576966)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨22,560136364,0,3920954548,[(103, 3432237106936),(87, 2820565404),(55, 1997865576966)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,0,0,0,[(119, 3920954548),(111, 1060014175150),(95, 3290659638),(63, 2330843173127)],[127]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,33,35,37,39,47,55,63,71,79,87,95,103,111,119]⟩
def initial : Sparse.Cells := [(23, 102, 52684178686248),(22, 28, 42501508909616),(21, 28, -23684946496448),(20, 11, -13072394370277),(19, 18, 14688332820912),(18, 6, 10997042856259),(17, 6, -8218380735479),(16, 3, -4616218602895),(15, 28, -75933740900416),(14, 11, -15171192491712),(13, 11, -41992625194442),(12, 8, -30566351059670),(11, 2, -7567437130168),(10, 3, -11389428471780),(9, 1, -3785353953111),(8, 6, -28818234972410),(7, 3, -10858344929440),(6, 3, -20239751035180),(5, 3, -20246472671548),(4, 1, -6713180546297),(3, 2, -13464588848057),(2, 1, -6676073063562),(1, 1, -6714300819025),(0, 1, -6676633199926)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,64,[]⟩]
def batchB001 : List Choice := [⟨2,55,[]⟩,⟨3,27,[]⟩]
def batchB003 : List Choice := [⟨5,23,[]⟩,⟨7,16,[]⟩,⟨15,12,[10]⟩,⟨23,4,[]⟩,⟨31,3,[2]⟩,⟨33,7,[]⟩,⟨35,5,[]⟩,⟨37,5,[]⟩,⟨39,3,[]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩]
def batchB015 : List Choice := [⟨71,4,[2,3]⟩,⟨79,2,[1]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB015))⟩
end NOTTKernel.R07627

namespace NOTTKernel.R07627
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07627

namespace NOTTKernel.R07627
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07627

namespace NOTTKernel.R07627
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07627

namespace NOTTKernel.R07627
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07627

namespace NOTTKernel.R07627
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07627

namespace NOTTKernel.R07627
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07627

namespace NOTTKernel.R07627
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07627

namespace NOTTKernel.R07627
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB015))
end NOTTKernel.R07627

namespace NOTTKernel.R07627
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,1,7],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07627
