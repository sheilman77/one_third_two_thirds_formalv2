import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,5,77],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10076536905784,[],[[38075976665720000,7,4,5],[30962011667140000,7,5,6],[18579998198790000000,1,7],[1247768460058000000000,5,6,7],[95671132230000000,1,0],[95671132230000000,1,1],[95671132230000000,1,2],[95671132230000000,1,3],[95671132230000000,1,4],[95671132230000000,1,5],[95671132230000000,1,6]]⟩
def wire : List Int := (([8,6,-15449835830962,31,0,0,0,1924969612438,0,0,1,1,0,1915402499215,0,1,0,9567113223,2,1,1,1915402499215,0,1,0,9567113223,3,2,1,1905835385992,0,2,2,19134226446,1,19134226446,5,2,1,3923164646037,0,1,1,-4015524293644,7,3,1,4859975932841] ++ ([0,2,5,-2810433860412,3,-8862421640547,9,2,1,1905835385992,0,1,1,19134226446,11,3,1,1896268272769,0,2,9,28701339669,3,28701339669,13,3,1,3913597532814,0,2,9,-6023286440466,5,28701339669,15,4,1,4850408819618,0,3,13,-3747245147216,11,-11816562187396,7,38268452892,23,4] ++ [1,96432753020,0,1,7,19054172719284,31,5,1,86865639797,0,2,23,47835566115,15,23817715899105,39,4,1,4792244519490,0,1,7,270925653404,47,5,1,4782677406267,0,2,39,47835566115,15,338657066755,55,5,1,28701339669,0,2,39,23817715899105,23,338657066755,63,6,1,19134226446])) ++ (([0,3,55,57402679338,47,28581259078926,31,406388480106,69,3,1,4514261779412,0,1,5,-1773291400125,71,4,1,5451073066216,0,2,69,-3747245147216,7,-2364388533500,77,4,1,4504694666189,0,2,69,38268452892,13,-2364388533500,79,5,1,5441505952993,0,3,77,-4684056434020,71,47835566115,15,-2955485666875] ++ [87,5,1,687529886395,0,2,71,23817715899105,23,-2955485666875,95,6,1,677962773172,0,3,87,57402679338,79,28581259078926,31,-3546582800250,103,5,1,5383341652865,0,2,71,338657066755,39,-2955485666875,111,6,1,5373774539642,0,3,103,57402679338,79,406388480106,47,-3546582800250,119,6,1,619798473044]) ++ ([0,3,103,28581259078926,87,406388480106,55,-3546582800250,127,7,1,610231359821,0,4,119,66969792561,111,33344802258747,95,474119893457,63,-4137679933625,205,5,1,3894463306368,0,1,77,3051156799105,207,6,1,4831274593172,0,2,205,-5620867720824,79,3661388158926,223,7,1,67731413351,0,2,207,33344802258747] ++ [95,4271619518747,239,7,1,4763543179821,0,2,207,474119893457,111,4271619518747,255,8,1,0,0,3,239,38108345438568,223,541851306808,127,4881850878568])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,205,207,223,239,255],31,255,-15449835830962,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1924969612438,0,11360683109442,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,205,207,223,239,255]⟩] (HAppend.hAppend [⟨1,1915402499215,0,11351115996219,[(0, 9567113223)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,205,207,223,239,255]⟩] [⟨2,1915402499215,0,11351115996219,[(0, 9567113223)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1905835385992,0,11331981769773,[(2, 19134226446),(1, 19134226446)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3923164646037,0,17383969549908,[(1, -4015524293644)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4859975932841,0,20194403410320,[(5, -2810433860412),(3, -8862421640547)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1905835385992,0,13180414476427,[(1, 19134226446)],[9,11,13,15,31,47,63,77,79,95,111,127,205,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1896268272769,0,13151713136758,[(9, 28701339669),(3, 28701339669)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3913597532814,0,21221030176938,[(9, -6023286440466),(5, 28701339669)],[13,15,31,47,63,77,79,95,111,127,205,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4850408819618,0,24968275324154,[(13, -3747245147216),(11, -11816562187396),(7, 38268452892)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,96432753020,0,1140230691036,[(7, 19054172719284)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,86865639797,0,1150559425049,[(23, 47835566115),(15, 23817715899105)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,4792244519490,0,24619289523386,[(7, 270925653404)],[39,47,55,63,103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,4782677406267,0,29325430023869,[(39, 47835566115),(15, 338657066755)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,28701339669,0,801573624281,[(39, 23817715899105),(23, 338657066755)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,19134226446,0,744170944943,[(55, 57402679338),(47, 28581259078926),(31, 406388480106)],[63,127,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,4514261779412,0,24941344256782,[(5, -1773291400125)],[69,71,77,79,87,95,103,111,119,127,205,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,5451073066216,0,28688589403998,[(69, -3747245147216),(7, -2364388533500)],[71,79,87,95,103,111,119,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨18,4504694666189,0,28710673470461,[(69, 38268452892),(13, -2364388533500)],[77,79,95,111,127,205,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,5441505952993,0,33394729904481,[(77, -4684056434020),(71, 47835566115),(15, -2955485666875)],[79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,687529886395,0,4870873504893,[(71, 23817715899105),(23, -2955485666875)],[87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,677962773172,0,4813470825555,[(87, 57402679338),(79, 28581259078926),(31, -3546582800250)],[95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,5383341652865,0,33530079750055,[(71, 338657066755),(39, -2955485666875)],[103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,5373774539642,0,38226653137315,[(103, 57402679338),(79, 406388480106),(47, -3546582800250)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,619798473044,0,4948820671129,[(103, 28581259078926),(87, 406388480106),(55, -3546582800250)],[119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,610231359821,0,4881850878568,[(119, 66969792561),(111, 33344802258747),(95, 474119893457),(63, -4137679933625)],[127,255]⟩]) (HAppend.hAppend (List.replicate 77 (default : Site)) [⟨26,3894463306368,0,28265785844731,[(77, 3051156799105)],[205,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,4831274593172,0,33886653565555,[(205, -5620867720824),(79, 3661388158926)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,67731413351,0,541851306808,[(207, 33344802258747),(95, 4271619518747)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,4763543179821,0,38108345438568,[(207, 474119893457),(111, 4271619518747)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(239, 38108345438568),(223, 541851306808),(127, 4881850878568)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,205,207,223,239]⟩
def initial : Sparse.Cells := [(30, 216, 1620289817459832),(29, 51, -1166731475469786),(28, 51, 242012054471214),(27, 18, -427489590998508),(26, 3, -57637635231774),(25, 114, 17318204287476),(24, 20, -40192702023676),(23, 33, -888739486672155),(22, 7, -180435225203567),(21, 33, -71668239306375),(20, 7, -30169248676527),(19, 15, -407910174988152),(18, 3, -66791105629089),(17, 4, -102902834294699),(16, 1, -21229084411508),(15, 28, 16409843557230),(14, 6, -11222264255306),(13, 11, -267879321634642),(12, 3, -70020562175263),(11, 11, -23697109778202),(10, 3, -13670820977623),(9, 8, -200711522691764),(8, 2, -40871512603473),(7, 3, -46177299454872),(6, 1, -15421134491293),(5, 3, -70833339135475),(4, 1, -19455793011383),(3, 2, -30842268982586),(2, 1, -15440268717739),(1, 1, -15440268717739),(0, 1, -15449835830962)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,16,[]⟩,⟨3,15,[]⟩,⟨5,7,[]⟩,⟨7,13,[]⟩,⟨9,2,[]⟩,⟨11,1,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,20,[]⟩,⟨31,3,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,3,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩]
def batchB016 : List Choice := [⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB016)⟩
end NOTTKernel.R05638

namespace NOTTKernel.R05638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05638

namespace NOTTKernel.R05638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05638

namespace NOTTKernel.R05638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05638

namespace NOTTKernel.R05638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05638

namespace NOTTKernel.R05638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05638

namespace NOTTKernel.R05638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB016)
end NOTTKernel.R05638

namespace NOTTKernel.R05638
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,5,77],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05638
