import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06265
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,127,3],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10057606591051,[],[[52239946508740000,7,7,8],[477600534912600000,6,8],[64007323390000000,1,0],[64007323390000000,1,1],[64007323390000000,1,2],[64007323390000000,1,3],[64007323390000000,1,4],[64007323390000000,1,5],[64007323390000000,1,6],[64007323390000000,1,7],[64007323390000000,1,8]]⟩
def wire : List Int := (([9,2,-47507866657770,32,0,0,0,4833611940175,0,0,1,1,0,4827211207836,0,1,0,6400732339,2,1,1,4827211207836,0,1,0,6400732339,3,2,1,6563402843441,0,2,2,-3472383271210,1,-3472383271210,5,2,1,4820810475497,0,1,1,12801464678,7,3,1,6557002111102] ++ ([0,2,5,-5208574906815,3,19202197017,9,2,1,4820810475497,0,1,1,12801464678,11,3,1,6557002111102,0,2,9,-5208574906815,3,19202197017,13,3,1,4814409743158,0,2,9,19202197017,5,19202197017,15,4,1,6550601378763,0,3,13,-6944766542420,11,25602929356,7,25602929356,23,4] ++ [1,6550601378763,0,1,7,25602929356,31,5,1,6544200646424,0,2,23,32003661695,15,32003661695,39,4,1,6550601378763,0,1,7,25602929356,47,5,1,6544200646424,0,2,39,32003661695,15,32003661695,55,5,1,6544200646424,0,2,39,32003661695,23,32003661695,63,6,1,6537799914085])) ++ (([0,3,55,38404394034,47,38404394034,31,38404394034,95,6,1,6537799914085,0,1,31,38404394034,127,7,1,6531399181746,0,2,95,44805126373,63,44805126373,255,8,1,2579928059,0,1,127,52230554029496,259,3,1,6560822915382,0,1,3,7739784177,263,4,1,6554422183043,0,2] ++ [259,25602929356,7,10319712236,267,4,1,6554422183043,0,2,259,25602929356,11,10319712236,271,5,1,6548021450704,0,3,267,32003661695,263,32003661695,15,12899640295,279,5,1,6548021450704,0,2,263,32003661695,23,12899640295,287,6,1,6541620718365,0,3,279,38404394034,271,38404394034,31,15479568354]) ++ ([295,5,1,6548021450704,0,2,263,32003661695,39,12899640295,303,6,1,6541620718365,0,3,295,38404394034,271,38404394034,47,15479568354,311,6,1,6541620718365,0,3,295,38404394034,279,38404394034,55,15479568354,319,7,1,6535219986026,0,4,311,44805126373,303,44805126373,287,44805126373,63,18059496413] ++ [351,7,1,6535219986026,0,2,287,44805126373,95,18059496413,383,8,1,6528819253687,0,3,351,51205858712,319,51205858712,127,20639424472,511,9,1,0,0,2,383,58759373283183,255,23219352531])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,259,263,267,271,279,287,295,303,311,319,351,383,511],32,511,-47507866657770,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4833611940175,0,45462624415743,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,259,263,267,271,279,287,295,303,311,319,351,383,511]⟩] (HAppend.hAppend [⟨1,4827211207836,0,45456223683404,[(0, 6400732339)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,259,263,267,271,279,287,295,303,311,319,351,383,511]⟩] [⟨2,4827211207836,0,48941408419292,[(0, 6400732339)],[2,3,7,11,15,23,31,39,47,55,63,95,127,255,259,263,267,271,279,287,295,303,311,319,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6563402843441,0,52413791690502,[(2, -3472383271210),(1, -3472383271210)],[3,7,11,15,23,31,39,47,55,63,95,127,255,259,263,267,271,279,287,295,303,311,319,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4820810475497,0,45443422218726,[(1, 12801464678)],[5,7,13,15,23,31,39,47,55,63,95,127,255,263,271,279,287,295,303,311,319,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,6557002111102,0,52394589493485,[(5, -5208574906815),(3, 19202197017)],[7,15,23,31,39,47,55,63,95,127,255,263,271,279,287,295,303,311,319,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,4820810475497,0,45443422218726,[(1, 12801464678)],[9,11,13,15,31,47,63,95,127,255,267,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6557002111102,0,52394589493485,[(9, -5208574906815),(3, 19202197017)],[11,15,31,47,63,95,127,255,267,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,4814409743158,0,45424220021709,[(9, 19202197017),(5, 19202197017)],[13,15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6550601378763,0,52368986564129,[(13, -6944766542420),(11, 25602929356),(7, 25602929356)],[15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6550601378763,0,52368986564129,[(7, 25602929356)],[23,31,55,63,95,127,255,279,287,311,319,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6544200646424,0,52336982902434,[(23, 32003661695),(15, 32003661695)],[31,63,95,127,255,287,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,6550601378763,0,52368986564129,[(7, 25602929356)],[39,47,55,63,127,255,295,303,311,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,6544200646424,0,52336982902434,[(39, 32003661695),(15, 32003661695)],[47,63,127,255,303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,6544200646424,0,52336982902434,[(39, 32003661695),(23, 32003661695)],[55,63,127,255,311,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6537799914085,0,52298578508400,[(55, 38404394034),(47, 38404394034),(31, 38404394034)],[63,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,6537799914085,0,52298578508400,[(31, 38404394034)],[95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,6531399181746,0,52253773382027,[(95, 44805126373),(63, 44805126373)],[127,255,383,511]⟩] (List.replicate 127 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,2579928059,0,23219352531,[(127, 52230554029496)],[255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨19,6560822915382,0,58951395253353,[(3, 7739784177)],[259,263,267,271,279,287,295,303,311,319,351,383,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6554422183043,0,58925792323997,[(259, 25602929356),(7, 10319712236)],[263,271,279,287,295,303,311,319,351,383,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨21,6554422183043,0,58925792323997,[(259, 25602929356),(11, 10319712236)],[267,271,287,303,319,351,383,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,6548021450704,0,58893788662302,[(267, 32003661695),(263, 32003661695),(15, 12899640295)],[271,287,303,319,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,6548021450704,0,58893788662302,[(263, 32003661695),(23, 12899640295)],[279,287,311,319,351,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,6541620718365,0,58855384268268,[(279, 38404394034),(271, 38404394034),(31, 15479568354)],[287,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,6548021450704,0,58893788662302,[(263, 32003661695),(39, 12899640295)],[295,303,311,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,6541620718365,0,58855384268268,[(295, 38404394034),(271, 38404394034),(47, 15479568354)],[303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,6541620718365,0,58855384268268,[(295, 38404394034),(279, 38404394034),(55, 15479568354)],[311,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,6535219986026,0,58810579141895,[(311, 44805126373),(303, 44805126373),(287, 44805126373),(63, 18059496413)],[319,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,6535219986026,0,58810579141895,[(287, 44805126373),(95, 18059496413)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,6528819253687,0,58759373283183,[(351, 51205858712),(319, 51205858712),(127, 20639424472)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨31,0,0,0,[(383, 58759373283183),(255, 23219352531)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,259,263,267,271,279,287,295,303,311,319,351,383]⟩
def initial : Sparse.Cells := [(31, 250, 1519274185649094),(30, 211, -10895031709900386),(29, 48, -2481848942141184),(28, 124, -6400976083910888),(27, 22, -1129735268564082),(26, 37, -1912062243541991),(25, 8, -410787594545712),(24, 37, -1912062243541991),(23, 8, -410787594545712),(22, 18, -930377847423146),(21, 5, -256456587196324),(20, 5, -256456587196324),(19, 2, -101932218824928),(18, 39, 15172578049158),(17, 39, -2021819029101186),(16, 11, -571643142735537),(15, 28, -1451923286294196),(14, 6, -308867427187326),(13, 11, -572065591069911),(12, 3, -154529724578748),(11, 11, -572065591069911),(10, 3, -154529724578748),(9, 8, -417887906769808),(8, 2, -94938924527472),(7, 3, -154606533366816),(6, 1, -47488664460753),(5, 3, -154606533366816),(4, 1, -47488664460753),(3, 2, -101947698393282),(2, 1, -47501465925431),(1, 1, -47501465925431),(0, 1, -47507866657770)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨295,0,[]⟩,⟨303,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06265

namespace NOTTKernel.R06265
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06265

namespace NOTTKernel.R06265
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06265

namespace NOTTKernel.R06265
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06265

namespace NOTTKernel.R06265
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06265

namespace NOTTKernel.R06265
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06265

namespace NOTTKernel.R06265
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,127,3],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06265
