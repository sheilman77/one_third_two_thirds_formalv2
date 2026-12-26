import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00491
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,5,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005600868764,[],[[145610975678900000,0,2,3],[175223290218600000,0,3,4],[598156034234700000,0,4,5],[2829474957150000,7,2,3],[26357475148200000,4,3,4],[13178737574100000000,25,6,20,157],[8001241090000000,1,0],[8001241090000000,1,1],[8001241090000000,1,2],[8001241090000000,1,3],[8001241090000000,1,4],[8001241090000000,1,5],[8001241090000000,1,6]]⟩
def wire : List Int := (([7,4,-4968984918202,22,0,0,0,269175620242,0,0,1,1,1,357890338101,0,1,0,-88714717859,2,1,1,287563738041,0,1,0,-18388117799,3,2,1,376278455900,0,2,2,-177429435718,1,-36776235598,5,2,1,3816118218,0,1,1,708148439766,7,3,1,22204236017] ++ [0,2,5,-55164353397,3,1062222659649,9,2,1,357274716318,0,1,1,1457341000355,11,3,1,375662834117,0,2,9,-55164353397,3,1457956622138,13,3,1,3200496435,0,2,9,1062222659649,5,1846865349,15,4,1,21588614234,0,3,13,-73552471196,11,1416296879532,7,2462487132,18,2]) ++ ([1,531150123507,0,1,2,1265060131254,19,3,1,619864841366,0,2,18,-266144153577,3,1021473745788,23,4,1,265790621483,0,2,19,1416296879532,7,777887360322,27,4,1,619249219583,0,2,19,1458572243921,11,-974345541864,31,5,1,265174999700,0,3,27,1770371099415,23,3078108915,15,-1217931927330] ++ ([37,3,1,3015994109,0,1,5,5983960714674,39,4,1,21404111908,0,2,37,-73552471196,7,5984760838783,45,4,1,2400372326,0,2,37,2462487132,13,5984760838783,47,5,1,20788490125,0,3,45,-91940588995,39,3078108915,15,5985560962892,55,5,1,264990497374,0,2,39,534300974856] ++ [23,4000620545,63,6,1,264374875591,0,3,55,3693730698,47,-1461518312796,31,4800744654,127,7,1,0,0,1,63,1850624129137])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,127],22,127,-4968984918202,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,269175620242,0,1185221062521,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,127]⟩] [⟨1,357890338101,0,1273935780380,[(0, -88714717859)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,127]⟩]) (HAppend.hAppend [⟨2,287563738041,0,1524748657524,[(0, -18388117799)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,127]⟩] [⟨3,376278455900,0,1702178093242,[(2, -177429435718),(1, -36776235598)],[3,7,11,15,19,23,27,31,39,47,55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3816118218,0,565787340614,[(1, 708148439766)],[5,7,13,15,23,31,37,39,45,47,55,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,22204236017,0,639955433593,[(5, -55164353397),(3, 1062222659649)],[7,15,23,31,39,47,55,63,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,357274716318,0,1626163134914,[(1, 1457341000355)],[9,11,13,15,27,31,45,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,375662834117,0,2053789825993,[(9, -55164353397),(3, 1457956622138)],[11,15,27,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3200496435,0,563940475265,[(9, 1062222659649),(5, 1846865349)],[13,15,31,45,47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,21588614234,0,637492946461,[(13, -73552471196),(11, 1416296879532),(7, 2462487132)],[15,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨10,531150123507,0,3008471206335,[(2, 1265060131254)],[18,19,23,27,31,55,63,127]⟩] [⟨11,619864841366,0,3274615359912,[(18, -266144153577),(3, 1021473745788)],[19,23,27,31,55,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,265790621483,0,1858318480380,[(19, 1416296879532),(7, 777887360322)],[23,31,55,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,619249219583,0,3625795973206,[(19, 1458572243921),(11, -974345541864)],[27,31,63,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,265174999700,0,1855424873791,[(27, 1770371099415),(23, 3078108915),(15, -1217931927330)],[31,63,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨15,3015994109,0,299627714478,[(5, 5983960714674)],[37,39,45,47,55,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,21404111908,0,392183925256,[(37, -73552471196),(7, 5984760838783)],[39,47,55,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨17,2400372326,0,297165227346,[(37, 2462487132),(13, 5984760838783)],[45,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,20788490125,0,389105816341,[(45, -91940588995),(39, 3078108915),(15, 5985560962892)],[47,63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,264990497374,0,1854317859835,[(39, 534300974856),(23, 4000620545)],[55,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,264374875591,0,1850624129137,[(55, 3693730698),(47, -1461518312796),(31, 4800744654)],[63,127]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(63, 1850624129137)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63]⟩
def initial : Sparse.Cells := [(21, 45, 22134653457132),(20, 45, -61143432354033),(19, 10, -9024985151882),(18, 15, 35002018926265),(17, 3, 6720553376074),(16, 4, 6975590989760),(15, 1, 1634409518379),(14, 20, -65330643636536),(13, 6, -21750995892160),(12, 6, -18161783764336),(11, 3, -12204787910126),(10, 1, -3722312904747),(9, 8, -26315103811380),(8, 2, -6885840307003),(7, 3, -10998888088205),(6, 1, -3600358635706),(5, 3, -12539548573772),(4, 1, -4349551196295),(3, 2, -10259278343378),(2, 1, -4987373036001),(1, 1, -5057699636061),(0, 1, -4968984918202)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,194,[]⟩]
def batchB001 : List Choice := [⟨2,73,[]⟩]
def batchB002 : List Choice := [⟨3,44,[]⟩]
def batchB003 : List Choice := [⟨5,74,[73]⟩,⟨7,19,[18]⟩]
def batchB005 : List Choice := [⟨9,36,[]⟩,⟨11,12,[]⟩,⟨13,14,[13]⟩,⟨15,5,[4]⟩,⟨18,5,[]⟩,⟨19,4,[]⟩,⟨23,2,[]⟩,⟨27,2,[]⟩,⟨31,3,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩]
def batchB018 : List Choice := [⟨55,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB018)))⟩
end NOTTKernel.R00491

namespace NOTTKernel.R00491
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00491

namespace NOTTKernel.R00491
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00491

namespace NOTTKernel.R00491
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00491

namespace NOTTKernel.R00491
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 19, 4526488948349985015861915462317371315003869346947863682715401756622492879420803068324791712937373033862283754463434655922998984296223553888046344889008488079577417932032658671379533646841987200933645269780123642088552803627138083953876593055607590515276251194090856193593498858457781446909972459474284668700031034243036500131657166178510925083356396176111162399398476647162921827423495685161815096546115233384956523058936801522308712637684517120430530728332503282285730462789789006889092842544785100671315333795861392357799994725587422181591388771400863554354100544344739012537147270444214004680183877614393473247688691733)] 12 82447198326324279713311236525094082561)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 13, 16375495691293260125163230028689350362859727791866889432274709798539207107615611578597187716296393651654962150728292120949370560084599460711961614596318643658394191217821266413616667365605955657234435424428481178449338258378636536511867245602703306809015070305026912724935596427327525614811472224022657447022666049616820738077603875125393018008579766746347848628869996836940215949659974932776206155781134218637827960898329101165946683125781)] 6 1117367894259300363),(Sparse.frame 127 [(562949953421312, 19, 4526488948349985015861915462317371315003869346947863682715401756622492879420803068324791712937373033862283754463434655922998984296223553888046344889008488079577417932032658671379533646841987200933645269780123642088552803627138083953876593055607590515276251194090856193593498858457781446909972459474284668700031034243036500131657166178510925083356396176111162399398476647162921827423495685161815096546115233384956523058936801522308712637684517120430530728332503282285730462789789006889092842544785100671315333795861392357799994725587422181591388771400863554354100544344739012537147270444214004680183877614393473247688691733)] 10 19656943875866956642463502055429)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB000P00000_2 : Sparse.Jobs := [(Sparse.frame 126 [(562949953421312, 3, 23181625031092066742100731543980134669874062359769567980745591329792649611819356252654116552400917)] 2 129055)]
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] sB000P00000_2 192 :=
  FilterStep.segment view sB000P00000_1 96 [] sB000P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_3 : Sparse.Segment view sB000P00000_2 192 [] [] 194 :=
  FilterStep.segment view sB000P00000_2 192 [] [] 2 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00491

namespace NOTTKernel.R00491
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 (Sparse.join passB000P00000_2 passB000P00000_3))
end NOTTKernel.R00491

namespace NOTTKernel.R00491
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00491

namespace NOTTKernel.R00491
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00491

namespace NOTTKernel.R00491
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00491

namespace NOTTKernel.R00491
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00491

namespace NOTTKernel.R00491
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00491

namespace NOTTKernel.R00491
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB005 passB018)))
end NOTTKernel.R00491

namespace NOTTKernel.R00491
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,5,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00491
