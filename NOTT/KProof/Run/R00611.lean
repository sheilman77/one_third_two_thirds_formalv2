import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,3,51],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10053524602061,[],[[3157142857143000,12,2,5],[1842857142857000,12,3,5],[250000000000000000000,25,6,20,157],[76463717230000000,1,0],[76463717230000000,1,1],[76463717230000000,1,2],[76463717230000000,1,3],[76463717230000000,1,4],[76463717230000000,1,5],[76463717230000000,1,6]]⟩
def wire : List Int := (([7,4,-29901824734244,26,0,0,0,5053524602061,0,0,1,1,1,5045878230338,0,1,0,7646371723,2,1,1,5045878230338,0,1,0,7646371723,3,2,1,5038231858615,0,2,2,15292743446,1,15292743446,5,2,1,1881089001472,0,1,1,6329578457732,7,3,1,1873442629749] ++ ([0,2,5,22939115169,3,9494367686598,9,2,1,3195374715758,0,1,1,3701007029160,11,3,1,3187728344035,0,2,9,22939115169,3,5551510543740,13,3,1,30585486892,0,2,9,9494367686598,5,5551510543740,15,4,1,22939115169,0,3,13,30585486892,11,12659156915464,7,7402014058320,19,3] ++ [1,5030585486892,0,1,3,22939115169,23,4,1,1865796258026,0,2,19,12659156915464,7,30585486892,27,4,1,3180081972312,0,2,19,7402014058320,11,30585486892,31,5,1,15292743446,0,3,27,15823946144330,23,9252517572900,15,38231858615,35,3,1,10030585486892,0,1,3,-14977060884831,39,4])) ++ ([1,6865796258026,0,2,35,12659156915464,7,-19969414513108,43,4,1,8180081972312,0,2,35,7402014058320,11,-19969414513108,47,5,1,5015292743446,0,3,43,15823946144330,39,9252517572900,15,-24961768141385,51,4,1,10022939115169,0,2,35,30585486892,19,-19969414513108,55,5,1,6858149886303,0,3,51,15823946144330] ++ ([39,38231858615,23,-24961768141385,59,5,1,8172435600589,0,3,51,9252517572900,43,38231858615,27,-24961768141385,63,6,1,5007646371723,0,4,59,18988735373196,55,11103021087480,47,45878230338,31,-29954121769662,115,5,1,5015292743446,0,1,51,25038231858615,119,6,1,1850503514580,0,2,115,18988735373196,55,30045878230338] ++ [123,6,1,3164789228866,0,2,115,11103021087480,59,30045878230338,127,7,1,0,0,3,123,22153524602062,119,12953524602060,63,35053524602061])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127],26,127,-29901824734244,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5053524602061,0,17056955551101,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127]⟩] (HAppend.hAppend [⟨1,5045878230338,0,17049309179378,[(0, 7646371723)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127]⟩] [⟨2,5045878230338,0,22049309179378,[(0, 7646371723)],[2,3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127]⟩])) (HAppend.hAppend [⟨3,5038231858615,0,22034016435932,[(2, 15292743446),(1, 15292743446)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1881089001472,0,10719730721646,[(1, 6329578457732)],[5,7,13,15,23,31,39,47,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1873442629749,0,12539648749334,[(5, 22939115169),(3, 9494367686598)],[7,15,23,31,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3195374715758,0,14662587864504,[(1, 3701007029160)],[9,11,13,15,27,31,43,47,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3187728344035,0,17796791606478,[(9, 22939115169),(3, 5551510543740)],[11,15,27,31,43,47,59,63,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,30585486892,0,5168220177906,[(9, 9494367686598),(5, 5551510543740)],[13,15,31,47,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,22939115169,0,5137634691014,[(13, 30585486892),(11, 12659156915464),(7, 7402014058320)],[15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,5030585486892,0,27011077320763,[(3, 22939115169)],[19,23,27,31,51,55,59,63,115,119,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,1865796258026,0,14351920405299,[(19, 12659156915464),(7, 30585486892)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,3180081972312,0,20923348976729,[(19, 7402014058320),(11, 30585486892)],[27,31,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,15292743446,0,5099402832399,[(27, 15823946144330),(23, 9252517572900),(15, 38231858615)],[31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,10030585486892,0,55696791606477,[(3, -14977060884831)],[35,39,43,47,51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,6865796258026,0,43037634691013,[(35, 12659156915464),(7, -19969414513108)],[39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,8180081972312,0,50923348976729,[(35, 7402014058320),(11, -19969414513108)],[43,47,59,63,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,5015292743446,0,35099402832399,[(43, 15823946144330),(39, 9252517572900),(15, -24961768141385)],[47,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨18,10022939115169,0,56980491833871,[(35, 30585486892),(19, -19969414513108)],[51,55,59,63,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,6858149886303,0,42999402832398,[(51, 15823946144330),(39, 38231858615),(23, -24961768141385)],[55,63,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,8172435600589,0,52199402832400,[(51, 9252517572900),(43, 38231858615),(27, -24961768141385)],[59,63,123,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,5007646371723,0,35053524602061,[(59, 18988735373196),(55, 11103021087480),(47, 45878230338),(31, -29954121769662)],[63,127]⟩] (HAppend.hAppend (List.replicate 51 (default : Site)) [⟨22,5015292743446,0,31942259975256,[(51, 25038231858615)],[115,119,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,1850503514580,0,12953524602060,[(115, 18988735373196),(55, 30045878230338)],[119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨24,3164789228866,0,22153524602062,[(115, 11103021087480),(59, 30045878230338)],[123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,0,0,0,[(123, 22153524602062),(119, 12953524602060),(63, 35053524602061)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123]⟩
def initial : Sparse.Cells := [(25, 100, 461227367400000),(24, 18, -230285373847966),(23, 18, -130399659562230),(22, 4, -89148516633596),(21, 64, -2053440059395904),(20, 14, -606191236789022),(19, 14, -537848379646150),(18, 4, -189301444068056),(17, 18, -586168324851182),(16, 5, -209641090799358),(15, 5, -188612519370782),(14, 2, -89711893007812),(13, 18, -206168324851182),(12, 5, -119641090799358),(11, 5, -98612519370782),(10, 2, -59711893007812),(9, 8, -113602888136112),(8, 2, -34711893007812),(7, 3, -74824982368862),(6, 1, -26193171333361),(5, 3, -64310696654574),(4, 1, -23564599904789),(3, 2, -59757771238150),(2, 1, -29894178362521),(1, 1, -29894178362521),(0, 1, -29901824734244)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,104,[]⟩]
def batchB001 : List Choice := [⟨2,21,[]⟩,⟨3,26,[]⟩]
def batchB003 : List Choice := [⟨5,55,[]⟩,⟨7,14,[]⟩]
def batchB005 : List Choice := [⟨9,38,[]⟩,⟨11,12,[]⟩,⟨13,13,[]⟩,⟨15,4,[]⟩,⟨19,4,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩]
def batchB023 : List Choice := [⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB023)))⟩
end NOTTKernel.R00611

namespace NOTTKernel.R00611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00611

namespace NOTTKernel.R00611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00611

namespace NOTTKernel.R00611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00611

namespace NOTTKernel.R00611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 24, 21418266913498558900372185512544593470869570184318539323463704016310146348731764608029307108798537593547781485156574626926535671613056418631701932827535069955916896184825151334347709740457375268487349495137729838771167308214773869465648024603420935554596119715692899278153589024759872199384111959905145689425253408475314013909209200385127252407393777854263777663395076347599946265782253058954085398939602784855078742842512781818276495602439982912831728834958960468719297135279106626417967795378963043456487528360390668457582521541742801517983319552177455097242431302510705102518144510350938393978941095909144804109066676786535058689608521081252598728616000879935213777719623108970687511436127979635674428049336640216045534166525930470663670241596108984066563791054528482321555299320502439277148720650598081151114325920233390757796092299473976624799713042785504371875069977)] 12 82447198326324279713311236525094082561)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(18014398509481984, 5, 9907305760169201814784814854534704015319592435845030706887223490821849171785151546772768496057978955747877873877692910347851287147127765319140234901343969083890351545052872729)] 2 63503),(Sparse.frame 127 [(36028797018963968, 24, 21418266913498558900372185512544593470869570184318539323463704016310146348731764608029307108798537593547781485156574626926535671613056418631701932827535069955916896184825151334347709740457375268487349495137729838771167308214773869465648024603420935554596119715692899278153589024759872199384111959905145689425253408475314013909209200385127252407393777854263777663395076347599946265782253058954085398939602784855078742842512781818276495602439982912831728834958960468719297135279106626417967795378963043456487528360390668457582521541742801517983319552177455097242431302510705102518144510350938393978941095909144804109066676786535058689608521081252598728616000879935213777719623108970687511436127979635674428049336640216045534166525930470663670241596108984066563791054528482321555299320502439277148720650598081151114325920233390757796092299473976624799713042785504371875069977)] 4 266401265683)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 104 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 8 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00611

namespace NOTTKernel.R00611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00611

namespace NOTTKernel.R00611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00611

namespace NOTTKernel.R00611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00611

namespace NOTTKernel.R00611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00611

namespace NOTTKernel.R00611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB023 : batchB023.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00611

namespace NOTTKernel.R00611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB005 passB023)))
end NOTTKernel.R00611

namespace NOTTKernel.R00611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,3,51],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00611
