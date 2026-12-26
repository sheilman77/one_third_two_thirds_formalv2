import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07772
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,63,191],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006083609337,[],[[381728174993900000,3,6,7,6],[309135912503050000000,26,8,20,177],[6759565930000000,1,0],[6759565930000000,1,1],[6759565930000000,1,2],[6759565930000000,1,3],[6759565930000000,1,4],[6759565930000000,1,5],[6759565930000000,1,6],[6759565930000000,1,7],[6759565930000000,1,8]]⟩
def wire : List Int := (([9,1,-53070036657657,19,0,0,0,6188801859397,0,0,1,1,1,6188125902804,0,1,0,675956593,2,1,1,6188125902804,0,1,0,675956593,3,2,1,6187449946211,0,2,2,1351913186,1,1351913186,5,2,1,6187449946211,0,1,1,1351913186,7,3,1,6186773989618] ++ [0,2,5,2027869779,3,2027869779,15,4,1,6541105235770,0,1,7,-1417324984608,23,4,1,6186098033025,0,1,7,2703826372,31,5,1,6540429279177,0,2,23,-1771656230760,15,3379782965,47,5,1,6540429279177,0,1,15,3379782965,63,6,1,6539753322584,0,2,47,4055739558]) ++ ([31,4055739558,79,5,1,2368140326494,0,1,15,20864824546380,95,6,1,2367464369901,0,2,79,4055739558,31,25037789455656,111,6,1,2367464369901,0,2,79,4055739558,47,25037789455656,127,7,1,2366788413308,0,3,111,4731696151,95,4731696151,63,29210754364932,191,7,1,10356359115930,0,1] ++ [63,-26716240553422,255,8,1,6183394206654,0,2,191,33383719274208,127,-30532846346768,447,8,1,4172964909276,0,1,191,49467153653232,511,9,1,0,0,2,447,37556684183484,255,55650547859886]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,447,511],19,511,-53070036657657,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,6188801859397,0,44578044250157,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,447,511]⟩] [⟨1,6188125902804,0,44577368293564,[(0, 675956593)],[1,3,5,7,15,23,31,47,63,79,95,111,127,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,6188125902804,0,44577368293564,[(0, 675956593)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,447,511]⟩] [⟨3,6187449946211,0,44576016380378,[(2, 1351913186),(1, 1351913186)],[3,7,15,23,31,47,63,79,95,111,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6187449946211,0,44576016380378,[(1, 1351913186)],[5,7,15,23,31,47,63,79,95,111,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6186773989618,0,44573988510599,[(5, 2027869779),(3, 2027869779)],[7,15,23,31,47,63,79,95,111,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6541105235770,0,45991313495207,[(7, -1417324984608)],[15,31,47,63,79,95,111,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,6186098033025,0,48388566434165,[(7, 2703826372)],[23,31,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6540429279177,0,50160222664925,[(23, -1771656230760),(15, 3379782965)],[31,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,6540429279177,0,50160222664925,[(15, 3379782965)],[47,63,111,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,6539753322584,0,54328455878050,[(47, 4055739558),(31, 4055739558)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,2368140326494,0,25126488948827,[(15, 20864824546380)],[79,95,111,127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2367464369901,0,25122433209269,[(79, 4055739558),(31, 25037789455656)],[95,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,2367464369901,0,25122433209269,[(79, 4055739558),(47, 25037789455656)],[111,127,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2366788413308,0,25117701513118,[(111, 4731696151),(95, 4731696151),(63, 29210754364932)],[127,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,10356359115930,0,87023837836716,[(63, -26716240553422)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,6183394206654,0,55650547859886,[(191, 33383719274208),(127, -30532846346768)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨17,4172964909276,0,37556684183484,[(191, 49467153653232)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 37556684183484),(255, 55650547859886)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,447]⟩
def initial : Sparse.Cells := [(18, 42, 27648845441883),(17, 9, -286589637131601),(16, 33, -1860239754454110),(15, 9, -731794020010689),(14, 24, -696110895588861),(13, 6, -189169686842565),(12, 9, -278561118443058),(11, 3, -100855444068981),(10, 9, -491347855029891),(9, 3, -163439778359226),(8, 6, -327944578326687),(7, 3, -159189831275181),(6, 3, -163449917708121),(5, 3, -159197942754297),(4, 1, -53068008787878),(3, 2, -106136017575756),(2, 1, -53069360701064),(1, 1, -53069360701064),(0, 1, -53070036657657)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,11,[]⟩,⟨2,10,[]⟩,⟨3,9,[]⟩,⟨5,9,[]⟩,⟨7,8,[]⟩,⟨15,6,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,2,[]⟩,⟨63,0,[]⟩,⟨79,4,[]⟩,⟨95,2,[]⟩,⟨111,2,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07772

namespace NOTTKernel.R07772
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07772

namespace NOTTKernel.R07772
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07772

namespace NOTTKernel.R07772
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07772

namespace NOTTKernel.R07772
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07772

namespace NOTTKernel.R07772
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07772

namespace NOTTKernel.R07772
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,63,191],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07772
