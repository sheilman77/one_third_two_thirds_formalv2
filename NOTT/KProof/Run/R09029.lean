import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,23,85],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[8364636346700000,2,2,3],[49163536365330000,7,5,6],[37545754916190000000,1,8],[1171879155015000000000,5,6,8],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7]]⟩
def wire : List Int := (([9,7,-37621863131831,34,0,0,0,3835383572426,0,0,1,1,0,3825282562325,0,1,0,10101010101,2,1,0,3825282562325,0,1,0,10101010101,3,2,1,3815181552224,0,2,2,20202020202,1,20202020202,5,2,1,6041727676666,0,1,1,-4432890228682,7,3,1,6031626666565] ++ ([0,2,5,30303030303,3,-6649335343023,11,3,1,3972373269057,0,1,3,-471575150499,15,4,1,6188818383398,0,2,11,-8865780457364,7,-628766867332,21,3,1,6031626666565,0,1,5,30303030303,23,4,1,6021525656464,0,2,21,40404040404,7,40404040404,31,5,1,6178717373297,0,2] ++ [23,-785958584165,15,50505050505,47,5,1,40404040404,0,1,15,30742071714970,63,6,1,30303030303,0,2,47,60606060606,31,36890486057964,69,3,1,8604221993068,0,1,5,-7687482949206,71,4,1,8594120982967,0,2,69,40404040404,7,-10249977265608,79,5,1,8751312699800,0,2,71,-785958584165])) ++ (([15,-12812471582010,85,4,1,8594120982967,0,2,69,40404040404,21,-10249977265608,87,5,1,8584019972866,0,3,85,50505050505,71,50505050505,23,-12812471582010,95,6,1,8741211689699,0,3,87,-943150300998,79,60606060606,31,-15374965898412,111,6,1,2602898356806,0,2,79,36890486057964,47,-15374965898412,127,7] ++ [1,2592797346705,0,3,111,70707070707,95,43038900400958,63,-17937460214814,151,5,1,6011424646363,0,1,23,50505050505,159,6,1,6168616363196,0,2,151,-943150300998,31,60606060606,191,7,1,20202020202,0,2,159,43038900400958,63,70707070707,215,6,1,8573918962765,0,2,151,-15374965898412,87,60606060606]) ++ ([223,7,1,8731110679598,0,3,215,-1100342017831,159,-17937460214814,95,70707070707,255,8,1,2582696336604,0,3,223,49187314743952,191,-20499954531216,127,80808080808,341,5,1,6011424646363,0,1,85,12913481683020,343,6,1,6001323636262,0,2,341,60606060606,87,15496178019624,351,7,1,6158515353095,0,2] ++ [343,-1100342017831,95,18078874356228,383,8,1,10101010101,0,2,351,49187314743952,127,20661570692832,471,7,1,5991222626161,0,2,343,70707070707,215,18078874356228,479,8,1,6148414342994,0,3,471,-1257533734664,351,80808080808,223,20661570692832,511,9,1,0,0,3,479,55335729086946,383,90909090909,255,23244267029436])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,341,343,351,383,471,479,511],34,511,-37621863131831,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3835383572426,0,24310644766943,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,341,343,351,383,471,479,511]⟩] [⟨1,3825282562325,0,24300543756842,[(0, 10101010101)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,341,343,351,383,471,479,511]⟩]) (HAppend.hAppend [⟨2,3825282562325,0,24300543756842,[(0, 10101010101)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,343,351,383,471,479,511]⟩] [⟨3,3815181552224,0,24280341736640,[(2, 20202020202),(1, 20202020202)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,343,351,383,471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6041727676666,0,33019233507474,[(1, -4432890228682)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,341,343,351,383,471,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6031626666565,0,32988930477171,[(5, 30303030303),(3, -6649335343023)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,343,351,383,471,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3972373269057,0,24751916887139,[(3, -471575150499)],[11,15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6188818383398,0,33617697344503,[(11, -8865780457364),(7, -628766867332)],[15,31,47,63,79,95,111,127,159,191,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,6031626666565,0,38959951083130,[(5, 30303030303)],[21,23,31,63,85,87,95,127,151,159,191,215,223,255,341,343,351,383,471,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6021525656464,0,38919547042726,[(21, 40404040404),(7, 40404040404)],[23,31,63,87,95,127,151,159,191,215,223,255,343,351,383,471,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6178717373297,0,39705505626891,[(23, -785958584165),(15, 50505050505)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,40404040404,0,2875625629533,[(15, 30742071714970)],[47,63,111,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,30303030303,0,2815019568927,[(47, 60606060606),(31, 36890486057964)],[63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,8604221993068,0,56968118368651,[(5, -7687482949206)],[69,71,79,85,87,95,111,127,215,223,255,341,343,351,383,471,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,8594120982967,0,56927714328247,[(69, 40404040404),(7, -10249977265608)],[71,79,87,95,111,127,215,223,255,343,351,383,471,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,8751312699800,0,57713672912412,[(71, -785958584165),(15, -12812471582010)],[79,95,111,127,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,8594120982967,0,61151969560656,[(69, 40404040404),(21, -10249977265608)],[85,87,95,127,215,223,255,341,343,351,383,471,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,8584019972866,0,62848229883701,[(85, 50505050505),(71, 50505050505),(23, -12812471582010)],[87,95,127,215,223,255,343,351,383,471,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,8741211689699,0,63791380184699,[(87, -943150300998),(79, 60606060606),(31, -15374965898412)],[95,127,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,2602898356806,0,20823186854448,[(79, 36890486057964),(47, -15374965898412)],[111,127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,2592797346705,0,20752479783741,[(111, 70707070707),(95, 43038900400958),(63, -17937460214814)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,6011424646363,0,44840062598180,[(23, 50505050505)],[151,159,191,215,223,255,471,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,6168616363196,0,45783212899178,[(151, -943150300998),(31, 60606060606)],[159,191,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,20202020202,0,2744312498220,[(159, 43038900400958),(63, 70707070707)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨24,8573918962765,0,71331239755557,[(151, -15374965898412),(87, 60606060606)],[215,223,255,471,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,8731110679598,0,72431581773388,[(215, -1100342017831),(159, -17937460214814),(95, 70707070707)],[223,255,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,2582696336604,0,23244267029436,[(223, 49187314743952),(191, -20499954531216),(127, 80808080808)],[255,511]⟩]) (HAppend.hAppend (List.replicate 85 (default : Site)) [⟨27,6011424646363,0,48238487877636,[(85, 12913481683020)],[341,343,351,383,471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨28,6001323636262,0,48177881817030,[(341, 60606060606),(87, 15496178019624)],[343,351,383,471,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,6158515353095,0,49278223834861,[(343, -1100342017831),(95, 18078874356228)],[351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,10101010101,0,90909090909,[(351, 49187314743952),(127, 20661570692832)],[383,511]⟩]) (HAppend.hAppend (List.replicate 87 (default : Site)) [⟨31,5991222626161,0,54078195352282,[(343, 70707070707),(215, 18078874356228)],[471,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨32,6148414342994,0,55335729086946,[(471, -1257533734664),(351, 80808080808),(223, 20661570692832)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,0,0,0,[(479, 55335729086946),(383, 90909090909),(255, 23244267029436)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,151,159,191,215,223,255,341,343,351,383,471,479]⟩
def initial : Sparse.Cells := [(33, 355, 3502514318443030),(32, 121, -4601148477330372),(31, 26, -972513213484823),(30, 96, 473166192028537),(29, 40, -1553546369380825),(28, 12, -457235692664333),(27, 2, -76129094478891),(26, 138, -2281562738565033),(25, 55, -3182011728701540),(24, 14, -769230246656166),(23, 27, -158051813815959),(22, 13, -576854454506050),(21, 4, -172146853165684),(20, 56, -1097827987147310),(19, 14, -321774636367471),(18, 28, -1589315054476904),(17, 10, -536189590502894),(16, 2, -101956057844931),(15, 9, -504384267741948),(14, 4, -210937803265249),(13, 1, -49732135299618),(12, 14, -141692963512261),(11, 5, -72529913655139),(10, 9, -401480454681828),(9, 4, -172348873367704),(8, 1, -42014349320109),(7, 5, -226240272229989),(6, 2, -76126270504054),(5, 3, -130496140209211),(4, 1, -42044652350412),(3, 2, -75183120203056),(2, 1, -37611762121730),(1, 1, -37611762121730),(0, 1, -37621863131831)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,51,[]⟩,⟨5,18,[]⟩,⟨7,16,[]⟩]
def batchB003 : List Choice := [⟨11,31,[]⟩,⟨15,16,[]⟩,⟨21,6,[]⟩,⟨23,5,[]⟩,⟨31,6,[]⟩,⟨47,16,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩]
def batchB015 : List Choice := [⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,1,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨341,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨471,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB015))⟩
end NOTTKernel.R09029

namespace NOTTKernel.R09029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09029

namespace NOTTKernel.R09029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09029

namespace NOTTKernel.R09029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09029

namespace NOTTKernel.R09029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09029

namespace NOTTKernel.R09029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09029

namespace NOTTKernel.R09029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09029

namespace NOTTKernel.R09029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB015))
end NOTTKernel.R09029

namespace NOTTKernel.R09029
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,23,85],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09029
