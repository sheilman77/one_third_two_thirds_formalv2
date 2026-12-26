import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,21,85],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090910,[],[[373763584657000000000,5,1,3],[48131182076720000,7,5,6],[39123345118790000000,1,8],[910884705894000000000,5,6,8],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7]]⟩
def wire : List Int := ((([9,7,-39401830575807,37,0,0,0,4366906177343,0,0,1,1,0,4356805167242,0,1,0,10101010101,2,1,0,3609277997928,0,1,0,757628179415,3,2,1,3599176987827,0,2,2,20202020202,1,1515256358830,5,2,1,6453889393552,0,1,1,-4194168452620,7,3,1,5696261214137] ++ [0,2,5,2272884538245,3,-6291252678930,11,3,1,3962839562383,0,1,3,-1090987723668,15,4,1,6059923788693,0,2,11,-8388336905240,7,-1454650298224,21,3,1,6443788383451,0,1,5,30303030303,23,4,1,5686160204036,0,2,21,3030512717660,7,40404040404,31,5,1,6049822778592,0,2]) ++ ([23,-1818312872780,15,50505050505,47,5,1,40404040404,0,1,15,30097598741445,63,6,1,30303030303,0,2,47,60606060606,31,36117118489734,69,3,1,9435137179335,0,1,5,-8943743357349,71,4,1,8677508999920,0,2,69,3030512717660,7,-11924991143132,79,5,1,9041171574476,0,2,71,-1818312872780] ++ [15,-14906238928915,85,4,1,9425036169234,0,2,69,40404040404,21,-11924991143132,87,5,1,8667407989819,0,3,85,3788140897075,71,50505050505,23,-14906238928915,95,6,1,9031070564375,0,3,87,-2181975447336,79,60606060606,31,-17887486714698,111,6,1,3021651826187,0,2,79,36117118489734,47,-17887486714698,127,7])) ++ (([1,3011550816086,0,3,111,70707070707,95,42136638238023,63,-20868734500481,149,4,1,6433687373350,0,1,21,40404040404,151,5,1,5676059193935,0,2,149,3788140897075,23,50505050505,159,6,1,6039721768491,0,2,151,-2181975447336,31,60606060606,191,7,1,20202020202,0,2,159,42136638238023,63,70707070707] ++ [213,5,1,9414935159133,0,2,149,-14906238928915,85,50505050505,215,6,1,8657306979718,0,3,213,4545769076490,151,-17887486714698,87,60606060606,223,7,1,9020969554274,0,3,215,-2545638021892,159,-20868734500481,95,70707070707,255,8,1,3001449805985,0,3,223,48156157986312,191,-23849982286264,127,80808080808,341,5]) ++ ([1,6423586363249,0,1,85,15007249029925,343,6,1,5665958183834,0,2,341,4545769076490,87,18008698835910,351,7,1,6029620758390,0,2,343,-2545638021892,95,21010148641895,383,8,1,10101010101,0,2,351,48156157986312,127,24011598447880,469,6,1,6413485353148,0,2,341,60606060606,213,18008698835910,471,7] ++ [1,5655857173733,0,3,469,5303397255905,343,70707070707,215,21010148641895,479,8,1,6019519748289,0,3,471,-2909300596448,351,80808080808,223,24011598447880,511,9,1,0,0,3,479,54175677734601,383,90909090909,255,27013048253865])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,341,343,351,383,469,471,479,511],37,511,-39401830575807,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4366906177343,0,24690483411068,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,341,343,351,383,469,471,479,511]⟩] [⟨1,4356805167242,0,25427909570281,[(0, 10101010101)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,341,343,351,383,469,471,479,511]⟩]) (HAppend.hAppend [⟨2,3609277997928,0,23932855231653,[(0, 757628179415)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,343,351,383,471,479,511]⟩] [⟨3,3599176987827,0,23912653211451,[(2, 20202020202),(1, 1515256358830)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,343,351,383,471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6453889393552,0,34210212080380,[(1, -4194168452620)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,341,343,351,383,469,471,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5696261214137,0,31937327542135,[(5, 2272884538245),(3, -6291252678930)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,343,351,383,471,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3962839562383,0,25003640935119,[(3, -1090987723668)],[11,15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6059923788693,0,33391977840359,[(11, -8388336905240),(7, -1454650298224)],[15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,6443788383451,0,40563091372922,[(5, 30303030303)],[21,23,31,63,85,87,95,127,149,151,159,191,213,215,223,255,341,343,351,383,469,471,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5686160204036,0,37532578655262,[(21, 3030512717660),(7, 40404040404)],[23,31,63,87,95,127,151,159,191,215,223,255,343,351,383,471,479,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,6049822778592,0,39350891528042,[(23, -1818312872780),(15, 50505050505)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,40404040404,0,3294379098914,[(15, 30097598741445)],[47,63,111,127,191,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,30303030303,0,3233773038308,[(47, 60606060606),(31, 36117118489734)],[63,127,191,255,383,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨13,9435137179335,0,61502532944110,[(5, -8943743357349)],[69,71,79,85,87,95,111,127,213,215,223,255,341,343,351,383,469,471,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,8677508999920,0,58472020226450,[(69, 3030512717660),(7, -11924991143132)],[71,79,87,95,111,127,215,223,255,343,351,383,471,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,9041171574476,0,60290333099230,[(71, -1818312872780),(15, -14906238928915)],[79,95,111,127,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,9425036169234,0,65254447161744,[(69, 40404040404),(21, -11924991143132)],[85,87,95,127,213,215,223,255,341,343,351,383,469,471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,8667407989819,0,63710127891239,[(85, 3788140897075),(71, 50505050505),(23, -14906238928915)],[87,95,127,215,223,255,343,351,383,471,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,9031070564375,0,66239145776812,[(87, -2181975447336),(79, 60606060606),(31, -17887486714698)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨19,3021651826187,0,24173214609496,[(79, 36117118489734),(47, -17887486714698)],[111,127,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,3011550816086,0,24102507538789,[(111, 70707070707),(95, 42136638238023),(63, -20868734500481)],[127,255,383,511]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,6433687373350,0,46905869655363,[(21, 40404040404)],[149,151,159,191,213,215,223,255,469,471,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨22,5676059193935,0,43117728758288,[(149, 3788140897075),(23, 50505050505)],[151,159,191,215,223,255,471,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,6039721768491,0,45299704205624,[(151, -2181975447336),(31, 60606060606)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,20202020202,0,3163065967601,[(159, 42136638238023),(63, 70707070707)],[191,255,511]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨25,9414935159133,0,74578473229968,[(149, -14906238928915),(85, 50505050505)],[213,215,223,255,469,471,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨26,8657306979718,0,72276525780048,[(213, 4545769076490),(151, -17887486714698),(87, 60606060606)],[215,223,255,471,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,9020969554274,0,75169206240177,[(215, -2545638021892),(159, -20868734500481),(95, 70707070707)],[223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,3001449805985,0,27013048253865,[(223, 48156157986312),(191, -23849982286264),(127, 80808080808)],[255,511]⟩]) (HAppend.hAppend (List.replicate 85 (default : Site)) [⟨29,6423586363249,0,50247198131819,[(85, 15007249029925)],[341,343,351,383,469,471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨30,5665958183834,0,45701429055329,[(341, 4545769076490),(87, 18008698835910)],[343,351,383,471,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨31,6029620758390,0,48247067077221,[(343, -2545638021892),(95, 21010148641895)],[351,383,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨32,10101010101,0,90909090909,[(351, 48156157986312),(127, 24011598447880)],[383,511]⟩] (List.replicate 85 (default : Site))) (HAppend.hAppend [⟨33,6413485353148,0,56569774394058,[(341, 60606060606),(213, 18008698835910)],[469,471,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨34,5655857173733,0,51266377138153,[(469, 5303397255905),(343, 70707070707),(215, 21010148641895)],[471,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨35,6019519748289,0,54175677734601,[(471, -2909300596448),(351, 80808080808),(223, 24011598447880)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨36,0,0,0,[(479, 54175677734601),(383, 90909090909),(255, 27013048253865)],[511]⟩])))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,341,343,351,383,469,471,479]⟩
def initial : Sparse.Cells := [(36, 375, 3676332491786110),(35, 135, -5044324328319365),(34, 35, -1217708982159537),(33, 5, -190098260019584),(32, 96, 419438161831692),(31, 40, -1541608103839300),(30, 12, -435063233158988),(29, 2, -77955325406576),(28, 144, -2911104057181176),(27, 60, -3627109951549968),(26, 18, -998095635663084),(25, 3, -166290243241950),(24, 28, -200239766457016),(23, 14, -628728970075222),(22, 5, -210324892418682),(21, 1, -43515190947619),(20, 56, -1309849566862768),(19, 14, -371808046415894),(18, 28, -1664281376390668),(17, 10, -546286434264492),(16, 2, -107969823466426),(15, 9, -527693606800674),(14, 4, -215670094508418),(13, 1, -52529641375675),(12, 14, -162413630704014),(11, 5, -79731072449336),(10, 9, -408039654965314),(9, 4, -170799862570158),(8, 1, -43555594988023),(7, 5, -230219066156561),(6, 2, -78682449030402),(5, 3, -130395992421007),(4, 1, -43585898018326),(3, 2, -76500473583066),(2, 1, -38644202396392),(1, 1, -39391729565706),(0, 1, -39401830575807)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,66,[]⟩,⟨5,18,[]⟩]
def batchB002 : List Choice := [⟨7,24,[]⟩,⟨11,46,[]⟩,⟨15,22,[]⟩]
def batchB005 : List Choice := [⟨21,6,[]⟩,⟨23,5,[]⟩,⟨31,6,[]⟩,⟨47,15,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨341,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨469,0,[]⟩,⟨471,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R09003

namespace NOTTKernel.R09003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09003

namespace NOTTKernel.R09003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09003

namespace NOTTKernel.R09003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09003

namespace NOTTKernel.R09003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09003

namespace NOTTKernel.R09003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09003

namespace NOTTKernel.R09003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09003

namespace NOTTKernel.R09003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB005))
end NOTTKernel.R09003

namespace NOTTKernel.R09003
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,21,85],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09003
