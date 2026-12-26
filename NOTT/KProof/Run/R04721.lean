import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,31,13,319],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10061357396870,[],[[127469124056800000,4,6,7],[43626543797160000,7,7,8],[28766883647290000000,1,9],[1492101754674000000000,5,8,9],[61357396870000000,1,0],[61357396870000000,1,1],[61357396870000000,1,2],[61357396870000000,1,3],[61357396870000000,1,4],[61357396870000000,1,5],[61357396870000000,1,6],[61357396870000000,1,7],[61357396870000000,1,8]]⟩
def wire : List Int := ((([10,2,-31081243843008,41,0,0,0,2931910021909,0,0,1,1,0,2925774282222,0,1,0,6135739687,2,1,1,2925774282222,0,1,0,6135739687,3,2,1,2919638542535,0,2,2,12271479374,1,12271479374,5,2,1,2919638542535,0,1,1,12271479374,7,3,1,2913502802848] ++ [0,2,5,18407219061,3,18407219061,9,2,1,2919638542535,0,1,1,12271479374,11,3,1,2913502802848,0,2,9,18407219061,3,18407219061,13,3,1,5489942303601,0,2,9,-7710911283198,5,-7710911283198,15,4,1,5483806563914,0,3,13,24542958748,11,-10281215044264,7,-10281215044264,23,4]) ++ ([1,3000164585475,0,1,7,-346647130508,31,5,1,5663265868855,0,2,23,-13315506416900,15,-897296524705,35,3,1,2913502802848,0,1,3,18407219061,39,4,1,2907367063161,0,2,35,24542958748,7,24542958748,43,4,1,2907367063161,0,2,35,24542958748,11,24542958748,47,5,1,5477670824227] ++ [0,3,43,-12851518805330,39,-12851518805330,15,30678698435,55,5,1,2994028845788,0,2,39,-433308913135,23,30678698435,63,6,1,5657130129168,0,3,55,-15978607700280,47,-1076755829646,31,36814438122,87,5,1,1626540082907,0,1,23,6868122512840,95,6,1,4289641366287,0,2,87,-15978607700280,31,8241747015408])) ++ (([119,6,1,1620404343220,0,2,87,36814438122,55,8241747015408,127,7,1,4283505626600,0,3,119,-18641708983660,95,42950177809,63,9615371517976,159,6,1,1392031721629,0,1,31,25627404883356,191,7,1,1385895981942,0,2,159,42950177809,63,29898639030582,223,7,1,18407219061,0,2,159,9615371517976] ++ [95,29898639030582,255,8,1,12271479374,0,3,223,49085917496,191,10988996020544,127,34169873177808,269,4,1,6862257434282,0,1,13,-5489260522724,271,5,1,6856121694595,0,2,269,30678698435,15,-6861575653405,287,6,1,7035580999536,0,2,271,-1076755829646,31,-8233890784086,303,6,1,6849985954908,0,2]) ++ ([271,36814438122,47,-8233890784086,319,7,1,7029445259849,0,3,303,-1256215134587,287,42950177809,63,-9606205914767,351,7,1,5661956496968,0,2,287,9615371517976,95,-9606205914767,383,8,1,5655820757281,0,3,351,49085917496,319,10988996020544,127,-10978521045448,415,7,1,2764346852310,0,2,287,29898639030582,159,-9606205914767] ++ ([447,8,1,2758211112623,0,3,415,49085917496,319,34169873177808,191,-10978521045448,479,8,1,1390722349742,0,3,415,10988996020544,351,34169873177808,223,-10978521045448,511,9,1,1384586610055,0,4,479,55221657183,447,12362620523112,383,38441107325034,255,-12350836176129,831,8,1,5644858649794,0,1,319,11076692880440,895,9] ++ [1,4271234147226,0,2,831,12362620523112,383,12461279490495,959,9,1,1373624502568,0,2,831,38441107325034,447,12461279490495,1023,10,1,0,0,3,959,13736245025680,895,42712341472260,511,13845866100550]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,831,895,959,1023],41,1023,-31081243843008,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2931910021909,0,22022436992673,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,831,895,959,1023]⟩] [⟨1,2925774282222,0,22016301252986,[(0, 6135739687)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend [⟨2,2925774282222,0,22016301252986,[(0, 6135739687)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,831,895,959,1023]⟩] [⟨3,2919638542535,0,22004029773612,[(2, 12271479374),(1, 12271479374)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,831,895,959,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2919638542535,0,22004029773612,[(1, 12271479374)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2913502802848,0,21985622554551,[(5, 18407219061),(3, 18407219061)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2919638542535,0,25626787893341,[(1, 12271479374)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2913502802848,0,25608380674280,[(9, 18407219061),(3, 18407219061)],[11,15,31,43,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,5489942303601,0,35914138677292,[(9, -7710911283198),(5, -7710911283198)],[13,15,31,47,63,95,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,831,895,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5483806563914,0,35889595718544,[(13, 24542958748),(11, -10281215044264),(7, -10281215044264)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,3000164585475,0,22332269685059,[(7, -346647130508)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,5663265868855,0,36786892243249,[(23, -13315506416900),(15, -897296524705)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,2913502802848,0,24856175179590,[(3, 18407219061)],[35,39,43,47,55,63,119,127,191,255,303,319,383,447,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,2907367063161,0,24831632220842,[(35, 24542958748),(7, 24542958748)],[39,47,55,63,119,127,191,255,303,319,383,447,511,831,895,959,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2907367063161,0,28454390340571,[(35, 24542958748),(11, 24542958748)],[43,47,63,127,191,255,303,319,383,447,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨15,5477670824227,0,41305909145901,[(43, -12851518805330),(39, -12851518805330),(15, 30678698435)],[47,63,127,191,255,303,319,383,447,511,831,895,959,1023]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,2994028845788,0,25264941133977,[(39, -433308913135),(23, 30678698435)],[55,63,119,127,191,255,319,383,447,511,831,895,959,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,5657130129168,0,42382664975547,[(55, -15978607700280),(47, -1076755829646),(31, 36814438122)],[63,127,191,255,319,383,447,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,1626540082907,0,15464147172219,[(23, 6868122512840)],[87,95,119,127,223,255,351,383,479,511,895,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,4289641366287,0,31442754872499,[(87, -15978607700280),(31, 8241747015408)],[95,127,223,255,351,383,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,1620404343220,0,17023194118569,[(87, 36814438122),(55, 8241747015408)],[119,127,255,383,511,895,1023]⟩] (List.replicate 7 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,4283505626600,0,35664903102229,[(119, -18641708983660),(95, 42950177809),(63, 9615371517976)],[127,255,383,511,895,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨22,1392031721629,0,11159487359893,[(31, 25627404883356)],[159,191,223,255,415,447,479,511,959,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,1385895981942,0,12484025944965,[(159, 42950177809),(63, 29898639030582)],[191,255,447,511,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,18407219061,0,1544115841917,[(159, 9615371517976),(95, 29898639030582)],[223,255,479,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,12271479374,0,1495029924421,[(223, 49085917496),(191, 10988996020544),(127, 34169873177808)],[255,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨26,6862257434282,0,53742645677648,[(13, -5489260522724)],[269,271,287,303,319,351,383,415,447,479,511,831,895,959,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨27,6856121694595,0,53711966979213,[(269, 30678698435),(15, -6861575653405)],[271,287,303,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨28,7035580999536,0,54788722808859,[(271, -1076755829646),(31, -8233890784086)],[287,319,351,383,415,447,479,511,831,895,959,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨29,6849985954908,0,59111182559396,[(271, 36814438122),(47, -8233890784086)],[303,319,383,447,511,831,895,959,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,7029445259849,0,60367397693983,[(303, -1256215134587),(287, 42950177809),(63, -9606205914767)],[319,383,447,511,831,895,959,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,5661956496968,0,48070960935541,[(287, 9615371517976),(95, -9606205914767)],[351,383,479,511,895,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨32,5655820757281,0,52286973425584,[(351, 49085917496),(319, 10988996020544),(127, -10978521045448)],[383,511,895,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨33,2764346852310,0,24890083778277,[(287, 29898639030582),(159, -9606205914767)],[415,447,479,511,959,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨34,2758211112623,0,26197524516175,[(415, 49085917496),(319, 34169873177808),(191, -10978521045448)],[447,511,959,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨35,1390722349742,0,13901087757733,[(415, 10988996020544),(351, 34169873177808),(223, -10978521045448)],[479,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨36,1384586610055,0,13845866100550,[(479, 55221657183),(447, 12362620523112),(383, 38441107325034),(255, -12350836176129)],[511,1023]⟩]) (HAppend.hAppend (List.replicate 319 (default : Site)) (HAppend.hAppend [⟨37,5644858649794,0,52177352350714,[(319, 11076692880440)],[831,895,959,1023]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨38,4271234147226,0,42712341472260,[(831, 12362620523112),(383, 12461279490495)],[895,1023]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨39,1373624502568,0,13736245025680,[(831, 38441107325034),(447, 12461279490495)],[959,1023]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨40,0,0,0,[(959, 13736245025680),(895, 42712341472260),(511, 13845866100550)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,269,271,287,303,319,351,383,415,447,479,511,831,895,959]⟩
def initial : Sparse.Cells := [(40, 1097, 7998504472358314),(39, 252, -1538179443571198),(38, 269, -8010738567737979),(37, 86, -3483402702734312),(36, 576, -5378949992758609),(35, 92, -1051570696326993),(34, 166, -3429284366211980),(33, 32, -699546085198939),(32, 183, -7870935376751884),(31, 35, -1467060242423896),(30, 86, -4435998290452152),(29, 28, -1380572330533024),(28, 21, -1036900295849424),(27, 10, -468809541281802),(26, 2, -88526016859738),(25, 135, -451794709468987),(24, 25, -158094776448646),(23, 48, -706950823030745),(22, 11, -184848943929300),(21, 62, -2233980203937204),(20, 11, -258871612937274),(19, 14, -497595865645230),(18, 3, -73568862067662),(17, 37, -1628823975188878),(16, 8, -251347170307242),(15, 18, -763920899518894),(14, 5, -155099432230690),(13, 5, -155099432230690),(12, 2, -62088858809772),(11, 11, -466750397646216),(10, 3, -94173229606182),(9, 8, -325452276591694),(8, 2, -77547495814290),(7, 3, -93133288214658),(6, 1, -31062836623947),(5, 3, -93133288214658),(4, 1, -31062836623947),(3, 2, -62125673247894),(2, 1, -31075108103321),(1, 1, -31075108103321),(0, 1, -31081243843008)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,39,[]⟩,⟨3,29,[]⟩]
def batchB002 : List Choice := [⟨5,28,[]⟩,⟨7,22,[]⟩,⟨9,10,[]⟩,⟨11,10,[]⟩,⟨13,8,[]⟩,⟨15,7,[]⟩]
def batchB008 : List Choice := [⟨23,14,[]⟩,⟨31,10,[]⟩,⟨35,4,[]⟩,⟨39,3,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,2,[]⟩,⟨63,0,[]⟩,⟨87,8,[]⟩,⟨95,6,[]⟩,⟨119,3,[]⟩,⟨127,2,[]⟩,⟨159,12,[]⟩,⟨191,2,[]⟩,⟨223,4,[]⟩,⟨255,1,[]⟩,⟨269,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩]
def batchB033 : List Choice := [⟨479,0,[]⟩,⟨511,0,[]⟩,⟨831,0,[]⟩,⟨895,0,[]⟩,⟨959,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB008 batchB033))⟩
end NOTTKernel.R04721

namespace NOTTKernel.R04721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04721

namespace NOTTKernel.R04721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04721

namespace NOTTKernel.R04721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04721

namespace NOTTKernel.R04721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04721

namespace NOTTKernel.R04721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04721

namespace NOTTKernel.R04721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04721

namespace NOTTKernel.R04721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB033 : batchB033.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04721

namespace NOTTKernel.R04721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB008 passB033))
end NOTTKernel.R04721

namespace NOTTKernel.R04721
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,31,13,319],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04721
