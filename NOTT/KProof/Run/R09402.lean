import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨3780000000000,37806085254375900,[1,1,1,2,1,3,2,5,1,4,9,5,14,1,5,14,28,28],[[1586400408723690000000,0,3,4],[16077373182864000000,0,5,6],[705052638522036000000,15],[6244036820670600000000,1,7],[7606567974600000000,1,0],[7606567974600000000,1,1],[7606567974600000000,1,2],[7606567974600000000,1,3],[7606567974600000000,1,4],[7606567974600000000,1,5],[7606567974600000000,1,6],[1,33,5,0,21151579155661080000000000],[1,34,5,1,21151579155661080000000000],[1,33,7,0,21151579155661080000000000],[1,34,7,1,7050526385220360000000000],[1,33,15,0,21151579155661080000000000],[1,34,15,1,4230315831132216000000000],[1,33,21,0,21151579155661080000000000],[1,34,21,1,21151579155661080000000000],[1,33,23,0,42303158311322160000000000],[1,34,23,1,10575789577830540000000000],[1,33,31,0,63454737466983240000000000],[1,34,31,1,7050526385220360000000000],[1,33,47,0,21151579155661080000000000],[1,34,47,1,4230315831132216000000000],[1,33,63,0,84606316622644320000000000],[1,34,63,1,6043308330188880000000000],[1,33,85,0,21151579155661080000000000],[1,34,85,1,21151579155661080000000000],[1,33,87,0,63454737466983240000000000],[1,34,87,1,12690947493396648000000000],[1,33,95,0,126909474933966480000000000],[1,34,95,1,9064962495283320000000000],[1,33,127,0,211515791556610800000000000],[1,34,127,1,7554135412736100000000000],[1,33,255,0,211515791556610800000000000],[1,34,255,1,7554135412736100000000000]]⟩
def wire : List Int := (([8,7,-1107251713240,18,0,0,0,166594782976,0,0,1,1,0,166393551019,0,1,0,201231957,2,1,0,166393551019,0,1,0,201231957,3,2,1,166192319062,0,2,2,402463914,1,402463914,5,2,1,166192319062,-5595655861286,1,1,402463914,7,3,1,165991087105] ++ [-1865218620429,2,5,603695871,3,603695871,11,3,1,165991087105,0,1,3,603695871,15,4,1,165789855148,-1119131172258,2,11,804927828,7,804927828,21,3,1,165991087105,-5595655861286,1,5,4197430173976,23,4,1,165789855148,-2797827930643,2,21,804927828,7,4197631405933,31,5,1,165588623191,-1865218620429,2]) ++ ([23,1006159785,15,1006159785,47,5,1,165588623191,-1119131172258,1,15,1006159785,63,6,1,165387391234,-1598758817511,2,47,1207391742,31,1207391742,85,4,1,165789855148,-5595655861286,1,21,43337661116,87,5,1,165588623191,-3357393516772,2,85,1006159785,23,43538893073,95,6,1,165387391234,-2398138226266,2,87,1207391742] ++ [31,43740125030,127,7,1,165186159277,-1998448521888,2,95,1408623699,63,1408623699,255,8,1,0,-1998448521888,1,127,1321489274216]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,255],18,255,-1107251713240,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,166594782976,0,1327123769012,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,255]⟩] [⟨1,166393551019,0,1326922537055,[(0, 201231957)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,255]⟩]) (HAppend.hAppend [⟨2,166393551019,0,1326922537055,[(0, 201231957)],[2,3,7,11,15,23,31,47,63,87,95,127,255]⟩] [⟨3,166192319062,0,1326520073141,[(2, 402463914),(1, 402463914)],[3,7,11,15,23,31,47,63,87,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,166192319062,-5595655861286,1326520073141,[(1, 402463914)],[5,7,15,21,23,31,47,63,85,87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,165991087105,-1865218620429,1325916377270,[(5, 603695871),(3, 603695871)],[7,15,23,31,47,63,87,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,165991087105,0,1325916377270,[(3, 603695871)],[11,15,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,165789855148,-1119131172258,1325111449442,[(11, 804927828),(7, 804927828)],[15,31,47,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,165991087105,-5595655861286,1325916377270,[(5, 4197430173976)],[21,23,31,63,85,87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,165789855148,-2797827930643,1325111449442,[(21, 804927828),(7, 4197631405933)],[23,31,63,87,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,165588623191,-1865218620429,1324105289657,[(23, 1006159785),(15, 1006159785)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,165588623191,-1119131172258,1324105289657,[(15, 1006159785)],[47,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,165387391234,-1598758817511,1322897897915,[(47, 1207391742),(31, 1207391742)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨13,165789855148,-5595655861286,1325111449442,[(21, 43337661116)],[85,87,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,165588623191,-3357393516772,1324105289657,[(85, 1006159785),(23, 43538893073)],[87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,165387391234,-2398138226266,1322897897915,[(87, 1207391742),(31, 43740125030)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,165186159277,-1998448521888,1321489274216,[(95, 1408623699),(63, 1408623699)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,-1998448521888,0,[(127, 1321489274216)],[255]⟩])))))).toArray,[3,5,7,11,15,21,23,31,47,63,85,87,95,127]⟩
def initial : Sparse.Cells := [(17, 28, 5354061430149),(16, 28, -31647638247899),(15, 14, -10649400388749),(14, 5, -1111337696320),(13, 1, -2461536043563),(12, 14, -21037679322736),(11, 5, -11116822030715),(10, 9, -9937760776406),(9, 4, 1175036615168),(8, 1, -2504873704679),(7, 5, -11121852829640),(6, 2, -2212088642996),(5, 3, -8913788825781),(4, 1, -6702303878655),(3, 2, -2213296034738),(2, 1, -1107050481283),(1, 1, -1107050481283),(0, 1, -1107251713240)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,10,[]⟩]
def batchB001 : List Choice := [⟨5,102,[]⟩]
def batchB002 : List Choice := [⟨7,17,[]⟩,⟨11,5,[]⟩,⟨15,8,[]⟩,⟨21,5,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨85,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R09402

namespace NOTTKernel.R09402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09402

namespace NOTTKernel.R09402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09402

namespace NOTTKernel.R09402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09402

namespace NOTTKernel.R09402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09402

namespace NOTTKernel.R09402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 13, 84213849568229905967358938820654456340325822932346690624393052891961407393067283643201278920852552241518453486454702009260279486813030094864361549194476601734788090157535473444155056848795548577548159943794655086156879166281269482180542166194230441767940264222663977258666421473791279876757623575938691738013493742401870854186897093772857424082569902293153234672362720748963784857770044123933099642810659889183158217401352209)] 9 26315749594748979412071364613)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 13, 84213849568229905967358938820654456340325822932346690624393052891961407393067283643201278920852552241518453486454702009260279486813030094864361549194476601734788090157535473444155056848795548577548159943794655086156879166281269482180542166194230441767940264222663977258666421473791279876757623575938691738013493742401870854186897093772857424082569902293153234672362720748963784857770044123933099642810659889183158217401352209)] 4 730408777759)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 102 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 6 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09402

namespace NOTTKernel.R09402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R09402

namespace NOTTKernel.R09402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09402

namespace NOTTKernel.R09402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R09402

namespace NOTTKernel.R09402
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09402
