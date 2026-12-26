import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07940
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,63,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10049836032524,[],[[11170319459700000,2,6,7],[49974248172370000,7,7,8],[477916879357000000,6,8],[55373369470000000,1,0],[55373369470000000,1,1],[55373369470000000,1,2],[55373369470000000,1,3],[55373369470000000,1,4],[55373369470000000,1,5],[55373369470000000,1,6],[55373369470000000,1,7],[55373369470000000,1,8]]⟩
def wire : List Int := (([9,3,-46520600240449,26,0,0,0,4829004826092,0,0,1,1,1,6510040125272,0,1,0,-1681035299180,2,1,1,4823467489145,0,1,0,5537336947,3,2,1,6504502788325,0,2,2,-3362070598360,1,11074673894,5,2,1,6504502788325,0,1,1,11074673894,7,3,1,6498965451378] ++ ([0,2,5,16612010841,3,16612010841,15,4,1,6493428114431,0,1,7,22149347788,31,5,1,6487890777484,0,1,15,27686684735,47,5,1,6487890777484,0,1,15,27686684735,63,6,1,6482353440537,0,2,47,33224021682,31,33224021682,95,6,1,6258947051343,0,1,31,1373662356846] ++ [127,7,1,6253409714396,0,2,95,38761358629,63,1602606082987,191,7,1,460687737223,0,1,63,42151659923198,255,8,1,231744011082,0,2,191,1831549809128,127,48173325626512,257,2,1,6278296114190,0,1,1,463488022164,259,3,1,6272758777243,0,2,257,16612010841,3,695232033246,261,3])) ++ ([1,6272758777243,0,2,257,16612010841,5,695232033246,263,4,1,6267221440296,0,3,261,22149347788,259,22149347788,7,926976044328,271,5,1,6261684103349,0,2,263,27686684735,15,1158720055410,287,6,1,6256146766402,0,2,271,33224021682,31,1390464066492,303,6,1,6256146766402,0,2,271,33224021682] ++ ([47,1390464066492,319,7,1,6250609429455,0,3,303,38761358629,287,38761358629,63,1622208077574,351,7,1,6027203040261,0,2,287,1602606082987,95,1622208077574,383,8,1,6021665703314,0,3,351,44298695576,319,1831549809128,127,1853952088656,447,8,1,228943726141,0,2,319,48173325626512,191,1853952088656,511,9] ++ [1,0,0,3,447,2060493535269,383,54194991329826,255,2085696099738])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,191,255,257,259,261,263,271,287,303,319,351,383,447,511],26,511,-46520600240449,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4829004826092,0,42809244350756,[],[0,1,2,3,5,7,15,31,47,63,95,127,191,255,257,259,261,263,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,6510040125272,0,46176852286063,[(0, -1681035299180)],[1,3,5,7,15,31,47,63,95,127,191,255,257,259,261,263,271,287,303,319,351,383,447,511]⟩] [⟨2,4823467489145,0,42803707013809,[(0, 5537336947)],[2,3,7,15,31,47,63,95,127,191,255,259,263,271,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,6504502788325,0,46165777612169,[(2, -3362070598360),(1, 11074673894)],[3,7,15,31,47,63,95,127,191,255,259,263,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6504502788325,0,46165777612169,[(1, 11074673894)],[5,7,15,31,47,63,95,127,191,255,261,263,271,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6498965451378,0,46149165601328,[(5, 16612010841),(3, 16612010841)],[7,15,31,47,63,95,127,191,255,263,271,287,303,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,6493428114431,0,46127016253540,[(7, 22149347788)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6487890777484,0,46099329568805,[(15, 27686684735)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,6487890777484,0,46099329568805,[(15, 27686684735)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,6482353440537,0,46066105547123,[(47, 33224021682),(31, 33224021682)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,6258947051343,0,50297783084879,[(31, 1373662356846)],[95,127,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,6253409714396,0,50259021726250,[(95, 38761358629),(63, 1602606082987)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨12,460687737223,0,3914445623925,[(63, 42151659923198)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,231744011082,0,2085696099738,[(191, 1831549809128),(127, 48173325626512)],[255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,6278296114190,0,50372252585456,[(1, 463488022164)],[257,259,261,263,271,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,6272758777243,0,50355640574615,[(257, 16612010841),(3, 695232033246)],[259,263,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,6272758777243,0,50355640574615,[(257, 16612010841),(5, 695232033246)],[261,263,271,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,6267221440296,0,50333491226827,[(261, 22149347788),(259, 22149347788),(7, 926976044328)],[263,271,287,303,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,6261684103349,0,50305804542092,[(263, 27686684735),(15, 1158720055410)],[271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,6256146766402,0,50272580520410,[(271, 33224021682),(31, 1390464066492)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,6256146766402,0,50272580520410,[(271, 33224021682),(47, 1390464066492)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,6250609429455,0,50233819161781,[(303, 38761358629),(287, 38761358629),(63, 1622208077574)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,6027203040261,0,54239290025402,[(287, 1602606082987),(95, 1622208077574)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,6021665703314,0,54194991329826,[(351, 44298695576),(319, 1831549809128),(127, 1853952088656)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,228943726141,0,2060493535269,[(319, 48173325626512),(191, 1853952088656)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 2060493535269),(383, 54194991329826),(255, 2085696099738)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,191,255,257,259,261,263,271,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(25, 115, 601087644962750),(24, 40, -4889139581836),(23, 60, -2740844107572699),(22, 17, -781533561292486),(21, 34, -1614897404877980),(20, 14, -666898746654324),(19, 14, -666898746654324),(18, 11, -525376691989062),(17, 8, -382932374475727),(16, 2, -95216864339113),(15, 3, -144398765807729),(14, 1, -47738147517465),(13, 15, -18583770579105),(12, 6, -39008518537200),(11, 9, -424124481535281),(10, 3, -141937924032702),(9, 6, -291918478076388),(8, 3, -146058911103240),(7, 3, -146058911103240),(6, 3, -146141971157445),(5, 3, -146208419200809),(4, 1, -48190560865735),(3, 2, -98067694367597),(2, 1, -46515062903502),(1, 1, -48201635539629),(0, 1, -46520600240449)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,5,[1]⟩,⟨255,0,[]⟩,⟨257,0,[]⟩,⟨259,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07940

namespace NOTTKernel.R07940
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07940

namespace NOTTKernel.R07940
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07940

namespace NOTTKernel.R07940
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07940

namespace NOTTKernel.R07940
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07940

namespace NOTTKernel.R07940
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07940

namespace NOTTKernel.R07940
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,63,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07940
