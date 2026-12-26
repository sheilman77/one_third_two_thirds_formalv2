import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,23,2],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004902646696,[],[[291365181842900000,0,2,3],[557239569554600000,0,3,4],[49013724981000000,0,5,6],[5224153572900000,7,6,7],[50139987892500000,6,7],[6128308370000000,1,0],[6128308370000000,1,1],[6128308370000000,1,2],[6128308370000000,1,3],[6128308370000000,1,4],[6128308370000000,1,5],[6128308370000000,1,6],[6128308370000000,1,7]]⟩
def wire : List Int := ((([8,2,-7714305139244,41,0,0,0,506302525620,0,0,1,1,0,505689694783,0,1,0,612830837,2,1,1,682166220578,0,1,0,-175863694958,3,2,1,681553389741,0,2,2,1225661674,1,-351727389916,5,2,1,505076863946,0,1,1,1225661674,7,3,1,680940558904] ++ [0,2,5,-527591084874,3,1838492511,9,2,1,505076863946,0,1,1,2914877480103,11,3,1,680940558904,0,2,9,-527591084874,3,2915490310940,13,3,1,504464033109,0,2,9,1838492511,5,1838492511,15,4,1,680327728067,0,3,13,-703454779832,11,2451323348,7,2451323348,19,3]) ++ ([1,680940558904,0,1,3,5574234188057,23,4,1,680327728067,0,2,19,2451323348,7,5574847018894,27,4,1,680327728067,0,2,19,2916103141777,11,2451323348,31,5,1,679714897230,0,3,27,3064154185,23,3064154185,15,3064154185,37,3,1,504464033109,0,1,5,1838492511,39,4] ++ [1,680327728067,0,2,37,-703454779832,7,2451323348,45,4,1,503851202272,0,2,37,2451323348,13,2451323348,47,5,1,679714897230,0,3,45,-879318474790,39,3064154185,15,3064154185,55,5,1,679714897230,0,2,39,5575459849731,23,3064154185,63,6,1,679102066393,0,3,55,3676985022])) ++ (([47,3676985022,31,3676985022,87,5,1,27453202886,0,1,23,3754509875715,95,6,1,26840372049,0,2,87,3676985022,31,4407384400896,119,6,1,26840372049,0,2,87,3676985022,55,3917247151086,127,7,1,26227541212,0,3,119,4289815859,95,4289815859,63,4570121676267,130,2,1,655938679366] ++ [0,1,2,52455082424,131,3,1,655325848529,0,2,130,1838492511,3,78682623636,135,4,1,654713017692,0,2,131,2451323348,7,104910164848,139,4,1,654713017692,0,2,131,2916103141777,11,104910164848,143,5,1,654100186855,0,3,139,3064154185,135,3064154185,15,131137706060,147,4]) ++ ([1,654713017692,0,2,131,5574847018894,19,104910164848,151,5,1,654100186855,0,3,147,3064154185,135,5575459849731,23,131137706060,155,5,1,654100186855,0,3,147,2916715972614,139,3064154185,27,131137706060,159,6,1,653487356018,0,4,155,3676985022,151,3676985022,143,3676985022,31,157365247272,167,5] ++ ([1,654100186855,0,2,135,3064154185,39,131137706060,175,6,1,653487356018,0,3,167,3676985022,143,3676985022,47,157365247272,183,6,1,653487356018,0,3,167,5576072680568,151,3676985022,55,157365247272,191,7,1,652874525181,0,4,183,4289815859,175,4289815859,159,4289815859,63,183592788484,215,6] ++ [1,1225661674,0,2,151,4407384400896,87,157365247272,223,7,1,612830837,0,3,215,4289815859,159,5060258926077,95,183592788484,247,7,1,612830837,0,3,215,4289815859,183,4570121676267,119,183592788484,255,8,1,0,0,4,247,4902646696,223,4902646696,191,5222996201448,127,209820329696]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,130,131,135,139,143,147,151,155,159,167,175,183,191,215,223,247,255],41,255,-7714305139244,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,506302525620,0,3899166195451,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,130,131,135,139,143,147,151,155,159,167,175,183,191,215,223,247,255]⟩] [⟨1,505689694783,0,3898553364614,[(0, 612830837)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,131,135,139,143,147,151,155,159,167,175,183,191,215,223,247,255]⟩]) (HAppend.hAppend [⟨2,682166220578,0,4604459467794,[(0, -175863694958)],[2,3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,130,131,135,139,143,147,151,155,159,167,175,183,191,215,223,247,255]⟩] [⟨3,681553389741,0,4603233806120,[(2, 1225661674),(1, -351727389916)],[3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,131,135,139,143,147,151,155,159,167,175,183,191,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,505076863946,0,3897327702940,[(1, 1225661674)],[5,7,13,15,23,31,37,39,45,47,55,63,87,95,119,127,135,143,151,159,167,175,183,191,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,680940558904,0,4601395313609,[(5, -527591084874),(3, 1838492511)],[7,15,23,31,39,47,55,63,87,95,119,127,135,143,151,159,167,175,183,191,215,223,247,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,505076863946,0,3897327702940,[(1, 2914877480103)],[9,11,13,15,27,31,45,47,63,95,127,139,143,155,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,680940558904,0,4601395313609,[(9, -527591084874),(3, 2915490310940)],[11,15,27,31,47,63,95,127,139,143,155,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,504464033109,0,3895489210429,[(9, 1838492511),(5, 1838492511)],[13,15,31,45,47,63,95,127,143,159,175,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,680327728067,0,4598943990261,[(13, -703454779832),(11, 2451323348),(7, 2451323348)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,680940558904,0,3923518908890,[(3, 5574234188057)],[19,23,27,31,55,63,87,95,119,127,147,151,155,159,183,191,215,223,247,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,680327728067,0,3921067585542,[(19, 2451323348),(7, 5574847018894)],[23,31,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,680327728067,0,4598943990261,[(19, 2916103141777),(11, 2451323348)],[27,31,63,95,127,155,159,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,679714897230,0,4595879836076,[(27, 3064154185),(23, 3064154185),(15, 3064154185)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,504464033109,0,3906751839543,[(5, 1838492511)],[37,39,45,47,55,63,119,127,167,175,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,680327728067,0,4786683145170,[(37, -703454779832),(7, 2451323348)],[39,47,55,63,119,127,167,175,183,191,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,503851202272,0,3904300516195,[(37, 2451323348),(13, 2451323348)],[45,47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,679714897230,0,4783618990985,[(45, -879318474790),(39, 3064154185),(15, 3064154185)],[47,63,127,175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,679714897230,0,4105742586266,[(39, 5575459849731),(23, 3064154185)],[55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,679102066393,0,4779942005963,[(55, 3676985022),(47, 3676985022),(31, 3676985022)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,27453202886,0,166557709827,[(23, 3754509875715)],[87,95,119,127,215,223,247,255]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,26840372049,0,188495435180,[(87, 3676985022),(31, 4407384400896)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,26840372049,0,188495435180,[(87, 3676985022),(55, 3917247151086)],[119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,26227541212,0,209820329696,[(119, 4289815859),(95, 4289815859),(63, 4570121676267)],[127,255]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨24,655938679366,0,5076192527839,[(2, 52455082424)],[130,131,135,139,143,147,151,155,159,167,175,183,191,215,223,247,255]⟩] [⟨25,655325848529,0,5074354035328,[(130, 1838492511),(3, 78682623636)],[131,135,139,143,147,151,155,159,167,175,183,191,215,223,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,654713017692,0,5071902711980,[(131, 2451323348),(7, 104910164848)],[135,143,151,159,167,175,183,191,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨27,654713017692,0,5071902711980,[(131, 2916103141777),(11, 104910164848)],[139,143,155,159,175,191,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨28,654100186855,0,5068838557795,[(139, 3064154185),(135, 3064154185),(15, 131137706060)],[143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨29,654713017692,0,4419641017636,[(131, 5574847018894),(19, 104910164848)],[147,151,155,159,183,191,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨30,654100186855,0,4416576863451,[(147, 3064154185),(135, 5575459849731),(23, 131137706060)],[151,159,183,191,215,223,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨31,654100186855,0,5068838557795,[(147, 2916715972614),(139, 3064154185),(27, 131137706060)],[155,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨32,653487356018,0,5065161572773,[(155, 3676985022),(151, 3676985022),(143, 3676985022),(31, 157365247272)],[159,191,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨33,654100186855,0,5230963002329,[(135, 3064154185),(39, 131137706060)],[167,175,183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨34,653487356018,0,5227286017307,[(167, 3676985022),(143, 3676985022),(47, 157365247272)],[175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨35,653487356018,0,4575024322963,[(167, 5576072680568),(151, 3676985022),(55, 157365247272)],[183,191,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨36,652874525181,0,5222996201448,[(183, 4289815859),(175, 4289815859),(159, 4289815859),(63, 183592788484)],[191,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨37,1225661674,0,9192462555,[(151, 4407384400896),(87, 157365247272)],[215,223,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨38,612830837,0,4902646696,[(215, 4289815859),(159, 5060258926077),(95, 183592788484)],[223,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨39,612830837,0,4902646696,[(215, 4289815859),(183, 4570121676267),(119, 183592788484)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨40,0,0,0,[(247, 4902646696),(223, 4902646696),(191, 5222996201448),(127, 209820329696)],[255]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,87,95,119,127,130,131,135,139,143,147,151,155,159,167,175,183,191,215,223,247]⟩
def initial : Sparse.Cells := [(40, 455, 400085761126079),(39, 70, 140489974927040),(38, 114, 119927769820648),(37, 21, 40660967584393),(36, 192, -886137149452669),(35, 35, -82017093932785),(34, 45, -316010774878305),(33, 10, -79556068867790),(32, 70, -284952202042395),(31, 16, -40682496201133),(30, 16, -37149364036083),(29, 5, -11504405991205),(28, 20, -129975619551290),(27, 6, -30019621125120),(26, 6, -47501532035694),(25, 3, -23632872882846),(24, 1, -7837713751778),(23, 79, 5512002114996),(22, 14, 19231457434272),(21, 23, 5688159185089),(20, 5, 6505354969780),(19, 42, -211511448094362),(18, 9, -22547506820392),(17, 15, -108949874718965),(16, 3, -20210878674193),(15, 4, -32597472581446),(14, 1, -7710628154222),(13, 18, -80168499925929),(12, 5, -14416122403288),(11, 5, -12267194408795),(10, 2, -4805894494737),(9, 8, -53540337889176),(8, 2, -12507604490015),(7, 3, -15449788162149),(6, 1, -4798814828304),(5, 3, -24190743617436),(4, 1, -7712466646733),(3, 2, -15954362870851),(2, 1, -7890168834202),(1, 1, -7713692308407),(0, 1, -7714305139244)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,57,[]⟩,⟨3,35,[]⟩]
def batchB002 : List Choice := [⟨5,46,[]⟩,⟨7,16,[]⟩,⟨9,12,[]⟩,⟨11,6,[]⟩,⟨13,10,[]⟩]
def batchB007 : List Choice := [⟨15,6,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,16,[]⟩,⟨39,4,[]⟩,⟨45,4,[]⟩,⟨47,3,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨130,16,[]⟩,⟨131,9,[]⟩,⟨135,4,[]⟩,⟨139,3,[]⟩,⟨143,2,[]⟩,⟨147,0,[]⟩,⟨151,0,[]⟩,⟨155,0,[]⟩,⟨159,0,[]⟩,⟨167,2,[]⟩,⟨175,1,[]⟩]
def batchB033 : List Choice := [⟨183,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB007 batchB033))⟩
end NOTTKernel.R02436

namespace NOTTKernel.R02436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02436

namespace NOTTKernel.R02436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02436

namespace NOTTKernel.R02436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02436

namespace NOTTKernel.R02436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02436

namespace NOTTKernel.R02436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02436

namespace NOTTKernel.R02436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02436

namespace NOTTKernel.R02436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB033 : batchB033.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02436

namespace NOTTKernel.R02436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB007 passB033))
end NOTTKernel.R02436

namespace NOTTKernel.R02436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,23,2],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02436
