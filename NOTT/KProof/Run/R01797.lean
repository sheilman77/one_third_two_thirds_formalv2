import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,47],5)
def packet : Insertion.Rows.Replay.Packet := ⟨24024000000000,240289587777535296,[1,1,1,2,1,3,1,3,2,8,3,11,3,11,6,28,11,39,11,39,78],[[7172577870213756000000,0,4,5],[24060891074700480000000,1,6],[58076084214548400000000,1,7],[1788019588963608000000,22],[14243272482368529600000,23],[61984721919120000000,1,0],[61984721919120000000,1,1],[61984721919120000000,1,2],[61984721919120000000,1,3],[61984721919120000000,1,4],[61984721919120000000,1,5],[1,33,7,0,17880195889636080000000000],[1,34,7,1,5960065296545360000000000],[1,33,11,0,427298174471055888000000000],[1,34,11,1,142432724823685296000000000],[1,33,13,1,623371486963649424000000000],[1,34,13,0,311685743481824712000000000],[1,33,15,1,178193116602957456000000000],[1,34,15,0,22274139575369682000000000],[1,33,23,0,17880195889636080000000000],[1,34,23,1,5960065296545360000000000],[1,33,31,1,160312920713321376000000000],[1,34,31,0,14573901883029216000000000],[1,33,39,0,17880195889636080000000000],[1,34,39,1,5960065296545360000000000],[1,33,47,1,160312920713321376000000000],[1,34,47,0,14573901883029216000000000],[1,33,55,0,35760391779272160000000000],[1,34,55,1,5960065296545360000000000],[1,33,63,1,284865449647370592000000000],[1,34,63,0,10173766058834664000000000],[1,33,95,1,160312920713321376000000000],[1,34,95,0,14573901883029216000000000],[1,33,127,1,445178370360691968000000000],[1,34,127,0,11414830009248512000000000],[1,33,175,1,160312920713321376000000000],[1,34,175,0,14573901883029216000000000],[1,33,191,1,445178370360691968000000000],[1,34,191,0,11414830009248512000000000],[1,33,255,1,890356740721383936000000000],[1,34,255,0,11414830009248512000000000]]⟩
def wire : List Int := (([8,5,-4111143190908,21,0,0,0,343443571515,0,0,1,1,0,343185559852,0,1,0,258011663,2,1,0,343185559852,0,1,0,258011663,3,2,0,342927548189,0,2,2,516023326,1,516023326,5,2,1,342927548189,0,1,1,516023326,7,3,1,342669536526] ++ [-248087966057,2,5,774034989,3,774034989,9,2,1,342927548189,0,1,1,516023326,11,3,1,342669536526,-5928768099554,2,9,774034989,3,774034989,13,3,1,342669536526,12973932046363,2,9,774034989,5,774034989,15,4,1,342411524863,927161986986,3,13,1032046652,11,1032046652,7,1032046652,23,4]) ++ ([1,342411524863,-248087966057,1,7,1032046652,31,5,1,342153513200,606639272520,2,23,1290058315,15,1290058315,39,4,1,342411524863,-248087966057,1,7,2986620570717,47,5,1,342153513200,606639272520,2,39,1290058315,15,2986878582380,55,5,1,342153513200,-248087966057,2,39,1290058315,23,1290058315,63,6,1,341895501537] ++ ([423483435682,3,55,1548069978,47,1548069978,31,1548069978,95,6,1,241999953948,606639272520,1,31,600921355512,127,7,1,241741942285,475142774277,2,95,1806081641,63,701074914764,175,6,1,100411570915,606639272520,1,47,1450451653710,191,7,1,100153559252,475142774277,2,175,1806081641,63,1692193595995,255,8,1,0] ++ [475142774277,2,191,801228474016,127,1933935538280])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,175,191,255],21,255,-4111143190908,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,343443571515,0,2498840314934,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,175,191,255]⟩] [⟨1,343185559852,0,2498582303271,[(0, 258011663)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,175,191,255]⟩]) (HAppend.hAppend [⟨2,343185559852,0,2498582303271,[(0, 258011663)],[2,3,7,11,15,23,31,39,47,55,63,95,127,175,191,255]⟩] [⟨3,342927548189,0,2498066279945,[(2, 516023326),(1, 516023326)],[3,7,11,15,23,31,39,47,55,63,95,127,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,342927548189,0,2498066279945,[(1, 516023326)],[5,7,13,15,23,31,39,47,55,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,342669536526,-248087966057,2497292244956,[(5, 774034989),(3, 774034989)],[7,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,342927548189,0,2498066279945,[(1, 516023326)],[9,11,13,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,342669536526,-5928768099554,2497292244956,[(9, 774034989),(3, 774034989)],[11,15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,342669536526,12973932046363,2497292244956,[(9, 774034989),(5, 774034989)],[13,15,31,47,63,95,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,342411524863,927161986986,2496260198304,[(13, 1032046652),(11, 1032046652),(7, 1032046652)],[15,31,47,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,342411524863,-248087966057,2496260198304,[(7, 1032046652)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,342153513200,606639272520,2494970139989,[(23, 1290058315),(15, 1290058315)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,342411524863,-248087966057,2254776267682,[(7, 2986620570717)],[39,47,55,63,127,175,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,342153513200,606639272520,2253486209367,[(39, 1290058315),(15, 2986878582380)],[47,63,127,175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,342153513200,-248087966057,2494970139989,[(39, 1290058315),(23, 1290058315)],[55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,341895501537,423483435682,2493422070011,[(55, 1548069978),(47, 1548069978),(31, 1548069978)],[63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,241999953948,606639272520,1935741619921,[(31, 600921355512)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,241741942285,475142774277,1933935538280,[(95, 1806081641),(63, 701074914764)],[127,255]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,100411570915,606639272520,803034555657,[(47, 1450451653710)],[175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,100153559252,475142774277,801228474016,[(175, 1806081641),(63, 1692193595995)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,475142774277,0,[(191, 801228474016),(127, 1933935538280)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,95,127,175,191]⟩
def initial : Sparse.Cells := [(20, 78, 29506237184135),(19, 39, -3613764588024),(18, 11, 10289470777652),(17, 39, -73551394707385),(16, 11, -31896836267241),(15, 28, -61304522951574),(14, 6, -17175400319925),(13, 11, -5665497413158),(12, 3, -4113187548810),(11, 11, -38506971177873),(10, 3, -13069953121005),(9, 8, -25451208698336),(8, 2, 17728673850866),(7, 3, -30115089661452),(6, 1, -4110369155919),(5, 3, -13073049260961),(4, 1, -4110369155919),(3, 2, -8220738311838),(2, 1, -4110885179245),(1, 1, -4110885179245),(0, 1, -4111143190908)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,16,[]⟩,⟨7,21,[]⟩,⟨9,24,[]⟩]
def hB003P00000_1 : List Nat := [1,2,3,4,30,50,73,95]
def batchB003 : List Choice := [⟨11,108,(HAppend.hAppend hB003P00000_1 [])⟩]
def batchB004 : List Choice := [⟨13,0,[]⟩,⟨15,3,[]⟩,⟨23,10,[]⟩,⟨31,2,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R01797

namespace NOTTKernel.R01797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01797

namespace NOTTKernel.R01797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01797

namespace NOTTKernel.R01797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01797

namespace NOTTKernel.R01797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01797

namespace NOTTKernel.R01797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB003P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 10, 1370741694008832596036581337527289472018260713325847800288560099935099085636437145410809730738556763279441377098098726467570377785426111836602397199488803230414216361039212751622252983420558174851204714956353307840382174488959680895200142881220714461669039777360842508824532965773765886262960485324196346252774933253188335624212)] 4 816173840395)]
theorem rootB003 : Sparse.beginGate view 11 = some sB003P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB003P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 3, 210156169974235358695805915103624397518091095959623844119293972743720119037841998679339504133572796436)] 1 127),(Sparse.frame 126 [(2251799813685248, 10, 363470047234155046041650682435006666874947465789225391552463380364201695924137892130949497617724445189436545227539269907914742819710180227428871245112065983567850628952475945628844861475696379855075693438015379429460158635782056271975150546933982424630426063706851307501659635888346330115213901533337118663220167418454269266931182668578836)] 1 127),(Sparse.frame 127 [(562949953421312, 10, 1370741694008832596036581337527289472018260713325847800288560099935099085636437145410809730738556763279441377098098726467570377785426111836602397199488803230414216361039212751622252983420558174851204714956353307840382174488959680895200142881220714461669039777360842508824532965773765886262960485324196346252774933253188335624212)] 3 398522383)]
theorem passB003P00000_1 : Sparse.Segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 :=
  FilterStep.segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB003P00000_2 : Sparse.Segment view sB003P00000_1 96 [] [] 108 :=
  FilterStep.segment view sB003P00000_1 96 [] [] 12 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01797

namespace NOTTKernel.R01797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 11 rootB003 (Sparse.join passB003P00000_1 passB003P00000_2)
end NOTTKernel.R01797

namespace NOTTKernel.R01797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01797

namespace NOTTKernel.R01797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB004))
end NOTTKernel.R01797

namespace NOTTKernel.R01797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,47],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01797
