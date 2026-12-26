import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05089
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,23,31,319],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034757705639,[],[[31245374011530000,7,6,7],[356888793088300000,4,7,8],[25173904715090000000,1,9],[792659967018000000000,5,8,9],[34757705640000000,1,0],[34757705640000000,1,1],[34757705640000000,1,2],[34757705640000000,1,3],[34757705640000000,1,4],[34757705640000000,1,5],[34757705640000000,1,6],[34757705640000000,1,7],[34757705640000000,1,8]]⟩
def wire : List Int := ((([10,2,-26367628721946,38,0,0,0,2548672406583,0,0,1,1,0,2545196636019,0,1,0,3475770564,2,1,1,2545196636019,0,1,0,3475770564,3,2,1,2541720865455,0,2,2,6951541128,1,6951541128,5,2,1,2541720865455,0,1,1,6951541128,7,3,1,2538245094891] ++ [0,2,5,10427311692,3,10427311692,9,2,1,2541720865455,0,1,1,6951541128,11,3,1,2538245094891,0,2,9,10427311692,3,10427311692,13,3,1,2538245094891,0,2,9,10427311692,5,10427311692,15,4,1,2534769324327,0,3,13,13903082256,11,13903082256,7,13903082256,23,4]) ++ ([1,3571188136752,0,1,7,-4131772167444,31,5,1,4620187374575,0,2,23,-5244996189115,15,-10427090251240,35,3,1,2538245094891,0,1,3,10427311692,39,4,1,2534769324327,0,2,35,13903082256,7,13903082256,43,4,1,2534769324327,0,2,35,13903082256,11,13903082256,47,5,1,2531293553763] ++ [0,3,43,17378852820,39,17378852820,15,17378852820,55,5,1,3567712366188,0,2,39,-5164715209305,23,17378852820,63,6,1,4616711604011,0,3,55,-6293995426938,47,-12512508301488,31,20854623384,95,6,1,715570431802,0,1,31,23427701656638,127,7,1,712094661238,0,2,95,24330393948,63,27332318599411])) ++ (([151,5,1,2863546795090,0,1,23,3538206708310,159,6,1,3912546032913,0,2,151,-6293995426938,31,4245848049972,183,6,1,2860071024526,0,2,151,20854623384,55,4245848049972,191,7,1,3909070262349,0,3,183,-7342994664761,159,24330393948,63,4953489391634,223,7,1,7929090140,0,2,159,27332318599411] ++ [95,4953489391634,255,8,1,4453319576,0,3,223,27806164512,191,31236935542184,127,5661130733296,287,6,1,6340464559490,0,1,31,-10321663109490,319,7,1,6336988788926,0,2,287,24330393948,63,-12041940294405,351,7,1,2435847616717,0,2,287,27332318599411,95,-12041940294405,383,8,1,2432371846153,0,3]) ++ ([351,27806164512,319,31236935542184,127,-13762217479320,415,7,1,5632823217828,0,2,287,4953489391634,159,-12041940294405,447,8,1,5629347447264,0,3,415,27806164512,319,5661130733296,191,-13762217479320,479,8,1,1728206275055,0,3,415,31236935542184,351,5661130733296,223,-13762217479320,511,9,1,1724730504491,0,4,479,31281935076] ++ [447,35141552484957,383,6368772074958,255,-15482494664235,831,8,1,4612258284435,0,1,319,13797844035928,895,9,1,707641341662,0,2,831,35141552484957,383,15522574540419,959,9,1,3904616942773,0,2,831,6368772074958,447,15522574540419,1023,10,1,0,0,3,959,39046169427730,895,7076413416620,511,17247305044910])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023],38,1023,-26367628721946,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2548672406583,0,19781475047859,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] [⟨1,2545196636019,0,19777999277295,[(0, 3475770564)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend [⟨2,2545196636019,0,19777999277295,[(0, 3475770564)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] [⟨3,2541720865455,0,19771047736167,[(2, 6951541128),(1, 6951541128)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2541720865455,0,19771047736167,[(1, 6951541128)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2538245094891,0,19760620424475,[(5, 10427311692),(3, 10427311692)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2541720865455,0,19771047736167,[(1, 6951541128)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2538245094891,0,19760620424475,[(9, 10427311692),(3, 10427311692)],[11,15,31,43,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2538245094891,0,19760620424475,[(9, 10427311692),(5, 10427311692)],[13,15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,2534769324327,0,19746717342219,[(13, 13903082256),(11, 13903082256),(7, 13903082256)],[15,31,47,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3571188136752,0,24928811404344,[(7, -4131772167444)],[23,31,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4620187374575,0,30173807593459,[(23, -5244996189115),(15, -10427090251240)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2538245094891,0,22277033346970,[(3, 10427311692)],[35,39,43,47,55,63,127,183,191,255,319,383,447,511,831,895,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2534769324327,0,22263130264714,[(35, 13903082256),(7, 13903082256)],[39,47,55,63,127,183,191,255,319,383,447,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,2534769324327,0,22263130264714,[(35, 13903082256),(11, 13903082256)],[43,47,63,127,191,255,319,383,447,511,831,895,959,1023]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2531293553763,0,22245751411894,[(43, 17378852820),(39, 17378852820),(15, 17378852820)],[47,63,127,191,255,319,383,447,511,831,895,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,3567712366188,0,28464264286444,[(39, -5164715209305),(23, 17378852820)],[55,63,127,183,191,255,319,383,447,511,831,895,959,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4616711604011,0,34758259713382,[(55, -6293995426938),(47, -12512508301488),(31, 20854623384)],[63,127,191,255,319,383,447,511,831,895,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,715570431802,0,6746105936821,[(31, 23427701656638)],[95,127,223,255,351,383,479,511,895,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,712094661238,0,7425941113971,[(95, 24330393948),(63, 27332318599411)],[127,255,383,511,895,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,2863546795090,0,22830939717660,[(23, 3538206708310)],[151,159,183,191,223,255,415,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,3912546032913,0,29124935144598,[(151, -6293995426938),(31, 4245848049972)],[159,191,223,255,415,447,479,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,2860071024526,0,25658751258098,[(151, 20854623384),(55, 4245848049972)],[183,191,255,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,3909070262349,0,33001745922859,[(183, -7342994664761),(159, 24330393948),(63, 4953489391634)],[191,255,447,511,959,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,7929090140,0,1792616545187,[(159, 27332318599411),(95, 4953489391634)],[223,255,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,4453319576,0,1764810380675,[(223, 27806164512),(191, 31236935542184),(127, 5661130733296)],[255,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨26,6340464559490,0,49959112720962,[(31, -10321663109490)],[287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨27,6336988788926,0,53835923499223,[(287, 24330393948),(63, -12041940294405)],[319,383,447,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,2435847616717,0,22626794121551,[(287, 27332318599411),(95, -12041940294405)],[351,383,479,511,895,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,2432371846153,0,22598987957039,[(351, 27806164512),(319, 31236935542184),(127, -13762217479320)],[383,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,5632823217828,0,48515522522170,[(287, 4953489391634),(159, -12041940294405)],[415,447,479,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,5629347447264,0,52388857529867,[(415, 27806164512),(319, 5661130733296),(191, -13762217479320)],[447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨32,1728206275055,0,17278586979986,[(415, 31236935542184),(351, 5661130733296),(223, -13762217479320)],[479,511,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨33,1724730504491,0,17247305044910,[(479, 31281935076),(447, 35141552484957),(383, 6368772074958),(255, -15482494664235)],[511,1023]⟩] (List.replicate 319 (default : Site))) (HAppend.hAppend [⟨34,4612258284435,0,42217965901577,[(319, 13797844035928)],[831,895,959,1023]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨35,707641341662,0,7076413416620,[(831, 35141552484957),(383, 15522574540419)],[895,1023]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨36,3904616942773,0,39046169427730,[(831, 6368772074958),(447, 15522574540419)],[959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨37,0,0,0,[(959, 39046169427730),(895, 7076413416620),(511, 17247305044910)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,831,895,959]⟩
def initial : Sparse.Cells := [(37, 809, 3265110958493778),(36, 183, -5365075112491676),(35, 166, -719559696943012),(34, 48, -1696924576346290),(33, 460, -6904148185163644),(32, 72, -1172517357860340),(31, 135, -6069399158699935),(30, 25, -1083136386433758),(29, 118, -2541093435644100),(28, 22, -490140049637768),(27, 48, -2359221090070834),(26, 11, -514788611710121),(25, 135, -528878442927255),(24, 25, -160653749492926),(23, 62, -2046213627788511),(22, 11, -295663103770773),(21, 14, -454248993909941),(20, 3, -80821018673088),(19, 48, -531130498572234),(18, 11, -143545599282713),(17, 37, -1399148321801156),(16, 8, -248871433367613),(15, 18, -473678858942748),(14, 5, -131664355081530),(13, 5, -131664355081530),(12, 2, -52693548197124),(11, 11, -401250317505731),(10, 3, -91435638798018),(9, 8, -210662968130448),(8, 2, -52693548197124),(7, 3, -79040322295686),(6, 1, -26357201410254),(5, 3, -79040322295686),(4, 1, -26357201410254),(3, 2, -52714402820508),(2, 1, -26364152951382),(1, 1, -26364152951382),(0, 1, -26367628721946)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,28,[]⟩,⟨3,27,[]⟩,⟨5,25,[]⟩]
def batchB003 : List Choice := [⟨7,23,[]⟩,⟨9,22,[]⟩,⟨11,20,[]⟩,⟨13,19,[]⟩]
def batchB007 : List Choice := [⟨15,18,[]⟩,⟨23,19,[]⟩,⟨31,16,[]⟩,⟨35,9,[]⟩,⟨39,7,[]⟩,⟨43,6,[]⟩,⟨47,5,[]⟩,⟨55,5,[]⟩]
def batchB015 : List Choice := [⟨63,4,[]⟩,⟨95,18,[]⟩,⟨127,4,[]⟩,⟨151,8,[]⟩,⟨159,6,[]⟩,⟨183,3,[]⟩,⟨191,2,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨831,0,[]⟩,⟨895,0,[]⟩,⟨959,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB003) (HAppend.hAppend batchB007 batchB015))⟩
end NOTTKernel.R05089

namespace NOTTKernel.R05089
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05089

namespace NOTTKernel.R05089
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05089

namespace NOTTKernel.R05089
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05089

namespace NOTTKernel.R05089
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05089

namespace NOTTKernel.R05089
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05089

namespace NOTTKernel.R05089
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05089

namespace NOTTKernel.R05089
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05089

namespace NOTTKernel.R05089
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB003) (Sparse.both passB007 passB015))
end NOTTKernel.R05089

namespace NOTTKernel.R05089
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,23,31,319],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05089
