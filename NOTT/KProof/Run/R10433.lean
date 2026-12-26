import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,63,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007078652459,[],[[8631319358800000,0,4,5],[247842170160300000,2,4,5],[110974106041900000,32,7,20000,171607,9245,3],[13686806411835000000,32,8,200,1849,9245,3],[7865169400000000,1,0],[7865169400000000,1,1],[7865169400000000,1,2],[7865169400000000,1,3],[7865169400000000,1,4],[7865169400000000,1,5],[7865169400000000,1,6],[7865169400000000,1,7],[7865169400000000,1,8]]⟩
def wire : List Int := (([9,7,-41130095455428,18,0,0,0,4963922055665,0,0,1,1,0,4963135538725,0,1,0,786516940,2,1,0,4963135538725,0,1,0,786516940,3,2,1,4962349021785,0,2,2,1573033880,1,1573033880,5,2,1,4962349021785,0,1,1,1573033880,7,3,1,4961562504845] ++ [0,2,5,2359550820,3,2359550820,15,4,1,4960775987905,0,1,7,3146067760,23,4,1,3932584699,0,1,7,19830519680584,31,5,1,3146067759,0,2,23,3932584700,15,24788149600730,47,5,1,9916832874171,0,1,15,-24693971237742,63,6,1,4959202954025,0,2,47,29745779520876]) ++ ([31,-29736341317596,111,6,1,9916046357231,0,1,47,4719101640,127,7,1,4958416437085,0,2,111,34703409441022,63,5505618580,191,7,1,2738934316247,0,1,63,15541880464446,255,8,1,2738147799307,0,2,191,6292135520,127,17762149102224,367,7,1,7177898557924,0,1,111,19167034595149,383,8] ++ [1,2220268637778,0,2,367,39661039361168,127,21905182394456,511,9,1,0,0,2,383,19982417740002,255,24643330193763]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,191,255,367,383,511],18,511,-41130095455428,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4963922055665,0,30294332843057,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,191,255,367,383,511]⟩] [⟨1,4963135538725,0,30293546326117,[(0, 786516940)],[1,3,5,7,15,23,31,47,63,111,127,191,255,367,383,511]⟩]) (HAppend.hAppend [⟨2,4963135538725,0,30293546326117,[(0, 786516940)],[2,3,7,15,23,31,47,63,111,127,191,255,367,383,511]⟩] [⟨3,4962349021785,0,30291973292237,[(2, 1573033880),(1, 1573033880)],[3,7,15,23,31,47,63,111,127,191,255,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4962349021785,0,30291973292237,[(1, 1573033880)],[5,7,15,23,31,47,63,111,127,191,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4961562504845,0,30289613741417,[(5, 2359550820),(3, 2359550820)],[7,15,23,31,47,63,111,127,191,255,367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4960775987905,0,35243311076863,[(7, 3146067760)],[15,31,47,63,111,127,191,255,367,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,3932584699,0,10459094060833,[(7, 19830519680584)],[23,31,63,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,3146067759,0,10455161476133,[(23, 3932584700),(15, 24788149600730)],[31,63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,9916832874171,0,69937282314605,[(15, -24693971237742)],[47,63,111,127,191,255,367,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4959202954025,0,40191502793729,[(47, 29745779520876),(31, -29736341317596)],[63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨11,9916046357231,0,76591009575480,[(47, 4719101640)],[111,127,255,367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,4958416437085,0,41887600134458,[(111, 34703409441022),(63, 5505618580)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,2738934316247,0,24649622329283,[(63, 15541880464446)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,2738147799307,0,24643330193763,[(191, 6292135520),(127, 17762149102224)],[255,511]⟩]) (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨15,7177898557924,0,59643457101170,[(111, 19167034595149)],[367,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,2220268637778,0,19982417740002,[(367, 39661039361168),(127, 21905182394456)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,0,0,[(383, 19982417740002),(255, 24643330193763)],[511]⟩])))))).toArray,[3,5,7,15,23,31,47,63,111,127,191,255,367,383]⟩
def initial : Sparse.Cells := [(17, 36, 27175184672268),(16, 15, -250867033275735),(15, 3, -139933343480943),(14, 21, -539203982221050),(13, 9, -259627404055650),(12, 12, -492778996611768),(11, 3, -197434447266390),(10, 9, -399504328235664),(9, 3, -197448604571310),(8, 6, -112875014321406),(7, 3, -63884570019612),(6, 3, -123366690858084),(5, 3, -123376129061364),(4, 1, -41127735904608),(3, 2, -82255471809216),(2, 1, -41129308938488),(1, 1, -41129308938488),(0, 1, -41130095455428)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,23,[]⟩,⟨5,23,[]⟩,⟨7,15,[]⟩,⟨15,2,[]⟩,⟨23,10,[]⟩,⟨31,3,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10433

namespace NOTTKernel.R10433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10433

namespace NOTTKernel.R10433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10433

namespace NOTTKernel.R10433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10433

namespace NOTTKernel.R10433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10433

namespace NOTTKernel.R10433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10433

namespace NOTTKernel.R10433
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,63,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10433
