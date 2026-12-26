import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,2,35],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10094497798332,[],[[32036061887850000,7,4,5],[2500000000000000000000,5,5,6],[1013698543389000,12,2,5],[782695267826000,12,3,5],[125000000000000000000,25,6,20,157],[134996854760000000,1,0],[134996854760000000,1,1],[134996854760000000,1,2],[134996854760000000,1,3],[134996854760000000,1,4],[134996854760000000,1,5],[134996854760000000,1,6]]⟩
def wire : List Int := (([7,4,-15709966519980,31,0,0,0,2594497798331,0,0,1,1,1,2580998112855,0,1,0,13499685476,2,1,1,5877254431078,0,1,0,-3282756632747,3,2,1,5863754745602,0,2,2,26999370952,1,-6565513265494,5,2,1,1553799883990,0,1,1,2054396457730,7,3,1,4836556516737] ++ ([0,2,5,-9848269898241,3,3081594686595,9,2,1,1784803159553,0,1,1,1592389906604,11,3,1,5067559792300,0,2,9,-9848269898241,3,2388584859906,13,3,1,757604930688,0,2,9,3081594686595,5,2388584859906,15,4,1,4040361563435,0,3,13,-13131026530988,11,4108792915460,7,3184779813208,19,3] ++ [1,1850392553119,0,1,3,12040086577449,23,4,1,823194324254,0,2,19,4108792915460,7,16053448769932,27,4,1,1054197599817,0,2,19,3184779813208,11,16053448769932,31,5,1,26999370952,0,3,27,5135991144325,23,3980974766510,15,20066810962415,34,2,1,5863754745602,0,1,2,26999370952,35,3])) ++ (([1,5850255060126,0,2,34,40499056428,3,40499056428,39,4,1,4823056831261,0,2,35,4108792915460,7,53998741904,43,4,1,5054060106824,0,2,35,3184779813208,11,53998741904,47,5,1,4026861877959,0,3,43,5135991144325,39,3980974766510,15,67498427380,51,4,1,1836892867643,0,2,35,16053448769932] ++ [19,53998741904,55,5,1,809694638778,0,3,51,5135991144325,39,20066810962415,23,67498427380,59,5,1,1040697914341,0,3,51,3980974766510,43,20066810962415,27,67498427380,63,6,1,13499685476,0,4,59,6163189373190,55,4777169719812,47,24080173154898,31,80998112856,99,4,1,5836755374650,0,1,35,53998741904]) ++ ([103,5,1,4809557145785,0,2,99,5135991144325,39,67498427380,107,5,1,5040560421348,0,2,99,3980974766510,43,67498427380,111,6,1,4013362192483,0,3,107,6163189373190,103,4777169719812,47,80998112856,115,5,1,1823393182167,0,2,99,20066810962415,51,67498427380,119,6,1,796194953302,0,3] ++ [115,6163189373190,103,24080173154898,55,80998112856,123,6,1,1027198228865,0,3,115,4777169719812,107,24080173154898,59,80998112856,127,7,1,0,0,4,123,7190387602055,119,5573364673114,111,28093535347381,63,94497798332])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127],31,127,-15709966519980,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2594497798331,0,11567761345727,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] (HAppend.hAppend [⟨1,2580998112855,0,11554261660251,[(0, 13499685476)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] [⟨2,5877254431078,0,20332349541559,[(0, -3282756632747)],[2,3,7,11,15,19,23,27,31,34,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5863754745602,0,20305350170607,[(2, 26999370952),(1, -6565513265494)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1553799883990,0,9499865202521,[(1, 2054396457730)],[5,7,13,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4836556516737,0,20209919447630,[(5, -9848269898241),(3, 3081594686595)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1784803159553,0,10192875029210,[(1, 1592389906604)],[9,11,13,15,27,31,43,47,59,63,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5067559792300,0,21364935825445,[(9, -9848269898241),(3, 2388584859906)],[11,15,27,31,43,47,59,63,107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,757604930688,0,7111280342615,[(9, 3081594686595),(5, 2388584859906)],[13,15,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4040361563435,0,20242306873603,[(13, -13131026530988),(11, 4108792915460),(7, 3184779813208)],[15,31,47,63,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1850392553119,0,8265263593158,[(3, 12040086577449)],[19,23,27,31,51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,823194324254,0,4156470677698,[(19, 4108792915460),(7, 16053448769932)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1054197599817,0,5311487055513,[(19, 3184779813208),(11, 16053448769932)],[27,31,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,26999370952,0,175495911188,[(27, 5135991144325),(23, 3980974766510),(15, 20066810962415)],[31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨14,5863754745602,0,26101606488829,[(2, 26999370952)],[34,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩]) (HAppend.hAppend [⟨15,5850255060126,0,26061107432401,[(34, 40499056428),(3, 40499056428)],[35,39,43,47,51,55,59,63,99,103,107,111,115,119,123,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,4823056831261,0,24938478480559,[(35, 4108792915460),(7, 53998741904)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,5054060106824,0,26324498133937,[(35, 3184779813208),(11, 53998741904)],[43,47,59,63,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,4026861877959,0,24174670953230,[(43, 5135991144325),(39, 3980974766510),(15, 67498427380)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,1836892867643,0,10007658662469,[(35, 16053448769932),(19, 53998741904)],[51,55,59,63,115,119,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,809694638778,0,4871667518144,[(51, 5135991144325),(39, 20066810962415),(23, 67498427380)],[55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,1040697914341,0,6257687171522,[(51, 3980974766510),(43, 20066810962415),(27, 67498427380)],[59,63,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨22,13499685476,0,94497798332,[(59, 6163189373190),(55, 4777169719812),(47, 24080173154898),(31, 80998112856)],[63,127]⟩] (List.replicate 35 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,5836755374650,0,31803365008719,[(35, 53998741904)],[99,103,107,111,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,4809557145785,0,29653537828012,[(99, 5135991144325),(39, 67498427380)],[103,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,5040560421348,0,31270560756953,[(99, 3980974766510),(43, 67498427380)],[107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,4013362192483,0,28093535347381,[(107, 6163189373190),(103, 4777169719812),(47, 80998112856)],[111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,1823393182167,0,11736554046304,[(99, 20066810962415),(51, 67498427380)],[115,119,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,796194953302,0,5573364673114,[(115, 6163189373190),(103, 24080173154898),(55, 80998112856)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,1027198228865,0,7190387602055,[(115, 4777169719812),(107, 24080173154898),(59, 80998112856)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨30,0,0,0,[(123, 7190387602055),(119, 5573364673114),(111, 28093535347381),(63, 94497798332)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,99,103,107,111,115,119,123]⟩
def initial : Sparse.Cells := [(30, 174, 1446817273988907),(29, 33, 47504396785170),(28, 33, 80768868466242),(27, 8, -28323126671942),(26, 38, -515742823349296),(25, 9, -158320495221772),(24, 9, -150235380577067),(23, 3, -59909934268552),(22, 70, 338913817922496),(21, 16, -22086867279390),(20, 16, -7995667470047),(19, 5, -28951117427535),(18, 20, -307270141644595),(17, 6, -110758475817030),(16, 6, -106138410305770),(15, 3, -60071930494264),(14, 1, -18965723781775),(13, 18, 18159319699128),(12, 5, -23020505778765),(11, 5, -19324453369757),(10, 2, -17147530726875),(9, 8, -145615038405845),(8, 2, -22275967758173),(7, 3, -60402880988102),(6, 1, -14104076927900),(5, 3, -58554854783598),(4, 1, -13642070376774),(3, 2, -41227703881773),(2, 1, -18992723152727),(1, 1, -15696466834504),(0, 1, -15709966519980)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,4,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨99,0,[]⟩,⟨103,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00586

namespace NOTTKernel.R00586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00586

namespace NOTTKernel.R00586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00586

namespace NOTTKernel.R00586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00586

namespace NOTTKernel.R00586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00586

namespace NOTTKernel.R00586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00586

namespace NOTTKernel.R00586
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,2,35],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00586
