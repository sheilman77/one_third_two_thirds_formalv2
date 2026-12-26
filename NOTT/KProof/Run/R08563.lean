import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,5,69],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10050366798744,[],[[322734135758100000,4,5,6],[18912634373100000,7,4,6],[32336372074240000000,1,7],[1654053847528000000000,5,6,7],[62958498430000000,1,0],[62958498430000000,1,1],[62958498430000000,1,2],[62958498430000000,1,3],[62958498430000000,1,4],[62958498430000000,1,5],[62958498430000000,1,6]]⟩
def wire : List Int := (([8,7,-28617877089546,30,0,0,0,3277708156322,0,0,1,1,0,3271412306479,0,1,0,6295849843,2,1,0,3271412306479,0,1,0,6295849843,3,2,1,3265116456636,0,2,2,12591699686,1,12591699686,5,2,1,5624194282340,0,1,1,-4705563951722,7,3,1,5617898432497] ++ ([0,2,5,18887549529,3,-7058345927583,11,3,1,3493771057625,0,1,3,-685963802967,15,4,1,5846553033486,0,2,11,-9411127903444,7,-914618403956,21,3,1,3256561467844,0,1,5,7102898443488,23,4,1,3250265618001,0,2,21,25183399372,7,9470531257984,31,5,1,3478920218990,0,2] ++ [23,-1143273004945,15,11838164072480,43,4,1,25183399370,0,1,11,13874350633020,47,5,1,2377965375231,0,2,43,-11763909879305,15,17342938291275,63,6,1,10332560735,0,2,47,14205796886976,31,20811525949530,69,3,1,7193445081501,0,1,5,-4707752397483,71,4,1,7187149231658,0,2,69,25183399372])) ++ (([7,-6277003196644,79,5,1,7415803832647,0,2,71,-1143273004945,15,-7846253995805,85,4,1,4825812267005,0,2,69,9470531257984,21,-6277003196644,87,5,1,4819516417162,0,3,85,31479249215,71,11838164072480,23,-7846253995805,95,6,1,5048171018151,0,3,87,-1371927605934,79,14205796886976,31,-9415504794966,111,6] ++ [1,3947216174392,0,2,79,20811525949530,47,-9415504794966,127,7,1,1579583359896,0,3,111,16573429701472,95,24280113607785,63,-10984755594127,197,4,1,5613861721605,0,1,69,6318333439584,199,5,1,5607565871762,0,2,197,31479249215,71,7897916799480,207,6,1,5836220472751,0,2,199,-1371927605934,79,9477500159376]) ++ ([213,5,1,3246228907109,0,2,197,11838164072480,85,7897916799480,215,6,1,3239933057266,0,3,213,37775099058,199,14205796886976,87,9477500159376,223,7,1,3468587658255,0,3,215,-1600582206923,207,16573429701472,95,11057083519272,239,7,1,2367632814496,0,2,207,24280113607785,111,11057083519272,255,8,1,0] ++ [0,3,239,18941062515968,223,27748701266040,127,12636666879168])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,197,199,207,213,215,223,239,255],30,255,-28617877089546,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3277708156322,0,17301072672294,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,197,199,207,213,215,223,239,255]⟩] (HAppend.hAppend [⟨1,3271412306479,0,17294776822451,[(0, 6295849843)],[1,3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,197,199,207,213,215,223,239,255]⟩] [⟨2,3271412306479,0,17294776822451,[(0, 6295849843)],[2,3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3265116456636,0,17282185122765,[(2, 12591699686),(1, 12591699686)],[3,7,11,15,23,31,43,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5624194282340,0,28448246072486,[(1, -4705563951722)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,197,199,207,213,215,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5617898432497,0,30790695487610,[(5, 18887549529),(3, -7058345927583)],[7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3493771057625,0,17968148925732,[(3, -685963802967)],[11,15,31,43,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5846553033486,0,33200646463292,[(11, -9411127903444),(7, -914618403956)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,3256561467844,0,21345347628998,[(5, 7102898443488)],[21,23,31,63,85,87,95,127,213,215,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3250265618001,0,21320164229626,[(21, 25183399372),(7, 9470531257984)],[23,31,63,87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,3478920218990,0,22463437234571,[(23, -1143273004945),(15, 11838164072480)],[31,63,95,127,223,255]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨11,25183399370,0,4093798292712,[(11, 13874350633020)],[43,47,63,111,127,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2377965375231,0,15857708172017,[(43, -11763909879305),(15, 17342938291275)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,10332560735,0,1651911285041,[(47, 14205796886976),(31, 20811525949530)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,7193445081501,0,43554342215639,[(5, -4707752397483)],[69,71,79,85,87,95,111,127,197,199,207,213,215,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,7187149231658,0,47383016953499,[(69, 25183399372),(7, -6277003196644)],[71,79,87,95,111,127,199,207,215,223,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,7415803832647,0,50021622530170,[(71, -1143273004945),(15, -7846253995805)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4825812267005,0,34083810957655,[(69, 9470531257984),(21, -6277003196644)],[85,87,95,127,213,215,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,4819516417162,0,35544852881019,[(85, 31479249215),(71, 11838164072480),(23, -7846253995805)],[87,95,127,215,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5048171018151,0,36916780486953,[(87, -1371927605934),(79, 14205796886976),(31, -9415504794966)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,3947216174392,0,29210096580640,[(79, 20811525949530),(47, -9415504794966)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,1579583359896,0,12636666879168,[(111, 16573429701472),(95, 24280113607785),(63, -10984755594127)],[127,255]⟩]) (HAppend.hAppend (List.replicate 69 (default : Site)) [⟨22,5613861721605,0,38024058230655,[(69, 6318333439584)],[197,199,207,213,215,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,5607565871762,0,40353915946093,[(197, 31479249215),(71, 7897916799480)],[199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,5836220472751,0,43221176123753,[(199, -1371927605934),(79, 9477500159376)],[207,223,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨25,3246228907109,0,26185894158175,[(197, 11838164072480),(85, 7897916799480)],[213,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,3239933057266,0,26148119059117,[(213, 37775099058),(199, 14205796886976),(87, 9477500159376)],[215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,3468587658255,0,27748701266040,[(215, -1600582206923),(207, 16573429701472),(95, 11057083519272)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,2367632814496,0,18941062515968,[(207, 24280113607785),(111, 11057083519272)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 18941062515968),(223, 27748701266040),(127, 12636666879168)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,69,71,79,85,87,95,111,127,197,199,207,213,215,223,239]⟩
def initial : Sparse.Cells := [(29, 150, 730438138795930),(28, 30, -377236281134050),(27, 60, -1231821594058590),(26, 18, -369577009464976),(25, 3, -65118182753389),(24, 14, -473086167291228),(23, 5, -161527070058753),(22, 1, -31706564149324),(21, 60, -651857950202950),(20, 16, -420985040660164),(19, 28, -901974291937996),(18, 10, -308849067978648),(17, 2, -61045616275505),(16, 9, -389996960637189),(15, 4, -161443652356564),(14, 1, -38024897588908),(13, 16, -98160584340290),(12, 7, -152383280003983),(11, 2, -30821205419928),(10, 9, -232521616090909),(9, 4, -102390398151709),(8, 1, -26214246747937),(7, 5, -184748946281820),(6, 2, -58569906685968),(5, 3, -104612928577096),(4, 1, -33317145191425),(3, 2, -57197979080034),(2, 1, -28611581239703),(1, 1, -28611581239703),(0, 1, -28617877089546)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,19,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨11,13,[]⟩,⟨15,4,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨43,8,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨197,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩]
def batchB024 : List Choice := [⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB024)⟩
end NOTTKernel.R08563

namespace NOTTKernel.R08563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08563

namespace NOTTKernel.R08563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08563

namespace NOTTKernel.R08563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08563

namespace NOTTKernel.R08563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08563

namespace NOTTKernel.R08563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB024 : batchB024.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08563

namespace NOTTKernel.R08563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB024)
end NOTTKernel.R08563

namespace NOTTKernel.R08563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,5,69],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08563
