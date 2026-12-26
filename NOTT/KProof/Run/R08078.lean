import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,7,119],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033375128800,[],[[154290776370700000,4,3,4],[30262295052200000,7,4,5],[281903074543100000,4,5,6],[15470796548070000000,1,7],[1068924221935000000000,5,6,7],[41718911000000000,1,0],[41718911000000000,1,1],[41718911000000000,1,2],[41718911000000000,1,3],[41718911000000000,1,4],[41718911000000000,1,5],[41718911000000000,1,6]]⟩
def wire : List Int := (([8,7,-11932648687232,27,0,0,0,1576282892504,0,0,1,1,0,1572111001404,0,1,0,4171891100,2,1,0,1572111001404,0,1,0,4171891100,3,2,1,1680262795502,0,2,2,-216303588196,1,-216303588196,5,2,1,2637657577292,0,1,1,-2131093151776,7,3,1,4019959031593] ++ ([0,2,5,-4146904362903,3,-7019088708273,11,3,1,20859455498,0,1,3,4978210020012,15,4,1,2360555691589,0,2,11,-9358784944364,7,6637613360016,21,3,1,285670915959,0,1,5,7055959983999,23,4,1,1667972370260,0,2,21,-5529205817204,7,9407946645332,31,5,1,8569030256,0,2] ++ [23,8297016700020,15,11759933306665,37,3,1,2635459007714,0,1,5,6595708734,39,4,1,4017760462015,0,2,37,-5529205817204,7,8794278312,47,5,1,2358357122011,0,2,39,8297016700020,15,10992847890,53,4,1,283472346381,0,2,37,9407946645332,21,8794278312,55,5,1,1665773800682,0,3])) ++ ([53,-6911507271505,39,11759933306665,23,10992847890,63,6,1,6370460678,0,3,55,9956420040024,47,14111919967998,31,13191417468,71,4,1,4491744003787,0,1,7,-1887139888776,79,5,1,2832340663783,0,2,71,8297016700020,15,-2358924860970,87,5,1,2139757342454,0,2,71,11759933306665,23,-2358924860970,95,6] ++ ([1,480354002450,0,3,87,9956420040024,79,14111919967998,31,-2830709833164,103,5,1,4489545434209,0,2,71,10992847890,39,-2358924860970,111,6,1,2830142094205,0,3,103,9956420040024,79,13191417468,47,-2830709833164,119,6,1,2137558772876,0,3,103,14111919967998,87,13191417468,55,-2830709833164,127,7,1,478155432872] ++ [0,4,119,11615823380028,111,16463906629331,95,15389987046,63,-3302494805358,247,7,1,1659403340004,0,1,119,3347088030104,255,8,1,0,0,2,247,13275226720032,127,3825243462976])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,247,255],27,255,-11932648687232,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1576282892504,0,7703166760303,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend [⟨1,1572111001404,0,7698994869203,[(0, 4171891100)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,247,255]⟩] [⟨2,1572111001404,0,7698994869203,[(0, 4171891100)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩])) (HAppend.hAppend [⟨3,1680262795502,0,7915298457399,[(2, -216303588196),(1, -216303588196)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2637657577292,0,10359710941901,[(1, -2131093151776)],[5,7,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4019959031593,0,18240903420438,[(5, -4146904362903),(3, -7019088708273)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,20859455498,0,2937088437387,[(3, 4978210020012)],[11,15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2360555691589,0,12295873381751,[(11, -9358784944364),(7, 6637613360016)],[15,31,47,63,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,285670915959,0,3303750957902,[(5, 7055959983999)],[21,23,31,53,55,63,87,95,119,127,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1667972370260,0,8832956775106,[(21, -5529205817204),(7, 9407946645332)],[23,31,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,8569030256,0,535940075086,[(23, 8297016700020),(15, 11759933306665)],[31,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,2635459007714,0,12975608071469,[(5, 6595708734)],[37,39,47,53,55,63,103,111,119,127,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4017760462015,0,22239102004307,[(37, -5529205817204),(7, 8794278312)],[39,47,55,63,103,111,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,2358357122011,0,14634668625616,[(39, 8297016700020),(15, 10992847890)],[47,63,111,127,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,283472346381,0,3567661426137,[(37, 9407946645332),(21, 8794278312)],[53,55,63,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,1665773800682,0,10479168697642,[(53, -6911507271505),(39, 11759933306665),(23, 10992847890)],[55,63,119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,6370460678,0,522748657618,[(55, 9956420040024),(47, 14111919967998),(31, 13191417468)],[63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,4491744003787,0,25556986796711,[(7, -1887139888776)],[71,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,2832340663783,0,17952553418020,[(71, 8297016700020),(15, -2358924860970)],[79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,2139757342454,0,13797053490046,[(71, 11759933306665),(23, -2358924860970)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,480354002450,0,3840633450022,[(87, 9956420040024),(79, 14111919967998),(31, -2830709833164)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,4489545434209,0,29552986811002,[(71, 10992847890),(39, -2358924860970)],[103,111,119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,2830142094205,0,20289150092307,[(103, 9956420040024),(79, 13191417468),(47, -2830709833164)],[111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,2137558772876,0,15441066843004,[(103, 14111919967998),(87, 13191417468),(55, -2830709833164)],[119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,478155432872,0,3825243462976,[(119, 11615823380028),(111, 16463906629331),(95, 15389987046),(63, -3302494805358)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 119 (default : Site)) [⟨25,1659403340004,0,13275226720032,[(119, 3347088030104)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,0,0,0,[(247, 13275226720032),(127, 3825243462976)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,247]⟩
def initial : Sparse.Cells := [(26, 124, 472316405398310),(25, 24, -169296639981058),(24, 100, -59516742199000),(23, 24, -249626752703554),(22, 24, -334654630770276),(21, 7, -147688362780006),(20, 24, -57379635943186),(19, 7, -77194720027356),(18, 8, -118771289400456),(17, 3, -62195632162341),(16, 28, 331251854320),(15, 10, -95312351262814),(14, 2, -11639843279439),(13, 9, -112519061711250),(12, 4, -76090009717455),(11, 1, -14052974239174),(10, 9, -18527538041050),(9, 4, -40843188341130),(8, 1, -7003609963909),(7, 5, -69672083033325),(6, 2, -14333140728632),(5, 3, -56534212496013),(4, 1, -14059569947908),(3, 2, -24289560768656),(2, 1, -11928476796132),(1, 1, -11928476796132),(0, 1, -11932648687232)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,4,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩,⟨21,8,[]⟩,⟨23,4,[]⟩,⟨31,3,[]⟩,⟨37,2,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08078

namespace NOTTKernel.R08078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08078

namespace NOTTKernel.R08078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08078

namespace NOTTKernel.R08078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08078

namespace NOTTKernel.R08078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08078

namespace NOTTKernel.R08078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08078

namespace NOTTKernel.R08078
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,7,119],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08078
