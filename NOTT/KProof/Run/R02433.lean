import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,15,111],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002251061377,[],[[244721003076000000,0,2,3],[288443443078400000,0,3,4],[292678864045600000,0,4,5],[162624721517700000,0,5,6],[1156010654960000000,1,7],[2813826720000000,1,0],[2813826720000000,1,1],[2813826720000000,1,2],[2813826720000000,1,3],[2813826720000000,1,4],[2813826720000000,1,5],[2813826720000000,1,6]]⟩
def wire : List Int := (([8,2,-4391101282741,26,0,0,0,117570744200,0,0,1,1,0,117289361528,0,1,0,281382672,2,1,1,117289361528,0,1,0,281382672,3,2,1,117007978856,0,2,2,562765344,1,562765344,5,2,1,117007978856,0,1,1,562765344,7,3,1,116726596184] ++ ([0,2,5,844148016,3,844148016,9,2,1,117007978856,0,1,1,2447772796104,11,3,1,116726596184,0,2,9,844148016,3,2448054178776,13,3,1,116726596184,0,2,9,844148016,5,844148016,15,4,1,116445213512,0,3,13,1125530688,11,1125530688,7,1125530688,19,3] ++ [1,116726596184,0,1,3,2885278578800,23,4,1,116445213512,0,2,19,1125530688,7,2885559961472,27,4,1,116445213512,0,2,19,2448335561448,11,1125530688,31,5,1,116163830840,0,3,27,1406913360,23,1406913360,15,1406913360,37,3,1,116726596184,0,1,5,2927632788472,39,4])) ++ ([1,116445213512,0,2,37,1125530688,7,2927914171144,45,4,1,116445213512,0,2,37,1125530688,13,2927914171144,47,5,1,116163830840,0,3,45,1406913360,39,1406913360,15,2928195553816,55,5,1,116163830840,0,2,39,2885841344144,23,1406913360,63,6,1,115882448168,0,3,55,1688296032] ++ ([47,1688296032,31,1688296032,79,5,1,116163830840,0,1,15,1627654128537,95,6,1,115882448168,0,2,79,1688296032,31,1627935511209,111,6,1,115882448168,0,2,79,2928476936488,47,1688296032,127,7,1,115601065496,0,3,111,1969678704,95,1969678704,63,1969678704,239,7,1,281382672] ++ [0,1,111,809207458472,255,8,1,0,0,2,239,2251061376,127,924808523968])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,79,95,111,127,239,255],26,255,-4391101282741,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,117570744200,0,932687238784,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨1,117289361528,0,932405856112,[(0, 281382672)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,79,95,111,127,239,255]⟩] [⟨2,117289361528,0,932405856112,[(0, 281382672)],[2,3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend [⟨3,117007978856,0,931843090768,[(2, 562765344),(1, 562765344)],[3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,117007978856,0,931843090768,[(1, 562765344)],[5,7,13,15,23,31,37,39,45,47,55,63,79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,116726596184,0,930998942752,[(5, 844148016),(3, 844148016)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,117007978856,0,931843090768,[(1, 2447772796104)],[9,11,13,15,27,31,45,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,116726596184,0,930998942752,[(9, 844148016),(3, 2448054178776)],[11,15,27,31,47,63,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,116726596184,0,930998942752,[(9, 844148016),(5, 844148016)],[13,15,31,45,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,116445213512,0,929873412064,[(13, 1125530688),(11, 1125530688),(7, 1125530688)],[15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,116726596184,0,930998942752,[(3, 2885278578800)],[19,23,27,31,55,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,116445213512,0,929873412064,[(19, 1125530688),(7, 2885559961472)],[23,31,55,63,95,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,116445213512,0,929873412064,[(19, 2448335561448),(11, 1125530688)],[27,31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,116163830840,0,928466498704,[(27, 1406913360),(23, 1406913360),(15, 1406913360)],[31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,116726596184,0,815679259928,[(5, 2927632788472)],[37,39,45,47,55,63,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,116445213512,0,814553729240,[(37, 1125530688),(7, 2927914171144)],[39,47,55,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,116445213512,0,814553729240,[(37, 1125530688),(13, 2927914171144)],[45,47,63,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,116163830840,0,813146815880,[(45, 1406913360),(39, 1406913360),(15, 2928195553816)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,116163830840,0,928466498704,[(39, 2885841344144),(23, 1406913360)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,115882448168,0,926778202672,[(55, 1688296032),(47, 1688296032),(31, 1688296032)],[63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,116163830840,0,928466498704,[(15, 1627654128537)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,115882448168,0,926778202672,[(79, 1688296032),(31, 1627935511209)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,115882448168,0,811458519848,[(79, 2928476936488),(47, 1688296032)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,115601065496,0,924808523968,[(111, 1969678704),(95, 1969678704),(63, 1969678704)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨24,281382672,0,2251061376,[(111, 809207458472)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 2251061376),(127, 924808523968)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(25, 114, 38098534243256),(24, 23, 20103356601133),(23, 91, -66214172450613),(22, 23, 1491585056277),(21, 26, -19727799402384),(20, 8, -12296226496832),(19, 42, -48157198866570),(18, 9, -1814860445069),(17, 15, -9665328379275),(16, 3, -1937286415935),(15, 4, -5845995262260),(14, 1, -1462624346253),(13, 18, -36747918475570),(12, 5, -3936518264737),(11, 5, -7519265126185),(10, 2, -3009957111850),(9, 8, -25317459525128),(8, 2, -6331615942658),(7, 3, -5826608867847),(6, 1, -1943047103965),(5, 3, -13168238960127),(4, 1, -4390257134725),(3, 2, -8780514269450),(2, 1, -4390819900069),(1, 1, -4390819900069),(0, 1, -4391101282741)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,170,[]⟩]
def batchB001 : List Choice := [⟨3,94,[]⟩]
def batchB002 : List Choice := [⟨5,150,[]⟩]
def batchB003 : List Choice := [⟨7,46,[]⟩]
def batchB004 : List Choice := [⟨9,64,[]⟩,⟨11,29,[]⟩]
def batchB006 : List Choice := [⟨13,30,[]⟩,⟨15,14,[]⟩,⟨19,15,[]⟩,⟨23,10,[]⟩,⟨27,8,[]⟩,⟨31,4,[]⟩,⟨37,2,[]⟩,⟨39,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def batchB017 : List Choice := [⟨63,1,[]⟩,⟨79,1,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB004) (HAppend.hAppend batchB006 batchB017)))⟩
end NOTTKernel.R02433

namespace NOTTKernel.R02433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02433

namespace NOTTKernel.R02433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02433

namespace NOTTKernel.R02433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02433

namespace NOTTKernel.R02433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 19, 565689189826340197075720496065286927903810394895814309927928547101987781493479949602027206081244121222259026496456605489097175227425940430838757888124625472868839014816557465041589779164260216510789622539915040374946302864001432677351496053348725701384043087085108014459652872832848340674980307359200252640315544177403397254568663215782600539314054738624697152339185154036146023541489177158360327825805574220820748273019754208970018436930479144496415349563475605577526183797616260955303335276865829822160762624633675623816190500169560738281475237044575317503362660671441224112102059121113742277979299155499040593434299212338689867801)] 14 881222586243929673275183774789403056143341570)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 18, 21129926087788391693171716808942869268580815088336843941836981565184741927380663317070881149199051051091179949430149542729229817337121259864851238218656721306029414343119005929073320532898043969319781586968618312364145009740633582727495056470540677226581926685146695062041695652404526075770964439179495040070748441757353193829355331748883356037668518954843091532958760973108263825525076427435116696659213753070381822951046001860140061464608149844032192432992248310705555980937076301128257194661401122056257483972363000202051584139752119047009562162203833117269866467701577690441884928080367892050399798214752224522883097)] 7 5830576795965750024207),(Sparse.frame 127 [(1125899906842624, 19, 565689189826340197075720496065286927903810394895814309927928547101987781493479949602027206081244121222259026496456605489097175227425940430838757888124625472868839014816557465041589779164260216510789622539915040374946302864001432677351496053348725701384043087085108014459652872832848340674980307359200252640315544177403397254568663215782600539314054738624697152339185154036146023541489177158360327825805574220820748273019754208970018436930479144496415349563475605577526183797616260955303335276865829822160762624633675623816190500169560738281475237044575317503362660671441224112102059121113742277979299155499040593434299212338689867801)] 12 210099836884481828993602698991156353031)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 170 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 74 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02433

namespace NOTTKernel.R02433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R02433

namespace NOTTKernel.R02433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02433

namespace NOTTKernel.R02433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 18, 217881203053212775157135696857643769047947219653508001557891297857956212366599525107338679388781793129117076776738471574749579482352348484213317853662291429322614889754569198373929103733313266957091681779540189346634710775385756952023353293054560225553048492630264892142375303371657210579277807425467905917200798362390738998254556142778665605031475282106343030609908530829255188562285795335187323083960564169807966465645025161509221753604743547883345966458366622445577248605077222548163207119229703670166478294090173845450072849485970199119836636081084793420483651429944738251614364055893305828421657)] 14 1059715681396144019866845239184079794554812421)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 14, 524050677818224544494404422127001751155562578735781465534120617474063984959600472209804952110449328581336587986077934527294052120582985064244381534972743533868153627325683145921158115627958510134747606405799430009056746085556557998473223002910234506180064810207100581253171342809191051824163496875035764993016128994708279382342073000202180139616951419154561969803121743723639382892613041729065860267384602938381712464774581108258568143663026909803088964619008589849)] 5 1671936543406127),(Sparse.frame 127 [(1125899906842624, 18, 217881203053212775157135696857643769047947219653508001557891297857956212366599525107338679388781793129117076776738471574749579482352348484213317853662291429322614889754569198373929103733313266957091681779540189346634710775385756952023353293054560225553048492630264892142375303371657210579277807425467905917200798362390738998254556142778665605031475282106343030609908530829255188562285795335187323083960564169807966465645025161509221753604743547883345966458366622445577248605077222548163207119229703670166478294090173845450072849485970199119836636081084793420483651429944738251614364055893305828421657)] 12 252655907010112767187796888156909893645)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 150 :=
  FilterStep.segment view sB002P00000_1 96 [] [] 54 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02433

namespace NOTTKernel.R02433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R02433

namespace NOTTKernel.R02433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02433

namespace NOTTKernel.R02433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02433

namespace NOTTKernel.R02433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02433

namespace NOTTKernel.R02433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02433

namespace NOTTKernel.R02433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB004) (Sparse.both passB006 passB017)))
end NOTTKernel.R02433

namespace NOTTKernel.R02433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,15,111],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02433
