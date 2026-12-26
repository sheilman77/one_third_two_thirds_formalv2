import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,23,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053578189243,[],[[35636796763700000,4,4,5],[43595344226950000,7,5,6],[9305163191120000000,1,7],[32558155566260000000,1,8],[1109671998207000000000,5,6,8],[59531321380000000,1,0],[59531321380000000,1,1],[59531321380000000,1,2],[59531321380000000,1,3],[59531321380000000,1,4],[59531321380000000,1,5],[59531321380000000,1,6]]⟩
def wire : List Int := (([9,7,-41072273045871,33,0,0,0,4228003800702,0,0,1,1,0,4222050668564,0,1,0,5953132138,2,1,0,4222050668564,0,1,0,5953132138,3,2,1,4216097536426,0,2,2,11906264276,1,11906264276,5,2,1,6435275403438,0,1,1,-4426449469748,7,3,1,6429322271300] ++ ([0,2,5,17859396414,3,-6639674204622,11,3,1,4210144404288,0,1,3,17859396414,15,4,1,6449312727206,0,2,11,-8956673291672,7,-79961823624,21,3,1,6047010715620,0,1,5,1164794063454,23,4,1,6041057583482,0,2,21,23812528552,7,1553058751272,31,5,1,6061048039388,0,2] ++ [23,-99952279530,15,1941323439090,47,5,1,1330687271206,0,1,15,25593127280000,63,6,1,942422583388,0,2,47,2329588126908,31,30711752736000,69,3,1,8569512697581,0,1,5,-6402711882429,71,4,1,8563559565443,0,2,69,23812528552,7,-8536949176572,79,5,1,8583550021349,0,2,71,-99952279530])) ++ (([15,-10671186470715,85,4,1,8181248009763,0,2,69,1553058751272,21,-8536949176572,87,5,1,8175294877625,0,3,85,29765660690,71,1941323439090,23,-10671186470715,95,6,1,8195285333531,0,3,87,-119942735436,79,2329588126908,31,-12805423764858,111,6,1,3464924565349,0,2,79,30711752736000,47,-12805423764858,127,7] ++ [1,3076659877531,0,3,111,2717852814726,95,35830378192000,63,-14939661059001,151,5,1,5110541264370,0,1,23,4652581595560,159,6,1,5130531720276,0,2,151,-119942735436,31,5583097914672,191,7,1,11906264276,0,2,159,35830378192000,63,6513614233784,215,6,1,7244778558513,0,2,151,-12805423764858,87,5583097914672]) ++ ([223,7,1,7264769014419,0,3,215,-139933191342,159,-14939661059001,95,6513614233784,255,8,1,2146143558419,0,3,223,40949003648000,191,-17073898353144,127,7444130552896,335,6,1,6437406462930,0,1,79,12876861350514,351,7,1,6049141775112,0,2,335,2717852814726,95,15023004908933,367,7,1,1318781006930,0,2] ++ [335,35830378192000,111,15023004908933,383,8,1,930516319112,0,3,367,3106117502544,351,40949003648000,127,17169148467352,479,8,1,5118625456000,0,2,351,7444130552896,223,17169148467352,511,9,1,0,0,3,479,46067629104000,383,8374646872008,255,19315292025771])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,335,351,367,383,479,511],33,511,-41072273045871,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4228003800702,0,27756768814475,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,335,351,367,383,479,511]⟩] (HAppend.hAppend [⟨1,4222050668564,0,27750815682337,[(0, 5953132138)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,335,351,367,383,479,511]⟩] [⟨2,4222050668564,0,27750815682337,[(0, 5953132138)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,335,351,367,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4216097536426,0,27738909418061,[(2, 11906264276),(1, 11906264276)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,335,351,367,383,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6435275403438,0,36615620886109,[(1, -4426449469748)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,335,351,367,383,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,6429322271300,0,36597761489695,[(5, 17859396414),(3, -6639674204622)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,335,351,367,383,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,4210144404288,0,27721050021647,[(3, 17859396414)],[11,15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6449312727206,0,36677723313319,[(11, -8956673291672),(7, -79961823624)],[15,31,47,63,79,95,111,127,159,191,223,255,335,351,367,383,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,6047010715620,0,39390620891433,[(5, 1164794063454)],[21,23,31,63,85,87,95,127,151,159,191,215,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6041057583482,0,39366808362881,[(21, 23812528552),(7, 1553058751272)],[23,31,63,87,95,127,151,159,191,215,223,255,351,383,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,6061048039388,0,39466760642411,[(23, -99952279530),(15, 1941323439090)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,1330687271206,0,11084596033319,[(15, 25593127280000)],[47,63,111,127,191,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,942422583388,0,8755007906411,[(47, 2329588126908),(31, 30711752736000)],[63,127,191,255,383,511]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,8569512697581,0,57139382268507,[(5, -6402711882429)],[69,71,79,85,87,95,111,127,215,223,255,335,351,367,383,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,8563559565443,0,57115569739955,[(69, 23812528552),(7, -8536949176572)],[71,79,87,95,111,127,215,223,255,335,351,367,383,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,8583550021349,0,57215522019485,[(71, -99952279530),(15, -10671186470715)],[79,95,111,127,223,255,335,351,367,383,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨16,8181248009763,0,61283996456614,[(69, 1553058751272),(21, -8536949176572)],[85,87,95,127,215,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,8175294877625,0,61254230795924,[(85, 29765660690),(71, 1941323439090),(23, -10671186470715)],[87,95,127,215,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,8195285333531,0,61374173531360,[(87, -119942735436),(79, 2329588126908),(31, -12805423764858)],[95,127,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,3464924565349,0,26503769283485,[(79, 30711752736000),(47, -12805423764858)],[111,127,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,3076659877531,0,25543795339360,[(111, 2717852814726),(95, 35830378192000),(63, -14939661059001)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,5110541264370,0,37951829129191,[(23, 4652581595560)],[151,159,191,215,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,5130531720276,0,38071771864627,[(151, -119942735436),(31, 5583097914672)],[159,191,223,255,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,11906264276,0,2241393672627,[(159, 35830378192000),(63, 6513614233784)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨24,7244778558513,0,60124362482429,[(151, -12805423764858),(87, 5583097914672)],[215,223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,7264769014419,0,60264295673771,[(215, -139933191342),(159, -14939661059001),(95, 6513614233784)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,2146143558419,0,19315292025771,[(223, 40949003648000),(191, -17073898353144),(127, 7444130552896)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨27,6437406462930,0,47311142566552,[(79, 12876861350514)],[335,351,367,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,6049141775112,0,49323650520008,[(335, 2717852814726),(95, 15023004908933)],[351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,1318781006930,0,11480764374552,[(335, 35830378192000),(111, 15023004908933)],[367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,930516319112,0,8374646872008,[(367, 3106117502544),(351, 40949003648000),(127, 17169148467352)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨31,5118625456000,0,46067629104000,[(351, 7444130552896),(223, 17169148467352)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨32,0,0,0,[(479, 46067629104000),(383, 8374646872008),(255, 19315292025771)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,335,351,367,383,479]⟩
def initial : Sparse.Cells := [(32, 346, 2012945914535036),(31, 92, -3080650098652995),(30, 116, -617527597086544),(29, 23, -278439448827171),(28, 37, -1510078554960289),(27, 9, -397299017534895),(26, 138, -2164067604002751),(25, 55, -2790307539854218),(24, 14, -694209403774896),(23, 27, -204795575210513),(22, 13, -524420325971421),(21, 4, -161897745850644),(20, 56, -1377035745005308),(19, 14, -413935903745338),(18, 28, -1557884350208052),(17, 10, -536920942011540),(16, 2, -103207347011237),(15, 9, -513190769689521),(14, 4, -218345601962299),(13, 1, -51895481265910),(12, 14, -237360765008068),(11, 5, -113123789855527),(10, 9, -412290690411081),(9, 4, -180508072232884),(8, 1, -44327975320027),(7, 5, -241089426255527),(6, 2, -82073108506086),(5, 3, -140863085695225),(4, 1, -45492769383481),(3, 2, -82108827298914),(2, 1, -41066319913733),(1, 1, -41066319913733),(0, 1, -41072273045871)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,21,[]⟩,⟨5,18,[]⟩,⟨7,16,[]⟩,⟨11,17,[]⟩,⟨15,16,[]⟩]
def batchB005 : List Choice := [⟨21,9,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨47,15,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨151,3,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R09028

namespace NOTTKernel.R09028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09028

namespace NOTTKernel.R09028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09028

namespace NOTTKernel.R09028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09028

namespace NOTTKernel.R09028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09028

namespace NOTTKernel.R09028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09028

namespace NOTTKernel.R09028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R09028

namespace NOTTKernel.R09028
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,23,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09028
