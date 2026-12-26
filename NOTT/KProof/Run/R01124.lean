import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01124
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,11,143],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10080200716300,[],[[500000000000000000,4,6,7],[183750000000000000000,5,3,7],[240812500000000000000,26,8,20,177],[89111907000000000,1,0],[89111907000000000,1,1],[89111907000000000,1,2],[89111907000000000,1,3],[89111907000000000,1,4],[89111907000000000,1,5],[89111907000000000,1,6],[89111907000000000,1,7],[89111907000000000,1,8]]⟩
def wire : List Int := (([9,4,-41189389065749,33,0,0,0,4896450716300,0,0,1,1,1,5071289525600,0,1,0,-174838809300,2,1,1,4887539525600,0,1,0,8911190700,3,2,1,5062378334900,0,2,2,-349677618600,1,17822381400,5,2,1,5062378334900,0,1,1,17822381400,7,3,1,5053467144200] ++ ([0,2,5,26733572100,3,26733572100,9,2,1,4694878334900,0,1,1,752822381400,11,3,1,5049967144200,0,2,9,-1065266427900,3,37233572100,13,3,1,4685967144200,0,2,9,26733572100,5,1129233572100,15,4,1,5041055953500,0,3,13,-1420355237200,11,35644762800,7,49644762800,23,4] ++ [1,5408555953500,0,1,7,-1420355237200,31,5,1,5396144762800,0,2,23,62055953500,15,-1775444046500,39,4,1,5044555953500,0,1,7,35644762800,47,5,1,5032144762800,0,2,39,62055953500,15,44555953500,55,5,1,5399644762800,0,2,39,-1775444046500,23,44555953500,63,6,1,5387233572100])) ++ (([0,3,55,74467144200,47,-2130532855800,31,53467144200,87,5,1,35644762800,0,1,23,26864555953500,95,6,1,23233572100,0,2,87,74467144200,31,32237467144200,119,6,1,26733572100,0,2,87,53467144200,55,32237467144200,127,7,1,14322381400,0,3,119,86878334900,95,62378334900,63,37610378334900] ++ [139,4,1,9860805953500,0,1,11,-19243355237200,143,5,1,9851894762800,0,2,139,44555953500,15,-24054194046500,159,6,1,10206983572100,0,2,143,-2130532855800,31,-28865032855800,175,6,1,9842983572100,0,2,143,53467144200,47,-28865032855800,191,7,1,10198072381400,0,3,175,-2485621665100,159,62378334900]) ++ ([63,-33675871665100,223,7,1,4834072381400,0,2,159,37610378334900,95,-33675871665100,255,8,1,4825161190700,0,3,223,71289525600,191,42983289525600,127,-38486710474400,399,6,1,5026733572100,0,1,143,28950967144200,415,7,1,5381822381400,0,2,399,-2485621665100,159,33776128334900,431,7,1,5017822381400,0,2] ++ [399,62378334900,175,33776128334900,447,8,1,5372911190700,0,3,431,-2840710474400,415,71289525600,191,38601289525600,479,8,1,8911190700,0,2,415,42983289525600,223,38601289525600,511,9,1,0,0,3,479,80200716300,447,48356200716300,255,43426450716300])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,399,415,431,447,479,511],33,511,-41189389065749,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4896450716300,0,30206753581500,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (HAppend.hAppend [⟨1,5071289525600,0,30565342390800,[(0, -174838809300)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,399,415,431,447,479,511]⟩] [⟨2,4887539525600,0,30197842390800,[(0, 8911190700)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5062378334900,0,30547520009400,[(2, -349677618600),(1, 17822381400)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5062378334900,0,30547520009400,[(1, 17822381400)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5053467144200,0,30520786437300,[(5, 26733572100),(3, 26733572100)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,4694878334900,0,34070520009400,[(1, 752822381400)],[9,11,13,15,31,47,63,95,127,139,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5049967144200,0,35499786437300,[(9, -1065266427900),(3, 37233572100)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,4685967144200,0,34043786437300,[(9, 26733572100),(5, 1129233572100)],[13,15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,5041055953500,0,35464141674500,[(13, -1420355237200),(11, 35644762800),(7, 49644762800)],[15,31,47,63,95,127,143,159,175,191,223,255,399,415,431,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,5408555953500,0,31941141674500,[(7, -1420355237200)],[23,31,55,63,87,95,119,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,5396144762800,0,37239585721000,[(23, 62055953500),(15, -1775444046500)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,5044555953500,0,35488641674500,[(7, 35644762800)],[39,47,55,63,119,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,5032144762800,0,40419585721000,[(39, 62055953500),(15, 44555953500)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,5399644762800,0,37264085721000,[(39, -1775444046500),(23, 44555953500)],[55,63,119,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,5387233572100,0,42550118576800,[(55, 74467144200),(47, -2130532855800),(31, 53467144200)],[63,127,191,255,447,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨16,35644762800,0,5076585721000,[(23, 26864555953500)],[87,95,119,127,223,255,479,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,23233572100,0,5002118576800,[(87, 74467144200),(31, 32237467144200)],[95,127,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,26733572100,0,5026618576800,[(87, 53467144200),(55, 32237467144200)],[119,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,14322381400,0,4939740241900,[(119, 86878334900),(95, 62378334900),(63, 37610378334900)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨20,9860805953500,0,69573391674500,[(11, -19243355237200)],[139,143,159,175,191,223,255,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,9851894762800,0,69528835721000,[(139, 44555953500),(15, -24054194046500)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,10206983572100,0,76291868576800,[(143, -2130532855800),(31, -28865032855800)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,9842983572100,0,79291618576800,[(143, 53467144200),(47, -28865032855800)],[175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,10198072381400,0,86409740241900,[(175, -2485621665100),(159, 62378334900),(63, -33675871665100)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,4834072381400,0,38681490241900,[(159, 37610378334900),(95, -33675871665100)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,4825161190700,0,43426450716300,[(223, 71289525600),(191, 42983289525600),(127, -38486710474400)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 143 (default : Site)) [⟨27,5026733572100,0,40577868576800,[(143, 28950967144200)],[399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,5381822381400,0,43063490241900,[(399, -2485621665100),(159, 33776128334900)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,5017822381400,0,45515490241900,[(399, 62378334900),(175, 33776128334900)],[431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,5372911190700,0,48356200716300,[(431, -2840710474400),(415, 71289525600),(191, 38601289525600)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,8911190700,0,80200716300,[(415, 42983289525600),(223, 38601289525600)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,0,0,0,[(479, 80200716300),(447, 48356200716300),(255, 43426450716300)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(32, 366, 3187113662764866),(31, 69, 280538552162119),(30, 138, -4836602895675762),(29, 33, -1123240898962917),(28, 33, -1194220898962917),(27, 11, -388056294671539),(26, 159, -5840317205887291),(25, 36, -1333335526141364),(24, 72, -5207043052282728),(23, 22, -1478945589343078),(22, 22, -1521897589343078),(21, 11, -706516933257739),(20, 3, -182208831476247),(19, 51, -434479662033599),(18, 9, -111857286549441),(17, 14, -167404056854686),(16, 3, -47810163615747),(15, 28, -1209964113709372),(14, 6, -257632327231494),(13, 11, -455501433257739),(12, 3, -124035831476247),(11, 11, -474429433257739),(10, 3, -128403831476247),(9, 8, -332008217269992),(8, 2, -80801843843098),(7, 3, -124478765764647),(6, 1, -40611405493649),(5, 3, -124142765764647),(4, 1, -41346405493649),(3, 2, -82876560987298),(2, 1, -41180477875049),(1, 1, -41364227875049),(0, 1, -41189389065749)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,97,[]⟩]
def batchB001 : List Choice := [⟨2,78,[]⟩]
def batchB002 : List Choice := [⟨3,58,[]⟩]
def batchB003 : List Choice := [⟨5,53,[]⟩,⟨7,36,[]⟩]
def batchB005 : List Choice := [⟨9,8,[]⟩,⟨11,6,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩,⟨23,24,[]⟩,⟨31,6,[]⟩,⟨39,8,[]⟩,⟨47,3,[]⟩,⟨55,6,[]⟩,⟨63,2,[]⟩]
def batchB015 : List Choice := [⟨87,20,[]⟩,⟨95,4,[]⟩,⟨119,4,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB015)))⟩
end NOTTKernel.R01124

namespace NOTTKernel.R01124
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01124

namespace NOTTKernel.R01124
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01124

namespace NOTTKernel.R01124
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01124

namespace NOTTKernel.R01124
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(144115188075855872, 31, 156090176509905273228652381882165794893864881681122734325114595771082254604808469137324031758449488472007914030306634309241822020336010847941337291830297687120097377018859879268086679134701985925126634995301952505991981589242059354025320071079480762394747737548038161903697356278005064037978299915374990916247186126173910469535679913713461209543434300729658836622056219707164690082607037598586330372758473260031087093316349534809622738757118346001649409263869552889122647591899058678300018812649395360186505673169969524716872443603473266694544007082508483682479061986320200697304468990838887999355996509154450637855539902291577117153596924759226032247472564937076477088286618447488002228526748574037977040601330520769881071613570097076776175369357100737528415790325953019255667133400428088476654161552827082684634079109898784441502458566894243465191611826919944701625014048426775924406169450013607627197148623810251109430869366718643484934687629712158588618045759051775238975389278922309248736694652300454236613311732611726904307908427898455556408057225551654926771070051023157860004246904437422529553428435208253626722031503805955864873333432764136811601278238752)] 15 2718539366128398296166956760515025635034884216833)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(72057594037927936, 4, 483877327877177761039851068283931040620395300098621735849056874341960043322754197296654593713334222318419107579995667644558481040156814653866016)] 1 127)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 97 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 1 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01124

namespace NOTTKernel.R01124
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R01124

namespace NOTTKernel.R01124
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01124

namespace NOTTKernel.R01124
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01124

namespace NOTTKernel.R01124
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01124

namespace NOTTKernel.R01124
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01124

namespace NOTTKernel.R01124
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01124

namespace NOTTKernel.R01124
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB005 passB015)))
end NOTTKernel.R01124

namespace NOTTKernel.R01124
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,11,143],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01124
