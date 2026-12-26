import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06264
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,127,2],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10063710065629,[],[[52239946508740000,7,7,8],[477600534912600000,6,8],[70788961810000000,1,0],[70788961810000000,1,1],[70788961810000000,1,2],[70788961810000000,1,3],[70788961810000000,1,4],[70788961810000000,1,5],[70788961810000000,1,6],[70788961810000000,1,7],[70788961810000000,1,8]]⟩
def wire : List Int := (([9,2,-47546684756092,33,0,0,0,4839715414753,0,0,1,1,0,4832636518572,0,1,0,7078896181,2,1,1,6575228886516,0,1,0,-1735513471763,3,2,1,6568149990335,0,2,2,14157792362,1,-3471026943526,5,2,1,4825557622391,0,1,1,14157792362,7,3,1,6561071094154] ++ ([0,2,5,-5206540415289,3,21236688543,9,2,1,4825557622391,0,1,1,14157792362,11,3,1,6561071094154,0,2,9,-5206540415289,3,21236688543,13,3,1,4818478726210,0,2,9,21236688543,5,21236688543,15,4,1,6553992197973,0,3,13,-6942053887052,11,28315584724,7,28315584724,23,4] ++ [1,6553992197973,0,1,7,28315584724,31,5,1,6546913301792,0,2,23,35394480905,15,35394480905,39,4,1,6553992197973,0,1,7,28315584724,47,5,1,6546913301792,0,2,39,35394480905,15,35394480905,55,5,1,6546913301792,0,2,39,35394480905,23,35394480905,63,6,1,6539834405611])) ++ (([0,3,55,42473377086,47,42473377086,31,42473377086,95,6,1,6539834405611,0,1,31,42473377086,127,7,1,6532755509430,0,2,95,49552273267,63,49552273267,255,8,1,3258091901,0,1,127,52235979340232,258,2,1,6571970794615,0,1,2,6516183802,259,3,1,6564891898434,0,2] ++ [258,21236688543,3,9774275703,263,4,1,6557813002253,0,2,259,28315584724,7,13032367604,267,4,1,6557813002253,0,2,259,28315584724,11,13032367604,271,5,1,6550734106072,0,3,267,35394480905,263,35394480905,15,16290459505,279,5,1,6550734106072,0,2,263,35394480905,23,16290459505,287,6]) ++ ([1,6543655209891,0,3,279,42473377086,271,42473377086,31,19548551406,295,5,1,6550734106072,0,2,263,35394480905,39,16290459505,303,6,1,6543655209891,0,3,295,42473377086,271,42473377086,47,19548551406,311,6,1,6543655209891,0,3,295,42473377086,279,42473377086,55,19548551406,319,7,1,6536576313710] ++ [0,4,311,49552273267,303,49552273267,287,49552273267,63,22806643307,351,7,1,6536576313710,0,2,287,49552273267,95,22806643307,383,8,1,6529497417529,0,3,351,56631169448,319,56631169448,127,26064735208,511,9,1,0,0,2,383,58765476757761,255,29322827109])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,258,259,263,267,271,279,287,295,303,311,319,351,383,511],33,511,-47546684756092,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4839715414753,0,45493141788633,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,258,259,263,267,271,279,287,295,303,311,319,351,383,511]⟩] (HAppend.hAppend [⟨1,4832636518572,0,45486062892452,[(0, 7078896181)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,259,263,267,271,279,287,295,303,311,319,351,383,511]⟩] [⟨2,6575228886516,0,52456432364228,[(0, -1735513471763)],[2,3,7,11,15,23,31,39,47,55,63,95,127,255,258,259,263,267,271,279,287,295,303,311,319,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6568149990335,0,52442274571866,[(2, 14157792362),(1, -3471026943526)],[3,7,11,15,23,31,39,47,55,63,95,127,255,259,263,267,271,279,287,295,303,311,319,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4825557622391,0,45471905100090,[(1, 14157792362)],[5,7,13,15,23,31,39,47,55,63,95,127,255,263,271,279,287,295,303,311,319,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,6561071094154,0,52421037883323,[(5, -5206540415289),(3, 21236688543)],[7,15,23,31,39,47,55,63,95,127,255,263,271,279,287,295,303,311,319,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,4825557622391,0,45471905100090,[(1, 14157792362)],[9,11,13,15,31,47,63,95,127,255,267,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6561071094154,0,52421037883323,[(9, -5206540415289),(3, 21236688543)],[11,15,31,47,63,95,127,255,267,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,4818478726210,0,45450668411547,[(9, 21236688543),(5, 21236688543)],[13,15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6553992197973,0,52392722298599,[(13, -6942053887052),(11, 28315584724),(7, 28315584724)],[15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6553992197973,0,52392722298599,[(7, 28315584724)],[23,31,55,63,95,127,255,279,287,311,319,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6546913301792,0,52357327817694,[(23, 35394480905),(15, 35394480905)],[31,63,95,127,255,287,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,6553992197973,0,52392722298599,[(7, 28315584724)],[39,47,55,63,127,255,295,303,311,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,6546913301792,0,52357327817694,[(39, 35394480905),(15, 35394480905)],[47,63,127,255,303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,6546913301792,0,52357327817694,[(39, 35394480905),(23, 35394480905)],[55,63,127,255,311,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6539834405611,0,52314854440608,[(55, 42473377086),(47, 42473377086),(31, 42473377086)],[63,127,255,319,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,6539834405611,0,52314854440608,[(31, 42473377086)],[95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,6532755509430,0,52265302167341,[(95, 49552273267),(63, 49552273267)],[127,255,383,511]⟩] (List.replicate 127 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,3258091901,0,29322827109,[(127, 52235979340232)],[255,511]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨19,6571970794615,0,58999080331734,[(2, 6516183802)],[258,259,263,267,271,279,287,295,303,311,319,351,383,511]⟩] [⟨20,6564891898434,0,58977843643191,[(258, 21236688543),(3, 9774275703)],[259,263,267,271,279,287,295,303,311,319,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,6557813002253,0,58949528058467,[(259, 28315584724),(7, 13032367604)],[263,271,279,287,295,303,311,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,6557813002253,0,58949528058467,[(259, 28315584724),(11, 13032367604)],[267,271,287,303,319,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,6550734106072,0,58914133577562,[(267, 35394480905),(263, 35394480905),(15, 16290459505)],[271,287,303,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,6550734106072,0,58914133577562,[(263, 35394480905),(23, 16290459505)],[279,287,311,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,6543655209891,0,58871660200476,[(279, 42473377086),(271, 42473377086),(31, 19548551406)],[287,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,6550734106072,0,58914133577562,[(263, 35394480905),(39, 16290459505)],[295,303,311,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,6543655209891,0,58871660200476,[(295, 42473377086),(271, 42473377086),(47, 19548551406)],[303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,6543655209891,0,58871660200476,[(295, 42473377086),(279, 42473377086),(55, 19548551406)],[311,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,6536576313710,0,58822107927209,[(311, 49552273267),(303, 49552273267),(287, 49552273267),(63, 22806643307)],[319,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,6536576313710,0,58822107927209,[(287, 49552273267),(95, 22806643307)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,6529497417529,0,58765476757761,[(351, 56631169448),(319, 56631169448),(127, 26064735208)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨32,0,0,0,[(383, 58765476757761),(255, 29322827109)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,258,259,263,267,271,279,287,295,303,311,319,351,383]⟩
def initial : Sparse.Cells := [(32, 261, 1758335997787273),(31, 222, -11322522762989072),(30, 51, -2603958002056416),(29, 132, -6726520925641856),(28, 24, -1214631739914200),(27, 40, -2039505257197728),(26, 9, -454979717857297),(25, 40, -2039505257197728),(24, 9, -454979717857297),(23, 20, -1018819385327700),(22, 6, -302357714530732),(21, 6, -302357714530732),(20, 3, -149513570043034),(19, 1, -49275682044053),(18, 39, 33779330296152),(17, 39, -2003423863972896),(16, 11, -566685708865745),(15, 28, -1438670693764564),(14, 6, -305554116295590),(13, 11, -567152916013691),(12, 3, -152883241590510),(11, 11, -567152916013691),(10, 3, -152883241590510),(9, 8, -414659013713136),(8, 2, -95008422758012),(7, 3, -152968188344682),(6, 1, -47525448067549),(5, 3, -152968188344682),(4, 1, -47525448067549),(3, 2, -100278673238930),(2, 1, -49282198227855),(1, 1, -47539605859911),(0, 1, -47546684756092)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨258,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨295,0,[]⟩,⟨303,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06264

namespace NOTTKernel.R06264
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06264

namespace NOTTKernel.R06264
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06264

namespace NOTTKernel.R06264
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06264

namespace NOTTKernel.R06264
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06264

namespace NOTTKernel.R06264
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06264

namespace NOTTKernel.R06264
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,127,2],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06264
