import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05287
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,31,31,319],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036829338761,[],[[31247737848650000,7,6,7],[34376131075680000,7,7,8],[26557382406810000000,1,9],[785557800763000000000,5,8,9],[36829338760000000,1,0],[36829338760000000,1,1],[36829338760000000,1,2],[36829338760000000,1,3],[36829338760000000,1,4],[36829338760000000,1,5],[36829338760000000,1,6],[36829338760000000,1,7],[36829338760000000,1,8]]⟩
def wire : List Int := ((([10,2,-28193738366022,36,0,0,0,2688884645563,0,0,1,1,0,2685201711687,0,1,0,3682933876,2,1,1,2685201711687,0,1,0,3682933876,3,2,1,2681518777811,0,2,2,7365867752,1,7365867752,5,2,1,2681518777811,0,1,1,7365867752,7,3,1,2677835843935] ++ [0,2,5,11048801628,3,11048801628,9,2,1,2681518777811,0,1,1,7365867752,11,3,1,2677835843935,0,2,9,11048801628,3,11048801628,13,3,1,2677835843935,0,2,9,11048801628,5,11048801628,15,4,1,2674152910059,0,3,13,14731735504,11,14731735504,7,14731735504,23,4]) ++ ([1,2674152910059,0,1,7,14731735504,31,5,1,5087109039062,0,2,23,-12064780645015,15,-12064780645015,35,3,1,2677835843935,0,1,3,11048801628,39,4,1,2674152910059,0,2,35,14731735504,7,14731735504,43,4,1,2674152910059,0,2,35,14731735504,11,14731735504,47,5,1,2670469976183] ++ [0,3,43,18414669380,39,18414669380,15,18414669380,55,5,1,2670469976183,0,2,39,18414669380,23,18414669380,63,6,1,5083426105186,0,3,55,-14477736774018,47,-14477736774018,31,22097603256,95,6,1,1181989796093,0,1,31,23430715457814,127,7,1,1178306862217,0,2,95,25780537132,63,27335834700783])) ++ (([159,6,1,3916168044597,0,1,31,7025645966790,191,7,1,3912485110721,0,2,159,25780537132,63,8196586961255,223,7,1,11048801628,0,2,159,27335834700783,95,8196586961255,255,8,1,7365867752,0,3,223,29463471008,191,31240953943752,127,9367527955720,287,6,1,6949923611228,0,1,31,-11176887432996] ++ [319,7,1,6946240677352,0,2,287,25780537132,63,-13039702005162,351,7,1,3044804368259,0,2,287,27335834700783,95,-13039702005162,383,8,1,3041121434383,0,3,351,29463471008,319,31240953943752,127,-14902516577328,415,7,1,5778982616763,0,2,287,8196586961255,159,-13039702005162,447,8,1,5775299682887,0,3]) ++ ([415,29463471008,319,9367527955720,191,-14902516577328,479,8,1,1873863373794,0,3,415,31240953943752,351,9367527955720,223,-14902516577328,511,9,1,1870180439918,0,4,479,33146404884,447,35146073186721,383,10538468950185,255,-16765331149494,831,8,1,5076060237434,0,1,319,14961443519344,895,9,1,1170940994465,0,2,831,35146073186721] ++ [383,16831623959262,959,9,1,3905119242969,0,2,831,10538468950185,447,16831623959262,1023,10,1,0,0,3,959,39051192429690,895,11709409944650,511,18701804399180])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023],36,1023,-28193738366022,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2688884645563,0,21565287833508,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] [⟨1,2685201711687,0,21561604899632,[(0, 3682933876)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend [⟨2,2685201711687,0,21561604899632,[(0, 3682933876)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] [⟨3,2681518777811,0,21554239031880,[(2, 7365867752),(1, 7365867752)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2681518777811,0,21554239031880,[(1, 7365867752)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2677835843935,0,21543190230252,[(5, 11048801628),(3, 11048801628)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2681518777811,0,21554239031880,[(1, 7365867752)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2677835843935,0,21543190230252,[(9, 11048801628),(3, 11048801628)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2677835843935,0,21543190230252,[(9, 11048801628),(5, 11048801628)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2674152910059,0,21528458494748,[(13, 14731735504),(11, 14731735504),(7, 14731735504)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2674152910059,0,21528458494748,[(7, 14731735504)],[23,31,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,5087109039062,0,33593239139763,[(23, -12064780645015),(15, -12064780645015)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,2677835843935,0,24195245537055,[(3, 11048801628)],[35,39,43,47,55,63,127,191,255,319,383,447,511,831,895,959,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,2674152910059,0,24180513801551,[(35, 14731735504),(7, 14731735504)],[39,47,55,63,127,191,255,319,383,447,511,831,895,959,1023]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2674152910059,0,24180513801551,[(35, 14731735504),(11, 14731735504)],[43,47,63,127,191,255,319,383,447,511,831,895,959,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,2670469976183,0,24162099132171,[(43, 18414669380),(39, 18414669380),(15, 18414669380)],[47,63,127,191,255,319,383,447,511,831,895,959,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,2670469976183,0,24162099132171,[(39, 18414669380),(23, 18414669380)],[55,63,127,191,255,319,383,447,511,831,895,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,5083426105186,0,38639835906189,[(55, -14477736774018),(47, -14477736774018),(31, 22097603256)],[63,127,191,255,319,383,447,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,1181989796093,0,10162523681949,[(31, 23430715457814)],[95,127,223,255,351,383,479,511,895,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,1178306862217,0,11304001205406,[(95, 25780537132),(63, 27335834700783)],[127,255,383,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,3916168044597,0,29301771421477,[(31, 7025645966790)],[159,191,223,255,415,447,479,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,3912485110721,0,33177427193438,[(159, 25780537132),(63, 8196586961255)],[191,255,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,11048801628,0,1965936720694,[(159, 27335834700783),(95, 8196586961255)],[223,255,479,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,7365867752,0,1936473249686,[(223, 29463471008),(191, 31240953943752),(127, 9367527955720)],[255,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,6949923611228,0,55438313460567,[(31, -11176887432996)],[287,319,351,383,415,447,479,511,831,895,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,6946240677352,0,59781987847664,[(287, 25780537132),(63, -13039702005162)],[319,383,447,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨26,3044804368259,0,28102478759784,[(287, 27335834700783),(95, -13039702005162)],[351,383,479,511,895,1023]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,3041121434383,0,28541033903912,[(351, 29463471008),(319, 31240953943752),(127, -14902516577328)],[383,511,895,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨28,5778982616763,0,49975904747816,[(287, 8196586961255),(159, -13039702005162)],[415,447,479,511,959,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,5775299682887,0,53847877585901,[(415, 29463471008),(319, 9367527955720),(191, -14902516577328)],[447,511,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨30,1873863373794,0,18734950804064,[(415, 31240953943752),(351, 9367527955720),(223, -14902516577328)],[479,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,1870180439918,0,18701804399180,[(479, 33146404884),(447, 35146073186721),(383, 10538468950185),(255, -16765331149494)],[511,1023]⟩] (List.replicate 319 (default : Site))) (HAppend.hAppend [⟨32,5076060237434,0,46855483131371,[(319, 14961443519344)],[831,895,959,1023]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,1170940994465,0,11709409944650,[(831, 35146073186721),(383, 16831623959262)],[895,1023]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨34,3905119242969,0,39051192429690,[(831, 10538468950185),(447, 16831623959262)],[959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨35,0,0,0,[(959, 39051192429690),(895, 11709409944650),(511, 18701804399180)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959]⟩
def initial : Sparse.Cells := [(35, 752, 3212473513620252),(34, 166, -4846110142878490),(33, 166, -1335425271799354),(32, 48, -1879637969700664),(31, 420, -6887008913497944),(30, 66, -1170112021016466),(29, 118, -5458450309979622),(28, 22, -983815094401337),(27, 118, -3128930442254214),(26, 22, -592827604865265),(25, 48, -2597787258629176),(24, 11, -565384348158003),(23, 118, -544170699484602),(22, 22, -159000558837032),(21, 48, -1611816699474101),(20, 11, -365156480760357),(19, 48, -723208768710301),(18, 11, -184700716359093),(17, 37, -1550217522188631),(16, 8, -225107954863056),(15, 18, -506492898441876),(14, 5, -140784545136310),(13, 5, -140784545136310),(12, 2, -56343281525532),(11, 11, -442438586395047),(10, 3, -84470727081786),(9, 8, -225255272218096),(8, 2, -56343281525532),(7, 3, -84514922288298),(6, 1, -28182689564394),(5, 3, -84514922288298),(4, 1, -28182689564394),(3, 2, -56365379128788),(2, 1, -28190055432146),(1, 1, -28190055432146),(0, 1, -28193738366022)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,27,[]⟩,⟨3,26,[]⟩,⟨5,24,[]⟩]
def batchB003 : List Choice := [⟨7,22,[]⟩,⟨9,22,[]⟩,⟨11,20,[]⟩,⟨13,19,[]⟩]
def batchB007 : List Choice := [⟨15,18,[]⟩,⟨23,18,[]⟩,⟨31,16,[]⟩,⟨35,9,[]⟩,⟨39,7,[]⟩,⟨43,6,[]⟩,⟨47,5,[]⟩,⟨55,5,[]⟩]
def batchB015 : List Choice := [⟨63,4,[]⟩,⟨95,14,[]⟩,⟨127,4,[]⟩,⟨159,6,[]⟩,⟨191,2,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨831,0,[]⟩,⟨895,0,[]⟩,⟨959,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB003) (HAppend.hAppend batchB007 batchB015))⟩
end NOTTKernel.R05287

namespace NOTTKernel.R05287
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05287

namespace NOTTKernel.R05287
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05287

namespace NOTTKernel.R05287
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05287

namespace NOTTKernel.R05287
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05287

namespace NOTTKernel.R05287
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05287

namespace NOTTKernel.R05287
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05287

namespace NOTTKernel.R05287
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05287

namespace NOTTKernel.R05287
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB003) (Sparse.both passB007 passB015))
end NOTTKernel.R05287

namespace NOTTKernel.R05287
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,31,31,319],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05287
