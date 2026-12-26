import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,9,79],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10066229695832,[],[[396520143504400000,4,5,6],[1180717977765000000000,5,3,6],[2069597129912000000000,5,6,7],[2784483457279000000,27,8688],[82787119790000000,1,0],[82787119790000000,1,1],[82787119790000000,1,2],[82787119790000000,1,3],[82787119790000000,1,4],[82787119790000000,1,5],[82787119790000000,1,6],[82787119790000000,1,7]]⟩
def wire : List Int := (([8,6,-23037631466394,23,0,0,0,2850713153109,-16706900743674,0,1,1,0,4023152418895,-16706900743674,1,0,-1172439265786,2,1,1,2842434441130,0,1,0,8278711979,3,2,1,4014873706916,0,2,2,-2344878531572,1,16557423958,5,2,1,4014873706916,-16706900743674,1,1,16557423958,7,3,1,4006594994937] ++ [0,2,5,24836135937,3,24836135937,9,2,1,4011701545770,-16706900743674,1,1,22901746250,11,3,1,4003422833791,0,2,9,24836135937,3,34352619375,13,3,1,4003422833791,-16706900743674,2,9,24836135937,5,34352619375,15,4,1,3995144121812,0,3,13,33114847916,11,33114847916,7,45803492500,23,4]) ++ ([1,4286982947430,0,1,7,-1121551809972,31,5,1,4275532074305,0,2,23,57254365625,15,-1401939762465,55,5,1,24836135936,0,1,23,21310734057470,63,6,1,13385262811,0,2,55,68705238750,31,25572880868964,73,3,1,4721481322305,-16706900743674,1,9,-2129339329605,75,4,1,4713202610326,0,2] ++ ([73,33114847916,11,-2839119106140,77,4,1,4713202610326,-16706900743674,2,73,33114847916,13,-2839119106140,79,5,1,4704923898347,0,3,77,41393559895,75,41393559895,15,-3548898882675,95,6,1,4985311850840,0,2,79,-1682327714958,31,-4258678659210,127,7,1,723165039346,0,2,95,29835027680458,63,-4968458435745,207,6] ++ [1,3981758859001,0,1,79,4338990236076,223,7,1,4262146811494,0,2,207,-1962715667451,95,5062155275422,255,8,1,0,0,2,223,34097174491952,127,5785320314768])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,207,223,255],23,255,-23037631466394,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2850713153109,-16706900743674,18762985681615,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,207,223,255]⟩] [⟨1,4023152418895,-16706900743674,21116142925166,[(0, -1172439265786)],[1,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,207,223,255]⟩]) (HAppend.hAppend [⟨2,2842434441130,0,18754706969636,[(0, 8278711979)],[2,3,7,11,15,23,31,55,63,75,79,95,127,207,223,255]⟩] (HAppend.hAppend [⟨3,4014873706916,0,21099585501208,[(2, -2344878531572),(1, 16557423958)],[3,7,11,15,23,31,55,63,75,79,95,127,207,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4014873706916,-16706900743674,21099585501208,[(1, 16557423958)],[5,7,13,15,23,31,55,63,77,79,95,127,207,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4006594994937,0,21074749365271,[(5, 24836135937),(3, 24836135937)],[7,15,23,31,55,63,79,95,127,207,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,4011701545770,-16706900743674,25045753969375,[(1, 22901746250)],[9,11,13,15,31,63,73,75,77,79,95,127,207,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4003422833791,0,25020917833438,[(9, 24836135937),(3, 34352619375)],[11,15,31,63,75,79,95,127,207,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,4003422833791,-16706900743674,25020917833438,[(9, 24836135937),(5, 34352619375)],[13,15,31,63,77,79,95,127,207,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3995144121812,0,24987802985522,[(13, 33114847916),(11, 33114847916),(7, 45803492500)],[15,31,63,79,95,127,207,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4286982947430,0,22196301175243,[(7, -1121551809972)],[23,31,55,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,4275532074305,0,26389742747987,[(23, 57254365625),(15, -1401939762465)],[31,63,95,127,223,255]⟩] (List.replicate 23 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,24836135936,0,885567117773,[(23, 21310734057470)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,13385262811,0,816861879023,[(55, 68705238750),(31, 25572880868964)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨14,4721481322305,-16706900743674,34012528688079,[(9, -2129339329605)],[73,75,77,79,95,127,207,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,4713202610326,0,33979413840163,[(73, 33114847916),(11, -2839119106140)],[75,79,95,127,207,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,4713202610326,-16706900743674,33979413840163,[(73, 33114847916),(13, -2839119106140)],[77,79,95,127,207,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,4704923898347,0,33938020280268,[(77, 41393559895),(75, 41393559895),(15, -3548898882675)],[79,95,127,207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,4985311850840,0,35620347995226,[(79, -1682327714958),(31, -4258678659210)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,723165039346,0,5785320314768,[(95, 29835027680458),(63, -4968458435745)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 79 (default : Site)) (HAppend.hAppend [⟨20,3981758859001,0,32134458824501,[(79, 4338990236076)],[207,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,4262146811494,0,34097174491952,[(207, -1962715667451),(95, 5062155275422)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(223, 34097174491952),(127, 5785320314768)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,207,223]⟩
def initial : Sparse.Cells := [(22, 81, 540011948643715),(21, 41, -1012708645482940),(20, 15, -347128461333057),(19, 40, -76676372634097),(18, 26, -767755486299090),(17, 15, -412213314874197),(16, 3, -130403827449761),(15, 4, -108462122991491),(14, 1, -43023409059209),(13, 14, -15073187926485),(12, 3, -13119202752126),(11, 11, -283461790449213),(10, 3, -77051404924536),(9, 8, -195366630521832),(8, 2, -81735295026188),(7, 3, -73661372205452),(6, 1, -40894069729604),(5, 3, -73686749494620),(4, 1, -40900414051896),(3, 2, -49567744594209),(2, 1, -23029352754415),(1, 1, -40916971475854),(0, 1, -39744532210068)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,8,[]⟩,⟨7,5,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨73,2,[]⟩,⟨75,0,[]⟩,⟨77,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06372

namespace NOTTKernel.R06372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06372

namespace NOTTKernel.R06372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06372

namespace NOTTKernel.R06372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06372

namespace NOTTKernel.R06372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06372

namespace NOTTKernel.R06372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06372

namespace NOTTKernel.R06372
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,9,79],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06372
