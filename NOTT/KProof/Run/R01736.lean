import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,23,191],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025690964203,[],[[198992284311600000,3,3,4,3],[90231177339100000,4,5,6],[35538826917470000,7,6,7],[28950891680850000000,1,8],[661648075240000000000,5,7,8],[28545515780000000,1,0],[28545515780000000,1,1],[28545515780000000,1,2],[28545515780000000,1,3],[28545515780000000,1,4],[28545515780000000,1,5],[28545515780000000,1,6],[28545515780000000,1,7]]⟩
def wire : List Int := (([9,5,-27713310174416,30,0,0,0,2917925580706,0,0,1,1,0,3100133853538,0,1,0,-182208272832,2,1,0,2915071029128,0,1,0,2854551578,3,2,0,3097279301960,0,2,2,-364416545664,1,5709103156,5,2,1,3097279301960,0,1,1,5709103156,7,3,1,3160113047485] ++ ([0,2,5,-188501236575,3,-188501236575,9,2,1,922293634435,0,1,1,4355680438206,11,3,1,919439082857,0,2,9,8563654734,3,6533520657309,13,3,1,919439082857,0,2,9,8563654734,5,6533520657309,15,4,1,982272828382,0,3,13,-251334982100,11,-251334982100,7,8711360876412,23,4] ++ [1,6757835254400,0,1,7,-14390888827660,31,5,1,4579995035297,0,2,23,10889201095515,15,-17988611034575,39,4,1,2189258425414,0,1,7,3883418488284,47,5,1,11418206311,0,2,39,10889201095515,15,4854273110355,55,5,1,5786980632329,0,2,39,-17988611034575,23,4854273110355,63,6,1,3609140413226])) ++ (([0,3,55,13067041314618,47,-21586333241490,31,5825127732426,87,5,1,3154403944330,0,1,23,18017156550350,95,6,1,976563725227,0,2,87,13067041314618,31,21620587860420,119,6,1,2183549322259,0,2,87,5825127732426,55,21620587860420,127,7,1,5709103156,0,3,119,15244881533721,95,6795982354497,63,25224019170490] ++ [151,5,1,8985567244089,0,1,23,-11138659948445,159,6,1,6807727024986,0,2,151,13067041314618,31,-13366391938134,183,6,1,8014712622018,0,2,151,5825127732426,55,-13366391938134,191,7,1,5836872402915,0,3,183,15244881533721,159,6795982354497,63,-15594123927823,215,6,1,5382135934019,0,2,151,21620587860420]) ++ ([87,-13366391938134,223,7,1,3204295714916,0,3,215,15244881533721,159,25224019170490,95,-15594123927823,247,7,1,4411281311948,0,3,215,6795982354497,183,25224019170490,119,-15594123927823,255,8,1,2233441092845,0,4,247,17422721752824,223,7766836976568,191,28827450480560,127,-17821855917512,447,8,1,3603431310070,0,1,191,17867528742760] ++ [511,9,1,0,0,2,447,32430881790630,255,20100969835605])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,447,511],30,511,-27713310174416,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2917925580706,0,14701773795456,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,447,511]⟩] (HAppend.hAppend [⟨1,3100133853538,0,14883982068288,[(0, -182208272832)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,447,511]⟩] [⟨2,2915071029128,0,16688842086993,[(0, 2854551578)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3097279301960,0,17053258632657,[(2, -364416545664),(1, 5709103156)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3097279301960,0,17053258632657,[(1, 5709103156)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3160113047485,0,19482433833860,[(5, -188501236575),(3, -188501236575)],[7,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,922293634435,0,10528301630082,[(1, 4355680438206)],[9,11,13,15,31,47,63,95,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,919439082857,0,10519737975348,[(9, 8563654734),(3, 6533520657309)],[11,15,31,47,63,95,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,919439082857,0,10519737975348,[(9, 8563654734),(5, 6533520657309)],[13,15,31,47,63,95,127,159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,982272828382,0,10771072957448,[(13, -251334982100),(11, -251334982100),(7, 8711360876412)],[15,31,47,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6757835254400,0,40159294137558,[(7, -14390888827660)],[23,31,55,63,87,95,119,127,151,159,183,191,215,223,247,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4579995035297,0,30695684133010,[(23, 10889201095515),(15, -17988611034575)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2189258425414,0,16806000942608,[(7, 3883418488284)],[39,47,55,63,119,127,183,191,247,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,11418206311,0,5916799847093,[(39, 10889201095515),(15, 4854273110355)],[47,63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,5786980632329,0,39144583312234,[(39, -17988611034575),(23, 4854273110355)],[55,63,119,127,183,191,247,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3609140413226,0,27503133088583,[(55, 13067041314618),(47, -21586333241490),(31, 5825127732426)],[63,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨16,3154403944330,0,22142137587208,[(23, 18017156550350)],[87,95,119,127,215,223,247,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,976563725227,0,9075096272590,[(87, 13067041314618),(31, 21620587860420)],[95,127,223,255,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,2183549322259,0,17523995451814,[(87, 5825127732426),(55, 21620587860420)],[119,127,247,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5709103156,0,2279113918093,[(119, 15244881533721),(95, 6795982354497),(63, 25224019170490)],[127,255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,8985567244089,0,64733276206314,[(23, -11138659948445)],[151,159,183,191,215,223,247,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,6807727024986,0,53091825982663,[(151, 13067041314618),(31, -13366391938134)],[159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,8014712622018,0,62747710758919,[(151, 5825127732426),(55, -13366391938134)],[183,191,247,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,5836872402915,0,48928420316165,[(183, 15244881533721),(159, 6795982354497),(63, -15594123927823)],[191,255,447,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,5382135934019,0,43112688345894,[(151, 21620587860420),(87, -13366391938134)],[215,223,247,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,3204295714916,0,27867806812173,[(215, 15244881533721),(159, 25224019170490),(95, -15594123927823)],[223,255,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,4411281311948,0,37523691588429,[(215, 6795982354497),(183, 25224019170490),(119, -15594123927823)],[247,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,2233441092845,0,20100969835605,[(247, 17422721752824),(223, 7766836976568),(191, 28827450480560),(127, -17821855917512)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨28,3603431310070,0,32430881790630,[(191, 17867528742760)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,0,0,0,[(447, 32430881790630),(255, 20100969835605)],[511]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255,447]⟩
def initial : Sparse.Cells := [(29, 211, 568698598524308),(28, 51, -1351628131821867),(27, 160, -2949803414672755),(26, 24, -711947011427239),(25, 34, -868236872147750),(24, 6, -209787244526209),(23, 51, -2262872097702627),(22, 9, -463497023249862),(21, 14, -678530838750842),(20, 3, -161008640894726),(19, 51, -350250535381675),(18, 9, -166107694962153),(17, 14, -206206611470363),(16, 3, -73541191398341),(15, 28, -916556452489326),(14, 6, -239765413923610),(13, 11, -172127015373224),(12, 3, -72769739101559),(11, 11, -409693010480496),(10, 3, -127592661049391),(9, 8, -170859064441050),(8, 2, -44887563041091),(7, 3, -66428914552284),(6, 1, -23539838009042),(5, 3, -84419994566411),(4, 1, -27889809344092),(3, 2, -55964681512594),(2, 1, -27710455622838),(1, 1, -27895518447248),(0, 1, -27713310174416)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,54,[]⟩,⟨7,29,[]⟩]
def batchB002 : List Choice := [⟨9,115,[]⟩]
def batchB003 : List Choice := [⟨11,40,[]⟩,⟨13,40,[]⟩]
def batchB005 : List Choice := [⟨15,23,[]⟩,⟨23,10,[]⟩,⟨31,6,[]⟩,⟨39,11,[]⟩,⟨47,8,[]⟩,⟨55,4,[]⟩,⟨63,2,[]⟩,⟨87,6,[]⟩,⟨95,4,[]⟩,⟨119,2,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩,⟨255,0,[]⟩]
def batchB024 : List Choice := [⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB024)))⟩
end NOTTKernel.R01736

namespace NOTTKernel.R01736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01736

namespace NOTTKernel.R01736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01736

namespace NOTTKernel.R01736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01736

namespace NOTTKernel.R01736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01736

namespace NOTTKernel.R01736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 15, 2939461763938286194078425184993199762080198754751932034444801081889123440900524968221105768744212530096889861513964980888766907443985779706201448276274462791565402537074321968528346972176932515029174740353320707646812161125539822016613403537677405391069750239526656029266145939195252828451047202380979530211567426409854964568459179516157153850471369092650418184682276143157393727379503642188505858736550142045638822040344965246257034066251067592150435095495775444749055500133168472087830620724601598325428872672067864992484797912791641195909149)] 9 39318956891692152970866087945)]
theorem rootB002 : Sparse.beginGate view 9 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(18014398509481984, 5, 576424053125260545724726183558435283181686607825669373672486152674320284712373856226771058905346085964770055532516846524076355733089026038453760892011944724572554166941669093405)] 2 260191),(Sparse.frame 126 [(36028797018963968, 12, 101919510242676702835170060851527993655519665777369496724518785941695124311434702650839738888557892800787968954326686301680605572237407842503341205401996244197170414040037873157697167474129005427421576648387511649046461981060653939669503303580705394237715728576963192094963434337691817557559776526697506607275301979295974200608969492561768818890980460510731000648914200105587641238191960889016240035709917438565751663961319091693895709)] 1 127),(Sparse.frame 127 [(36028797018963968, 15, 2939461763938286194078425184993199762080198754751932034444801081889123440900524968221105768744212530096889861513964980888766907443985779706201448276274462791565402537074321968528346972176932515029174740353320707646812161125539822016613403537677405391069750239526656029266145939195252828451047202380979530211567426409854964568459179516157153850471369092650418184682276143157393727379503642188505858736550142045638822040344965246257034066251067592150435095495775444749055500133168472087830620724601598325428872672067864992484797912791641195909149)] 5 2235023935764511)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 115 :=
  FilterStep.segment view sB002P00000_1 96 [] [] 19 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01736

namespace NOTTKernel.R01736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 9 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R01736

namespace NOTTKernel.R01736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01736

namespace NOTTKernel.R01736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01736

namespace NOTTKernel.R01736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB024 : batchB024.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01736

namespace NOTTKernel.R01736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 (Sparse.both passB005 passB024)))
end NOTTKernel.R01736

namespace NOTTKernel.R01736
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,23,191],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01736
