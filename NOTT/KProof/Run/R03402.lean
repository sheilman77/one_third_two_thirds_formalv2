import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,2,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10058244205745,[],[[44587591421000000,4,4,5],[46961822960700000,7,5,6],[24581512597650000000,1,7],[2245311562023000000000,5,6,7],[161759493651000,13,3,5,6],[72805257180000000,1,0],[72805257180000000,1,1],[72805257180000000,1,2],[72805257180000000,1,3],[72805257180000000,1,4],[72805257180000000,1,5],[72805257180000000,1,6]]⟩
def wire : List Int := (([8,2,-21322789846390,30,0,0,0,2509114939788,0,0,1,1,0,2501834414070,0,1,0,7280525718,2,1,1,5914382085782,0,1,0,-3405267145994,3,2,1,5907101560064,0,2,2,14561051436,1,-6810534291988,5,2,1,2527013654907,0,1,1,-50358481674,7,3,1,5964740567456] ++ ([0,2,5,-10313180737647,3,-172917022176,9,2,1,2332794394701,0,1,1,338080038738,11,3,1,5738061540695,0,2,9,-10215801437982,3,507120058107,13,3,1,2357973635538,0,2,9,-75537722511,5,507120058107,15,4,1,5795700548087,0,3,13,-13750907650196,11,-230556029568,7,676160077476,21,3] ++ [1,2041397448425,0,1,5,1456848619446,23,4,1,5479124360974,0,2,21,-13750907650196,7,1942464825928,29,4,1,1872357429056,0,2,21,676160077476,13,1942464825928,31,5,1,5310084341605,0,3,29,-17188634562745,23,845200096845,15,2428081032410,39,4,1,669217277287,0,1,7,21182093160676,47,5])) ++ (([1,500177257918,0,2,39,845200096845,15,26477616450845,55,5,1,183601070805,0,2,39,2428081032410,23,26477616450845,63,6,1,14561051436,0,3,55,1014240116214,47,2913697238892,31,31773139741014,66,2,1,6112660732088,0,1,2,-396557292612,67,3,1,6105380206370,0,2,66,21841577154,3,-594835938918] ++ [71,4,1,6163019213762,0,2,67,-230556029568,7,-793114585224,75,4,1,5936340187001,0,2,67,676160077476,11,-793114585224,79,5,1,5993979194393,0,3,75,-288195036960,71,845200096845,15,-991393231530,87,5,1,5677403007280,0,2,71,2428081032410,23,-991393231530,95,6,1,5508362987911,0,3]) ++ ([87,1014240116214,79,2913697238892,31,-1189671877836,103,5,1,867495923593,0,2,71,26477616450845,39,-991393231530,111,6,1,698455904224,0,3,103,1014240116214,79,31773139741014,47,-1189671877836,119,6,1,381879717111,0,3,103,2913697238892,87,31773139741014,55,-1189671877836,127,7,1,212839697742,0,4,119,1183280135583] ++ [111,3399313445374,95,37068663031183,63,-1387950524142,255,8,1,0,0,1,127,1702717581936])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,255],30,255,-21322789846390,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2509114939788,0,14582922673491,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend [⟨1,2501834414070,0,14575642147773,[(0, 7280525718)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,255]⟩] [⟨2,5914382085782,0,24780825396354,[(0, -3405267145994)],[2,3,7,11,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,255]⟩])) (HAppend.hAppend [⟨3,5907101560064,0,24766264344918,[(2, 14561051436),(1, -6810534291988)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2527013654907,0,14626000629447,[(1, -50358481674)],[5,7,13,15,21,23,29,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5964740567456,0,24939181367094,[(5, -10313180737647),(3, -172917022176)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,2332794394701,0,15879635374824,[(1, 338080038738)],[9,11,13,15,29,31,47,63,75,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,5738061540695,0,29475524717963,[(9, -10215801437982),(3, 507120058107)],[11,15,31,47,63,75,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2357973635538,0,15955173097335,[(9, -75537722511),(5, 507120058107)],[13,15,29,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,5795700548087,0,29706080747531,[(13, -13750907650196),(11, -230556029568),(7, 676160077476)],[15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,2041397448425,0,14055715974657,[(5, 1456848619446)],[21,23,29,31,55,63,87,95,119,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,5479124360974,0,27806623624853,[(21, -13750907650196),(7, 1942464825928)],[23,31,55,63,87,95,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨12,1872357429056,0,14899272236063,[(21, 676160077476),(13, 1942464825928)],[29,31,63,95,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,5310084341605,0,32087906798808,[(29, -17188634562745),(23, 845200096845),(15, 2428081032410)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,669217277287,0,3757088206418,[(7, 21182093160676)],[39,47,55,63,103,111,119,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,500177257918,0,3228464296686,[(39, 845200096845),(15, 26477616450845)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,183601070805,0,1329007174008,[(39, 2428081032410),(23, 26477616450845)],[55,63,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,14561051436,0,314767057794,[(55, 1014240116214),(47, 2913697238892),(31, 31773139741014)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨18,6112660732088,0,32068596954842,[(2, -396557292612)],[66,67,71,75,79,87,95,103,111,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨19,6105380206370,0,32046755377688,[(66, 21841577154),(3, -594835938918)],[67,71,75,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,6163019213762,0,32277311407256,[(67, -230556029568),(7, -793114585224)],[71,79,87,95,103,111,119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,5936340187001,0,36586975731364,[(67, 676160077476),(11, -793114585224)],[75,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,5993979194393,0,36875170768324,[(75, -288195036960),(71, 845200096845),(15, -991393231530)],[79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,5677403007280,0,34659137458533,[(71, 2428081032410),(23, -991393231530)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,5508362987911,0,38771380613119,[(87, 1014240116214),(79, 2913697238892),(31, -1189671877836)],[95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,867495923593,0,5799694956411,[(71, 26477616450845),(39, -991393231530)],[103,111,119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,698455904224,0,5102031027310,[(103, 1014240116214),(79, 31773139741014),(47, -1189671877836)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,381879717111,0,2885997717519,[(103, 2913697238892),(87, 31773139741014),(55, -1189671877836)],[119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,212839697742,0,1702717581936,[(119, 1183280135583),(111, 3399313445374),(95, 37068663031183),(63, -1387950524142)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨29,0,0,0,[(127, 1702717581936)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127]⟩
def initial : Sparse.Cells := [(29, 144, 827283919411473),(28, 144, 582092587612689),(27, 26, 13151080053136),(26, 40, -14028339151295),(25, 9, -32494041767060),(24, 45, -1223384497146807),(23, 10, -269161459346540),(22, 20, -570117581635000),(21, 6, -162501377819840),(20, 6, -167067418121615),(19, 3, -79131984139286),(18, 1, -25124614284996),(17, 33, 17329053410988),(16, 7, -20820388248580),(15, 11, -42921280959245),(14, 3, -21318142655925),(13, 15, -434676723937707),(12, 3, -57259644202252),(11, 4, -112696954493265),(10, 1, -19909019182900),(9, 8, -235959670200615),(8, 2, -41911714748684),(7, 3, -83018530157310),(6, 1, -20977429281934),(5, 3, -84864422137953),(4, 1, -21365867802346),(3, 2, -52839539553608),(2, 1, -24728056992384),(1, 1, -21315509320672),(0, 1, -21322789846390)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,2,[]⟩,⟨9,3,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,0,[]⟩,⟨29,1,[]⟩,⟨31,0,[]⟩,⟨39,13,[]⟩,⟨47,1,[]⟩,⟨55,3,[]⟩,⟨63,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03402

namespace NOTTKernel.R03402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03402

namespace NOTTKernel.R03402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03402

namespace NOTTKernel.R03402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03402

namespace NOTTKernel.R03402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03402

namespace NOTTKernel.R03402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03402

namespace NOTTKernel.R03402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,2,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03402
