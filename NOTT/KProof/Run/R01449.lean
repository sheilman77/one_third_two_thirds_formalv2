import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,75],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008532936449,[],[[345214110435000000,0,5,6],[21630328024060000,7,4,5],[201624981581400000,4,5,6],[249554724104000000000,5,3,6],[17677617087670000000,1,7],[352326461616000000000,5,6,7],[10666170560000000,1,0],[10666170560000000,1,1],[10666170560000000,1,2],[10666170560000000,1,3],[10666170560000000,1,4],[10666170560000000,1,5],[10666170560000000,1,6]]⟩
def wire : List Int := (([8,5,-16233514631039,26,0,0,0,1775228028157,0,0,1,1,0,2023716135205,0,1,0,-248488107048,2,1,0,1774161411101,0,1,0,1066617056,3,2,0,2022649518149,0,2,2,-496976214096,1,2133234112,5,2,1,2022649518149,0,1,1,2133234112,7,3,1,2705987690723] ++ ([0,2,5,-2050014517722,3,-2050014517722,9,2,1,1523540069941,0,1,1,1000352130528,11,3,1,2021582901093,0,2,9,-1494128493456,3,3199851168,13,3,1,1522473452885,0,2,9,3199851168,5,1500528195792,15,4,1,2704921073667,0,3,13,-4729790483128,11,-2733352690296,7,4266468224,23,4] ++ [1,4266468223,0,1,7,10806884890000,31,5,1,3199851167,0,2,23,5333085280,15,13508606112500,39,4,1,2704921073668,0,1,7,4266468220,47,5,1,2703854456612,0,2,39,5333085280,15,5333085275,55,5,1,3199851168,0,2,39,13508606112500,23,5333085275,63,6,1,2133234112])) ++ ([0,3,55,6399702336,47,16210327335000,31,6399702330,75,4,1,3434884914132,0,1,11,-2201066947806,79,5,1,4118223086706,0,2,75,-3416690862870,15,-3614368960845,95,6,1,1416501864206,0,2,79,16210327335000,31,-5027670973884,111,6,1,4117156469651,0,2,79,6399702330,47,-8479812078234,127,7] ++ ([1,1415435247151,0,3,111,18912048557500,95,7466319385,63,-9893114091273,203,5,1,2019449666981,0,1,75,7077176235755,207,6,1,2702787839555,0,2,203,-4100029035444,79,8492611482906,223,7,1,1066617055,0,2,207,18912048557500,95,9908046730057,239,7,1,2701721222500,0,2,207,7466319385,111,9908046730057] ++ [255,8,1,0,0,3,239,21613769780000,223,8532936440,127,11323481977208])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255],26,255,-16233514631039,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1775228028157,0,9703061448783,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩] (HAppend.hAppend [⟨1,2023716135205,0,10201104279935,[(0, -248488107048)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩] [⟨2,1774161411101,0,9701994831727,[(0, 1066617056)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,2022649518149,0,10198971045823,[(2, -496976214096),(1, 2133234112)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2022649518149,0,10198971045823,[(1, 2133234112)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2705987690723,0,12248985563545,[(5, -2050014517722),(3, -2050014517722)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1523540069941,0,10218783068805,[(1, 1000352130528)],[9,11,13,15,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2021582901093,0,12212021010469,[(9, -1494128493456),(3, 3199851168)],[11,15,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1522473452885,0,10215583217637,[(9, 3199851168),(5, 1500528195792)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2704921073667,0,14945373700765,[(13, -4729790483128),(11, -2733352690296),(7, 4266468224)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4266468223,0,1442100673545,[(7, 10806884890000)],[23,31,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,3199851167,0,1436767588265,[(23, 5333085280),(15, 13508606112500)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,2704921073668,0,14945373700771,[(7, 4266468220)],[39,47,55,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2703854456612,0,17640695220935,[(39, 5333085280),(15, 5333085275)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,3199851168,0,1436767588271,[(39, 13508606112500),(23, 5333085275)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,2133234112,0,1430367885935,[(55, 6399702336),(47, 16210327335000),(31, 6399702330)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨16,3434884914132,0,21897728694251,[(11, -2201066947806)],[75,79,95,111,127,203,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,4118223086706,0,26126907001497,[(75, -3416690862870),(15, -3614368960845)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,1416501864206,0,9916579666497,[(79, 16210327335000),(31, -5027670973884)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,4117156469651,0,30235530534708,[(79, 6399702330),(47, -8479812078234)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,1415435247151,0,11323481977208,[(111, 18912048557500),(95, 7466319385),(63, -9893114091273)],[127,255]⟩] (List.replicate 75 (default : Site)))) (HAppend.hAppend [⟨21,2019449666981,0,14820552458496,[(75, 7077176235755)],[203,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,2702787839555,0,18920581493940,[(203, -4100029035444),(79, 8492611482906)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,1066617055,0,8532936440,[(207, 18912048557500),(95, 9908046730057)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,2701721222500,0,21613769780000,[(207, 7466319385),(111, 9908046730057)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 21613769780000),(223, 8532936440),(127, 11323481977208)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239]⟩
def initial : Sparse.Cells := [(25, 144, 385746335421577),(24, 36, -539586760460011),(23, 36, 81728186463959),(22, 14, -204501115927747),(21, 3, -35550345266886),(20, 72, -750088690733187),(19, 22, -553167201064908),(18, 22, -196516405474548),(17, 11, -250069409866495),(16, 3, -56781873974151),(15, 28, -139627216929557),(14, 6, -38703141910405),(13, 11, -209890255063469),(12, 3, -55826407384535),(11, 11, -69456215580329),(10, 3, -23418552119195),(9, 8, -154122511616974),(8, 2, -30457792064574),(7, 3, -50178673130733),(6, 1, -15481650607559),(5, 3, -55839206789195),(4, 1, -16479869503975),(3, 2, -33209293732054),(2, 1, -16232448013983),(1, 1, -16482002738087),(0, 1, -16233514631039)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,72,[]⟩]
def batchB001 : List Choice := [⟨7,46,[]⟩,⟨9,16,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩]
def batchB006 : List Choice := [⟨23,42,[1,18,19,33,34]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,5,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB006))⟩
end NOTTKernel.R01449

namespace NOTTKernel.R01449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01449

namespace NOTTKernel.R01449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01449

namespace NOTTKernel.R01449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01449

namespace NOTTKernel.R01449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01449

namespace NOTTKernel.R01449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01449

namespace NOTTKernel.R01449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01449

namespace NOTTKernel.R01449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB006))
end NOTTKernel.R01449

namespace NOTTKernel.R01449
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,75],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01449
