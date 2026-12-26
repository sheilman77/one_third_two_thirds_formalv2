import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,3,5,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005768724850,[],[[220610217229600000,0,3,4],[300530759397900000,0,4,5],[442741661920700000,0,5,6],[5655875581750000,2,1,2],[2488802064330000000,1,6],[8241035500000000,1,0],[8241035500000000,1,1],[8241035500000000,1,2],[8241035500000000,1,3],[8241035500000000,1,4],[8241035500000000,1,5]]⟩
def wire : List Int := (([7,7,-5245962206031,25,0,0,0,253824827733,0,0,1,1,0,253000724183,0,1,0,824103550,2,1,0,139883212548,0,1,0,113941615185,3,2,1,139059108998,0,2,2,1648207100,1,227883230370,5,2,1,365294132268,0,1,1,-224586816170,7,3,1,251352517083] ++ ([0,2,5,341824845555,3,-336880224255,15,4,1,250528413533,0,1,7,3296414200,19,3,1,138235005448,0,1,3,2208574482946,23,4,1,250528413533,0,2,19,-449173632340,7,2209398586496,31,5,1,249704309983,0,2,23,4120517750,15,4120517750,37,3,1,364470028718,0,1] ++ [5,3007779904629,39,4,1,250528413533,0,2,37,455766460740,7,3008604008179,47,5,1,249704309983,0,2,39,4120517750,15,3009428111729,55,5,1,249704309983,0,2,39,2210222690046,23,4120517750,63,6,1,248880206433,0,3,55,4944621300,47,4944621300,31,4944621300,69,3,1,116413925835])) ++ ([0,1,5,5174057238506,71,4,1,2472310650,0,2,69,455766460740,7,5422937444939,79,5,1,1648207100,0,2,71,4120517750,15,5671817651372,87,5,1,1648207100,0,2,71,2210222690046,23,5671817651372,95,6,1,824103550,0,3,87,4944621300,79,4944621300,31,5920697857805,101,4] ++ ([1,115589822285,0,2,69,3008604008179,37,995520825732,103,5,1,1648207100,0,3,101,569708075925,71,3009428111729,39,1244401032165,111,6,1,824103550,0,3,103,4944621300,79,3010252215279,47,1493281238598,119,6,1,824103550,0,3,103,2211046793596,87,4944621300,55,1493281238598,127,7,1,0] ++ [0,4,119,5768724850,111,5768724850,95,5768724850,63,1742161445031])))
def view : Image := ⟨[0,1,2,3,5,7,15,19,23,31,37,39,47,55,63,69,71,79,87,95,101,103,111,119,127],25,127,-5245962206031,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,253824827733,0,1533232596311,[],[0,1,2,3,5,7,15,19,23,31,37,39,47,55,63,69,71,79,87,95,101,103,111,119,127]⟩] [⟨1,253000724183,0,1645526004396,[(0, 824103550)],[1,3,5,7,15,19,23,31,37,39,47,55,63,69,71,79,87,95,101,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,139883212548,0,1419290981126,[(0, 113941615185)],[2,3,7,15,19,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨3,139059108998,0,1417642774026,[(2, 1648207100),(1, 227883230370)],[3,7,15,19,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,365294132268,0,2096347843836,[(1, -224586816170)],[5,7,15,23,31,37,39,47,55,63,69,71,79,87,95,101,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,251352517083,0,1754522998281,[(5, 341824845555),(3, -336880224255)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,250528413533,0,1751226584081,[(7, 3296414200)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,138235005448,0,1053996848858,[(3, 2208574482946)],[19,23,31,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,250528413533,0,1503170481198,[(19, -449173632340),(7, 2209398586496)],[23,31,55,63,87,95,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,249704309983,0,1747106066331,[(23, 4120517750),(15, 4120517750)],[31,63,95,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,364470028718,0,1575942247807,[(5, 3007779904629)],[37,39,47,55,63,101,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,250528413533,0,1255114378315,[(37, 455766460740),(7, 3008604008179)],[39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,249704309983,0,1499049963448,[(39, 4120517750),(15, 3009428111729)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,249704309983,0,1499049963448,[(39, 2210222690046),(23, 4120517750)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,248880206433,0,1742161445031,[(55, 4944621300),(47, 4944621300),(31, 4944621300)],[63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨15,116413925835,0,470600324640,[(5, 5174057238506)],[69,71,79,87,95,101,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,2472310650,0,14833863900,[(69, 455766460740),(7, 5422937444939)],[71,79,87,95,103,111,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,1648207100,0,10713346150,[(71, 4120517750),(15, 5671817651372)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,1648207100,0,10713346150,[(71, 2210222690046),(23, 5671817651372)],[87,95,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,824103550,0,5768724850,[(87, 4944621300),(79, 4944621300),(31, 5920697857805)],[95,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨20,115589822285,0,580421422075,[(69, 3008604008179),(37, 995520825732)],[101,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,1648207100,0,10713346150,[(101, 569708075925),(71, 3009428111729),(39, 1244401032165)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,824103550,0,5768724850,[(103, 4944621300),(79, 3010252215279),(47, 1493281238598)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,824103550,0,5768724850,[(103, 2211046793596),(87, 4944621300),(55, 1493281238598)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,0,0,0,[(119, 5768724850),(111, 5768724850),(95, 5768724850),(63, 1742161445031)],[127]⟩]))))))).toArray,[3,5,7,15,19,23,31,37,39,47,55,63,69,71,79,87,95,101,103,111,119]⟩
def initial : Sparse.Cells := [(24, 100, 98091029707415),(23, 28, 52257320826432),(22, 24, 28273267682368),(21, 10, 10951213898911),(20, 2, 1246512139744),(19, 24, 38890189448332),(18, 9, 21729684782373),(17, 7, 1572159828202),(16, 4, 479623337949),(15, 1, -295667680145),(14, 24, -63580046019061),(13, 9, -16018078529894),(12, 7, -15824286434884),(11, 4, -8929654306208),(10, 1, -2461945014022),(9, 8, -31856351965483),(8, 5, -15949917572620),(7, 2, -5730478289965),(6, 3, -15939398534863),(5, 3, -15949287777463),(4, 1, -5469724918651),(3, 2, -10147627255857),(2, 1, -5132020590846),(1, 1, -5245138102481),(0, 1, -5245962206031)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,36,46,47,49,61,63,67,69,71,72,74,75,80,84,85,87]
def hB000P00000_2 : List Nat := [97,107,114,116,117,119,120,123,127,128,130,131,137,139,140,143,144,146,150,151,153,155,157,158,159,161,162,175,178,179,181,184,187,188]
def hB000P00000_3 : List Nat := [193,195,197,198,200,209,211,213,214,216,217,219,220,222,223,224,226,227,228,231,235,236,239,242,243,244]
def batchB000 : List Choice := [⟨3,245,(HAppend.hAppend hB000P00000_1 (HAppend.hAppend hB000P00000_2 hB000P00000_3))⟩]
def batchB001 : List Choice := [⟨5,90,[38,39,49,50,52,56,57,60,61,63,69,71,75,76,79,80,83,85,88,89]⟩]
def batchB002 : List Choice := [⟨7,96,[1,7,15,18,20,22,27,31,33,34,44,45,47,51,52,54,56,58,59,61,67,68,70,71,73,74,76,77,79,80,83,87,88,91,94,95]⟩]
def batchB003 : List Choice := [⟨15,63,[1,2,8,10,11,14,15,16,18,19,21,22,23,25,26,27,29,31,32,34,35,36,38,39,43,44,45,47,48,49,50,52,53,55,57,58,60,61,62]⟩]
def batchB004 : List Choice := [⟨19,78,[1,2,15,16,19,21,22,24,27,28,31,33,34,37,38,41,43,44,46,53,54,57,59,60,62,64,65,66,68,69,72,73,75,76,77]⟩]
def batchB005 : List Choice := [⟨23,31,[1,8,9,12,14,15,17,19,20,22,23,26,28,29,30]⟩,⟨31,12,[1,5,6,7,9,10,11]⟩,⟨37,9,[2,3,6]⟩,⟨39,8,[1,2,5]⟩,⟨47,8,[1,2,4,6,7]⟩,⟨55,3,[2]⟩,⟨63,3,[1,2]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨101,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB005)))⟩
end NOTTKernel.R09995

namespace NOTTKernel.R09995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09995

namespace NOTTKernel.R09995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09995

namespace NOTTKernel.R09995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09995

namespace NOTTKernel.R09995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 18, 503219078569397501416452680057716958867048817331086109616513913428250634492789823358699219448340529574122644213121037922457596935666860247818792707314860452369892823486273284340089332502909292069031686985333454737206462942734071943034231368197698720155010807191740568286956946004480410508533842663361320749970793162350785770422186908880868653505497939243856644485972142451794293518246154018359351752764177716021071041548207177803378176670917648471946416597439781657555621975259832396682975657962186738967402805634536566922125808702767893574670217085534345947300804810841137870818393107689850120814616)] 10 39948022688047399734862243969027)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 16, 854091644543888694024936528425421011031154256454931684508277356319759056386197896105011607748824055395297784284590238383287317731392394952725146120988761612250045022279139773692416485094227097980199281160524244447520732511711572842787015296726105514304666606874082329898304535250963412150635031103908030140149506168709207257210442953845506845730909009879936850509811751909014093877559301216447485872394525968841478604732853647693506165342450593983637020347309362480876469687066547243725035017381451917603851705301845545555973490656925361356742737854488)] 7 4650561917578731632655),(Sparse.frame 127 [(1125899906842624, 18, 503219078569397501416452680057716958867048817331086109616513913428250634492789823358699219448340529574122644213121037922457596935666860247818792707314860452369892823486273284340089332502909292069031686985333454737206462942734071943034231368197698720155010807191740568286956946004480410508533842663361320749970793162350785770422186908880868653505497939243856644485972142451794293518246154018359351752764177716021071041548207177803378176670917648471946416597439781657555621975259832396682975657962186738967402805634536566922125808702767893574670217085534345947300804810841137870818393107689850120814616)] 8 9524350807201242383685647)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB000P00000_2 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 9, 1692777644145612857595609692247920936911611425315380335412581297685237659531901909478313619721518209154157743661636219774686144260829459094557061279001821471633651887396067039503270095723648755372451312440415136828301377706559161433915945924531039728700069611371001884490135908243611144746895602753391095808024)] 2 129079),(Sparse.frame 127 [(1125899906842624, 18, 503219078569397501416452680057716958867048817331086109616513913428250634492789823358699219448340529574122644213121037922457596935666860247818792707314860452369892823486273284340089332502909292069031686985333454737206462942734071943034231368197698720155010807191740568286956946004480410508533842663361320749970793162350785770422186908880868653505497939243856644485972142451794293518246154018359351752764177716021071041548207177803378176670917648471946416597439781657555621975259832396682975657962186738967402805634536566922125808702767893574670217085534345947300804810841137870818393107689850120814616)] 6 2270782186317740055)]
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 192 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_3 : Sparse.Segment view sB000P00000_2 192 hB000P00000_3 [] 245 :=
  FilterStep.segment view sB000P00000_2 192 hB000P00000_3 [] 53 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09995

namespace NOTTKernel.R09995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 (Sparse.join passB000P00000_2 passB000P00000_3))
end NOTTKernel.R09995

namespace NOTTKernel.R09995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09995

namespace NOTTKernel.R09995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09995

namespace NOTTKernel.R09995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09995

namespace NOTTKernel.R09995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09995

namespace NOTTKernel.R09995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09995

namespace NOTTKernel.R09995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB004 passB005)))
end NOTTKernel.R09995

namespace NOTTKernel.R09995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,3,5,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09995
