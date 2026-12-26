import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04367
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,13,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012047202680,[],[[107402240512600000,4,3,4],[43368867887090000,7,4,5],[2537099177910000000,1,6],[26869016518860000000,1,7],[1651491037158000000000,5,5,7],[15059003350000000,1,0],[15059003350000000,1,1],[15059003350000000,1,2],[15059003350000000,1,3],[15059003350000000,1,4],[15059003350000000,1,5]]⟩
def wire : List Int := (([8,2,-25451805291155,26,0,0,0,2949646971684,0,0,1,1,0,3026329902443,0,1,0,-76682930759,2,1,1,2948141071349,0,1,0,1505900335,3,2,1,5754248250600,0,2,2,-5612214358502,1,-5455836696314,5,2,1,3024824002108,0,1,1,3011800670,7,3,1,5830931181359] ++ ([0,2,5,-8418321537753,3,-230048792277,9,2,1,1872612765889,0,1,1,2307434273108,11,3,1,4600531114046,0,2,9,-8183755044471,3,3461151409662,13,3,1,1871106865554,0,2,9,4517701005,5,3461151409662,15,4,1,4677214044805,0,3,13,-11224428717004,11,-306731723036,7,4614868546216,23,4] ++ [1,1410438855015,0,1,7,17681969305376,31,5,1,256721718461,0,2,23,5768585682770,15,22102461631720,35,3,1,6786647064658,0,1,3,-3097196442174,39,4,1,6863329995417,0,2,35,-306731723036,7,-4129595256232,43,4,1,5632929928104,0,2,35,4614868546216,11,-4129595256232,47,5,1,5709612858863])) ++ ([0,3,43,-383414653795,39,5768585682770,15,-5161994070290,55,5,1,2442837669073,0,2,39,22102461631720,23,-5161994070290,63,6,1,1289120532519,0,3,55,6922302819324,47,26522953958064,31,-6194392884348,77,4,1,1617396947763,0,1,13,1014839671164,79,5,1,4423504127014,0,2,77,-14030535896255,15,1268549588955] ++ ([95,6,1,3011800670,0,2,79,26522953958064,31,1522259506746,111,6,1,5455902941072,0,2,79,-6194392884348,47,1522259506746,127,7,1,1035410614728,0,3,111,30943446284408,95,-7226791698406,63,1775969424537,183,6,1,1407427054345,0,1,55,6212463688368,191,7,1,253709917791,0,2,183,8076019955878] ++ [63,7247874303096,255,8,1,0,0,2,191,2029679342328,127,8283284917824])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,183,191,255],26,255,-25451805291155,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2949646971684,0,15692054684234,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,183,191,255]⟩] (HAppend.hAppend [⟨1,3026329902443,0,15768737614993,[(0, -76682930759)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,183,191,255]⟩] [⟨2,2948141071349,0,20187044563531,[(0, 1505900335)],[2,3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,183,191,255]⟩])) (HAppend.hAppend [⟨3,5754248250600,0,25799258922033,[(2, -5612214358502),(1, -5455836696314)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3024824002108,0,16917937050542,[(1, 3011800670)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5830931181359,0,26029307714310,[(5, -8418321537753),(3, -230048792277)],[7,15,23,31,39,47,55,63,79,95,111,127,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1872612765889,0,13461303341885,[(1, 2307434273108)],[9,11,13,15,31,43,47,63,77,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4600531114046,0,24374482634848,[(9, -8183755044471),(3, 3461151409662)],[11,15,31,43,47,63,79,95,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1871106865554,0,13456785640880,[(9, 4517701005),(5, 3461151409662)],[13,15,31,47,63,77,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4677214044805,0,24681214357884,[(13, -11224428717004),(11, -306731723036),(7, 4614868546216)],[15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1410438855015,0,8347338408934,[(7, 17681969305376)],[23,31,55,63,95,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,256721718461,0,2578752726164,[(23, 5768585682770),(15, 22102461631720)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,6786647064658,0,37995586373432,[(3, -3097196442174)],[35,39,43,47,55,63,111,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,6863329995417,0,38302318096468,[(35, -306731723036),(7, -4129595256232)],[39,47,55,63,111,127,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,5632929928104,0,35417092949693,[(35, 4614868546216),(11, -4129595256232)],[43,47,63,111,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,5709612858863,0,35800507603488,[(43, -383414653795),(39, 5768585682770),(15, -5161994070290)],[47,63,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2442837669073,0,16199856464748,[(39, 22102461631720),(23, -5161994070290)],[55,63,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1289120532519,0,9277553645424,[(55, 6922302819324),(47, 26522953958064),(31, -6194392884348)],[63,127,191,255]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend [⟨18,1617396947763,0,13548911281227,[(13, 1014839671164)],[77,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,4423504127014,0,27579447177482,[(77, -14030535896255),(15, 1268549588955)],[79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,3011800670,0,1056493219418,[(79, 26522953958064),(31, 1522259506746)],[95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,5455902941072,0,39226731202232,[(79, -6194392884348),(47, 1522259506746)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,1035410614728,0,8283284917824,[(111, 30943446284408),(95, -7226791698406),(63, 1775969424537)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) (HAppend.hAppend [⟨23,1407427054345,0,10105699298206,[(55, 6212463688368)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,253709917791,0,2029679342328,[(183, 8076019955878),(63, 7247874303096)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(191, 2029679342328),(127, 8283284917824)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,183,191]⟩
def initial : Sparse.Cells := [(25, 131, 142630812131677),(24, 45, -79857028420274),(23, 8, -76373005818066),(22, 86, -581210232785673),(21, 28, -921271826737764),(20, 21, -104039613588892),(19, 10, -298949244274380),(18, 2, -43251181917055),(17, 37, -336263531463784),(16, 8, -126072715325010),(15, 18, -587779324741332),(14, 5, -157929625069665),(13, 5, -177694214977767),(12, 2, -68241231551898),(11, 11, -87064763469358),(10, 3, -43404826294973),(9, 8, -237785387276455),(8, 2, -45280861259383),(7, 3, -86529344841503),(6, 1, -23221053948806),(5, 3, -96450734211101),(4, 1, -25525476421244),(3, 2, -62046838667550),(2, 1, -25450299390820),(1, 1, -25528488221914),(0, 1, -25451805291155)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,14,[]⟩,⟨3,13,[]⟩,⟨5,19,[]⟩,⟨7,11,[]⟩,⟨9,15,[]⟩,⟨11,7,[]⟩,⟨13,10,[]⟩]
def batchB007 : List Choice := [⟨15,6,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R04367

namespace NOTTKernel.R04367
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04367

namespace NOTTKernel.R04367
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04367

namespace NOTTKernel.R04367
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04367

namespace NOTTKernel.R04367
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04367

namespace NOTTKernel.R04367
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04367

namespace NOTTKernel.R04367
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R04367

namespace NOTTKernel.R04367
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,13,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04367
