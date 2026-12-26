import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,23,47,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10045233456553,[],[[168785333804400000,4,6,7],[41560733309780000,7,7,8],[207803666548900000000,26,8,20,177],[50259396170000000,1,0],[50259396170000000,1,1],[50259396170000000,1,2],[50259396170000000,1,3],[50259396170000000,1,4],[50259396170000000,1,5],[50259396170000000,1,6],[50259396170000000,1,7],[50259396170000000,1,8]]⟩
def wire : List Int := (([9,1,-34162221704655,31,0,0,0,4201306787529,0,0,1,1,1,4196280847912,0,1,0,5025939617,2,1,1,4196280847912,0,1,0,5025939617,3,2,1,4191254908295,0,2,2,10051879234,1,10051879234,5,2,1,4191254908295,0,1,1,10051879234,7,3,1,5219220995093] ++ ([0,2,5,-3083898260394,3,-3083898260394,11,3,1,4186228968678,0,1,3,15077818851,15,4,1,5214195055476,0,2,11,-4111864347192,7,20103758468,21,3,1,4186228968678,0,1,5,15077818851,23,4,1,5337070778486,0,2,21,-4603367239232,7,-471399133572,31,5,1,5332044838869,0,2] ++ [23,25129698085,15,-589248916965,47,5,1,5332044838869,0,1,15,-589248916965,63,6,1,5449894622262,0,2,47,-707098700358,31,-707098700358,87,5,1,3521315777816,0,1,23,9078775003350,95,6,1,3516289838199,0,2,87,30155637702,31,10894530004020,127,7,1,3634139621592,0,2,95,-824948483751])) ++ (([63,12710285004690,175,6,1,1702931156894,0,1,47,21774682091850,191,7,1,1820780940287,0,2,175,-824948483751,63,25403795773825,255,8,1,5025939617,0,2,191,14526040005360,127,29032909455800,263,4,1,5214195055476,0,1,7,20103758468,271,5,1,5209169115859,0,2,263,25129698085,15,25129698085] ++ [279,5,1,5332044838869,0,2,263,-589248916965,23,25129698085,287,6,1,5327018899252,0,3,279,30155637702,271,-707098700358,31,30155637702,303,6,1,5327018899252,0,2,271,-707098700358,47,30155637702,319,7,1,5444868682645,0,3,303,-824948483751,287,-824948483751,63,35181577319,343,6,1,3516289838199]) ++ ([0,2,279,10894530004020,87,30155637702,351,7,1,3511263898582,0,3,343,35181577319,287,12710285004690,95,35181577319,383,8,1,3629113681975,0,3,351,-942798267144,319,14526040005360,127,40207516936,431,7,1,1697905217277,0,2,303,25403795773825,175,35181577319,447,8,1,1815755000670,0,3,431,-942798267144] ++ [319,29032909455800,191,40207516936,511,9,1,0,0,3,447,16341795006030,383,32662023137775,255,45233456553])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511],31,511,-34162221704655,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4201306787529,0,30850049443557,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511]⟩] (HAppend.hAppend [⟨1,4196280847912,0,30845023503940,[(0, 5025939617)],[1,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511]⟩] [⟨2,4196280847912,0,30845023503940,[(0, 5025939617)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4191254908295,0,30834971624706,[(2, 10051879234),(1, 10051879234)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4191254908295,0,31867963651121,[(1, 10051879234)],[5,7,15,21,23,31,47,63,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5219220995093,0,34951861911515,[(5, -3083898260394),(3, -3083898260394)],[7,15,23,31,47,63,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4186228968678,0,30819893805855,[(3, 15077818851)],[11,15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5214195055476,0,34931758153047,[(11, -4111864347192),(7, 20103758468)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,4186228968678,0,32758757830422,[(5, 15077818851)],[21,23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5337070778486,0,37362125069654,[(21, -4603367239232),(7, -471399133572)],[23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5332044838869,0,39147724432622,[(23, 25129698085),(15, -589248916965)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,5332044838869,0,35521007070012,[(15, -589248916965)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5449894622262,0,39975069235738,[(47, -707098700358),(31, -707098700358)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨13,3521315777816,0,28283350066304,[(23, 9078775003350)],[87,95,127,255,343,351,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,3516289838199,0,28253194428602,[(87, 30155637702),(31, 10894530004020)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,3634139621592,0,29078142912353,[(95, -824948483751),(63, 12710285004690)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,1702931156894,0,13746324978162,[(47, 21774682091850)],[175,191,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,1820780940287,0,14571273461913,[(175, -824948483751),(63, 25403795773825)],[191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,5025939617,0,45233456553,[(191, 14526040005360),(127, 29032909455800)],[255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,5214195055476,0,40120823510438,[(7, 20103758468)],[263,271,279,287,303,319,343,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,5209169115859,0,40095693812353,[(263, 25129698085),(15, 25129698085)],[271,287,303,319,351,383,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,5332044838869,0,42648936451970,[(263, -589248916965),(23, 25129698085)],[279,287,319,343,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,5327018899252,0,44429509875321,[(279, 30155637702),(271, -707098700358),(31, 30155637702)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,5327018899252,0,40802792512711,[(271, -707098700358),(47, 30155637702)],[303,319,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,5444868682645,0,45374704461830,[(303, -824948483751),(287, -824948483751),(63, 35181577319)],[319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨25,3516289838199,0,31754406447950,[(279, 10894530004020),(87, 30155637702)],[343,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,3511263898582,0,31719224870631,[(343, 35181577319),(287, 12710285004690),(95, 35181577319)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,3629113681975,0,32662023137775,[(351, -942798267144),(319, 14526040005360),(127, 40207516936)],[383,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨28,1697905217277,0,15398996738886,[(303, 25403795773825),(175, 35181577319)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,1815755000670,0,16341795006030,[(431, -942798267144),(319, 29032909455800),(191, 40207516936)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨30,0,0,0,[(447, 16341795006030),(383, 32662023137775),(255, 45233456553)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,175,191,255,263,271,279,287,303,319,343,351,383,431,447]⟩
def initial : Sparse.Cells := [(30, 260, 1269909689991330),(29, 88, -1040472370339498),(28, 18, -247893642731384),(27, 126, -3293913071947856),(26, 48, -1271241062493060),(25, 11, -304288124820387),(24, 51, -1982610110854069),(23, 13, -496125385560649),(22, 24, -912678712166322),(21, 7, -265142800267240),(20, 8, -299552453569990),(19, 3, -111632815163190),(18, 46, 48721517386956),(17, 19, -274440573013037),(16, 5, -82193510117055),(15, 27, -736721225008447),(14, 13, -360165423474567),(13, 4, -115527657132095),(12, 14, -543775461310777),(11, 5, -191066920576305),(10, 9, -342809158929460),(9, 4, -151842757145495),(8, 1, -34132066066953),(7, 5, -188120675991480),(6, 2, -68264132133906),(5, 3, -111693126438594),(4, 1, -34147143885804),(3, 2, -68294287771608),(2, 1, -34157195765038),(1, 1, -34157195765038),(0, 1, -34162221704655)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07219

namespace NOTTKernel.R07219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07219

namespace NOTTKernel.R07219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07219

namespace NOTTKernel.R07219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07219

namespace NOTTKernel.R07219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07219

namespace NOTTKernel.R07219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07219

namespace NOTTKernel.R07219
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,23,47,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07219
