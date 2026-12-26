import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004901093448,[],[[313053863319000000,0,3,4],[616879006729600000,0,4,5],[26419015790100000,0,5,6],[4370937782940000000,1,7],[6126366810000000,1,0],[6126366810000000,1,1],[6126366810000000,1,2],[6126366810000000,1,3],[6126366810000000,1,4],[6126366810000000,1,5],[6126366810000000,1,6]]⟩
def wire : List Int := (([8,7,-7305530146152,26,0,0,0,441382235061,0,0,1,1,0,440769598380,0,1,0,612636681,2,1,0,440769598380,0,1,0,612636681,3,2,1,440156961699,0,2,2,1225273362,1,1225273362,5,2,1,440156961699,0,1,1,1225273362,7,3,1,439544325018] ++ ([0,2,5,1837910043,3,1837910043,11,3,1,439544325018,0,1,3,1837910043,15,4,1,438931688337,0,2,11,2450546724,7,2450546724,21,3,1,439544325018,0,1,5,3132376543233,23,4,1,438931688337,0,2,21,2450546724,7,3132989179914,31,5,1,438319051656,0,2] ++ [23,3063183405,15,3063183405,37,3,1,439544325018,0,1,5,6170627977339,39,4,1,438931688337,0,2,37,2450546724,7,6171240614020,47,5,1,438319051656,0,2,39,3063183405,15,6171853250701,53,4,1,438931688337,0,2,37,3132989179914,21,2450546724,55,5,1,438319051656,0,3])) ++ ([53,3063183405,39,3133601816595,23,3063183405,63,6,1,437706414975,0,3,55,3675820086,47,3675820086,31,3675820086,75,4,1,438931688337,0,1,11,266640704625,79,5,1,438319051656,0,2,75,3063183405,15,267253341306,95,6,1,437706414975,0,2,79,3675820086,31,267865977987,111,6] ++ ([1,437706414975,0,2,79,6172465887382,47,3675820086,127,7,1,437093778294,0,3,111,4288456767,95,4288456767,63,4288456767,175,6,1,1225273362,0,1,47,2622562669764,191,7,1,612636681,0,2,175,4288456767,63,3059656448058,239,7,1,612636681,0,2,175,4288456767,111,3059656448058] ++ [255,8,1,0,0,3,239,4901093448,191,4901093448,127,3496750226352])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,175,191,239,255],26,255,-7305530146152,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,441382235061,0,3077422911807,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨1,440769598380,0,3076810275126,[(0, 612636681)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,175,191,239,255]⟩] [⟨2,440769598380,0,3076810275126,[(0, 612636681)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend [⟨3,440156961699,0,3075585001764,[(2, 1225273362),(1, 1225273362)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,440156961699,0,3075585001764,[(1, 1225273362)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,439544325018,0,3073747091721,[(5, 1837910043),(3, 1837910043)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,439544325018,0,3073747091721,[(3, 1837910043)],[11,15,31,47,63,75,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,438931688337,0,3071296544997,[(11, 2450546724),(7, 2450546724)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,439544325018,0,3073747091721,[(5, 3132376543233)],[21,23,31,53,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,438931688337,0,3071296544997,[(21, 2450546724),(7, 3132989179914)],[23,31,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,438319051656,0,3068233361592,[(23, 3063183405),(15, 3063183405)],[31,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,439544325018,0,2637265950108,[(5, 6170627977339)],[37,39,47,53,55,63,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,438931688337,0,2634815403384,[(37, 2450546724),(7, 6171240614020)],[39,47,55,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,438319051656,0,2631752219979,[(39, 3063183405),(15, 6171853250701)],[47,63,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,438931688337,0,3071296544997,[(37, 3132989179914),(21, 2450546724)],[53,55,63,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,438319051656,0,3068233361592,[(53, 3063183405),(39, 3133601816595),(23, 3063183405)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,437706414975,0,3064557541506,[(55, 3675820086),(47, 3675820086),(31, 3675820086)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨17,438931688337,0,3507777686610,[(11, 266640704625)],[75,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨18,438319051656,0,3504714503205,[(75, 3063183405),(15, 267253341306)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,437706414975,0,3501038683119,[(79, 3675820086),(31, 267865977987)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,437706414975,0,3064557541506,[(79, 6172465887382),(47, 3675820086)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,437093778294,0,3496750226352,[(111, 4288456767),(95, 4288456767),(63, 4288456767)],[127,255]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨22,1225273362,0,9189550215,[(47, 2622562669764)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,612636681,0,4901093448,[(175, 4288456767),(63, 3059656448058)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨24,612636681,0,4901093448,[(175, 4288456767),(111, 3059656448058)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 4901093448),(191, 4901093448),(127, 3496750226352)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(25, 122, 91771691605854),(24, 25, 46315544318365),(23, 37, 25160074009610),(22, 9, 13455109270107),(21, 60, -189812808097017),(20, 16, -16132664231573),(19, 16, -99933439354440),(18, 7, -49225053066252),(17, 2, -14070427242882),(16, 28, -74004011917024),(15, 10, -10814069290990),(14, 2, -2168940225008),(13, 9, -10147954757769),(12, 4, -4522454848184),(11, 1, -1133064258770),(10, 9, -53144910830673),(9, 4, -16675460584608),(8, 1, -4171315692876),(7, 5, -36497018896710),(6, 2, -14603708652132),(5, 3, -21905562978198),(4, 1, -7303692236109),(3, 2, -14607384472218),(2, 1, -7304917509471),(1, 1, -7304917509471),(0, 1, -7305530146152)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,96,[]⟩]
def batchB001 : List Choice := [⟨5,41,[]⟩,⟨7,24,[]⟩]
def batchB003 : List Choice := [⟨11,42,[26,27]⟩,⟨15,12,[6]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,5,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,10,[]⟩,⟨79,6,[]⟩]
def batchB016 : List Choice := [⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB016))⟩
end NOTTKernel.R08166

namespace NOTTKernel.R08166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08166

namespace NOTTKernel.R08166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08166

namespace NOTTKernel.R08166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08166

namespace NOTTKernel.R08166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08166

namespace NOTTKernel.R08166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08166

namespace NOTTKernel.R08166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08166

namespace NOTTKernel.R08166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08166

namespace NOTTKernel.R08166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB016))
end NOTTKernel.R08166

namespace NOTTKernel.R08166
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08166
