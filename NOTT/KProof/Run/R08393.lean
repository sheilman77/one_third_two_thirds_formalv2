import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08393
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,15,143],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10060706524717,[],[[22375303739600000,3,5,6,5],[48881234813020000,7,6,7],[31202375880170000000,1,8],[1774631062698000000000,5,7,8],[67451694130000000,1,0],[67451694130000000,1,1],[67451694130000000,1,2],[67451694130000000,1,3],[67451694130000000,1,4],[67451694130000000,1,5],[67451694130000000,1,6],[67451694130000000,1,7]]⟩
def wire : List Int := (([9,7,-30914587284889,31,0,0,0,3174198943319,0,0,1,1,0,3167453773906,0,1,0,6745169413,2,1,0,3167453773906,0,1,0,6745169413,3,2,1,3160708604493,0,2,2,13490338826,1,13490338826,5,2,1,3181517636971,0,1,1,-28127726130,7,3,1,3174772467558] ++ ([0,2,5,20235508239,3,-42191589195,11,3,1,3153963435080,0,1,3,20235508239,15,4,1,6157601452121,0,2,11,-12014552068164,7,-11931315938252,21,3,1,3174772467558,0,1,5,20235508239,23,4,1,3168027298145,0,2,21,26980677652,7,26980677652,31,5,1,6150856282708,0,2] ++ [23,-14914144922815,15,33725847065,37,3,1,2930210397685,0,1,5,753921717858,39,4,1,2923465228272,0,2,37,26980677652,7,1005228957144,47,5,1,5906294212835,0,2,39,-14914144922815,15,1256536196430,53,4,1,2923465228272,0,2,37,26980677652,21,1005228957144,55,5,1,2916720058859,0,3])) ++ (([53,33725847065,39,33725847065,23,1256536196430,63,6,1,5899549043422,0,3,55,-17896973907378,47,40471016478,31,1507843435716,95,6,1,264797578112,0,1,31,35316352227576,127,7,1,13490338826,0,2,95,1759150675002,63,41202410932172,143,5,1,7489717638614,0,1,15,-6660580932465,159,6,1,7482972469201] ++ [0,2,143,40471016478,31,-7992697118958,175,6,1,7238410399328,0,2,143,1507843435716,47,-7992697118958,191,7,1,7231665229915,0,3,175,47216185891,159,1759150675002,63,-9324813305451,223,7,1,1596913764605,0,2,159,41202410932172,95,-9324813305451,255,8,1,1345606525319,0,3,223,2010457914288,191,47088469636768]) ++ ([127,-10656929491944,399,6,1,6144111113295,0,1,143,8073639151914,415,7,1,6137365943882,0,2,399,47216185891,159,9419245677233,431,7,1,5892803874009,0,2,399,1759150675002,175,9419245677233,447,8,1,5886058704596,0,3,431,53961355304,415,2010457914288,191,10764852202552,479,8,1,251307239286,0,2] ++ [415,47088469636768,223,10764852202552,511,9,1,0,0,3,479,2261765153574,447,52974528341364,255,12110458727871])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511],31,511,-30914587284889,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3174198943319,0,23619911812386,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend [⟨1,3167453773906,0,23613166642973,[(0, 6745169413)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] [⟨2,3167453773906,0,23613166642973,[(0, 6745169413)],[2,3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3160708604493,0,23599676304147,[(2, 13490338826),(1, 13490338826)],[3,7,11,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3181517636971,0,23662103401581,[(1, -28127726130)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3174772467558,0,23641867893342,[(5, 20235508239),(3, -42191589195)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3153963435080,0,26548205917406,[(3, 20235508239)],[11,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6157601452121,0,38562757985570,[(11, -12014552068164),(7, -11931315938252)],[15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,3174772467558,0,23641867893342,[(5, 20235508239)],[21,23,31,53,55,63,95,127,159,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3168027298145,0,23614887215690,[(21, 26980677652),(7, 26980677652)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6150856282708,0,38529032138505,[(23, -14914144922815),(15, 33725847065)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨11,2930210397685,0,24819672785438,[(5, 753921717858)],[37,39,47,53,55,63,127,175,191,255,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,2923465228272,0,24792692107786,[(37, 26980677652),(7, 1005228957144)],[39,47,55,63,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,5906294212835,0,42696411184577,[(39, -14914144922815),(15, 1256536196430)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,2923465228272,0,24792692107786,[(37, 26980677652),(21, 1005228957144)],[53,55,63,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,2916720058859,0,24758966260721,[(53, 33725847065),(39, 33725847065),(23, 1256536196430)],[55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,5899549043422,0,42655940168099,[(55, -17896973907378),(47, 40471016478),(31, 1507843435716)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,264797578112,0,3212679910929,[(31, 35316352227576)],[95,127,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,13490338826,0,1453529235927,[(95, 1759150675002),(63, 41202410932172)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,7489717638614,0,54269499304776,[(15, -6660580932465)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,7482972469201,0,54229028288298,[(143, 40471016478),(31, -7992697118958)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,7238410399328,0,59246144550530,[(143, 1507843435716),(47, -7992697118958)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨22,7231665229915,0,59198928364639,[(175, 47216185891),(159, 1759150675002),(63, -9324813305451)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,1596913764605,0,13026617356126,[(159, 41202410932172),(95, -9324813305451)],[223,255,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,1345606525319,0,12110458727871,[(223, 2010457914288),(191, 47088469636768),(127, -10656929491944)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 143 (default : Site)) [⟨25,6144111113295,0,49397450976233,[(143, 8073639151914)],[399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,6137365943882,0,49350234790342,[(399, 47216185891),(159, 9419245677233)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,5892803874009,0,53028489696668,[(399, 1759150675002),(175, 9419245677233)],[431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,5886058704596,0,52974528341364,[(431, 53961355304),(415, 2010457914288),(191, 10764852202552)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,251307239286,0,2261765153574,[(415, 47088469636768),(223, 10764852202552)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,0,0,0,[(479, 2261765153574),(447, 52974528341364),(255, 12110458727871)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,143,159,175,191,223,255,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(30, 252, 1634828697741114),(29, 42, 46716908564638),(28, 94, -3817192355382417),(27, 19, -766349894608570),(26, 19, -792028911945235),(25, 5, -207294814455718),(24, 116, -1074108868412467),(23, 23, -303526703247415),(22, 56, -2900869238293772),(21, 14, -699720273009124),(20, 14, -716839617900234),(19, 5, -247663010215288),(18, 37, -158601367356984),(17, 9, -79597518648530),(16, 28, -1248503710884288),(15, 10, -298361907281746),(14, 2, -60065572822319),(13, 9, -387662205901794),(12, 4, -119928201639721),(11, 1, -30182048123748),(10, 9, -397444688696714),(9, 4, -123596632687816),(8, 1, -30915734333367),(7, 5, -214360105552963),(6, 2, -61748232536822),(5, 3, -92788821065057),(4, 1, -30935969841606),(3, 2, -61788703553300),(2, 1, -30907842115476),(1, 1, -30907842115476),(0, 1, -30914587284889)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,11,[]⟩,⟨5,13,[]⟩,⟨7,9,[]⟩,⟨11,6,[]⟩,⟨15,5,[]⟩,⟨21,10,[]⟩,⟨23,8,[]⟩,⟨31,4,[]⟩,⟨37,4,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,4,[]⟩,⟨55,3,[]⟩,⟨63,0,[]⟩]
def batchB014 : List Choice := [⟨95,5,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB014)⟩
end NOTTKernel.R08393

namespace NOTTKernel.R08393
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08393

namespace NOTTKernel.R08393
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08393

namespace NOTTKernel.R08393
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08393

namespace NOTTKernel.R08393
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08393

namespace NOTTKernel.R08393
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08393

namespace NOTTKernel.R08393
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB014)
end NOTTKernel.R08393

namespace NOTTKernel.R08393
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,15,143],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08393
