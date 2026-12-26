import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,47,191],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038513627406,[],[[29769448655200000,4,4,5],[15978751565700000,3,6,7,6],[137906970895000000000,5,5,7],[4553458270172000,12,4,7],[242557637836200000000,26,8,20,177],[42792919340000000,1,0],[42792919340000000,1,1],[42792919340000000,1,2],[42792919340000000,1,3],[42792919340000000,1,4],[42792919340000000,1,5],[42792919340000000,1,6],[42792919340000000,1,7],[42792919340000000,1,8]]⟩
def wire : List Int := (([9,1,-32721898587895,21,0,0,0,4889666384127,0,0,1,1,1,4885387092193,0,1,0,4279291934,2,1,1,4885387092193,0,1,0,4279291934,3,2,1,4881107800259,0,2,2,8558583868,1,8558583868,5,2,1,4881107800259,0,1,1,8558583868,7,3,1,4898500666946] ++ [0,2,5,-52178600061,3,-52178600061,15,4,1,5068660743485,0,1,7,-680640306156,23,4,1,21396459668,0,1,7,19508416829112,31,5,1,191556536207,0,2,23,-850800382695,15,24385521036390,47,5,1,5064589837693,0,1,15,20354528960,63,6,1,187485630415,0,2,47,29262625243668]) ++ ([31,24425434752,79,5,1,4889733696938,0,1,15,894635232735,95,6,1,12629489660,0,2,79,29262625243668,31,1073562279282,111,6,1,4885662791146,0,2,79,24425434752,47,1073562279282,127,7,1,8558583868,0,3,111,34139729450946,95,28496340544,63,1252489325829,175,6,1,9911463302483,0,1] ++ ([47,-29081240788740,191,7,1,5034359095205,0,2,175,34139729450946,63,-33928114253530,239,7,1,9732536255936,0,2,175,1252489325829,111,-33928114253530,255,8,1,4855432048658,0,3,239,39016833658224,191,1431416372376,127,-38774987718320,447,8,1,178927046547,0,1,191,38843456389264,511,9,1,0,0,2] ++ [447,1610343418923,255,43698888437922])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,447,511],21,511,-32721898587895,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4889666384127,0,24644235061586,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩] [⟨1,4885387092193,0,24639955769652,[(0, 4279291934)],[1,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩]) (HAppend.hAppend [⟨2,4885387092193,0,24639955769652,[(0, 4279291934)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩] [⟨3,4881107800259,0,24631397185784,[(2, 8558583868),(1, 8558583868)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4881107800259,0,24631397185784,[(1, 8558583868)],[5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4898500666946,0,24683575785845,[(5, -52178600061),(3, -52178600061)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5068660743485,0,30411480375818,[(7, -680640306156)],[15,31,47,63,79,95,111,127,175,191,239,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,21396459668,0,5175158956733,[(7, 19508416829112)],[23,31,63,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,191556536207,0,6025959339428,[(23, -850800382695),(15, 24385521036390)],[31,63,95,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,5064589837693,0,35439015289099,[(15, 20354528960)],[47,63,111,127,175,191,239,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,187485630415,0,6176390045431,[(47, 29262625243668),(31, 24425434752)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,4889733696938,0,34215022303814,[(15, 894635232735)],[79,95,111,127,239,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,12629489660,0,4952397060146,[(79, 29262625243668),(31, 1073562279282)],[95,127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,4885662791146,0,39063630170548,[(79, 24425434752),(47, 1073562279282)],[111,127,239,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,8558583868,0,4923900719602,[(111, 34139729450946),(95, 28496340544),(63, 1252489325829)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,9911463302483,0,74593529259133,[(47, -29081240788740)],[175,191,239,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5034359095205,0,40453799808187,[(175, 34139729450946),(63, -33928114253530)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨17,9732536255936,0,82715722096146,[(175, 1252489325829),(111, -33928114253530)],[239,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4855432048658,0,43698888437922,[(239, 39016833658224),(191, 1431416372376),(127, -38774987718320)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨19,178927046547,0,1610343418923,[(191, 38843456389264)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 1610343418923),(255, 43698888437922)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,447]⟩
def initial : Sparse.Cells := [(20, 57, 230240436483387),(19, 12, -6130752163539),(18, 45, -1749402912086640),(17, 9, -581931860460636),(16, 12, -472252228834707),(15, 3, -187508297634270),(14, 24, -132947616944145),(13, 6, -194612345282673),(12, 9, -72892428093000),(11, 3, -97641733156725),(10, 9, -81810091271505),(9, 3, -100264575268050),(8, 6, -69479944342971),(7, 3, -39758467449126),(6, 3, -100325638854930),(5, 3, -98283717936462),(4, 1, -32709060712093),(3, 2, -65418121424186),(2, 1, -32717619295961),(1, 1, -32717619295961),(0, 1, -32721898587895)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,58,[]⟩]
def batchB001 : List Choice := [⟨2,61,[]⟩]
def batchB002 : List Choice := [⟨3,62,[]⟩]
def batchB003 : List Choice := [⟨5,62,[]⟩]
def batchB004 : List Choice := [⟨7,63,[]⟩,⟨15,22,[]⟩]
def batchB006 : List Choice := [⟨23,60,[]⟩,⟨31,20,[]⟩,⟨47,4,[]⟩,⟨63,4,[]⟩]
def batchB010 : List Choice := [⟨79,4,[]⟩,⟨95,4,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB004) (HAppend.hAppend batchB006 batchB010)))⟩
end NOTTKernel.R07755

namespace NOTTKernel.R07755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07755

namespace NOTTKernel.R07755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07755

namespace NOTTKernel.R07755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07755

namespace NOTTKernel.R07755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07755

namespace NOTTKernel.R07755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07755

namespace NOTTKernel.R07755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07755

namespace NOTTKernel.R07755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07755

namespace NOTTKernel.R07755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07755

namespace NOTTKernel.R07755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07755

namespace NOTTKernel.R07755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07755

namespace NOTTKernel.R07755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB004) (Sparse.both passB006 passB010)))
end NOTTKernel.R07755

namespace NOTTKernel.R07755
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,47,191],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07755
