import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,7,15,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨14040000000000,140421416579762760,[1,1,1,2,1,3,2,5,3,8,5,13,5,13,10,36],[[1421513481645504000000,0,4,5],[3813049139789448000000,0,5,6],[2764126514572020000000,15],[51336378598845600000000,1,6],[30595113946800000000,1,0],[30595113946800000000,1,1],[30595113946800000000,1,2],[30595113946800000000,1,3],[30595113946800000000,1,4],[30595113946800000000,1,5],[1,33,5,0,82923795437160600000000000],[1,34,5,1,82923795437160600000000000],[1,33,7,0,82923795437160600000000000],[1,34,7,1,27641265145720200000000000],[1,33,15,0,82923795437160600000000000],[1,34,15,1,16584759087432120000000000],[1,33,23,0,82923795437160600000000000],[1,34,23,1,27641265145720200000000000],[1,33,31,0,165847590874321200000000000],[1,34,31,1,20730948859290150000000000],[1,33,47,0,82923795437160600000000000],[1,34,47,1,16584759087432120000000000],[1,33,63,0,248771386311481800000000000],[1,34,63,1,19136260485498600000000000],[1,33,79,0,82923795437160600000000000],[1,34,79,1,16584759087432120000000000],[1,33,95,0,248771386311481800000000000],[1,34,95,1,19136260485498600000000000],[1,33,111,0,165847590874321200000000000],[1,34,111,1,16584759087432120000000000],[1,33,127,0,663390363497284800000000000],[1,34,127,1,18427510097146800000000000]]⟩
def wire : List Int := (([7,7,-2342856773979,16,0,0,0,366951205716,0,0,1,1,0,366733291799,0,1,0,217913917,2,1,0,366733291799,0,1,0,217913917,3,2,1,366515377882,0,2,2,435827834,1,435827834,5,2,1,366515377882,-5906253236265,1,1,435827834,7,3,1,366297463965] ++ [-1968751078755,2,5,653741751,3,653741751,11,3,1,366297463965,0,1,3,653741751,15,4,1,366079550048,-1181250647253,2,11,871655668,7,871655668,23,4,1,366079550048,-1968751078755,1,7,871655668,31,5,1,365861636131,-1476563309067,2,23,1089569585,15,1089569585,47,5,1,365861636131,-1181250647253,1]) ++ ([15,1013563559361,63,6,1,365643722214,-1362981516062,2,47,1307483502,31,1307483502,79,5,1,435827834,-1181250647253,1,15,4544065576732,95,6,1,217913917,-1362981516062,2,79,1307483502,31,4909709298946,111,6,1,217913917,-1181250647253,2,79,1013781473278,47,2193862333284,127,7,1,0,-1312500719170,3,111,1525397419] ++ [95,1525397419,63,2559506055498]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,47,63,79,95,111,127],16,127,-2342856773979,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,366951205716,0,2564082247755,[],[0,1,2,3,5,7,11,15,23,31,47,63,79,95,111,127]⟩] (HAppend.hAppend [⟨1,366733291799,0,2563864333838,[(0, 217913917)],[1,3,5,7,11,15,23,31,47,63,79,95,111,127]⟩] [⟨2,366733291799,0,2563864333838,[(0, 217913917)],[2,3,7,11,15,23,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,366515377882,0,2563428506004,[(2, 435827834),(1, 435827834)],[3,7,11,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,366515377882,-5906253236265,2563428506004,[(1, 435827834)],[5,7,15,23,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,366297463965,-1968751078755,2562774764253,[(5, 653741751),(3, 653741751)],[7,15,23,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,366297463965,0,2562774764253,[(3, 653741751)],[11,15,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,366079550048,-1181250647253,2561903108585,[(11, 871655668),(7, 871655668)],[15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,366079550048,-1968751078755,2561903108585,[(7, 871655668)],[23,31,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,365861636131,-1476563309067,2560813539000,[(23, 1089569585),(15, 1089569585)],[31,63,95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,365861636131,-1181250647253,2195387730703,[(15, 1013563559361)],[47,63,111,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,365643722214,-1362981516062,2559506055498,[(47, 1307483502),(31, 1307483502)],[63,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,435827834,-1181250647253,2832880921,[(15, 4544065576732)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,217913917,-1362981516062,1525397419,[(79, 1307483502),(31, 4909709298946)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,217913917,-1181250647253,1525397419,[(79, 1013781473278),(47, 2193862333284)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,0,-1312500719170,0,[(111, 1525397419),(95, 1525397419),(63, 2559506055498)],[127]⟩])))))).toArray,[3,5,7,11,15,23,31,47,63,79,95,111]⟩
def initial : Sparse.Cells := [(15, 36, 12727394720571),(14, 10, 8607081892655),(13, 13, 13865687288095),(12, 5, 5110686473350),(11, 13, -43054037322312),(10, 5, -12541823613505),(9, 8, -30529210994328),(8, 3, -12928286140692),(7, 5, -17609641410310),(6, 2, -4683098580954),(5, 3, -12930901107696),(4, 1, -8248456268493),(3, 2, -4684406064456),(2, 1, -2342638860062),(1, 1, -2342638860062),(0, 1, -2342856773979)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,8,[]⟩]
def hB001P00000_1 : List Nat := [1,2,3,22,25,44,47,49,63,66,73,76,81,84,85,87]
def hB001P00000_2 : List Nat := [101,104,111,117,122,125,126]
def batchB001 : List Choice := [⟨5,127,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨7,16,[15]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩,⟨23,7,[6]⟩,⟨31,3,[2]⟩,⟨47,2,[]⟩,⟨63,2,[1]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R09757

namespace NOTTKernel.R09757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09757

namespace NOTTKernel.R09757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09757

namespace NOTTKernel.R09757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09757

namespace NOTTKernel.R09757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09757

namespace NOTTKernel.R09757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 11, 241078334719844102661332985740717215108480152242950158097200463607407444968337381931720986867770483737755034743821148843288624993521273888317966028191052120402475955685664568659036836178320548255371269283546654266393289230819468407210291015299746647709229314643051710964293939548472566697020238869603786549002892908904061990462789543659140032743565682843254799)] 7 4650273405590097115141)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(562949953421312, 5, 1647691871196207116073202458556321676799183072176583427335652260872143516341513174550844424932843683761443805102124225878359694320459581341142568542050987774779407)] 3 264304663),(Sparse.frame 126 [(1125899906842624, 10, 450861544771959932721297308223143451456312282592930263187638865675469319586566102665722804081078387490162341070104434395275681651722518202783496628590935667370223038646528282261889038070109048122493926377237214599616331398397043177859368242080242866051106225213845335365032591845976094698298490320198326057108231915977489458328010767)] 3 264337439),(Sparse.frame 127 [(562949953421312, 11, 241078334719844102661332985740717215108480152242950158097200463607407444968337381931720986867770483737755034743821148843288624993521273888317966028191052120402475955685664568659036836178320548255371269283546654266393289230819468407210291015299746647709229314643051710964293939548472566697020238869603786549002892908904061990462789543659140032743565682843254799)] 5 1108711577794575)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 127 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 31 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09757

namespace NOTTKernel.R09757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R09757

namespace NOTTKernel.R09757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09757

namespace NOTTKernel.R09757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R09757

namespace NOTTKernel.R09757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,7,15,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09757
