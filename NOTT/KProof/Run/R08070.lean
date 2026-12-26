import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,7,55],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010118035328,[],[[332718959910800000,0,3,4],[157300212171400000,4,3,4],[25228216456950000,7,4,5],[554297422040000000,1,6],[15201018883410000000,1,7],[1003984511770000000000,5,5,7],[12647544160000000,1,0],[12647544160000000,1,1],[12647544160000000,1,2],[12647544160000000,1,3],[12647544160000000,1,4],[12647544160000000,1,5]]⟩
def wire : List Int := (([8,7,-14386491181303,29,0,0,0,1583120157039,0,0,1,1,0,1581855402623,0,1,0,1264754416,2,1,0,1581855402623,0,1,0,1264754416,3,2,1,1695105202668,0,2,2,-226499600090,1,-226499600090,5,2,1,3326137034476,0,1,1,-3488563263706,7,3,1,3439386834521] ++ ([0,2,5,-339749400135,3,-5232844895559,11,3,1,6323772078,0,1,3,5066344291770,15,4,1,1750605403931,0,2,11,-6977126527412,7,6755125722360,21,3,1,1633490881581,0,1,5,8405128057793,23,4,1,1746740681626,0,2,21,-452999200180,7,10097774210688,31,5,1,57959251036,0,2] ++ [23,8443907152950,15,8463230764475,37,3,1,3839724902215,0,1,5,-1540763603217,39,4,1,3952974702260,0,2,37,-452999200180,7,-2054351470956,47,5,1,2264193271670,0,2,39,8443907152950,15,-2567939338695,53,4,1,2147078749320,0,2,37,10097774210688,21,-2054351470956,55,5,1,2260328549365,0,3])) ++ (([53,-566249000225,39,11790420363583,23,-2567939338695,63,6,1,571547118775,0,3,55,10132688583540,47,10155876917370,31,-3081527206434,71,4,1,3383957092317,0,1,7,221718968816,79,5,1,1695175661727,0,2,71,8443907152950,15,277148711020,87,5,1,1691310939422,0,2,71,11790420363583,23,277148711020,95,6] ++ [1,2529508832,0,3,87,10132688583540,79,10155876917370,31,332578453224,103,5,1,3897544960056,0,2,71,-2567939338695,39,277148711020,111,6,1,2208763529466,0,3,103,10132688583540,79,-3081527206434,47,332578453224,119,6,1,2204898807161,0,3,103,13483066516478,87,-3081527206434,55,332578453224,127,7,1,516117376571]) ++ ([0,4,119,11821470014130,111,11848523070265,95,-3595115074173,63,388008195428,183,6,1,1744211172794,0,1,55,3096704259426,191,7,1,55429742204,0,2,183,11821470014130,63,3612821635997,247,7,1,1688781430590,0,2,183,388008195428,119,3612821635997,255,8,1,0,0,3,247,13510251444720,191,443437937632] ++ [127,4128939012568])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,183,191,247,255],29,255,-14386491181303,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1583120157039,0,7193616074778,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] (HAppend.hAppend [⟨1,1581855402623,0,7192351320362,[(0, 1264754416)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] [⟨2,1581855402623,0,7192351320362,[(0, 1264754416)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩])) (HAppend.hAppend [⟨3,1695105202668,0,7418850920452,[(2, -226499600090),(1, -226499600090)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3326137034476,0,15745009478319,[(1, -3488563263706)],[5,7,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3439386834521,0,16084758878454,[(5, -339749400135),(3, -5232844895559)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,6323772078,0,2352506628682,[(3, 5066344291770)],[11,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,1750605403931,0,9329633156094,[(11, -6977126527412),(7, 6755125722360)],[15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1633490881581,0,8857310344389,[(5, 8405128057793)],[21,23,31,53,55,63,87,95,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1746740681626,0,9310309544569,[(21, -452999200180),(7, 10097774210688)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,57959251036,0,866402391619,[(23, 8443907152950),(15, 8463230764475)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,3839724902215,0,22203044443769,[(5, -1540763603217)],[37,39,47,53,55,63,103,111,119,127,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,3952974702260,0,22656043643949,[(37, -452999200180),(7, -2054351470956)],[39,47,55,63,103,111,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2264193271670,0,14212136490999,[(39, 8443907152950),(15, -2567939338695)],[47,63,111,127,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,2147078749320,0,13622699156944,[(37, 10097774210688),(21, -2054351470956)],[53,55,63,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2260328549365,0,14188948157169,[(53, -566249000225),(39, 11790420363583),(23, -2567939338695)],[55,63,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,571547118775,0,4056259573629,[(55, 10132688583540),(47, 10155876917370),(31, -3081527206434)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3383957092317,0,19133608008715,[(7, 221718968816)],[71,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1695175661727,0,10689700855765,[(71, 8443907152950),(15, 277148711020)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,1691310939422,0,10666512521935,[(71, 11790420363583),(23, 277148711020)],[87,95,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,2529508832,0,533823938395,[(87, 10132688583540),(79, 10155876917370),(31, 332578453224)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,3897544960056,0,26110150666373,[(71, -2567939338695),(39, 277148711020)],[103,111,119,127,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,2208763529466,0,15977462082833,[(103, 10132688583540),(79, -3081527206434),(47, 332578453224)],[111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,2204898807161,0,15950409026698,[(103, 13483066516478),(87, -3081527206434),(55, 332578453224)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,516117376571,0,4128939012568,[(119, 11821470014130),(111, 11848523070265),(95, -3595115074173),(63, 388008195428)],[127,255]⟩] (List.replicate 55 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,1744211172794,0,12264907951762,[(55, 3096704259426)],[183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,55429742204,0,443437937632,[(183, 11821470014130),(63, 3612821635997)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨27,1688781430590,0,13510251444720,[(183, 388008195428),(119, 3612821635997)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,0,0,0,[(247, 13510251444720),(191, 443437937632),(127, 4128939012568)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,183,191,247]⟩
def initial : Sparse.Cells := [(28, 172, 483101358476624),(27, 34, -221456664894538),(26, 38, 36442202428210),(25, 10, -75579630472890),(24, 100, -220977271064344),(23, 24, -236464835639856),(22, 24, -333378282059342),(21, 7, -147766035044015),(20, 24, -36443582034342),(19, 7, -58288687231239),(18, 8, -101202379309360),(17, 3, -57237524029352),(16, 28, -107351873048116),(15, 10, -106546673067150),(14, 2, -20839792186878),(13, 9, -133679676218291),(12, 4, -83933287842658),(11, 1, -19414553293810),(10, 9, -32121556996499),(9, 4, -37531019136716),(8, 1, -9468661632800),(7, 5, -70682320293958),(6, 2, -19090763470414),(5, 3, -57902680935800),(4, 1, -17873789690593),(3, 2, -29223452053954),(2, 1, -14385226426887),(1, 1, -14385226426887),(0, 1, -14386491181303)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,25,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩]
def hB003P00000_1 : List Nat := [1,20,21,22,28,29,30,34,35,36,37,41,42,43,49,51,59,72,73,74,75,81,82,83,87,88,89,90,94,95,96]
def hB003P00000_2 : List Nat := [100]
def batchB003 : List Choice := [⟨11,105,(HAppend.hAppend hB003P00000_1 hB003P00000_2)⟩]
def batchB004 : List Choice := [⟨15,17,[8]⟩,⟨21,5,[]⟩,⟨23,4,[]⟩,⟨31,6,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,2,[]⟩,⟨87,0,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R08070

namespace NOTTKernel.R08070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08070

namespace NOTTKernel.R08070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08070

namespace NOTTKernel.R08070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08070

namespace NOTTKernel.R08070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08070

namespace NOTTKernel.R08070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB003P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 11, 2566376149553207575984647754402935643946616373078248607689986999659287891910792302442406086151783909792419918467474260113109844062837137026418939706832257264904229108352052394182217053618960140031335931936732037947441080757123056752147785772819039513665576566418880919160207073810112239760206335716025644196111489626236737300130266617944911502545010728416636765654550167580)] 7 7012610131685705545739)]
theorem rootB003 : Sparse.beginGate view 11 = some sB003P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB003P00000_1 : Sparse.Jobs := [(Sparse.frame 122 [(4503599627370496, 2, 97855365584575950698485391682375857875398363680690088458977870245916)] 1 191),(Sparse.frame 126 [(4503599627370496, 6, 151453917866293318154593025441282318836038128983941668888111429627208026762180652215851782156553233158438297821664610662870680854401690929988987986644274424439759619130685105728002230531107790367938323066908)] 3 801306687),(Sparse.frame 127 [(2251799813685248, 11, 2566376149553207575984647754402935643946616373078248607689986999659287891910792302442406086151783909792419918467474260113109844062837137026418939706832257264904229108352052394182217053618960140031335931936732037947441080757123056752147785772819039513665576566418880919160207073810112239760206335716025644196111489626236737300130266617944911502545010728416636765654550167580)] 4 816375265327)]
theorem passB003P00000_1 : Sparse.Segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 :=
  FilterStep.segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB003P00000_2 : Sparse.Segment view sB003P00000_1 96 hB003P00000_2 [] 105 :=
  FilterStep.segment view sB003P00000_1 96 hB003P00000_2 [] 9 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08070

namespace NOTTKernel.R08070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 11 rootB003 (Sparse.join passB003P00000_1 passB003P00000_2)
end NOTTKernel.R08070

namespace NOTTKernel.R08070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08070

namespace NOTTKernel.R08070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB004))
end NOTTKernel.R08070

namespace NOTTKernel.R08070
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,7,55],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08070
