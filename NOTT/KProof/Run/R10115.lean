import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10115
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,15,63,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001392458535,[],[[758195436298100000,0,1,2],[150016102306500000,0,6,7],[22947115348850000,2,1,2],[4589423069770000000,32,8,100,997,9970,3],[1547176150000000,1,0],[1547176150000000,1,1],[1547176150000000,1,2],[1547176150000000,1,3],[1547176150000000,1,4],[1547176150000000,1,5],[1547176150000000,1,6],[1547176150000000,1,7],[1547176150000000,1,8]]⟩
def wire : List Int := (([9,7,-7310176746836,20,0,0,0,460334765512,0,0,1,1,0,460180047897,0,1,0,154717615,2,1,0,1237740920,0,1,0,459097024592,3,2,1,1083023305,0,2,2,309435230,1,918194049184,5,2,1,918967637259,0,1,1,6664379184257,7,3,1,459870612667] ++ [0,2,5,1377291073776,3,-1376362768086,15,4,1,459715895052,0,1,7,618870460,21,3,1,918812919644,0,1,5,464152845,23,4,1,459715895052,0,2,21,1836388098368,7,618870460,31,5,1,459561177437,0,2,23,773588075,15,773588075,47,5,1,459561177437,0,1]) ++ ([15,773588075,63,6,1,459406459822,0,2,47,928305690,31,928305690,79,5,1,459561177437,0,1,15,773588075,95,6,1,459406459822,0,2,79,928305690,31,928305690,111,6,1,459406459822,0,2,79,928305690,47,928305690,127,7,1,459251742207,0,3,111,1083023305] ++ [95,1083023305,63,1083023305,191,7,1,459251742207,0,1,63,1501244046370,255,8,1,459097024592,0,2,191,1237740920,127,1237740920,447,8,1,154717615,0,1,191,3672776196736,511,9,1,0,0,2,447,1392458535,255,4131873221328]))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,191,255,447,511],20,511,-7310176746836,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,460334765512,0,3219558441514,[],[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,191,255,447,511]⟩] [⟨1,460180047897,0,3678346030876,[(0, 154717615)],[1,3,5,7,15,21,23,31,47,63,79,95,111,127,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,1237740920,0,2760461416922,[(0, 459097024592)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,447,511]⟩] [⟨3,1083023305,0,2760151981692,[(2, 309435230),(1, 918194049184)],[3,7,15,23,31,47,63,79,95,111,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,918967637259,0,5513805823554,[(1, 6664379184257)],[5,7,15,21,23,31,47,63,79,95,111,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,459870612667,0,4136514749778,[(5, 1377291073776),(3, -1376362768086)],[7,15,23,31,47,63,79,95,111,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,459715895052,0,4135895879318,[(7, 618870460)],[15,31,47,63,79,95,111,127,191,255,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨7,918812919644,0,5972283977686,[(5, 464152845)],[21,23,31,63,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,459715895052,0,4135895879318,[(21, 1836388098368),(7, 618870460)],[23,31,63,95,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨9,459561177437,0,4135122291243,[(23, 773588075),(15, 773588075)],[31,63,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,459561177437,0,4135122291243,[(15, 773588075)],[47,63,111,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,459406459822,0,4134193985553,[(47, 928305690),(31, 928305690)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,459561177437,0,4135122291243,[(15, 773588075)],[79,95,111,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,459406459822,0,4134193985553,[(79, 928305690),(31, 928305690)],[95,127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,459406459822,0,4134193985553,[(79, 928305690),(47, 928305690)],[111,127,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,459251742207,0,4133110962248,[(111, 1083023305),(95, 1083023305),(63, 1083023305)],[127,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨16,459251742207,0,3674168655271,[(63, 1501244046370)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,459097024592,0,4131873221328,[(191, 1237740920),(127, 1237740920)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨18,154717615,0,1392458535,[(191, 3672776196736)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 1392458535),(255, 4131873221328)],[511]⟩]))))))).toArray,[3,5,7,15,21,23,31,47,63,79,95,111,127,191,255,447]⟩
def initial : Sparse.Cells := [(19, 46, 6764379982720),(18, 10, 7162973885866),(17, 36, -149159954456304),(16, 10, -29564788081494),(15, 26, -119639725047930),(14, 6, -30513426563472),(13, 10, -44577228545194),(12, 3, -15259498198806),(11, 10, -44577228545194),(10, 3, -15259498198806),(9, 7, -29327013403288),(8, 4, -14070609556782),(7, 1, -645178692119),(6, 3, -15261818963031),(5, 3, -15263675574411),(4, 1, -645642844964),(3, 2, -13242598267051),(2, 1, -6851079722244),(1, 1, -7310022029221),(0, 1, -7310176746836)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,65,[]⟩,⟨5,6,[]⟩,⟨7,10,[]⟩,⟨15,8,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]
def batchB007 : List Choice := [⟨47,4,[]⟩,⟨63,0,[]⟩,⟨79,4,[]⟩,⟨95,0,[]⟩,⟨111,2,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R10115

namespace NOTTKernel.R10115
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10115

namespace NOTTKernel.R10115
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10115

namespace NOTTKernel.R10115
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10115

namespace NOTTKernel.R10115
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10115

namespace NOTTKernel.R10115
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10115

namespace NOTTKernel.R10115
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R10115

namespace NOTTKernel.R10115
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,15,63,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10115
