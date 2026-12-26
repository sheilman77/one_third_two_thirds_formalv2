import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,5,71],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10070093302697,[],[[91058031538700000,4,4,5],[40491945898450000,7,5,6],[20333589577600000000,1,7],[2024597294923000000000,5,6,7],[991030504923000,13,3,5,6],[87616628370000000,1,0],[87616628370000000,1,1],[87616628370000000,1,2],[87616628370000000,1,3],[87616628370000000,1,4],[87616628370000000,1,5],[87616628370000000,1,6]]⟩
def wire : List Int := ((([8,7,-16305503355070,33,0,0,0,2094690597617,0,0,1,1,0,2085928934780,0,1,0,8761662837,2,1,0,2085928934780,0,1,0,8761662837,3,2,1,2077167271943,0,2,2,17523325674,1,17523325674,5,2,1,5174482129133,0,1,1,-6177106388706,7,3,1,5232010713257] ++ [0,2,5,-172585752372,3,-9464530323942,11,3,1,1077375104183,0,1,3,2999376503280,15,4,1,4232218545497,0,2,11,-12619373765256,7,3999168671040,21,3,1,4188849903949,0,1,5,2956896675552,23,4,1,4246378488073,0,2,21,-230114336496,7,3942528900736,31,5,1,3246586320313,0,2]) ++ ([23,4998960838800,15,4928161125920,39,4,1,2002947718619,0,1,7,12916251978552,47,5,1,1003155550859,0,2,39,4998960838800,15,16145314973190,55,5,1,1017315493435,0,2,39,4928161125920,23,16145314973190,63,6,1,17523325675,0,3,55,5998753006560,47,5913793351104,31,19374377967828,69,3,1,5165720466295] ++ [0,1,5,26284988514,71,4,1,5223249050419,0,2,69,-230114336496,7,35046651352,79,5,1,4223456882659,0,2,71,4998960838800,15,43808314190,85,4,1,4180088241111,0,2,69,3942528900736,21,35046651352,87,5,1,4237616825235,0,3,85,-287642920620,71,4928161125920,23,43808314190,95,6])) ++ (([1,3237824657475,0,3,87,5998753006560,79,5913793351104,31,52569977028,103,5,1,1994186055781,0,2,71,16145314973190,39,43808314190,111,6,1,994393888021,0,3,103,5998753006560,79,19374377967828,47,52569977028,119,6,1,1008553830597,0,3,103,5913793351104,87,19374377967828,55,52569977028,127,7,1,8761662837] ++ [0,4,119,6998545174320,111,6899425576288,95,22603440962466,63,61331639866,199,5,1,5214487387582,0,1,71,43808314185,207,6,1,4214695219822,0,2,199,5998753006560,79,52569977022,215,6,1,4228855162398,0,2,199,5913793351104,87,52569977022,223,7,1,3229062994638,0,3,215,6998545174320,207,6899425576288]) ++ ([95,61331639859,231,6,1,1985424392944,0,2,199,19374377967828,103,52569977022,239,7,1,985632225184,0,3,231,6998545174320,207,22603440962466,111,61331639859,247,7,1,999792167760,0,3,231,6899425576288,215,22603440962466,119,61331639859,255,8,1,0,0,4,247,7998337342080,239,7885057801472,223,25832503957104] ++ [127,70093302696])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,199,207,215,223,231,239,247,255],33,255,-16305503355070,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2094690597617,0,12596820993391,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] (HAppend.hAppend [⟨1,2085928934780,0,12588059330554,[(0, 8761662837)],[1,3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] [⟨2,2085928934780,0,12588059330554,[(0, 8761662837)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2077167271943,0,12570536004880,[(2, 17523325674),(1, 17523325674)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5174482129133,0,23787845358646,[(1, -6177106388706)],[5,7,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5232010713257,0,23960431111018,[(5, -172585752372),(3, -9464530323942)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,1077375104183,0,9571159501600,[(3, 2999376503280)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,4232218545497,0,22190533266856,[(11, -12619373765256),(7, 3999168671040)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,4188849903949,0,22045378585816,[(5, 2956896675552)],[21,23,31,55,63,85,87,95,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,4246378488073,0,22275492922312,[(21, -230114336496),(7, 3942528900736)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,3246586320313,0,19505802910390,[(23, 4998960838800),(15, 4928161125920)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,2002947718619,0,11044179132466,[(7, 12916251978552)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,1003155550859,0,6045218293666,[(39, 4998960838800),(15, 16145314973190)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,1017315493435,0,6130177949122,[(39, 4928161125920),(23, 16145314973190)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,17523325675,0,131424942562,[(55, 5998753006560),(47, 5913793351104),(31, 19374377967828)],[63,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,5165720466295,0,28883472522238,[(5, 26284988514)],[69,71,79,85,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨16,5223249050419,0,29113586858734,[(69, -230114336496),(7, 35046651352)],[71,79,87,95,103,111,119,127,199,207,215,223,231,239,247,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,4223456882659,0,26343896846812,[(71, 4998960838800),(15, 43808314190)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨18,4180088241111,0,26155373524224,[(69, 3942528900736),(21, 35046651352)],[85,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,4237616825235,0,26443016444844,[(85, -287642920620),(71, 4928161125920),(23, 43808314190)],[87,95,119,127,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,3237824657475,0,22673534265162,[(87, 5998753006560),(79, 5913793351104),(31, 52569977028)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,1994186055781,0,12968271885544,[(71, 16145314973190),(39, 43808314190)],[103,111,119,127,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,994393888021,0,6969518878984,[(103, 5998753006560),(79, 19374377967828),(47, 52569977028)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,1008553830597,0,7068638477016,[(103, 5913793351104),(87, 19374377967828),(55, 52569977028)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,8761662837,0,70093302696,[(119, 6998545174320),(111, 6899425576288),(95, 22603440962466),(63, 61331639866)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 71 (default : Site)) [⟨25,5214487387582,0,34257980943620,[(71, 43808314185)],[199,207,215,223,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,4214695219822,0,30488498763938,[(199, 5998753006560),(79, 52569977022)],[207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,4228855162398,0,30601778304546,[(199, 5913793351104),(87, 52569977022)],[215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,3229062994638,0,25832503957104,[(215, 6998545174320),(207, 6899425576288),(95, 61331639859)],[223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,1985424392944,0,14883602975792,[(199, 19374377967828),(103, 52569977022)],[231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,985632225184,0,7885057801472,[(231, 6998545174320),(207, 22603440962466),(111, 61331639859)],[239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,999792167760,0,7998337342080,[(231, 6899425576288),(215, 22603440962466),(119, 61331639859)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨32,0,0,0,[(247, 7998337342080),(239, 7885057801472),(223, 25832503957104),(127, 70093302696)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,39,47,55,63,69,71,79,85,87,95,103,111,119,127,199,207,215,223,231,239,247]⟩
def initial : Sparse.Cells := [(32, 252, 1730582406807576),(31, 49, -29393171300777),(30, 48, -70854279038344),(29, 11, -86044692854477),(28, 55, -768412155113151),(27, 14, -269784588227492),(26, 13, -262489533834291),(25, 4, -96531235432438),(24, 100, 401043660116952),(23, 24, -67377704389116),(22, 24, -94620741135770),(21, 7, -67378959132505),(20, 28, -425527483899644),(19, 10, -197434225969690),(18, 2, -37986938945724),(17, 9, -190426440221291),(16, 4, -96706468689178),(15, 1, -22447563092425),(14, 24, 20649985221058),(13, 7, -38072842262125),(12, 8, -53596574354570),(11, 3, -35385175278657),(10, 9, -151351617727451),(9, 4, -82053410253988),(8, 1, -19516951405387),(7, 5, -113934856458263),(6, 2, -26559683726558),(5, 3, -74133931214313),(4, 1, -22473848080939),(3, 2, -32558436733118),(2, 1, -16296741692233),(1, 1, -16296741692233),(0, 1, -16305503355070)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08449

namespace NOTTKernel.R08449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08449

namespace NOTTKernel.R08449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08449

namespace NOTTKernel.R08449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08449

namespace NOTTKernel.R08449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08449

namespace NOTTKernel.R08449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08449

namespace NOTTKernel.R08449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,5,71],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08449
