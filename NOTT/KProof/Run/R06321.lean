import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06321
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,13,23,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006546446016,[],[[194430534362700000,0,1,2],[548654994188800000,0,5,6],[85638157149500000,4,1,2],[8563815714950000,7,2,3],[856381571495000000,27,8688],[8183057520000000,1,0],[8183057520000000,1,1],[8183057520000000,1,2],[8183057520000000,1,3],[8183057520000000,1,4],[8183057520000000,1,5],[8183057520000000,1,6],[8183057520000000,1,7]]⟩
def wire : List Int := (([8,6,-9339931371888,20,0,0,0,925272595913,-5138289428970,0,1,1,0,1199652508162,-5138289428970,1,0,-274379912249,2,1,1,5728140262,0,1,0,919544455651,3,2,1,280108052511,0,2,2,-548759824498,1,1839088911302,5,2,1,923635984411,-5138289428970,1,1,2496338391129,7,3,1,4091528760] ++ [0,2,5,2758633366953,3,828049571253,9,2,1,2055215773905,-5138289428970,1,1,-1711126531486,11,3,1,1135671318254,0,2,9,2758633366953,3,-2566689797229,13,3,1,1779199250154,-5138289428970,2,9,2772354914880,5,-2566689797229,15,4,1,859654794503,0,3,13,3678177822604,11,1104066095004,7,-3422253062972,23,4]) ++ ([1,3273223008,0,1,7,3273223008,31,5,1,858836488751,0,2,23,-4277816328715,15,4091528760,45,4,1,1778380944402,-5138289428970,1,13,3273223008,47,5,1,858836488751,0,2,45,4597722278255,15,4091528760,63,6,1,858018182999,0,2,47,4909834512,31,4909834512,87,5,1,2454917256] ++ [0,1,23,5490641470648,95,6,1,858018182999,0,2,87,-5133379594458,31,5491459776400,127,7,1,857199877247,0,2,95,5728140264,63,5728140264,223,7,1,818305752,0,1,95,6000399140729,255,8,1,0,0,2,223,6546446016,127,6857599017976]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,87,95,127,223,255],20,255,-9339931371888,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,925272595913,-5138289428970,3792528089451,[],[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,87,95,127,223,255]⟩] [⟨1,1199652508162,-5138289428970,5260832369600,[(0, -274379912249)],[1,3,5,7,9,11,13,15,23,31,45,47,63,87,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,5728140262,0,2872983633800,[(0, 919544455651)],[2,3,7,11,15,23,31,47,63,87,95,127,223,255]⟩] [⟨3,280108052511,0,3421743458298,[(2, -548759824498),(1, 1839088911302)],[3,7,11,15,23,31,47,63,87,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,923635984411,-5138289428970,5352327253998,[(1, 2496338391129)],[5,7,13,15,23,31,45,47,63,87,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4091528760,0,2593693887045,[(5, 2758633366953),(3, 828049571253)],[7,15,23,31,47,63,87,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2055215773905,-5138289428970,10735027983469,[(1, -1711126531486)],[9,11,13,15,31,45,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1135671318254,0,7976394616516,[(9, 2758633366953),(3, -2566689797229)],[11,15,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,1779199250154,-5138289428970,10550506344116,[(9, 2772354914880),(5, -2566689797229)],[13,15,31,45,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,859654794503,0,6872328521512,[(13, 3678177822604),(11, 1104066095004),(7, -3422253062972)],[15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3273223008,0,2590420664037,[(7, 3273223008)],[23,31,63,87,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,858836488751,0,6868236992752,[(23, -4277816328715),(15, 4091528760)],[31,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨12,1778380944402,-5138289428970,11465959271007,[(13, 3273223008)],[45,47,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,858836488751,0,6868236992752,[(45, 4597722278255),(15, 4091528760)],[47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,858018182999,0,6863327158240,[(47, 4909834512),(31, 4909834512)],[63,127,255]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2454917256,0,873565992287,[(23, 5490641470648)],[87,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,858018182999,0,6006945586745,[(87, -5133379594458),(31, 5491459776400)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,857199877247,0,6857599017976,[(95, 5728140264),(63, 5728140264)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨18,818305752,0,6546446016,[(95, 6000399140729)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 6546446016),(127, 6857599017976)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,45,47,63,87,95,127,223]⟩
def initial : Sparse.Cells := [(19, 49, 31865905834506),(18, 14, 26079021223428),(17, 35, -234320731262306),(16, 14, -57926566746778),(15, 3, -2965865416151),(14, 21, -176594649424768),(13, 10, -76731135861867),(12, 2, -28507778002904),(11, 11, -99966620087653),(10, 3, -19437789828095),(9, 8, -67728113503493),(8, 2, -28514324448920),(7, 3, -30444553156698),(6, 1, -16463727244593),(5, 3, -19447609497119),(4, 1, -12256262321978),(3, 2, -16744369113570),(2, 1, -8420386916237),(1, 1, -14752600713107),(0, 1, -14478220800858)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,184,[]⟩]
def batchB001 : List Choice := [⟨3,71,[]⟩]
def batchB002 : List Choice := [⟨5,64,[]⟩,⟨7,21,[]⟩,⟨9,8,[]⟩]
def batchB005 : List Choice := [⟨11,5,[]⟩,⟨13,6,[]⟩,⟨15,4,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨45,3,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨87,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R06321

namespace NOTTKernel.R06321
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06321

namespace NOTTKernel.R06321
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06321

namespace NOTTKernel.R06321
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06321

namespace NOTTKernel.R06321
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 14, 170137383524894455112641558851479652323702117347571825337378435641024483120745416533180962504938771241306355447953423745827446869696794171815662963131337453118183900544938932133648464156151449018033774076266938391830265685556105822628238757918302297504114622244818661189011323822416551412946577093410702454985446504330688174470285560060984219037838898272764019881385645268066656693234948111572586397523925029808806797013161681782029173487602844786166087208498707712647149356320034835)] 10 55162305770274139131831381923842)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 11, 9682561064118842157725957115343366917816096447408163684318562587744071910208132408410668223532085320316277358422020965140718467880121276985813755134957726933602144438238182698521534536592085363956234960291171876538468505708562399986789352297678916071989491837812784444864009043748531297945449125529371966761746832222229687276018837002877728766277194788283882109444081226626499469331)] 4 747588646943),(Sparse.frame 126 [(9007199254740992, 14, 15544858274429601913351001206547265931335971189684839046858228338429675569391742102103369664811228785879480686529343965982193669914477667804493604583499894135910191013204219192387311317193799531127703573777688602800332337560107355557634422571205153987813770841051553816727451406697306528504861909627055610203656501314910094232425453068419364195514812872421385827295719010658554343483587377273678812144699429317906540887377310098163090347287730787028330128651194234942478955531432816656403)] 7 6421737578962247251979),(Sparse.frame 127 [(4503599627370496, 14, 170137383524894455112641558851479652323702117347571825337378435641024483120745416533180962504938771241306355447953423745827446869696794171815662963131337453118183900544938932133648464156151449018033774076266938391830265685556105822628238757918302297504114622244818661189011323822416551412946577093410702454985446504330688174470285560060984219037838898272764019881385645268066656693234948111572586397523925029808806797013161681782029173487602844786166087208498707712647149356320034835)] 9 26934719614391669497964541955)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 184 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 88 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06321

namespace NOTTKernel.R06321
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06321

namespace NOTTKernel.R06321
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06321

namespace NOTTKernel.R06321
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06321

namespace NOTTKernel.R06321
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06321

namespace NOTTKernel.R06321
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R06321

namespace NOTTKernel.R06321
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,13,23,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06321
