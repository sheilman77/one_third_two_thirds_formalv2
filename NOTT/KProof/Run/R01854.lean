import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,2,51],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043378185333,[],[[47384382107700000,4,3,4],[40000000000000000,7,4,5],[20061968836190000000,1,6],[2000000000000000000000,5,5,6],[1526156178923000,13,2,4,5],[61968836190000000,1,0],[61968836190000000,1,1],[61968836190000000,1,2],[61968836190000000,1,3],[61968836190000000,1,4],[61968836190000000,1,5]]⟩
def wire : List Int := (([7,2,-13353036499654,29,0,0,0,2043378185331,0,0,1,1,0,2071677131887,0,1,0,-28298946556,2,1,1,5065877131887,0,1,0,-3022498946556,3,2,1,5094176078443,0,2,2,-56597893112,1,-6044997893112,5,2,1,539324069345,0,1,1,3064706125084,7,3,1,3561823015901] ++ ([0,2,5,-9067496839668,3,4597059187626,9,2,1,1557140597017,0,1,1,1029073069740,11,3,1,4579639543573,0,2,9,-9067496839668,3,1543609604610,13,3,1,24787534475,0,2,9,4597059187626,5,1543609604610,15,4,1,3047286481031,0,3,13,-12089995786224,11,6129412250168,7,2058146139480,18,2] ++ [1,2030984418094,0,1,2,6069785427586,19,3,1,2059283364650,0,2,18,-84896839668,3,9104678141379,23,4,1,526930302108,0,2,19,6129412250168,7,12139570855172,27,4,1,1544746829780,0,2,19,2058146139480,11,12139570855172,31,5,1,12393767238,0,3,27,7661765312710,23,2572682674350,15,15174463568965])) ++ (([34,2,1,5059680248268,0,1,2,12393767238,35,3,1,5087979194824,0,2,34,-84896839668,3,18590650857,39,4,1,3555626132282,0,2,35,6129412250168,7,24787534476,43,4,1,4573442659954,0,2,35,2058146139480,11,24787534476,47,5,1,3041089597412,0,3,43,7661765312710,39,2572682674350] ++ [15,30984418095,50,3,1,2024787534475,0,2,34,9104678141379,18,18590650857,51,4,1,2053086481031,0,3,50,-113195786224,35,12139570855172,19,24787534476,55,5,1,520733418489,0,3,51,7661765312710,39,15174463568965,23,30984418095,59,5,1,1538549946161,0,3,51,2572682674350,43,15174463568965,27,30984418095]) ++ ([63,6,1,6196883619,0,4,59,9194118375252,55,3087219209220,47,18209356282758,31,37181301714,115,5,1,2046889597412,0,1,51,30984418095,119,6,1,514536534870,0,2,115,9194118375252,55,37181301714,123,6,1,1532353062542,0,2,115,3087219209220,59,37181301714,127,7,1,0,0,3] ++ [123,10726471437794,119,3601755744090,63,43378185333])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,115,119,123,127],29,127,-13353036499654,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2043378185331,0,7745044052926,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,115,119,123,127]⟩] (HAppend.hAppend [⟨1,2071677131887,0,7773342999482,[(0, -28298946556)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127]⟩] [⟨2,5065877131887,0,14767542999483,[(0, -3022498946556)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,115,119,123,127]⟩])) (HAppend.hAppend [⟨3,5094176078443,0,17887332552944,[(2, -56597893112),(1, -6044997893112)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,539324069345,0,4708636874398,[(1, 3064706125084)],[5,7,13,15,23,31,39,47,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3561823015901,0,14792813016569,[(5, -9067496839668),(3, 4597059187626)],[7,15,23,31,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1557140597017,0,7762086457414,[(1, 1029073069740)],[9,11,13,15,27,31,43,47,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4579639543573,0,19881895654929,[(9, -9067496839668),(3, 1543609604610)],[11,15,27,31,43,47,59,63,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,24787534475,0,3165027269788,[(9, 4597059187626),(5, 1543609604610)],[13,15,31,47,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3047286481031,0,15255023056012,[(13, -12089995786224),(11, 6129412250168),(7, 2058146139480)],[15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,2030984418094,0,8697757571897,[(2, 6069785427586)],[18,19,23,27,31,50,51,55,59,63,115,119,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨11,2059283364650,0,8782654411565,[(18, -84896839668),(3, 9104678141379)],[19,23,27,31,51,55,59,63,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,526930302108,0,2653242161397,[(19, 6129412250168),(7, 12139570855172)],[23,31,55,63,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1544746829780,0,7742324799757,[(19, 2058146139480),(11, 12139570855172)],[27,31,59,63,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,12393767238,0,80559487047,[(27, 7661765312710),(23, 2572682674350),(15, 15174463568965)],[31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨15,5059680248268,0,19783845062418,[(2, 12393767238)],[34,35,39,43,47,50,51,55,59,63,115,119,123,127]⟩] [⟨16,5087979194824,0,22931933562435,[(34, -84896839668),(3, 18590650857)],[35,39,43,47,51,55,59,63,115,119,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,3555626132282,0,18305060963518,[(35, 6129412250168),(7, 24787534476)],[39,47,55,63,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4573442659954,0,24411960129550,[(35, 2058146139480),(11, 24787534476)],[43,47,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,3041089597412,0,18252734468091,[(43, 7661765312710),(39, 2572682674350),(15, 30984418095)],[47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨20,2024787534475,0,10679166921039,[(34, 9104678141379),(18, 18590650857)],[50,51,55,59,63,115,119,123,127]⟩]) (HAppend.hAppend [⟨21,2053086481031,0,10792362707263,[(50, -113195786224),(35, 12139570855172),(19, 24787534476)],[51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨22,520733418489,0,3130597394553,[(51, 7661765312710),(39, 15174463568965),(23, 30984418095)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,1538549946161,0,9237496560585,[(51, 2572682674350),(43, 15174463568965),(27, 30984418095)],[59,63,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨24,6196883619,0,43378185333,[(59, 9194118375252),(55, 3087219209220),(47, 18209356282758),(31, 37181301714)],[63,127]⟩] (List.replicate 51 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,2046889597412,0,12795874119342,[(51, 30984418095)],[115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,514536534870,0,3601755744090,[(115, 9194118375252),(55, 37181301714)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,1532353062542,0,10726471437794,[(115, 3087219209220),(59, 37181301714)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,0,0,0,[(123, 10726471437794),(119, 3601755744090),(63, 43378185333)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,115,119,123]⟩
def initial : Sparse.Cells := [(28, 136, 569335666517184),(27, 28, -125521779062312),(26, 28, 4758736479704),(25, 8, -61340145113852),(24, 80, 285438093180400),(23, 20, -89623013656500),(22, 20, -8197691442740),(21, 8, -61588020458612),(20, 2, -17545622905360),(19, 20, -234797185756580),(18, 6, -100211529559264),(17, 6, -79855199005824),(16, 3, -52269323895570),(15, 1, -16363141678972),(14, 20, 7498480657340),(13, 6, -39637612955784),(12, 6, -19281282402344),(11, 3, -28039757254178),(10, 1, -10305750018624),(9, 8, -116385020458612),(8, 2, -16528222905360),(7, 3, -54191006685562),(6, 1, -12352262376470),(5, 3, -46048474464186),(4, 1, -10316629321126),(3, 2, -35858466678644),(2, 1, -16375535446210),(1, 1, -13381335446210),(0, 1, -13353036499654)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,1,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01854

namespace NOTTKernel.R01854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01854

namespace NOTTKernel.R01854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01854

namespace NOTTKernel.R01854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01854

namespace NOTTKernel.R01854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01854

namespace NOTTKernel.R01854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01854

namespace NOTTKernel.R01854
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,2,51],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01854
