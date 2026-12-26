import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,7,103],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039630667400,[],[[172380958874700000,4,3,4],[29614968021600000,7,4,5],[275873013708400000,4,5,6],[17287634221720000000,1,7],[832153883262000000000,5,6,7],[49538334250000000,1,0],[49538334250000000,1,1],[49538334250000000,1,2],[49538334250000000,1,3],[49538334250000000,1,4],[49538334250000000,1,5],[49538334250000000,1,6]]⟩
def wire : List Int := (([8,7,-13637211112661,29,0,0,0,1763440256143,0,0,1,1,0,1758486422718,0,1,0,4953833425,2,1,0,1758486422718,0,1,0,4953833425,3,2,1,1879025927354,0,2,2,-241079009272,1,-241079009272,5,2,1,2815941511511,0,1,1,-2114910177586,7,3,1,3969470453389] ++ ([0,2,5,-3460586825634,3,-6271333578105,11,3,1,24769167122,0,1,3,5562770280696,15,4,1,2115213693157,0,2,11,-8361778104140,7,7417027040928,21,3,1,711727096436,0,1,5,6312643245225,23,4,1,1865256038314,0,2,21,-4614115767512,7,8416857660300,31,5,1,10999278082,0,2] ++ [23,9271283801160,15,10521072075375,37,3,1,2812918789183,0,1,5,9068166984,39,4,1,3966447731061,0,2,37,-4614115767512,7,12090889312,47,5,1,2112190970829,0,2,39,9271283801160,15,15113611640,53,4,1,708704374108,0,2,37,8416857660300,21,12090889312,55,5,1,1862233315986,0,3])) ++ (([53,-5767644709390,39,10521072075375,23,15113611640,63,6,1,7976555754,0,3,55,11125540561392,47,12625286490450,31,18136333968,71,4,1,4858103436545,0,1,7,-3554531932624,79,5,1,3003846676313,0,2,71,9271283801160,15,-4443164915780,87,5,1,2753889021470,0,2,71,10521072075375,23,-4443164915780,95,6] ++ [1,899632261238,0,3,87,11125540561392,79,12625286490450,31,-5331797898936,103,5,1,4855080714217,0,2,71,15113611640,39,-4443164915780,111,6,1,3000823953985,0,3,103,11125540561392,79,18136333968,47,-5331797898936,119,6,1,2750866299142,0,3,103,12625286490450,87,18136333968,55,-5331797898936,127,7,1,896609538910]) ++ ([0,4,119,12979797321624,111,14729500905525,95,21159056296,63,-6220430882092,231,6,1,3958471175307,0,1,103,5379657233460,239,7,1,2104214415075,0,2,231,12979797321624,111,6276266772370,247,7,1,1854256760232,0,2,231,14729500905525,119,6276266772370,255,8,1,0,0,3,247,14834054081856,239,16833715320600] ++ [127,7172876311280])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,231,239,247,255],29,255,-13637211112661,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1763440256143,0,8456520839240,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend [⟨1,1758486422718,0,8451567005815,[(0, 4953833425)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] [⟨2,1758486422718,0,8451567005815,[(0, 4953833425)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend [⟨3,1879025927354,0,8692646015087,[(2, -241079009272),(1, -241079009272)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2815941511511,0,11940393042029,[(1, -2114910177586)],[5,7,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3969470453389,0,18658723224616,[(5, -3460586825634),(3, -6271333578105)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,24769167122,0,3129875734391,[(3, 5562770280696)],[11,15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,2115213693157,0,11491653838531,[(11, -8361778104140),(7, 7417027040928)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,711727096436,0,5627749796804,[(5, 6312643245225)],[21,23,31,53,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1865256038314,0,10241865564316,[(21, -4614115767512),(7, 8416857660300)],[23,31,55,63,87,95,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,10999278082,0,970581763156,[(23, 9271283801160),(15, 10521072075375)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,2812918789183,0,14727198941490,[(5, 9068166984)],[37,39,47,53,55,63,103,111,119,127,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,3966447731061,0,22599058065955,[(37, -4614115767512),(7, 12090889312)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,2112190970829,0,13577731919638,[(39, 9271283801160),(15, 15113611640)],[47,63,111,127,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,708704374108,0,6310341281190,[(37, 8416857660300),(21, 12090889312)],[53,55,63,119,127,247,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1862233315986,0,12077985990580,[(53, -5767644709390),(39, 10521072075375),(23, 15113611640)],[55,63,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,7976555754,0,952445429188,[(55, 11125540561392),(47, 12625286490450),(31, 18136333968)],[63,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,4858103436545,0,28840648004343,[(7, -3554531932624)],[71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3003846676313,0,19819321858026,[(71, 9271283801160),(15, -4443164915780)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,2753889021470,0,18319575928968,[(71, 10521072075375),(23, -4443164915780)],[87,95,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,899632261238,0,7194035367576,[(87, 11125540561392),(79, 12625286490450),(31, -5331797898936)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,4855080714217,0,32777960123354,[(71, 15113611640),(39, -4443164915780)],[103,111,119,127,231,239,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,3000823953985,0,21902377216805,[(103, 11125540561392),(79, 18136333968),(47, -5331797898936)],[111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,2750866299142,0,20152673632904,[(103, 12625286490450),(87, 18136333968),(55, -5331797898936)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,896609538910,0,7172876311280,[(119, 12979797321624),(111, 14729500905525),(95, 21159056296),(63, -6220430882092)],[127,255]⟩] (List.replicate 103 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,3958471175307,0,29563554987381,[(103, 5379657233460)],[231,239,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,2104214415075,0,16833715320600,[(231, 12979797321624),(111, 6276266772370)],[239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1854256760232,0,14834054081856,[(231, 14729500905525),(119, 6276266772370)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,0,0,0,[(247, 14834054081856),(239, 16833715320600),(127, 7172876311280)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,231,239,247]⟩
def initial : Sparse.Cells := [(28, 162, 780767602630477),(27, 31, -227729313108329),(26, 31, -274614210525002),(25, 7, -130043444412630),(24, 100, -415877356340328),(23, 24, -351422777571254),(22, 24, -386059749900620),(21, 7, -167701045046850),(20, 24, -138119130156474),(19, 7, -104665294264440),(18, 8, -135153364105776),(17, 3, -70160689813554),(16, 28, -31634608816084),(15, 10, -114242419041530),(14, 2, -16743674951823),(13, 9, -113243034259058),(12, 4, -79813036405096),(11, 1, -15738099289838),(10, 9, -29195366549178),(9, 4, -48295161013891),(8, 1, -9434524211597),(7, 5, -70590701116802),(6, 2, -16621132015624),(5, 3, -59497094015682),(4, 1, -15747167456822),(3, 2, -27746672577016),(2, 1, -13632257279236),(1, 1, -13632257279236),(0, 1, -13637211112661)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,10,[]⟩,⟨5,10,[]⟩,⟨7,6,[]⟩,⟨11,12,[]⟩,⟨15,4,[]⟩,⟨21,8,[]⟩,⟨23,4,[]⟩,⟨31,4,[]⟩,⟨37,2,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,1,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08076

namespace NOTTKernel.R08076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08076

namespace NOTTKernel.R08076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08076

namespace NOTTKernel.R08076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08076

namespace NOTTKernel.R08076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08076

namespace NOTTKernel.R08076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08076

namespace NOTTKernel.R08076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,7,103],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08076
