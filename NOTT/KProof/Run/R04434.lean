import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,15,43],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028768457072,[],[[41841353518340000,7,4,5],[16353253534660000000,1,6],[31728584964880000000,1,7],[1014872912480000000000,5,5,7],[35960571340000000,1,0],[35960571340000000,1,1],[35960571340000000,1,2],[35960571340000000,1,3],[35960571340000000,1,4],[35960571340000000,1,5]]⟩
def wire : List Int := (([8,2,-42080191825697,27,0,0,0,4829760192757,0,0,1,1,0,4826164135623,0,1,0,3596057134,2,1,1,4826164135623,0,1,0,3596057134,3,2,1,6877407832668,0,2,2,-4102487394090,1,-4102487394090,5,2,1,4822568078489,0,1,1,7192114268,7,3,1,6873811775534] ++ ([0,2,5,-6153731091135,3,10788171402,9,2,1,4822568078489,0,1,1,7192114268,11,3,1,6873811775534,0,2,9,-6153731091135,3,10788171402,13,3,1,4818972021355,0,2,9,10788171402,5,10788171402,15,4,1,6870215718400,0,3,13,-8204974788180,11,14384228536,7,14384228536,23,4] ++ [1,1646113524868,0,1,7,20910793002664,31,5,1,1642517467734,0,2,23,17980285670,15,26138491253330,35,3,1,9028201302408,0,1,3,-6452380409220,39,4,1,9024605245274,0,2,35,14384228536,7,-8603173878960,43,4,1,9024605245274,0,2,35,14384228536,11,-8603173878960,47,5,1,9021009188140])) ++ ([0,3,43,17980285670,39,17980285670,15,-10753967348700,55,5,1,3796906994608,0,2,39,26138491253330,23,-10753967348700,63,6,1,3793310937474,0,3,55,21576342804,47,31366189503996,31,-12904760818440,79,5,1,5234890364934,0,1,15,8176626767330,95,6,1,7192114268,0,2,79,31366189503996,31,9811952120796] ++ ([111,6,1,7385683834674,0,2,79,-12904760818440,47,9811952120796,127,7,1,2157985584008,0,3,111,36593887754662,95,-15055554288180,63,11447277474262,171,5,1,6866619661266,0,1,43,10789927920040,175,6,1,6863023604132,0,2,171,21576342804,47,12947913504048,191,7,1,1635325353466,0,2,175,36593887754662] ++ [63,15105899088056,239,7,1,5227698250666,0,2,175,11447277474262,111,15105899088056,255,8,1,0,0,3,239,41821586005328,191,13082602827728,127,17263884672064])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,171,175,191,239,255],27,255,-42080191825697,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4829760192757,0,26806112873281,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,171,175,191,239,255]⟩] (HAppend.hAppend [⟨1,4826164135623,0,26802516816147,[(0, 3596057134)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,171,175,191,239,255]⟩] [⟨2,4826164135623,0,28857356570326,[(0, 3596057134)],[2,3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,171,175,191,239,255]⟩])) (HAppend.hAppend [⟨3,6877407832668,0,32959843964416,[(2, -4102487394090),(1, -4102487394090)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,171,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4822568078489,0,26795324701879,[(1, 7192114268)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6873811775534,0,32949055793014,[(5, -6153731091135),(3, 10788171402)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,4822568078489,0,29964587141232,[(1, 7192114268)],[9,11,13,15,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6873811775534,0,38173157986546,[(9, -6153731091135),(3, 10788171402)],[11,15,31,43,47,63,79,95,111,127,171,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,4818972021355,0,29953798969830,[(9, 10788171402),(5, 10788171402)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6870215718400,0,38158773758010,[(13, -8204974788180),(11, 14384228536),(7, 14384228536)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1646113524868,0,12038262790350,[(7, 20910793002664)],[23,31,55,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,1642517467734,0,12020282504680,[(23, 17980285670),(15, 26138491253330)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,9028201302408,0,54362953740454,[(3, -6452380409220)],[35,39,43,47,55,63,111,127,171,175,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,9024605245274,0,54348569511918,[(35, 14384228536),(7, -8603173878960)],[39,47,55,63,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,9024605245274,0,59572671705450,[(35, 14384228536),(11, -8603173878960)],[43,47,63,111,127,171,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,9021009188140,0,59554691419780,[(43, 17980285670),(39, 17980285670),(15, -10753967348700)],[47,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,3796906994608,0,28210078258588,[(39, 26138491253330),(23, -10753967348700)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,3793310937474,0,28188501915784,[(55, 21576342804),(47, 31366189503996),(31, -12904760818440)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,5234890364934,0,33574519887880,[(15, 8176626767330)],[79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,7192114268,0,2208330383884,[(79, 31366189503996),(31, 9811952120796)],[95,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,7385683834674,0,53857772426726,[(79, -12904760818440),(47, 9811952120796)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,2157985584008,0,17263884672064,[(111, 36593887754662),(95, -15055554288180),(63, 11447277474262)],[127,255]⟩])) (HAppend.hAppend (List.replicate 43 (default : Site)) (HAppend.hAppend [⟨22,6866619661266,0,49698066925194,[(43, 10789927920040)],[171,175,191,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,6863023604132,0,49676490582390,[(171, 21576342804),(47, 12947913504048)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,1635325353466,0,13082602827728,[(175, 36593887754662),(63, 15105899088056)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨25,5227698250666,0,41821586005328,[(175, 11447277474262),(111, 15105899088056)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 41821586005328),(191, 13082602827728),(127, 17263884672064)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,171,175,191,239]⟩
def initial : Sparse.Cells := [(26, 191, 512843056517380),(25, 49, -1592451082653598),(24, 60, -683558240576876),(23, 23, -995102511327068),(22, 5, -217653765451286),(21, 82, -1461000047286146),(20, 26, -1253389329524012),(19, 19, -207512120590514),(18, 8, -316147310488154),(17, 37, -1089033413865106),(16, 8, -251000196550876),(15, 18, -1010619070662666),(14, 5, -271603405051486),(13, 5, -271603405051486),(12, 2, -105262927143746),(11, 11, -250225799463084),(10, 3, -77827345719940),(9, 8, -381560324626794),(8, 2, -84117230965786),(7, 3, -140559724727932),(6, 1, -42069403654295),(5, 3, -140559724727932),(4, 1, -42069403654295),(3, 2, -92358166325306),(2, 1, -42076595768563),(1, 1, -42076595768563),(0, 1, -42080191825697)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,14,[]⟩,⟨3,13,[]⟩,⟨5,13,[]⟩,⟨7,11,[]⟩,⟨9,9,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨23,15,[12]⟩,⟨31,6,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R04434

namespace NOTTKernel.R04434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04434

namespace NOTTKernel.R04434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04434

namespace NOTTKernel.R04434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04434

namespace NOTTKernel.R04434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04434

namespace NOTTKernel.R04434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04434

namespace NOTTKernel.R04434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R04434

namespace NOTTKernel.R04434
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,15,43],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04434
