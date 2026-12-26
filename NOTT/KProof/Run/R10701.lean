import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,15,63,31],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012490763958,[],[[28101768110240000,7,5,6],[276388669320000000,3,6,7,6],[22129682478880000,7,7,8],[11064841239440000000,32,8,200,1849,9245,3],[13878626620000000,1,0],[13878626620000000,1,1],[13878626620000000,1,2],[13878626620000000,1,3],[13878626620000000,1,4],[13878626620000000,1,5],[13878626620000000,1,6],[13878626620000000,1,7],[13878626620000000,1,8]]⟩
def wire : List Int := (([9,7,-16598018464645,20,0,0,0,2225459011844,0,0,1,1,0,2224071149182,0,1,0,1387862662,2,1,0,2224071149182,0,1,0,1387862662,3,2,1,2222683286520,0,2,2,2775725324,1,2775725324,5,2,1,2222683286520,0,1,1,2775725324,7,3,1,2221295423858] ++ [0,2,5,4163587986,3,4163587986,15,4,1,3175418470044,0,1,7,-3816492184744,31,5,1,3724063865395,0,1,15,-2743226976755,63,6,1,214029745329,0,1,31,21060204720396,79,5,1,2963279262739,0,1,15,1060696036525,95,6,1,3511924658090,0,2,79,-3291872372106,31,1272835243830]) ++ ([127,7,1,1890538024,0,2,95,24570238840462,63,1484974451135,191,7,1,213527069967,0,1,63,3518727534,255,8,1,1387862662,0,2,191,1697113658440,127,4021402896,287,6,1,3722676002733,0,1,31,8327175972,319,7,1,212641882667,0,2,287,24570238840462,63,9715038634,351,7] ++ [1,3510536795428,0,2,287,1484974451135,95,9715038634,383,8,1,502675362,0,3,351,28080272960528,319,1697113658440,127,11102901296,447,8,1,212139207305,0,2,319,4021402896,191,11102901296,511,9,1,0,0,3,447,1909252865745,383,4524078258,255,12490763958]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,79,95,127,191,255,287,319,351,383,447,511],20,511,-16598018464645,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2225459011844,0,16009414165558,[],[0,1,2,3,5,7,15,31,63,79,95,127,191,255,287,319,351,383,447,511]⟩] [⟨1,2224071149182,0,16008026302896,[(0, 1387862662)],[1,3,5,7,15,31,63,79,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,2224071149182,0,16008026302896,[(0, 1387862662)],[2,3,7,15,31,63,79,95,127,191,255,287,319,351,383,447,511]⟩] [⟨3,2222683286520,0,16005250577572,[(2, 2775725324),(1, 2775725324)],[3,7,15,31,63,79,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2222683286520,0,16005250577572,[(1, 2775725324)],[5,7,15,31,63,79,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2221295423858,0,16001086989586,[(5, 4163587986),(3, 4163587986)],[7,15,31,63,79,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,3175418470044,0,19817579174330,[(7, -3816492184744)],[15,31,63,79,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,3724063865395,0,22560806151085,[(15, -2743226976755)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,214029745329,0,1500601430689,[(31, 21060204720396)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,2963279262739,0,21293993447910,[(15, 1060696036525)],[79,95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,3511924658090,0,24585865820016,[(79, -3291872372106),(31, 1272835243830)],[95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,1890538024,0,15626979554,[(95, 24570238840462),(63, 1484974451135)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,213527069967,0,1709604422398,[(63, 3518727534)],[191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,1387862662,0,12490763958,[(191, 1697113658440),(127, 4021402896)],[255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,3722676002733,0,26271876577160,[(31, 8327175972)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,212641882667,0,1701637736698,[(287, 24570238840462),(63, 9715038634)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,3510536795428,0,28084797038786,[(287, 1484974451135),(95, 9715038634)],[351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,502675362,0,4524078258,[(351, 28080272960528),(319, 1697113658440),(127, 11102901296)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,212139207305,0,1909252865745,[(319, 4021402896),(191, 11102901296)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 1909252865745),(383, 4524078258),(255, 12490763958)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,79,95,127,191,255,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(19, 45, 94897672542612),(18, 9, -8150629260102),(17, 24, 74669152209834),(16, 9, -198451841283411),(15, 6, -1951005374640),(14, 3, -69423249822600),(13, 12, 10937406755487),(12, 3, -6257061006726),(11, 9, 12066934160829),(10, 6, -133541805046020),(9, 3, -58036462310676),(8, 3, -6267617189328),(7, 3, -69448231350516),(6, 3, -61218550420251),(5, 3, -49769073866019),(4, 1, -16593854876659),(3, 2, -33187709753318),(2, 1, -16596630601983),(1, 1, -16596630601983),(0, 1, -16598018464645)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,3,[1]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10701

namespace NOTTKernel.R10701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10701

namespace NOTTKernel.R10701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10701

namespace NOTTKernel.R10701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10701

namespace NOTTKernel.R10701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10701

namespace NOTTKernel.R10701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10701

namespace NOTTKernel.R10701
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,15,63,31],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10701
