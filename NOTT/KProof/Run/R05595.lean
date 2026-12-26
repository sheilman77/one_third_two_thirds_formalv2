import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05595
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,2,111],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10097453025056,[],[[35985029108480000,7,4,5],[32007485445760000,7,5,6],[16125559004200000000,1,7],[1600374272288000000000,5,6,7],[121816281320000000,1,0],[121816281320000000,1,1],[121816281320000000,1,2],[121816281320000000,1,3],[121816281320000000,1,4],[121816281320000000,1,5],[121816281320000000,1,6]]⟩
def wire : List Int := (([8,2,-13285407303167,29,0,0,0,1697827297342,0,0,1,1,0,1685645669210,0,1,0,12181628132,2,1,1,4081565992253,0,1,0,-2383738694911,3,2,1,4069384364121,0,2,2,24363256264,1,-4767477389822,5,2,1,1673464041078,0,1,1,24363256264,7,3,1,4951610634481] ++ ([0,2,5,-9834439780209,3,-2646678811080,9,2,1,1673464041078,0,1,1,24363256264,11,3,1,4057202735989,0,2,9,-7151216084733,3,36544884396,13,3,1,1661282412946,0,2,9,36544884396,5,36544884396,15,4,1,4939429006349,0,3,13,-13112586373612,11,-3528905081440,7,48726512528,23,4] ++ [1,446518197010,0,1,7,18020369749884,31,5,1,434336568878,0,2,23,60908140660,15,22525462187355,39,4,1,4541637321867,0,1,7,1639893250456,47,5,1,4529455693735,0,2,39,60908140660,15,2049866563070,55,5,1,36544884396,0,2,39,22525462187355,23,2049866563070,63,6,1,24363256264])) ++ (([0,3,55,73089768792,47,27030554624826,31,2459839875684,66,2,1,4069384364121,0,1,2,24363256264,67,3,1,4057202735989,0,2,66,36544884396,3,36544884396,71,4,1,4939429006349,0,2,67,-3528905081440,7,48726512528,75,4,1,4045021107857,0,2,67,48726512528,11,48726512528,79,5] ++ [1,4927247378217,0,3,75,-4411131351800,71,60908140660,15,60908140660,87,5,1,434336568878,0,2,71,22525462187355,23,60908140660,95,6,1,422154940746,0,3,87,73089768792,79,27030554624826,31,73089768792,103,5,1,4529455693735,0,2,71,2049866563070,39,60908140660,111,6,1,4517274065603,0,3]) ++ ([103,73089768792,79,2459839875684,47,73089768792,119,6,1,24363256264,0,3,103,27030554624826,87,2459839875684,55,73089768792,127,7,1,12181628132,0,4,119,85271396924,111,31535647062297,95,2869813188298,63,85271396924,239,7,1,4505092437471,0,1,111,85271396924,255,8,1,0,0,2,239,36040739499768] ++ [127,97453025056])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,239,255],29,255,-13285407303167,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1697827297342,0,10528155607913,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend [⟨1,1685645669210,0,10515973979781,[(0, 12181628132)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,239,255]⟩] [⟨2,4081565992253,0,17703734948910,[(0, -2383738694911)],[2,3,7,11,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,239,255]⟩])) (HAppend.hAppend [⟨3,4069384364121,0,17679371692646,[(2, 24363256264),(1, -4767477389822)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1673464041078,0,10491610723517,[(1, 24363256264)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4951610634481,0,20326050503726,[(5, -9834439780209),(3, -2646678811080)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1673464041078,0,12091984995803,[(1, 24363256264)],[9,11,13,15,31,47,63,75,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,4057202735989,0,21639121403579,[(9, -7151216084733),(3, 36544884396)],[11,15,31,47,63,75,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1661282412946,0,12055440111407,[(9, 36544884396),(5, 36544884396)],[13,15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4939429006349,0,25168026485019,[(13, -13112586373612),(11, -3528905081440),(7, 48726512528)],[15,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,446518197010,0,2305680753842,[(7, 18020369749884)],[23,31,55,63,87,95,119,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,434336568878,0,2642564297664,[(23, 60908140660),(15, 22525462187355)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,4541637321867,0,22781276378127,[(7, 1639893250456)],[39,47,55,63,103,111,119,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4529455693735,0,27213279046806,[(39, 60908140660),(15, 2049866563070)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,36544884396,0,255814190772,[(39, 22525462187355),(23, 2049866563070)],[55,63,119,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,24363256264,0,182724421980,[(55, 73089768792),(47, 27030554624826),(31, 2459839875684)],[63,127,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend [⟨16,4069384364121,0,21675666287975,[(2, 24363256264)],[66,67,71,75,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend [⟨17,4057202735989,0,21639121403579,[(66, 36544884396),(3, 36544884396)],[67,71,75,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4939429006349,0,25168026485019,[(67, -3528905081440),(7, 48726512528)],[71,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,4045021107857,0,25586689486380,[(67, 48726512528),(11, 48726512528)],[75,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,4927247378217,0,29997820838180,[(75, -4411131351800),(71, 60908140660),(15, 60908140660)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,434336568878,0,2642564297664,[(71, 22525462187355),(23, 60908140660)],[87,95,119,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,422154940746,0,2967266213354,[(87, 73089768792),(79, 27030554624826),(31, 73089768792)],[95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,4529455693735,0,27213279046806,[(71, 2049866563070),(39, 60908140660)],[103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,4517274065603,0,31633100087353,[(103, 73089768792),(79, 2459839875684),(47, 73089768792)],[111,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,24363256264,0,182724421980,[(103, 27030554624826),(87, 2459839875684),(55, 73089768792)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,12181628132,0,97453025056,[(119, 85271396924),(111, 31535647062297),(95, 2869813188298),(63, 85271396924)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨27,4505092437471,0,36040739499768,[(111, 85271396924)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,0,0,0,[(239, 36040739499768),(127, 97453025056)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,66,67,71,75,79,87,95,103,111,119,127,239]⟩
def initial : Sparse.Cells := [(28, 172, 1640801705179556),(27, 40, -761483283606034),(26, 132, 947791609487478),(25, 24, 113661861746235),(24, 40, -764894139482994),(23, 9, -166383857305887),(22, 40, 111461353236404),(21, 9, 5611145938107),(20, 20, -429443102424820),(19, 6, -102940749361512),(18, 6, -121723315229844),(17, 3, -49220633895297),(16, 1, -15644782741814),(15, 28, 106910011323985),(14, 6, 8582483996673),(13, 11, -219725772641807),(12, 3, -57142465876443),(11, 11, -6779578149243),(10, 3, -8001036378159),(9, 8, -179164963691904),(8, 2, -26424635068750),(7, 3, -54012474541383),(6, 1, -13248862418771),(5, 3, -62062145627811),(4, 1, -13248862418771),(3, 2, -33685485806671),(2, 1, -15669145998078),(1, 1, -13273225675035),(0, 1, -13285407303167)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨66,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05595

namespace NOTTKernel.R05595
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05595

namespace NOTTKernel.R05595
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05595

namespace NOTTKernel.R05595
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05595

namespace NOTTKernel.R05595
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05595

namespace NOTTKernel.R05595
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05595

namespace NOTTKernel.R05595
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,2,111],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05595
