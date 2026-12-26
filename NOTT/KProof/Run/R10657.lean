import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,95,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10049532212197,[],[[264313040526400000,3,5,6,5],[38432247410080000,7,7,8],[351364485372800000,6,8],[55035791330000000,1,0],[55035791330000000,1,1],[55035791330000000,1,2],[55035791330000000,1,3],[55035791330000000,1,4],[55035791330000000,1,5],[55035791330000000,1,6],[55035791330000000,1,7],[55035791330000000,1,8]]⟩
def wire : List Int := (([9,7,-33829197000479,24,0,0,0,3563177065922,0,0,1,1,0,3557673486789,0,1,0,5503579133,2,1,0,3557673486789,0,1,0,5503579133,3,2,1,4834172388431,0,2,2,-2552997803284,1,-2552997803284,5,2,1,3552169907656,0,1,1,11007158266,7,3,1,4828668809298] ++ [0,2,5,-3829496704926,3,16510737399,15,4,1,5068976357855,0,1,7,-961230194228,31,5,1,5063472778722,0,1,15,27517895665,47,5,1,2174531245769,0,1,15,14472225560430,63,6,1,2169027666636,0,2,47,33021474798,31,17366670672516,95,6,1,7701099604853,0,1,31,-15825760956786]) ++ ([127,7,1,4806654492767,0,2,95,20261115784602,63,-18463387782917,223,7,1,2897137775335,0,1,95,33627732806626,255,8,1,2692663249,0,2,223,23155560896688,127,38431694636144,259,3,1,4831479725182,0,1,3,8077989747,263,4,1,4825976146049,0,2,259,22014316532,7,10770652996,271,5] ++ ([1,5066283694606,0,2,263,-1201537742785,15,13463316245,287,6,1,5060780115473,0,2,271,33021474798,31,16155979494,303,6,1,2171838582520,0,2,271,17366670672516,47,16155979494,319,7,1,2166335003387,0,3,303,38525053931,287,20261115784602,63,18848642743,351,7,1,7698406941604,0,2,287,-18463387782917] ++ [95,18848642743,383,8,1,4803961829518,0,3,351,23155560896688,319,-21101014609048,127,21541305992,479,8,1,2894445112086,0,2,351,38431694636144,223,21541305992,511,9,1,0,0,3,479,26050006008774,383,43235656465662,255,24233969241])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,223,255,259,263,271,287,303,319,351,383,479,511],24,511,-33829197000479,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3563177065922,0,29723571695941,[],[0,1,2,3,5,7,15,31,47,63,95,127,223,255,259,263,271,287,303,319,351,383,479,511]⟩] [⟨1,3557673486789,0,29718068116808,[(0, 5503579133)],[1,3,5,7,15,31,47,63,95,127,223,255,259,263,271,287,303,319,351,383,479,511]⟩]) (HAppend.hAppend [⟨2,3557673486789,0,31000070597583,[(0, 5503579133)],[2,3,7,15,31,47,63,95,127,223,255,259,263,271,287,303,319,351,383,479,511]⟩] (HAppend.hAppend [⟨3,4834172388431,0,33553068400867,[(2, -2552997803284),(1, -2552997803284)],[3,7,15,31,47,63,95,127,223,255,259,263,271,287,303,319,351,383,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3552169907656,0,29707060958542,[(1, 11007158266)],[5,7,15,31,47,63,95,127,223,255,263,271,287,303,319,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4828668809298,0,33536557663468,[(5, -3829496704926),(3, 16510737399)],[7,15,31,47,63,95,127,223,255,263,271,287,303,319,351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,5068976357855,0,34497787857696,[(7, -961230194228)],[15,31,47,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5063472778722,0,37359211494984,[(15, 27517895665)],[31,63,95,127,223,255,287,319,351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,2174531245769,0,20025562297266,[(15, 14472225560430)],[47,63,127,255,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,2169027666636,0,19992540822468,[(47, 33021474798),(31, 17366670672516)],[63,127,255,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,7701099604853,0,56807527672555,[(31, -15825760956786)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨11,4806654492767,0,38455928605385,[(95, 20261115784602),(63, -18463387782917)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨12,2897137775335,0,23179794865929,[(95, 33627732806626)],[223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,2692663249,0,24233969241,[(223, 23155560896688),(127, 38431694636144)],[255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,4831479725182,0,38360314156808,[(3, 8077989747)],[259,263,271,287,303,319,351,383,479,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,4825976146049,0,38338299840276,[(259, 22014316532),(7, 10770652996)],[263,271,287,303,319,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5066283694606,0,39539837583061,[(263, -1201537742785),(15, 13463316245)],[271,287,303,319,351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,5060780115473,0,42395757641216,[(271, 33021474798),(31, 16155979494)],[287,319,351,383,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,2171838582520,0,22173166910545,[(271, 17366670672516),(47, 16155979494)],[303,319,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,2166335003387,0,22134641856614,[(303, 38525053931),(287, 20261115784602),(63, 18848642743)],[319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,7698406941604,0,64481700644918,[(287, -18463387782917),(95, 18848642743)],[351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,4803961829518,0,43235656465662,[(351, 23155560896688),(319, -21101014609048),(127, 21541305992)],[383,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨22,2894445112086,0,26050006008774,[(351, 38431694636144),(223, 21541305992)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(479, 26050006008774),(383, 43235656465662),(255, 24233969241)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,223,255,259,263,271,287,303,319,351,383,479]⟩
def initial : Sparse.Cells := [(23, 80, 419686158644807),(22, 17, -300419104068833),(21, 51, -1942216190649607),(20, 14, -778769687604188),(19, 28, -555557713007347),(18, 11, -233084687635776),(17, 11, -415088004211815),(16, 8, -302236963110524),(15, 5, -183023429820182),(14, 2, -72737226469766),(13, 12, 14162063834435),(12, 3, -59757765288637),(11, 9, -341432105292288),(10, 3, -160640963708515),(9, 6, -130794162240077),(8, 3, -69829557843862),(7, 3, -113163680838157),(6, 3, -113246234525152),(5, 3, -110362543942468),(4, 1, -33812686263080),(3, 2, -72753382449260),(2, 1, -33823693421346),(1, 1, -33823693421346),(0, 1, -33829197000479)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,2,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10657

namespace NOTTKernel.R10657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10657

namespace NOTTKernel.R10657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10657

namespace NOTTKernel.R10657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10657

namespace NOTTKernel.R10657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10657

namespace NOTTKernel.R10657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10657

namespace NOTTKernel.R10657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,95,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10657
