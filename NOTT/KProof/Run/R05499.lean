import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05499
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,11,55],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017445781601,[],[[182427135887800000,4,1,2],[62877595853500000,3,3,4,3],[35145998969080000,7,4,5],[25887644438600000,4,6,7],[1195818951508000000000,5,5,7],[2577657389786000000,27,8688],[21807227000000000,1,0],[21807227000000000,1,1],[21807227000000000,1,2],[21807227000000000,1,3],[21807227000000000,1,4],[21807227000000000,1,5],[21807227000000000,1,6],[21807227000000000,1,7]]⟩
def wire : List Int := (([8,6,-20238227093021,26,0,0,0,2727910126307,-15465944338716,0,1,1,0,2917012522678,-15465944338716,1,0,-189102396371,2,1,1,768651089803,0,1,0,1959259036504,3,2,1,957753486174,0,2,2,-378204792742,1,3918518073008,5,2,1,6675668959815,-15465944338716,1,1,-7517312874274,7,3,1,4716409923311] ++ ([0,2,5,5877777109512,3,-11275969311411,9,2,1,2227579677300,-15465944338716,1,1,1378865690756,11,3,1,287166845948,0,2,9,5821238494056,3,2011759920678,13,3,1,5986236114437,-15465944338716,2,9,-11275969311411,5,2068298536134,15,4,1,4045823283085,0,3,13,7761651325408,11,-15034625748548,7,2682346560904,23,4] ++ [1,954851457862,0,1,7,15046233861796,31,5,1,284264817636,0,2,23,3352933201130,15,18807792327245,37,3,1,7796450231007,-15465944338716,1,5,-3362343813576,39,4,1,5837191194503,0,2,37,7837036146016,7,-4483125084768,45,4,1,7107017385629,-15465944338716,2,37,2757731381512,13,-4483125084768,47,5,1,5166604554277])) ++ ([0,3,45,9702064156760,39,3352933201130,15,-5603906355960,55,5,1,2094478934206,0,2,39,18713561301485,23,-5698137381720,63,6,1,1423892293980,0,3,55,4023519841356,47,22456273561782,31,-6837764858064,75,4,1,7263473711,0,1,11,1119613488948,79,5,1,3765919910848,0,2,75,-18793282185685,15,1399516861185] ++ ([95,6,1,4361445399,0,2,79,22569350792694,31,1679420233422,111,6,1,4886701182040,0,2,79,-6724687627152,47,1679420233422,127,7,1,1143988921743,0,3,111,26198985822079,95,-7977392334408,63,1959323605659,183,6,1,950490012463,0,1,55,6863933530458,191,7,1,279903372237,0,2,183,4694106481582] ++ [63,8007922452201,255,8,1,0,0,2,191,2239226977896,127,9151911373944])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,183,191,255],26,255,-20238227093021,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2727910126307,-15465944338716,9663015299933,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,183,191,255]⟩] (HAppend.hAppend [⟨1,2917012522678,-15465944338716,12000479129179,[(0, -189102396371)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,183,191,255]⟩] [⟨2,768651089803,0,7703756263429,[(0, 1959259036504)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,183,191,255]⟩])) (HAppend.hAppend [⟨3,957753486174,0,8081961056171,[(2, -378204792742),(1, 3918518073008)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6675668959815,-15465944338716,27130883445396,[(1, -7517312874274)],[5,7,13,15,23,31,37,39,45,47,55,63,79,95,111,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4716409923311,0,21253106335884,[(5, 5877777109512),(3, -11275969311411)],[7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,2227579677300,-15465944338716,11891439629549,[(1, 1378865690756)],[9,11,13,15,31,45,47,63,75,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,287166845948,0,6070201135493,[(9, 5821238494056),(3, 2011759920678)],[11,15,31,47,63,75,79,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5986236114437,-15465944338716,29423382925611,[(9, -11275969311411),(5, 2068298536134)],[13,15,31,45,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4045823283085,0,21661731600203,[(13, 7761651325408),(11, -15034625748548),(7, 2682346560904)],[15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,954851457862,0,6206872474088,[(7, 15046233861796)],[23,31,55,63,95,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,284264817636,0,2853939272958,[(23, 3352933201130),(15, 18807792327245)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,7796450231007,-15465944338716,40347864437437,[(5, -3362343813576)],[37,39,45,47,55,63,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,5837191194503,0,32510828291421,[(37, 7837036146016),(7, -4483125084768)],[39,47,55,63,111,127,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,7107017385629,-15465944338716,42405487148639,[(37, 2757731381512),(13, -4483125084768)],[45,47,63,111,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,5166604554277,0,32703422991879,[(45, 9702064156760),(39, 3352933201130),(15, -5603906355960)],[47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2094478934206,0,13797266989936,[(39, 18713561301485),(23, -5698137381720)],[55,63,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1423892293980,0,10247149430097,[(55, 4023519841356),(47, 22456273561782),(31, -6837764858064)],[63,127,191,255]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨18,7263473711,0,4950587646545,[(11, 1119613488948)],[75,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,3765919910848,0,23743869832230,[(75, -18793282185685),(15, 1399516861185)],[79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,4361445399,0,1174519039536,[(79, 22569350792694),(31, 1679420233422)],[95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,4886701182040,0,35350897196023,[(79, -6724687627152),(47, 1679420233422)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,1143988921743,0,9151911373944,[(111, 26198985822079),(95, -7977392334408),(63, 1959323605659)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) (HAppend.hAppend [⟨23,950490012463,0,6933333459478,[(55, 6863933530458)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,279903372237,0,2239226977896,[(183, 4694106481582),(63, 8007922452201)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(191, 2239226977896),(127, 9151911373944)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,183,191]⟩
def initial : Sparse.Cells := [(25, 121, 215066630939303),(24, 40, -42855932646886),(23, 7, -45542832211394),(22, 81, -572951336819115),(21, 26, -751486121673176),(20, 22, -97360607420565),(19, 11, -288083350650779),(18, 3, -41010849262023),(17, 33, -294433286729199),(16, 7, -93590366924600),(15, 15, -414622510625055),(14, 3, -140114114918993),(13, 4, -116704113428149),(12, 1, -46772930515958),(11, 11, -76013738057062),(10, 3, -34646086557231),(9, 8, -201888789721181),(8, 2, -87132665615011),(7, 3, -44369689728867),(6, 1, -34514408137352),(5, 3, -79784788142619),(4, 1, -43410586702382),(3, 2, -35165984265643),(2, 1, -18278968056517),(1, 1, -35893273828108),(0, 1, -35704171431737)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,83,[]⟩]
def batchB001 : List Choice := [⟨3,39,[]⟩,⟨5,15,[]⟩,⟨7,11,[]⟩]
def batchB004 : List Choice := [⟨9,51,[]⟩,⟨11,10,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,13,[]⟩]
def batchB009 : List Choice := [⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB004 batchB009))⟩
end NOTTKernel.R05499

namespace NOTTKernel.R05499
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05499

namespace NOTTKernel.R05499
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05499

namespace NOTTKernel.R05499
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05499

namespace NOTTKernel.R05499
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05499

namespace NOTTKernel.R05499
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05499

namespace NOTTKernel.R05499
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05499

namespace NOTTKernel.R05499
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05499

namespace NOTTKernel.R05499
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB004 passB009))
end NOTTKernel.R05499

namespace NOTTKernel.R05499
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,11,55],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05499
