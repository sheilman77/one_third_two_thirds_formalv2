import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06461
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,13,159],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[10414166137130000,7,2,3],[32810624602840000,7,6,7],[2239645846572000000000,5,7,8],[1198229232859000,12,5,7],[2239645846572000000,27,9418],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,6,-18596028896626,26,0,0,0,2330554937479,-13437875079432,0,1,1,0,2579298026717,-13437875079432,1,0,-248743089238,2,1,1,2320453927378,0,1,0,10101010101,3,2,1,2569197016616,0,2,2,-497486178476,1,20202020202,5,2,1,1268936303565,-13437875079432,1,1,2620723446304,7,3,1,1258835293464] ++ ([0,2,5,30303030303,3,3931085169456,9,2,1,3610613630329,-13437875079432,1,1,-2062631207224,11,3,1,3600512620228,0,2,9,30303030303,3,-3093946810836,13,3,1,5355405828253,-13437875079432,2,9,-5234376593772,5,-12259408574064,15,4,1,5345304818152,0,3,13,40404040404,11,-6979168791696,7,-16345878098752,23,4] ++ [1,1248734283363,0,1,7,40404040404,31,5,1,5335203808051,0,2,23,-20432347623440,15,50505050505,55,5,1,40404040403,0,1,23,6041651214800,63,6,1,4126873565091,0,2,55,-24518817148128,31,7249981457760,95,6,1,1228532263163,0,1,31,24640029269328,127,7,1,20202020203,0,2])) ++ ([95,8458311700720,63,28746700814216,141,4,1,5345304818151,-13437875079432,1,13,40404040408,143,5,1,5335203808050,0,2,141,50505050505,15,50505050510,159,6,1,5325102797949,0,2,143,60606060606,31,60606060612,191,7,1,4116772554989,0,2,159,8458311700720,63,70707070714,223,7,1,1218431253061,0,2] ++ ([159,28746700814216,95,70707070714,255,8,1,10101010101,0,3,223,9666641943680,191,32853372359104,127,80808080816,415,7,1,5315001787848,0,1,159,70707070707,447,8,1,4106671544888,0,2,415,9666641943680,191,80808080808,479,8,1,1208330242960,0,2,415,32853372359104,223,80808080808,511,9,1,0] ++ [0,3,479,10874972186640,447,36960043903992,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,415,447,479,511],26,511,-18596028896626,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2330554937479,-13437875079432,12883939480386,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2579298026717,-13437875079432,13132682569624,[(0, -248743089238)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,415,447,479,511]⟩] [⟨2,2320453927378,0,13915255083997,[(0, 10101010101)],[2,3,7,11,15,23,31,55,63,95,127,143,159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,2569197016616,0,14412741262473,[(2, -497486178476),(1, 20202020202)],[3,7,11,15,23,31,55,63,95,127,143,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1268936303565,-13437875079432,10511959123320,[(1, 2620723446304)],[5,7,13,15,23,31,55,63,95,127,141,143,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1258835293464,0,10481656093017,[(5, 30303030303),(3, 3931085169456)],[7,15,23,31,55,63,95,127,143,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3610613630329,-13437875079432,26371697430885,[(1, -2062631207224)],[9,11,13,15,31,63,95,127,141,143,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3600512620228,0,26341394400582,[(9, 30303030303),(3, -3093946810836)],[11,15,31,63,95,127,143,159,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5355405828253,-13437875079432,33360967232682,[(9, -5234376593772),(5, -12259408574064)],[13,15,31,63,95,127,141,143,159,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,5345304818152,0,33320563192278,[(13, 40404040404),(11, -6979168791696),(7, -16345878098752)],[15,31,63,95,127,143,159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1248734283363,0,10441252052613,[(7, 40404040404)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,5335203808051,0,33270058141773,[(23, -20432347623440),(15, 50505050505)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨12,40404040403,0,4399600837813,[(23, 6041651214800)],[55,63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4126873565091,0,28918417985941,[(55, -24518817148128),(31, 7249981457760)],[63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,1228532263163,0,8630028872445,[(31, 24640029269328)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨15,20202020203,0,171717171725,[(95, 8458311700720),(63, 28746700814216)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨16,5345304818151,-13437875079432,38615362959916,[(13, 40404040408)],[141,143,159,191,223,255,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,5335203808050,0,38564857909411,[(141, 50505050505),(15, 50505050510)],[143,159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,5325102797949,0,38504251848805,[(143, 60606060606),(31, 60606060612)],[159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,4116772554989,0,32944281450013,[(159, 8458311700720),(63, 70707070714)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,1218431253061,0,9757551034589,[(159, 28746700814216),(95, 70707070714)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,10101010101,0,90909090909,[(223, 9666641943680),(191, 32853372359104),(127, 80808080816)],[255,511]⟩] (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨22,5315001787848,0,43728344545744,[(159, 70707070707)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,4106671544888,0,36960043903992,[(415, 9666641943680),(191, 80808080808)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,1208330242960,0,10874972186640,[(415, 32853372359104),(223, 80808080808)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(479, 10874972186640),(447, 36960043903992),(255, 90909090909)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(25, 201, 1982472457100422),(24, 53, -35737539806655),(23, 56, -1241100875266437),(22, 21, -629757365117311),(21, 92, 604811251294414),(20, 32, -98486852816384),(19, 35, -817171273794686),(18, 21, -631242213602158),(17, 10, -289771484821726),(16, 2, -81420178978532),(15, 25, 59248601118684),(14, 11, -71703134090616),(13, 14, -364543504897644),(12, 3, -27993393435396),(11, 11, -342743456053224),(10, 3, -46118347079796),(9, 8, -235732106507148),(8, 2, -81500987059348),(7, 3, -64972977815120),(6, 1, -34345278272520),(5, 3, -46239559201008),(4, 1, -29661923618992),(3, 2, -37907984030663),(2, 1, -18585927886525),(1, 1, -32282647065296),(0, 1, -32033903976058)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,19,[]⟩,⟨3,13,[]⟩,⟨5,35,[]⟩,⟨7,8,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def batchB013 : List Choice := [⟨127,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB013)⟩
end NOTTKernel.R06461

namespace NOTTKernel.R06461
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06461

namespace NOTTKernel.R06461
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06461

namespace NOTTKernel.R06461
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06461

namespace NOTTKernel.R06461
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06461

namespace NOTTKernel.R06461
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06461

namespace NOTTKernel.R06461
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB013)
end NOTTKernel.R06461

namespace NOTTKernel.R06461
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,13,159],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06461
