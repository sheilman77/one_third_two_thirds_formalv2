import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05504
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,11,111],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10058099227920,[],[[50000000000000000,7,4,5],[32574005685000000000,5,5,7],[4967425994315000000,27,8688],[72624034900000000,1,0],[72624034900000000,1,1],[72624034900000000,1,2],[72624034900000000,1,3],[72624034900000000,1,4],[72624034900000000,1,5],[72624034900000000,1,6],[72624034900000000,1,7]]⟩
def wire : List Int := (([8,6,-41831708524279,25,0,0,0,5025525222235,-29804555965890,0,1,1,0,5018262818745,-29804555965890,1,0,7262403490,2,1,1,5018262818745,0,1,0,7262403490,3,2,1,5011000415255,0,2,2,14524806980,1,14524806980,5,2,1,6286324420940,-29804555965890,1,1,-2536123204390,7,3,1,6279062017450] ++ ([0,2,5,21787210470,3,-3804184806585,9,2,1,5011000415255,-29804555965890,1,1,14524806980,11,3,1,5003738011765,0,2,9,21787210470,3,21787210470,13,3,1,6279062017450,-29804555965890,2,9,-3804184806585,5,21787210470,15,4,1,6271799613960,0,3,13,29049613960,11,-5072246408780,7,29049613960,23,4] ++ [1,29049613960,0,1,7,25000049613960,31,5,1,21787210470,0,2,23,36312017450,15,31250062017450,37,3,1,11213914006080,-29804555965890,1,5,-14782768755420,39,4,1,11206651602590,0,2,37,29049613960,7,-19710358340560,45,4,1,11206651602590,-29804555965890,2,37,29049613960,13,-19710358340560,47,5,1,11199389199100])) ++ ([0,3,45,36312017450,39,36312017450,15,-24637947925700,55,5,1,4956639199100,0,2,39,31250062017450,23,-24637947925700,63,6,1,4949376795610,0,3,55,43574420940,47,37500074420940,31,-29565537510840,75,4,1,4996475608275,0,1,11,29049613960,79,5,1,6264537210470,0,2,75,-6340308010975,15,36312017450] ++ ([95,6,1,14524806980,0,2,79,37500074420940,31,43574420940,111,6,1,11192126795610,0,2,79,-29565537510840,47,43574420940,127,7,1,4942114392120,0,3,111,43750086824430,95,-34493127095980,63,50836824430,239,7,1,6250012403490,0,1,111,34594800744840,255,8,1,0,0,2,239,50000099227920] ++ [127,39536915136960])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,239,255],25,255,-41831708524279,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5025525222235,-29804555965890,26341326497215,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,239,255]⟩] [⟨1,5018262818745,-29804555965890,26334064093725,[(0, 7262403490)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,5018262818745,0,26334064093725,[(0, 7262403490)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,5011000415255,0,26319539286745,[(2, 14524806980),(1, 14524806980)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6286324420940,-29804555965890,30145511303800,[(1, -2536123204390)],[5,7,13,15,23,31,37,39,45,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6279062017450,0,30123724093330,[(5, 21787210470),(3, -3804184806585)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,5011000415255,-29804555965890,31286965281060,[(1, 14524806980)],[9,11,13,15,31,45,47,63,75,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5003738011765,0,31265178070590,[(9, 21787210470),(3, 21787210470)],[11,15,31,47,63,75,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,6279062017450,-29804555965890,36366474093330,[(9, -3804184806585),(5, 21787210470)],[13,15,31,45,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6271799613960,0,36337424479370,[(13, 29049613960),(11, -5072246408780),(7, 29049613960)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,29049613960,0,5123674479370,[(7, 25000049613960)],[23,31,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,21787210470,0,5087362461920,[(23, 36312017450),(15, 31250062017450)],[31,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨12,11213914006080,-29804555965890,70910438013740,[(5, -14782768755420)],[37,39,45,47,55,63,111,127,239,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,11206651602590,0,70881388399780,[(37, 29049613960),(7, -19710358340560)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,11206651602590,-29804555965890,77124138399780,[(37, 29049613960),(13, -19710358340560)],[45,47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,11199389199100,0,77087826382330,[(45, 36312017450),(39, 36312017450),(15, -24637947925700)],[47,63,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,4956639199100,0,39631326382330,[(39, 31250062017450),(23, -24637947925700)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,4949376795610,0,39587751961390,[(55, 43574420940),(47, 37500074420940),(31, -29565537510840)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨18,4996475608275,0,36203554450945,[(11, 29049613960)],[75,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,6264537210470,0,42543862461920,[(75, -6340308010975),(15, 36312017450)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,14524806980,0,5043788040980,[(79, 37500074420940),(31, 43574420940)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,11192126795610,0,83287001961390,[(79, -29565537510840),(47, 43574420940)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,4942114392120,0,39536915136960,[(111, 43750086824430),(95, -34493127095980),(63, 50836824430)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨23,6250012403490,0,50000099227920,[(111, 34594800744840)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 50000099227920),(127, 39536915136960)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,75,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(24, 107, 622393541427077),(23, 26, -940171360925204),(22, 81, -2939927803667399),(21, 26, -1839636180291044),(20, 22, -273396509536763),(19, 11, -509963457418619),(18, 3, -125277253468137),(17, 33, -1207226190369402),(16, 7, -263292799064733),(15, 15, -1005105426567285),(14, 3, -277901561280532),(13, 4, -253812357843816),(12, 1, -88947894046489),(11, 11, -176413189378824),(10, 3, -60566845513617),(9, 8, -365955776057157),(8, 2, -149562000166883),(7, 3, -125364402310017),(6, 1, -71614477279699),(5, 3, -135566994355497),(4, 1, -74165125291069),(3, 2, -83619842627618),(2, 1, -41824446120789),(1, 1, -71629002086679),(0, 1, -71636264490169)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,67,[]⟩]
def batchB001 : List Choice := [⟨3,49,[]⟩]
def batchB002 : List Choice := [⟨5,100,[]⟩]
def batchB003 : List Choice := [⟨7,30,[]⟩,⟨9,63,[]⟩]
def batchB005 : List Choice := [⟨11,8,[]⟩,⟨13,21,[]⟩,⟨15,6,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩,⟨37,2,[]⟩,⟨39,0,[]⟩,⟨45,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB005)))⟩
end NOTTKernel.R05504

namespace NOTTKernel.R05504
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05504

namespace NOTTKernel.R05504
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05504

namespace NOTTKernel.R05504
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05504

namespace NOTTKernel.R05504
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05504

namespace NOTTKernel.R05504
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05504

namespace NOTTKernel.R05504
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 18, 165746723459127480297042925901154266903383629227208710851928956440987372882390354401504701470629346741817055029590417198991322034886440751616358717952690745120457646342552468343506729697449929132424127904298271007671222763880464670667379103315228412840792253714275490595349078225851441315951418438184378257384311599683975975777284807720438428734664667476402608798931209106909595085830903332731555943295848769767867622679163461157617929257593533617881063940072028685261712185560236543861893332155199616849058494257386430496747643555381855207015133848645556654797586975955541597631816019804296651972688585389314982992746117168778827860833159514983489835032)] 10 60237859629555753584177551783941)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 18, 165746723459127480297042925901154266903383629227208710851928956440987372882390354401504701470629346741817055029590417198991322034886440751616358717952690745120457646342552468343506729697449929132424127904298271007671222763880464670667379103315228412840792253714275490595349078225851441315951418438184378257384311599683975975777284807720438428734664667476402608798931209106909595085830903332731555943295848769767867622679163461157617929257593533617881063940072028685261712185560236543861893332155199616849058494257386430496747643555381855207015133848645556654797586975955541597631816019804296651972688585389314982992746117168778827860833159514983489835032)] 4 816375228453)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 100 :=
  FilterStep.segment view sB002P00000_1 96 [] [] 4 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05504

namespace NOTTKernel.R05504
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R05504

namespace NOTTKernel.R05504
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05504

namespace NOTTKernel.R05504
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05504

namespace NOTTKernel.R05504
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB005)))
end NOTTKernel.R05504

namespace NOTTKernel.R05504
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,11,111],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05504
