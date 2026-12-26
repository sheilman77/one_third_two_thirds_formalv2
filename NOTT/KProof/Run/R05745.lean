import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,13,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003077767968,[],[[340458445327100000,0,1,2],[431195765350300000,0,4,5],[114103240543400000,0,6,7],[57121274389600000,4,1,2],[571212743896000000,27,8688],[3847209960000000,1,0],[3847209960000000,1,1],[3847209960000000,1,2],[3847209960000000,1,3],[3847209960000000,1,4],[3847209960000000,1,5],[3847209960000000,1,6],[3847209960000000,1,7]]⟩
def wire : List Int := (([8,6,-7714360027887,23,0,0,0,615874799618,-3427276463376,0,1,1,0,657074366378,-3427276463376,1,0,-41199566760,2,1,1,2693046971,0,1,0,613181752647,3,2,1,43892613731,0,2,2,-82399133520,1,1226363505294,5,2,1,1186318101523,-3427276463376,1,1,2346096982981,7,3,1,573136348876] ++ [0,2,5,1839545257941,3,-1587731205435,9,2,1,656689645382,-3427276463376,1,1,769441992,11,3,1,43507892735,0,2,9,1839545257941,3,1154162988,13,3,1,1185933380527,-3427276463376,2,9,1816853247836,5,1154162988,15,4,1,572751627880,0,3,13,2452727010588,11,-2116974940580,7,1538883984,23,4]) ++ ([1,572751627880,0,1,7,1538883984,31,5,1,572366906884,0,2,23,1923604980,15,1923604980,39,4,1,572751627880,0,1,7,4313496537487,47,5,1,572366906884,0,2,39,1923604980,15,4313881258483,55,5,1,572366906884,0,2,39,1923604980,23,1923604980,63,6,1,571982185888] ++ ([0,3,55,2308325976,47,2308325976,31,2308325976,77,4,1,1185548659531,-3427276463376,1,13,1538883984,79,5,1,572366906884,0,2,77,3065908763235,15,1923604980,95,6,1,571982185888,0,2,79,2308325976,31,2308325976,111,6,1,571982185888,0,2,79,4314265979479,47,2308325976,127,7] ++ [1,571597464892,0,3,111,2693046972,95,2693046972,63,2693046972,191,7,1,384720996,0,1,63,5142214659678,255,8,1,0,0,2,191,3077767968,127,4572779719136])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,191,255],23,255,-7714360027887,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,615874799618,-3427276463376,2994666538599,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,191,255]⟩] [⟨1,657074366378,-3427276463376,3690247424766,[(0, -41199566760)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,191,255]⟩]) (HAppend.hAppend [⟨2,2693046971,0,2381484785952,[(0, 613181752647)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (HAppend.hAppend [⟨3,43892613731,0,2463883919472,[(2, -82399133520),(1, 1226363505294)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1186318101523,-3427276463376,6420788838989,[(1, 2346096982981)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,573136348876,0,4581243581048,[(5, 1839545257941),(3, -1587731205435)],[7,15,23,31,39,47,55,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,656689645382,-3427276463376,4302275014425,[(1, 769441992)],[9,11,13,15,31,47,63,77,79,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,43507892735,0,2462729756484,[(9, 1839545257941),(3, 1154162988)],[11,15,31,47,63,79,95,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1185933380527,-3427276463376,7032431707652,[(9, 1816853247836),(5, 1154162988)],[13,15,31,47,63,77,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,572751627880,0,4579704697064,[(13, 2452727010588),(11, -2116974940580),(7, 1538883984)],[15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,572751627880,0,4579704697064,[(7, 1538883984)],[23,31,55,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,572366906884,0,4577781092084,[(23, 1923604980),(15, 1923604980)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,572751627880,0,4579704697064,[(7, 4313496537487)],[39,47,55,63,111,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,572366906884,0,4577781092084,[(39, 1923604980),(15, 4313881258483)],[47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,572366906884,0,4577781092084,[(39, 1923604980),(23, 1923604980)],[55,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,571982185888,0,4575472766108,[(55, 2308325976),(47, 2308325976),(31, 2308325976)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨16,1185548659531,-3427276463376,7643689855319,[(13, 1538883984)],[77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,572366906884,0,4577781092084,[(77, 3065908763235),(15, 1923604980)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,571982185888,0,4575472766108,[(79, 2308325976),(31, 2308325976)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,571982185888,0,4575472766108,[(79, 4314265979479),(47, 2308325976)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,571597464892,0,4572779719136,[(111, 2693046972),(95, 2693046972),(63, 2693046972)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,384720996,0,3077767968,[(63, 5142214659678)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 3077767968),(127, 4572779719136)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,191]⟩
def initial : Sparse.Cells := [(22, 98, 38118472558041),(21, 28, 16911839580434),(20, 70, -298974124865017),(19, 21, -40770678269472),(18, 21, -131321788993035),(17, 10, -58066924050887),(16, 2, -18197720512281),(15, 28, -127070170890550),(14, 6, -27959658631123),(13, 11, -25871805599111),(12, 3, -7517663650247),(11, 11, -73303339787644),(10, 3, -20453536610756),(9, 8, -52870962831668),(8, 2, -18200798280249),(7, 3, -19625710066851),(6, 1, -11182066616031),(5, 3, -20458153262708),(4, 1, -8836739075042),(3, 2, -13712773498113),(2, 1, -7101178275240),(1, 1, -11182836058023),(0, 1, -11141636491263)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,178,[]⟩]
def batchB001 : List Choice := [⟨3,60,[]⟩,⟨5,34,[]⟩]
def batchB003 : List Choice := [⟨7,16,[]⟩,⟨9,34,[]⟩,⟨11,14,[]⟩,⟨13,10,[]⟩,⟨15,8,[]⟩,⟨23,5,[]⟩,⟨31,2,[]⟩]
def batchB010 : List Choice := [⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB010))⟩
end NOTTKernel.R05745

namespace NOTTKernel.R05745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05745

namespace NOTTKernel.R05745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05745

namespace NOTTKernel.R05745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05745

namespace NOTTKernel.R05745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 17, 10286732043114850801552930760694576676041955026602654732416958514040421627598945892992493923250751611675505924353599085928599946153970937790633922286369665179948773013466593625113639913827465113489630853291264090134307334071439697291169997188901733788957489956655983592331345660098459535896498580209206604808046560611047777092925281569053029338726327928335626397607176565736020269635826978576400962756292878242603536652311013951915128084823236037755966110218839430221276407318003533143667003224248329972317225254105320943009291309855754661576702726906070893222086098852113182855757570070)] 11 123367139616482513008749953415124994)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 8, 738724493916146520935165634418550501455090399104195013550138044816185593193658470045971267221722121493784891901117926955359709002773012417281608646877129647501703125100682628884452252113307884102669091626760613203556057269315956568568244752778270933927958411513186826392913805334)] 1 95),(Sparse.frame 126 [(9007199254740992, 17, 33523204733209863081386481977018064225997941771231282188237541117186092023310711917588189921720485477059446603175004933354647299867241816754263650122528580205418961753086438610731231069522727697726432049402728684096175693013224964027555278045267662524900130810808296242643128648884171062482290843026639790579846239345130094149111238278627553020620018313721781159531669774550724134301296562174845095831382228900737958438245927005963772442912378158022874009347987980865845911956427118129232039028314224426461706371746238998412997005410742678679015554229881455752842362874413068422947905868103702)] 3 398620703),(Sparse.frame 127 [(4503599627370496, 17, 10286732043114850801552930760694576676041955026602654732416958514040421627598945892992493923250751611675505924353599085928599946153970937790633922286369665179948773013466593625113639913827465113489630853291264090134307334071439697291169997188901733788957489956655983592331345660098459535896498580209206604808046560611047777092925281569053029338726327928335626397607176565736020269635826978576400962756292878242603536652311013951915128084823236037755966110218839430221276407318003533143667003224248329972317225254105320943009291309855754661576702726906070893222086098852113182855757570070)] 10 60237861140860602055053688190979)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 178 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 82 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05745

namespace NOTTKernel.R05745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R05745

namespace NOTTKernel.R05745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05745

namespace NOTTKernel.R05745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05745

namespace NOTTKernel.R05745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05745

namespace NOTTKernel.R05745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB010))
end NOTTKernel.R05745

namespace NOTTKernel.R05745
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,13,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05745
