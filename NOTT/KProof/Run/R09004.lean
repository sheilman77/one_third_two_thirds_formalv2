import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,21,87],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090908,[],[[374231336484000000000,5,1,3],[48128843317580000,7,5,6],[38220745867440000000,1,8],[1000910755114000000000,5,6,8],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7]]⟩
def wire : List Int := ((([9,7,-38466815667169,35,0,0,0,4277114004035,0,0,1,1,0,4267012993934,0,1,0,10101010101,2,1,0,3518550320966,0,1,0,758563683069,3,2,1,3508449310865,0,2,2,20202020202,1,1517127366138,5,2,1,6454065139606,0,1,1,-4374104291344,7,3,1,5695501456537] ++ [0,2,5,2275691049207,3,-6561156437016,11,3,1,3872579637248,0,1,3,-1092390979149,15,4,1,6059631782920,0,2,11,-8748208582688,7,-1456521305532,21,3,1,6443964129505,0,1,5,30303030303,23,4,1,5685400446436,0,2,21,3034254732276,7,40404040404,31,5,1,6049530772819,0,2]) ++ ([23,-1820651631915,15,50505050505,47,5,1,40404040403,0,1,15,30096138712585,63,6,1,30303030302,0,2,47,60606060606,31,36115366455102,69,3,1,9255026951035,0,1,5,-8402885434287,71,4,1,8496463267966,0,2,69,3034254732276,7,-11203847245716,79,5,1,8860593594349,0,2,71,-1820651631915] ++ [15,-14004809057145,85,4,1,9244925940934,0,2,69,40404040404,21,-11203847245716,87,5,1,8486362257865,0,3,85,3792818415345,71,50505050505,23,-14004809057145,95,6,1,8850492584248,0,3,87,-2184781958298,79,60606060606,31,-16805770868574,111,6,1,2841365851832,0,2,79,36115366455102,47,-16805770868574,127,7])) ++ (([1,2831264841731,0,3,111,70707070707,95,42134594197619,63,-19606732680003,149,4,1,6433863119404,0,1,21,40404040404,151,5,1,5675299436335,0,2,149,3792818415345,23,50505050505,159,6,1,6039429762718,0,2,151,-2184781958298,31,60606060606,191,7,1,20202020201,0,2,159,42134594197619,63,70707070707] ++ [213,5,1,9234824930833,0,2,149,-14004809057145,85,50505050505,215,6,1,8476261247764,0,3,213,4551382098414,151,-16805770868574,87,60606060606,223,7,1,8840391574147,0,3,215,-2548912284681,159,-19606732680003,95,70707070707,255,8,1,2821163831630,0,3,223,48153821940136,191,-22407694491432,127,80808080808,343,6]) ++ ([1,5665198426235,0,1,87,16926982989780,351,7,1,6029328752618,0,2,343,-2548912284681,95,19748146821410,383,8,1,10101010101,0,2,351,48153821940136,127,22569310653040,471,7,1,5655097416134,0,2,343,70707070707,215,19748146821410,479,8,1,6019227742517,0,3,471,-2913042611064,351,80808080808,223,22569310653040] ++ [511,9,1,0,0,3,479,54173049682653,383,90909090909,255,25390474484670])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,343,351,383,471,479,511],35,511,-38466815667169,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4277114004035,0,24148397978570,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,343,351,383,471,479,511]⟩] [⟨1,4267012993934,0,24886759641437,[(0, 10101010101)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,343,351,383,471,479,511]⟩]) (HAppend.hAppend [⟨2,3518550320966,0,23389834295501,[(0, 758563683069)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,343,351,383,471,479,511]⟩] [⟨3,3508449310865,0,23369632275299,[(2, 20202020202),(1, 1517127366138)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,343,351,383,471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6454065139606,0,34029401580811,[(1, -4374104291344)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,343,351,383,471,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5695501456537,0,31753710531604,[(5, 2275691049207),(3, -6561156437016)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,343,351,383,471,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3872579637248,0,24462023254448,[(3, -1092390979149)],[11,15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6059631782920,0,33210231837136,[(11, -8748208582688),(7, -1456521305532)],[15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,6443964129505,0,40382456619408,[(5, 30303030303)],[21,23,31,63,85,87,95,127,149,151,159,191,213,215,223,255,343,351,383,471,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5685400446436,0,37348201887132,[(21, 3034254732276),(7, 40404040404)],[23,31,63,87,95,127,151,159,191,215,223,255,343,351,383,471,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6049530772819,0,39168853519047,[(23, -1820651631915),(15, 50505050505)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,40404040403,0,3114093124551,[(15, 30096138712585)],[47,63,111,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,30303030302,0,3053487063945,[(47, 60606060606),(31, 36115366455102)],[63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,9255026951035,0,60059896370119,[(5, -8402885434287)],[69,71,79,85,87,95,111,127,213,215,223,255,343,351,383,471,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,8496463267966,0,57025641637843,[(69, 3034254732276),(7, -11203847245716)],[71,79,87,95,111,127,215,223,255,343,351,383,471,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,8860593594349,0,58846293269758,[(71, -1820651631915),(15, -14004809057145)],[79,95,111,127,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,9244925940934,0,66402850398615,[(69, 40404040404),(21, -11203847245716)],[85,87,95,127,213,215,223,255,343,351,383,471,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,8486362257865,0,62610031983270,[(85, 3792818415345),(71, 50505050505),(23, -14004809057145)],[87,95,127,215,223,255,343,351,383,471,479,511]⟩] (List.replicate 7 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,8850492584248,0,64794813941568,[(87, -2184781958298),(79, 60606060606),(31, -16805770868574)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,2841365851832,0,22730926814656,[(79, 36115366455102),(47, -16805770868574)],[111,127,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,2831264841731,0,22660219743949,[(111, 70707070707),(95, 42134594197619),(63, -19606732680003)],[127,255,383,511]⟩] (List.replicate 21 (default : Site))) (HAppend.hAppend [⟨21,6433863119404,0,46725410647904,[(21, 40404040404)],[149,151,159,191,213,215,223,255,471,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,5675299436335,0,42932592232559,[(149, 3792818415345),(23, 50505050505)],[151,159,191,215,223,255,471,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,6039429762718,0,45117374190857,[(151, -2184781958298),(31, 60606060606)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,20202020201,0,2982779993238,[(159, 42134594197619),(63, 70707070707)],[191,255,511]⟩] (List.replicate 21 (default : Site))) (HAppend.hAppend [⟨25,9234824930833,0,75546766238539,[(149, -14004809057145),(85, 50505050505)],[213,215,223,255,471,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨26,8476261247764,0,70995384140125,[(213, 4551382098414),(151, -16805770868574),(87, 60606060606)],[215,223,255,471,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨27,8840391574147,0,73544296424806,[(215, -2548912284681),(159, -19606732680003),(95, 70707070707)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨28,2821163831630,0,25390474484670,[(223, 48153821940136),(191, -22407694491432),(127, 80808080808)],[255,511]⟩] (List.replicate 87 (default : Site))) (HAppend.hAppend [⟨29,5665198426235,0,45695818746364,[(87, 16926982989780)],[343,351,383,471,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,6029328752618,0,48244731031045,[(343, -2548912284681),(95, 19748146821410)],[351,383,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨31,10101010101,0,90909090909,[(351, 48153821940136),(127, 22569310653040)],[383,511]⟩] (List.replicate 87 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,5655097416134,0,51260007071589,[(343, 70707070707),(215, 19748146821410)],[471,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨33,6019227742517,0,54173049682653,[(471, -2913042611064),(351, 80808080808),(223, 22569310653040)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,0,0,0,[(479, 54173049682653),(383, 90909090909),(255, 25390474484670)],[511]⟩])))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,343,351,383,471,479]⟩
def initial : Sparse.Cells := [(34, 364, 3568947732229084),(33, 126, -4683128166097218),(32, 28, -975892957164928),(31, 94, 421360347910762),(30, 38, -1455186249468014),(29, 10, -362225609312512),(28, 144, -2659862489936664),(27, 60, -3527713112607588),(26, 18, -969841061344866),(25, 3, -161861574339960),(24, 28, -181308467585756),(23, 14, -619057542290046),(22, 5, -206715400353026),(21, 1, -42760111877705),(20, 56, -1217180032916632),(19, 14, -349899540559374),(18, 28, -1620419628308172),(17, 10, -531495439210312),(16, 2, -105197663506120),(15, 9, -514406199552184),(14, 4, -210116069415636),(13, 1, -51233704382699),(12, 14, -153125143052274),(11, 5, -76502784760238),(10, 9, -401963686690984),(9, 4, -167950127092686),(8, 1, -42800515918109),(7, 5, -226983478323163),(6, 2, -76812419213126),(5, 3, -128305078028065),(4, 1, -42830818948412),(3, 2, -74627637254828),(2, 1, -37708251984100),(1, 1, -38456714657068),(0, 1, -38466815667169)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,63,[]⟩,⟨5,18,[]⟩]
def batchB002 : List Choice := [⟨7,16,[]⟩,⟨11,39,[]⟩,⟨15,16,[]⟩,⟨21,6,[]⟩,⟨23,5,[]⟩,⟨31,6,[]⟩]
def batchB008 : List Choice := [⟨47,14,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨471,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R09004

namespace NOTTKernel.R09004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09004

namespace NOTTKernel.R09004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09004

namespace NOTTKernel.R09004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09004

namespace NOTTKernel.R09004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09004

namespace NOTTKernel.R09004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09004

namespace NOTTKernel.R09004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09004

namespace NOTTKernel.R09004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB008))
end NOTTKernel.R09004

namespace NOTTKernel.R09004
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,21,87],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09004
