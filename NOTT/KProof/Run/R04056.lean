import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,23,31,319],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036167468140,[],[[34363260828950000,7,6,7],[340722275597200000,4,7,8],[24956351016680000000,1,9],[664432806279000000000,5,8,9],[36167468140000000,1,0],[36167468140000000,1,1],[36167468140000000,1,2],[36167468140000000,1,3],[36167468140000000,1,4],[36167468140000000,1,5],[36167468140000000,1,6],[36167468140000000,1,7],[36167468140000000,1,8]]⟩
def wire : List Int := ((([10,2,-26087556388305,39,0,0,0,2528185822991,0,0,1,1,0,2524569076177,0,1,0,3616746814,2,1,1,2524569076177,0,1,0,3616746814,3,2,1,2520952329363,0,2,2,7233493628,1,7233493628,5,2,1,2520952329363,0,1,1,7233493628,7,3,1,2517335582549] ++ [0,2,5,10850240442,3,10850240442,9,2,1,2520952329363,0,1,1,7233493628,11,3,1,2517335582549,0,2,9,10850240442,3,10850240442,13,3,1,2517335582549,0,2,9,10850240442,5,10850240442,15,4,1,2513718835735,0,3,13,14466987256,11,14466987256,7,14466987256,23,4]) ++ ([1,3615863500274,0,1,7,-4394111670900,31,5,1,4524725376374,0,2,23,-4544309380500,15,-10055032703195,34,2,1,2520952329363,0,1,2,7233493628,35,3,1,2517335582549,0,2,34,10850240442,3,10850240442,39,4,1,2513718835735,0,2,35,14466987256,7,14466987256,43,4,1,2513718835735] ++ [0,2,35,14466987256,11,14466987256,47,5,1,2510102088921,0,3,43,18083734070,39,18083734070,15,18083734070,55,5,1,3612246753460,0,2,39,-5492639588625,23,18083734070,63,6,1,4521108629560,0,3,55,-5453171256600,47,-12066039243834,31,21700480884,95,6,1,230683698762,0,1,31,25764250065672])) ++ (([127,7,1,227066951948,0,2,95,25317227698,63,30058291743284,151,5,1,3393304263749,0,1,23,1112796182625,159,6,1,4302166139849,0,2,151,-5453171256600,31,1335355419150,183,6,1,3389687516935,0,2,151,21700480884,55,1335355419150,191,7,1,4298549393035,0,3,183,-6362033132700,159,25317227698] ++ [63,1557914655675,223,7,1,8124462237,0,2,159,30058291743284,95,1557914655675,255,8,1,4507715423,0,3,223,28933974512,191,34352333420896,127,1780473892200,287,6,1,6351419956340,0,1,31,-10960167479796,319,7,1,6347803209526,0,2,287,25317227698,63,-12786862059762,351,7,1,2057378278728,0,2]) ++ ([287,30058291743284,95,-12786862059762,383,8,1,2053761531914,0,3,351,28933974512,319,34352333420896,127,-14613556639728,415,7,1,6128860719815,0,2,287,1557914655675,159,-12786862059762,447,8,1,6125243973001,0,3,415,28933974512,319,1780473892200,191,-14613556639728,479,8,1,1834819042203,0,3,415,34352333420896,351,1780473892200] ++ ([223,-14613556639728,511,9,1,1831202295389,0,4,479,32550721326,447,38646375098508,383,2003033128725,255,-16440251219694,831,8,1,4516600914137,0,1,319,14649618363112,895,9,1,222559236525,0,2,831,38646375098508,383,16480820658501,959,9,1,4294041677612,0,2,831,2003033128725,447,16480820658501,1023,10,1,0] ++ [0,3,959,42940416776120,895,2225592365250,511,18312022953890]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023],39,1023,-26087556388305,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2528185822991,0,19204005195000,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] [⟨1,2524569076177,0,19200388448186,[(0, 3616746814)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend [⟨2,2524569076177,0,19200388448186,[(0, 3616746814)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] [⟨3,2520952329363,0,19193154954558,[(2, 7233493628),(1, 7233493628)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2520952329363,0,19193154954558,[(1, 7233493628)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2517335582549,0,19182304714116,[(5, 10850240442),(3, 10850240442)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2520952329363,0,19193154954558,[(1, 7233493628)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2517335582549,0,19182304714116,[(9, 10850240442),(3, 10850240442)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2517335582549,0,19182304714116,[(9, 10850240442),(5, 10850240442)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,2513718835735,0,19167837726860,[(13, 14466987256),(11, 14466987256),(7, 14466987256)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3615863500274,0,24678561049555,[(7, -4394111670900)],[23,31,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4524725376374,0,29222870430055,[(23, -4544309380500),(15, -10055032703195)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,2520952329363,0,21687899087614,[(2, 7233493628)],[34,35,39,43,47,55,63,127,183,191,255,319,383,447,511,831,895,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,2517335582549,0,21677048847172,[(34, 10850240442),(3, 10850240442)],[35,39,43,47,55,63,127,183,191,255,319,383,447,511,831,895,959,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,2513718835735,0,21662581859916,[(35, 14466987256),(7, 14466987256)],[39,47,55,63,127,183,191,255,319,383,447,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,2513718835735,0,21662581859916,[(35, 14466987256),(11, 14466987256)],[43,47,63,127,191,255,319,383,447,511,831,895,959,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,2510102088921,0,21644498125846,[(43, 18083734070),(39, 18083734070),(15, 18083734070)],[47,63,127,191,255,319,383,447,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,3612246753460,0,28257366113080,[(39, -5492639588625),(23, 18083734070)],[55,63,127,183,191,255,319,383,447,511,831,895,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,4521108629560,0,33710537369680,[(55, -5453171256600),(47, -12066039243834),(31, 21700480884)],[63,127,191,255,319,383,447,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,230683698762,0,3458620364383,[(31, 25764250065672)],[95,127,223,255,351,383,479,511,895,1023]⟩] (List.replicate 31 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,227066951948,0,3652245626396,[(95, 25317227698),(63, 30058291743284)],[127,255,383,511,895,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨21,3393304263749,0,26505826195392,[(23, 1112796182625)],[151,159,183,191,223,255,415,447,479,511,959,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,4302166139849,0,31958997451992,[(151, -5453171256600),(31, 1335355419150)],[159,191,223,255,415,447,479,511,959,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨23,3389687516935,0,29862072022392,[(151, 21700480884),(55, 1335355419150)],[183,191,255,447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,4298549393035,0,36224105155092,[(183, -6362033132700),(159, 25317227698),(63, 1557914655675)],[191,255,447,511,959,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,8124462237,0,1900705708708,[(159, 30058291743284),(95, 1557914655675)],[223,255,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,4507715423,0,1871771734196,[(223, 28933974512),(191, 34352333420896),(127, 1780473892200)],[255,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,6351419956340,0,48793638741547,[(31, -10960167479796)],[287,319,351,383,415,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨28,6347803209526,0,53058746444647,[(287, 25317227698),(63, -12786862059762)],[319,383,447,511,831,895,959,1023]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨29,2057378278728,0,18735346998263,[(287, 30058291743284),(95, -12786862059762)],[351,383,479,511,895,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨30,2053761531914,0,18706413023751,[(351, 28933974512),(319, 34352333420896),(127, -14613556639728)],[383,511,895,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨31,6128860719815,0,52696907096112,[(287, 1557914655675),(159, -12786862059762)],[415,447,479,511,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨32,6125243973001,0,56958398052398,[(415, 28933974512),(319, 1780473892200),(191, -14613556639728)],[447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,1834819042203,0,18344573675216,[(415, 34352333420896),(351, 1780473892200),(223, -14613556639728)],[479,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,1831202295389,0,18312022953890,[(479, 32550721326),(447, 38646375098508),(383, 2003033128725),(255, -16440251219694)],[511,1023]⟩]) (HAppend.hAppend (List.replicate 319 (default : Site)) (HAppend.hAppend [⟨35,4516600914137,0,40871967463758,[(319, 14649618363112)],[831,895,959,1023]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨36,222559236525,0,2225592365250,[(831, 38646375098508),(383, 16480820658501)],[895,1023]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨37,4294041677612,0,42940416776120,[(831, 2003033128725),(447, 16480820658501)],[959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨38,0,0,0,[(959, 42940416776120),(895, 2225592365250),(511, 18312022953890)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,831,895,959]⟩
def initial : Sparse.Cells := [(38, 848, 3623598891504379),(37, 193, -6204170896941008),(36, 175, -80799806447723),(35, 51, -1763772253575281),(34, 480, -7558180524684000),(33, 72, -1218219933312762),(32, 142, -6882829866437844),(31, 25, -1159881375974923),(30, 124, -2331614444550474),(29, 22, -434897772763308),(28, 51, -2510902790093993),(27, 11, -514426046141099),(26, 142, -529505631071880),(25, 25, -156080629732131),(24, 66, -2339078480011880),(23, 12, -356548036557579),(22, 14, -483576322209581),(21, 3, -88041514187088),(20, 51, -393128044972005),(19, 11, -110457453140951),(18, 40, -1485280751067092),(17, 9, -280589822585493),(16, 20, -520666103721900),(15, 6, -156308333520990),(14, 6, -156308333520990),(13, 3, -78197567722263),(12, 1, -26076706147863),(11, 11, -393864203863343),(10, 3, -91379902734963),(9, 8, -208411111361320),(8, 2, -52131711814842),(7, 3, -78197567722263),(6, 1, -26076706147863),(5, 3, -78197567722263),(4, 1, -26076706147863),(3, 2, -52153412295726),(2, 1, -26083939641491),(1, 1, -26083939641491),(0, 1, -26087556388305)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,50,[]⟩,⟨3,40,[]⟩]
def batchB002 : List Choice := [⟨5,31,[]⟩,⟨7,29,[]⟩]
def batchB004 : List Choice := [⟨9,34,[]⟩,⟨11,26,[]⟩,⟨13,25,[]⟩]
def batchB007 : List Choice := [⟨15,24,[]⟩,⟨23,25,[]⟩,⟨31,22,[]⟩,⟨34,10,[]⟩,⟨35,9,[]⟩]
def batchB012 : List Choice := [⟨39,7,[]⟩,⟨43,6,[]⟩,⟨47,5,[]⟩,⟨55,5,[]⟩,⟨63,4,[]⟩,⟨95,22,[]⟩,⟨127,4,[]⟩,⟨151,5,[]⟩,⟨159,4,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨831,0,[]⟩,⟨895,0,[]⟩,⟨959,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB004 (HAppend.hAppend batchB007 batchB012)))⟩
end NOTTKernel.R04056

namespace NOTTKernel.R04056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04056

namespace NOTTKernel.R04056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04056

namespace NOTTKernel.R04056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04056

namespace NOTTKernel.R04056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04056

namespace NOTTKernel.R04056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04056

namespace NOTTKernel.R04056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04056

namespace NOTTKernel.R04056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04056

namespace NOTTKernel.R04056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04056

namespace NOTTKernel.R04056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB004 (Sparse.both passB007 passB012)))
end NOTTKernel.R04056

namespace NOTTKernel.R04056
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,23,31,319],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04056
