import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10621
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,31,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005492159199,[],[[117619915611000000,4,5,6],[28843732629690000,7,6,7],[29313967630640000,7,7,8],[300803081785700000,6,8],[6102399110000000,1,0],[6102399110000000,1,1],[6102399110000000,1,2],[6102399110000000,1,3],[6102399110000000,1,4],[6102399110000000,1,5],[6102399110000000,1,6],[6102399110000000,1,7],[6102399110000000,1,8]]⟩
def wire : List Int := (([9,7,-29261646296725,28,0,0,0,3013522977052,0,0,1,1,0,3012912737141,0,1,0,610239911,2,1,0,3012912737141,0,1,0,610239911,3,2,1,4020648028751,0,2,2,-2015470583220,1,-2015470583220,5,2,1,3012302497230,0,1,1,1220479822,7,3,1,4020037788840] ++ ([0,2,5,-3023205874830,3,1830719733,15,4,1,4105054847494,0,1,7,-340068234616,31,5,1,4906982880659,0,1,15,-4009640165825,47,5,1,2842618152909,0,1,15,6312183472925,63,6,1,3644546186074,0,2,47,-4811568198990,31,7574620167510,95,6,1,2395660260814,0,1,31,15067935719070] ++ [127,7,1,1133223566229,0,2,95,8837056862095,63,17579258338915,159,6,1,4130750475194,0,1,31,4657394432790,191,7,1,2868313780609,0,2,159,8837056862095,63,5433626838255,223,7,1,1619427855349,0,2,159,17579258338915,95,5433626838255,255,8,1,356991160764,0,3,223,10099493556680,191,20090580958760])) ++ ([127,6209859243720,259,3,1,3663656867987,0,1,3,1070973482292,263,4,1,3663046628076,0,2,259,2440959644,7,1427964643056,271,5,1,3748063686730,0,2,263,-425085293270,15,1784955803820,287,6,1,4549991719895,0,2,271,-4811568198990,31,2141946964584,303,6,1,2485626992145,0,2,271,7574620167510] ++ ([47,2141946964584,319,7,1,3287555025310,0,3,303,-5613496232155,287,8837056862095,63,2498938125348,351,7,1,2038669100050,0,2,287,17579258338915,95,2498938125348,383,8,1,776232405465,0,3,351,10099493556680,319,20090580958760,127,2855929286112,415,7,1,3773759314430,0,2,287,5433626838255,159,2498938125348,447,8] ++ [1,2511322619845,0,3,415,10099493556680,319,6209859243720,191,2855929286112,479,8,1,1262436694585,0,3,415,20090580958760,351,6209859243720,223,2855929286112,511,9,1,0,0,4,479,11361930251265,447,22601903578605,383,6986091649185,255,3212920446876])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,259,263,271,287,303,319,351,383,415,447,479,511],28,511,-29261646296725,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3013522977052,0,25141209913733,[],[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,259,263,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3012912737141,0,25140599673822,[(0, 610239911)],[1,3,5,7,15,31,47,63,95,127,159,191,223,255,259,263,271,287,303,319,351,383,415,447,479,511]⟩] [⟨2,3012912737141,0,26148945205343,[(0, 610239911)],[2,3,7,15,31,47,63,95,127,159,191,223,255,259,263,271,287,303,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,4020648028751,0,28164415788563,[(2, -2015470583220),(1, -2015470583220)],[3,7,15,31,47,63,95,127,159,191,223,255,259,263,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3012302497230,0,25139379194000,[(1, 1220479822)],[5,7,15,31,47,63,95,127,159,191,223,255,263,271,287,303,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4020037788840,0,28162585068830,[(5, -3023205874830),(3, 1830719733)],[7,15,31,47,63,95,127,159,191,223,255,263,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,4105054847494,0,28502653303446,[(7, -340068234616)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,4906982880659,0,33327772271761,[(15, -4009640165825)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2842618152909,0,22190469830521,[(15, 6312183472925)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,3644546186074,0,27002038029511,[(47, -4811568198990),(31, 7574620167510)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,2395660260814,0,18259836552691,[(31, 15067935719070)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,1133223566229,0,9422779690596,[(95, 8837056862095),(63, 17579258338915)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,4130750475194,0,30891672342471,[(31, 4657394432790)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,2868313780609,0,23303501405636,[(159, 8837056862095),(63, 5433626838255)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,1619427855349,0,13312414003556,[(159, 17579258338915),(95, 5433626838255)],[223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨15,356991160764,0,3212920446876,[(223, 10099493556680),(191, 20090580958760),(127, 6209859243720)],[255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨16,3663656867987,0,28615152209674,[(3, 1070973482292)],[259,263,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,3663046628076,0,28612711250030,[(259, 2440959644),(7, 1427964643056)],[263,271,287,303,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,3748063686730,0,29037796543300,[(263, -425085293270),(15, 1784955803820)],[271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,4549991719895,0,34664843544780,[(271, -4811568198990),(31, 2141946964584)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,2485626992145,0,21463176375790,[(271, 7574620167510),(47, 2141946964584)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,3287555025310,0,27076672607945,[(303, -5613496232155),(287, 8837056862095),(63, 2498938125348)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,2038669100050,0,17085585205865,[(287, 17579258338915),(95, 2498938125348)],[351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,776232405465,0,6986091649185,[(351, 10099493556680),(319, 20090580958760),(127, 2855929286112)],[383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,3773759314430,0,31452511210025,[(287, 5433626838255),(159, 2498938125348)],[415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,2511322619845,0,22601903578605,[(415, 10099493556680),(319, 6209859243720),(191, 2855929286112)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,1262436694585,0,11361930251265,[(415, 20090580958760),(351, 6209859243720),(223, 2855929286112)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,0,0,0,[(479, 11361930251265),(447, 22601903578605),(383, 6986091649185),(255, 3212920446876)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,159,191,223,255,259,263,271,287,303,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(27, 160, 76433611795264),(26, 34, -357710261285026),(25, 51, -1043553635794679),(24, 14, -410168609601057),(23, 51, -385954444544659),(22, 14, -245335039234957),(21, 28, -763052604641064),(20, 11, -253471026154279),(19, 11, -383526004002529),(18, 8, -243577800810614),(17, 5, -150954663759452),(16, 2, -60411066315484),(15, 24, -108751522465696),(14, 6, -87548351000404),(13, 9, -211304753745246),(12, 3, -93909315195377),(11, 9, -107199340882446),(10, 3, -62677691336537),(9, 6, -176508370165684),(8, 3, -76916027577497),(7, 3, -107881498493747),(6, 3, -95852577996272),(5, 3, -94832373292424),(4, 1, -29259815576992),(3, 2, -62553013280068),(2, 1, -29261036056814),(1, 1, -29261036056814),(0, 1, -29261646296725)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,3,[]⟩,⟨63,2,[]⟩,⟨95,6,[4,5]⟩,⟨127,4,[2,3]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,3,[2]⟩,⟨255,3,[1,2]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10621

namespace NOTTKernel.R10621
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10621

namespace NOTTKernel.R10621
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10621

namespace NOTTKernel.R10621
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10621

namespace NOTTKernel.R10621
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10621

namespace NOTTKernel.R10621
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10621

namespace NOTTKernel.R10621
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,31,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10621
