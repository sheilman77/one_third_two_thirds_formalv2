import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,13,31],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005811247862,[],[[211004604385900000,4,1,2],[162510816201000000,4,5,6],[19446084527470000,7,6,7],[221019129752400000,4,7,8],[2110046043859000000,27,9418],[6456942070000000,1,0],[6456942070000000,1,1],[6456942070000000,1,2],[6456942070000000,1,3],[6456942070000000,1,4],[6456942070000000,1,5],[6456942070000000,1,6],[6456942070000000,1,7],[6456942070000000,1,8]]⟩
def wire : List Int := (([9,6,-16949382015177,30,0,0,0,2269468643708,-12660276263154,0,1,1,0,2422434301494,-12660276263154,1,0,-152965657786,2,1,1,5165553650,0,1,0,2264303090058,3,2,1,158131211436,0,2,2,-305931315572,1,4528606180116,5,2,1,4378223299154,-12660276263154,1,1,-3911577995320,7,3,1,2113920209096] ++ ([0,2,5,6792909270174,3,-5867366992980,9,2,1,2421788607287,-12660276263154,1,1,1291388414,11,3,1,157485517229,0,2,9,6792909270174,3,1937082621,13,3,1,5021811962338,-12660276263154,2,9,-7800070065153,5,-1930765989552,15,4,1,2757508872280,0,3,13,9057212360232,11,-10400093420204,7,-2574354652736,23,4] ++ [1,2231582389084,0,1,7,-470648719952,31,5,1,3154380852923,0,2,23,-4613992319195,15,-1984359903215,55,5,1,487520658673,0,1,23,8720308652055,63,6,1,1410319122512,0,2,55,-5536790783034,31,10464370382466,95,6,1,2232594562855,0,1,31,5530717740408,127,7,1,488532832444,0,2])) ++ (([95,12208432112877,63,6452504030476,141,4,1,4594681496895,-12660276263154,1,13,1708521861772,143,5,1,2330378406837,0,2,141,11321515450290,15,2135652327215,159,6,1,2727250387480,0,2,143,-2381231883858,31,2562782792658,191,7,1,983188657069,0,2,159,12208432112877,63,2989913258101,223,7,1,1805464097412,0,2] ++ [159,6452504030476,95,2989913258101,255,8,1,61402367001,0,3,223,13952493843288,191,7374290320544,127,3417043723544,287,6,1,3092978485922,0,1,31,368414202006,319,7,1,1348916755511,0,2,287,12208432112877,63,429816569007,351,7,1,2171192195854,0,2,287,6452504030476,95,429816569007,383,8,1,427130465443]) ++ ([0,3,351,13952493843288,319,7374290320544,127,491218936008,415,7,1,2665848020479,0,2,287,2989913258101,159,429816569007,447,8,1,921786290068,0,3,415,13952493843288,319,3417043723544,191,491218936008,479,8,1,1744061730411,0,3,415,7374290320544,351,3417043723544,223,491218936008,511,9,1,0,0,4] ++ [479,15696555573699,447,8296076610612,383,3844174188987,255,552621303009])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,287,319,351,383,415,447,479,511],30,511,-16949382015177,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2269468643708,-12660276263154,9226042987604,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2422434301494,-12660276263154,11796277393234,[(0, -152965657786)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,287,319,351,383,415,447,479,511]⟩] [⟨2,5165553650,0,6961739897546,[(0, 2264303090058)],[2,3,7,11,15,23,31,55,63,95,127,143,159,191,223,255,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,158131211436,0,7267671213118,[(2, -305931315572),(1, 4528606180116)],[3,7,11,15,23,31,55,63,95,127,143,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4378223299154,-12660276263154,19927947476272,[(1, -3911577995320)],[5,7,13,15,23,31,55,63,95,127,141,143,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2113920209096,0,13135038206098,[(5, 6792909270174),(3, -5867366992980)],[7,15,23,31,55,63,95,127,143,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2421788607287,-12660276263154,15294995386250,[(1, 1291388414)],[9,11,13,15,31,63,95,127,141,143,159,191,223,255,287,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,157485517229,0,8502086116076,[(9, 6792909270174),(3, 1937082621)],[11,15,31,63,95,127,143,159,191,223,255,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,5021811962338,-12660276263154,27959391896512,[(9, -7800070065153),(5, -1930765989552)],[13,15,31,63,95,127,141,143,159,191,223,255,287,319,351,383,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2757508872280,0,18902179536280,[(13, 9057212360232),(11, -10400093420204),(7, -2574354652736)],[15,31,63,95,127,143,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2231582389084,0,13605686926050,[(7, -470648719952)],[23,31,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,3154380852923,0,20886539439495,[(23, -4613992319195),(15, -1984359903215)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,487520658673,0,4885378273995,[(23, 8720308652055)],[55,63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1410319122512,0,10422169057029,[(55, -5536790783034),(31, 10464370382466)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,2232594562855,0,16178097139430,[(31, 5530717740408)],[95,127,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,488532832444,0,3969665026553,[(95, 12208432112877),(63, 6452504030476)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨16,4594681496895,-12660276263154,29075627302862,[(13, 1708521861772)],[141,143,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,2330378406837,0,17754111852572,[(141, 11321515450290),(15, 2135652327215)],[143,159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,2727250387480,0,20135343736430,[(143, -2381231883858),(31, 2562782792658)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,983188657069,0,7926911623553,[(159, 12208432112877),(63, 2989913258101)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,1805464097412,0,14505115146297,[(159, 6452504030476),(95, 2989913258101)],[223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,61402367001,0,552621303009,[(223, 13952493843288),(191, 7374290320544),(127, 3417043723544)],[255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,3092978485922,0,23426896622408,[(31, 368414202006)],[287,319,351,383,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,1348916755511,0,11218464509531,[(287, 12208432112877),(63, 429816569007)],[319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,2171192195854,0,17796668032275,[(287, 6452504030476),(95, 429816569007)],[351,383,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,427130465443,0,3844174188987,[(351, 13952493843288),(319, 7374290320544),(127, 491218936008)],[383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,2665848020479,0,22248570453900,[(287, 2989913258101),(159, 429816569007)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,921786290068,0,8296076610612,[(415, 13952493843288),(319, 3417043723544),(191, 491218936008)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,1744061730411,0,15696555573699,[(415, 7374290320544),(351, 3417043723544),(223, 491218936008)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(479, 15696555573699),(447, 8296076610612),(383, 3844174188987),(255, 552621303009)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,287,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(29, 342, 481560565528068),(28, 86, -1046229894461628),(27, 92, -611777136852532),(26, 32, -603785884414760),(25, 72, -254692032758569),(24, 22, -348791159373011),(23, 25, -275298216367341),(22, 11, -240641012444873),(21, 92, -46504899397513),(20, 32, -420524108801489),(19, 35, -281791594904527),(18, 21, -405060065758145),(17, 10, -164744788971864),(16, 2, -69749326810301),(15, 25, -134195252984353),(14, 11, -183855673522451),(13, 14, -174967389130213),(12, 3, -28771522321298),(11, 11, -244693568666939),(10, 3, -54932448277463),(9, 8, -160044264206171),(8, 2, -73166370533845),(7, 3, -37869024582671),(6, 1, -29761332547703),(5, 3, -53520502117607),(4, 1, -33674201931437),(3, 2, -27564751733538),(2, 1, -14685078925119),(1, 1, -29762623936117),(0, 1, -29609658278331)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,39,[]⟩,⟨3,20,[]⟩,⟨5,18,[]⟩,⟨7,6,[]⟩]
def batchB004 : List Choice := [⟨9,11,[]⟩,⟨11,1,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨55,10,[3,5,6,9]⟩,⟨63,4,[]⟩,⟨95,2,[]⟩,⟨127,6,[1,3,5]⟩,⟨141,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R06454

namespace NOTTKernel.R06454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06454

namespace NOTTKernel.R06454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06454

namespace NOTTKernel.R06454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06454

namespace NOTTKernel.R06454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06454

namespace NOTTKernel.R06454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06454

namespace NOTTKernel.R06454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R06454

namespace NOTTKernel.R06454
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,13,31],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06454
