import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,23,15,447],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043373158030,[],[[28653267068720000,7,6,7],[370363023937300000,4,7,8],[26573472617850000000,1,9],[778033107773000000000,5,8,9],[43373158030000000,1,0],[43373158030000000,1,1],[43373158030000000,1,2],[43373158030000000,1,3],[43373158030000000,1,4],[43373158030000000,1,5],[43373158030000000,1,6],[43373158030000000,1,7],[43373158030000000,1,8]]⟩
def wire : List Int := ((([10,2,-28040807467999,38,0,0,0,2696383104010,0,0,1,1,0,2692045788207,0,1,0,4337315803,2,1,1,2692045788207,0,1,0,4337315803,3,2,1,2687708472404,0,2,2,8674631606,1,8674631606,5,2,1,2687708472404,0,1,1,8674631606,7,3,1,2683371156601] ++ [0,2,5,13011947409,3,13011947409,9,2,1,2687708472404,0,1,1,8674631606,11,3,1,2683371156601,0,2,9,13011947409,3,13011947409,13,3,1,2683371156601,0,2,9,13011947409,5,13011947409,15,4,1,3726691229998,0,3,13,-4173280293588,11,-4173280293588,7,-4173280293588,23,4]) ++ ([1,3660835075218,0,1,7,-3909855674468,31,5,1,4704155148615,0,2,23,-5216600366985,15,-4887319593085,35,3,1,2683371156601,0,1,3,13011947409,39,4,1,2679033840798,0,2,35,17349263212,7,17349263212,43,4,1,2679033840798,0,2,35,17349263212,11,17349263212,47,5,1,3722353914195] ++ [0,3,43,-5216600366985,39,-5216600366985,15,21686579015,55,5,1,3656497759415,0,2,39,-4887319593085,23,21686579015,63,6,1,4699817832812,0,3,55,-6259920440382,47,-5864783511702,31,26023894818,95,6,1,1122314172947,0,1,31,21491045854008,127,7,1,1117976857144,0,2,95,30361210621,63,25072886829676])) ++ (([151,5,1,2548569945488,0,1,23,5561325648650,159,6,1,3591890018885,0,2,151,-6259920440382,31,6673590778380,183,6,1,2544232629685,0,2,151,26023894818,55,6673590778380,191,7,1,3587552703082,0,3,183,-7303240513779,159,30361210621,63,7785855908110,223,7,1,10049043217,0,2,159,25072886829676] ++ [95,7785855908110,255,8,1,5711727414,0,3,223,34698526424,191,28654727805344,127,8898121037840,271,5,1,5600293656596,0,1,15,-9368012132990,287,6,1,6577757575213,0,2,271,-5864783511702,31,-11241614559588,303,6,1,5595956340793,0,2,271,26023894818,47,-11241614559588,319,7,1,6573420259410,0,3]) ++ ([303,-6842247430319,287,30361210621,63,-13115216986186,351,7,1,2995916599545,0,2,287,25072886829676,95,-13115216986186,383,8,1,2991579283742,0,3,351,34698526424,319,28654727805344,127,-14988819412784,415,7,1,5465492445483,0,2,287,7785855908110,159,-13115216986186,447,8,1,5461155129680,0,3,415,34698526424,319,8898121037840] ++ [191,-14988819412784,479,8,1,1883651469815,0,3,415,28654727805344,351,8898121037840,223,-14988819412784,511,9,1,1879314154012,0,4,479,39035842227,447,32236568781012,383,10010386167570,255,-16862421839382,959,9,1,3581840975668,0,1,447,16913827386108,1023,10,1,0,0,2,959,35818409756680,511,18793141540120])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023],38,1023,-28040807467999,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2696383104010,0,22141887842645,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩] [⟨1,2692045788207,0,22137550526842,[(0, 4337315803)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend [⟨2,2692045788207,0,22137550526842,[(0, 4337315803)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩] [⟨3,2687708472404,0,22128875895236,[(2, 8674631606),(1, 8674631606)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2687708472404,0,22128875895236,[(1, 8674631606)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2683371156601,0,22115863947827,[(5, 13011947409),(3, 13011947409)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2687708472404,0,22194732050016,[(1, 8674631606)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2683371156601,0,22181720102607,[(9, 13011947409),(3, 13011947409)],[11,15,31,43,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2683371156601,0,22181720102607,[(9, 13011947409),(5, 13011947409)],[13,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,3726691229998,0,26355000396195,[(13, -4173280293588),(11, -4173280293588),(7, -4173280293588)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,959,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3660835075218,0,26025719622295,[(7, -3909855674468)],[23,31,55,63,95,127,151,159,183,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4704155148615,0,31242319989280,[(23, -5216600366985),(15, -4887319593085)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2683371156601,0,24771836797999,[(3, 13011947409)],[35,39,43,47,55,63,127,183,191,255,303,319,383,447,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2679033840798,0,24754487534787,[(35, 17349263212),(7, 17349263212)],[39,47,55,63,127,183,191,255,303,319,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,2679033840798,0,24820343689567,[(35, 17349263212),(11, 17349263212)],[43,47,63,127,191,255,303,319,383,447,511,959,1023]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,3722353914195,0,30036944056552,[(43, -5216600366985),(39, -5216600366985),(15, 21686579015)],[47,63,127,191,255,303,319,383,447,511,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,3656497759415,0,29641807127872,[(39, -4887319593085),(23, 21686579015)],[55,63,127,183,191,255,319,383,447,511,959,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4699817832812,0,35901727568254,[(55, -6259920440382),(47, -5864783511702),(31, 26023894818)],[63,127,191,255,319,383,447,511,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,1122314172947,0,9751274135272,[(31, 21491045854008)],[95,127,223,255,351,383,479,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,1117976857144,0,10828840738578,[(95, 30361210621),(63, 25072886829676)],[127,255,383,511,1023]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,2548569945488,0,20778384616456,[(23, 5561325648650)],[151,159,183,191,223,255,415,447,479,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,3591890018885,0,27038305056838,[(151, -6259920440382),(31, 6673590778380)],[159,191,223,255,415,447,479,511,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,2544232629685,0,23282206992303,[(151, 26023894818),(55, 6673590778380)],[183,191,255,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,3587552703082,0,30585447506082,[(183, -7303240513779),(159, 30361210621),(63, 7785855908110)],[191,255,447,511,959,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,10049043217,0,1965418227162,[(159, 25072886829676),(95, 7785855908110)],[223,255,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨25,5711727414,0,1930719700738,[(223, 34698526424),(191, 28654727805344),(127, 8898121037840)],[255,511,1023]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨26,5600293656596,0,46938401738161,[(15, -9368012132990)],[271,287,303,319,351,383,415,447,479,511,959,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨27,6577757575213,0,52803185249863,[(271, -5864783511702),(31, -11241614559588)],[287,319,351,383,415,447,479,511,959,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,5595956340793,0,50616008082715,[(271, 26023894818),(47, -11241614559588)],[303,319,383,447,511,959,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,6573420259410,0,57458255513034,[(303, -6842247430319),(287, 30361210621),(63, -13115216986186)],[319,383,447,511,959,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,2995916599545,0,27730298420187,[(287, 25072886829676),(95, -13115216986186)],[351,383,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,2991579283742,0,28803527707690,[(351, 34698526424),(319, 28654727805344),(127, -14988819412784)],[383,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨32,5465492445483,0,47486905187691,[(287, 7785855908110),(159, -13115216986186)],[415,447,479,511,959,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨33,5461155129680,0,51029710321132,[(415, 34698526424),(319, 8898121037840),(191, -14988819412784)],[447,511,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨34,1883651469815,0,18832177382347,[(415, 28654727805344),(351, 8898121037840),(223, -14988819412784)],[479,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨35,1879314154012,0,18793141540120,[(479, 39035842227),(447, 32236568781012),(383, 10010386167570),(255, -16862421839382)],[511,1023]⟩] (List.replicate 447 (default : Site))) (HAppend.hAppend [⟨36,3581840975668,0,35818409756680,[(447, 16913827386108)],[959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨37,0,0,0,[(959, 35818409756680),(511, 18793141540120)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,271,287,303,319,351,383,415,447,479,511,959]⟩
def initial : Sparse.Cells := [(37, 737, 3780837686969947),(36, 177, -4617742080207193),(35, 560, -8465438022222420),(34, 88, -1459397708594556),(33, 177, -7611489527548309),(32, 33, -1379220188401101),(31, 160, -3886565265520540),(30, 30, -750559241982738),(29, 82, -4110686848435123),(28, 26, -1124060843983684),(27, 19, -911051422769890),(26, 8, -332448607998072),(25, 135, -542528187408745),(24, 25, -167447441602669),(23, 62, -1923066663594349),(22, 11, -285755770406675),(21, 14, -432486990078697),(20, 3, -79089940796997),(19, 48, -656584479119975),(18, 11, -171625282128646),(17, 37, -1412989983006172),(16, 8, -260132627521172),(15, 18, -589471365071572),(14, 5, -139987171549845),(13, 5, -139987171549845),(12, 2, -56029567146362),(11, 11, -408026786522734),(10, 3, -95773917742947),(9, 8, -257504510934152),(8, 2, -56029567146362),(7, 3, -84044350719543),(6, 1, -28027795520590),(5, 3, -84044350719543),(4, 1, -28027795520590),(3, 2, -56055591041180),(2, 1, -28036470152196),(1, 1, -28036470152196),(0, 1, -28040807467999)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,22,[]⟩,⟨3,21,[]⟩,⟨5,19,[]⟩,⟨7,17,[]⟩]
def batchB004 : List Choice := [⟨9,17,[]⟩,⟨11,15,[]⟩,⟨13,14,[]⟩,⟨15,13,[]⟩,⟨23,14,[]⟩,⟨31,12,[]⟩,⟨35,3,[]⟩]
def batchB011 : List Choice := [⟨39,1,[]⟩,⟨43,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,14,[]⟩,⟨127,4,[]⟩,⟨151,8,[]⟩,⟨159,6,[]⟩,⟨183,3,[]⟩,⟨191,2,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨959,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB004 batchB011))⟩
end NOTTKernel.R05025

namespace NOTTKernel.R05025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05025

namespace NOTTKernel.R05025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05025

namespace NOTTKernel.R05025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05025

namespace NOTTKernel.R05025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05025

namespace NOTTKernel.R05025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05025

namespace NOTTKernel.R05025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05025

namespace NOTTKernel.R05025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB004 passB011))
end NOTTKernel.R05025

namespace NOTTKernel.R05025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,23,15,447],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05025
