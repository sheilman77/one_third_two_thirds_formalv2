import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00543
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,13,19],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003744960002,[],[[184886200693300000,0,1,2],[414401910960100000,0,2,3],[345008719234900000,0,3,4],[30809909890200000,0,5,6],[854632075000000,4,5,6],[12019313573250000000,25,6,20,157],[5349942860000000,1,0],[5349942860000000,1,1],[5349942860000000,1,2],[5349942860000000,1,3],[5349942860000000,1,4],[5349942860000000,1,5],[5349942860000000,1,6]]⟩
def wire : List Int := (([7,4,-5157712756453,23,0,0,0,244131231465,0,0,1,1,1,243596237179,0,1,0,534994286,2,1,1,243596237179,0,1,0,534994286,3,2,1,243061242893,0,2,2,1069988572,1,1069988572,5,2,1,243061242893,0,1,1,1849931995505,7,3,1,242526248607] ++ [0,2,5,1604982858,3,1604982858,9,2,1,243061242893,0,1,1,4145089098173,11,3,1,242526248607,0,2,9,1604982858,3,4145624092459,13,3,1,243148420758,0,2,9,1848600473338,5,-261533595,15,4,1,242613426472,0,3,13,2139977144,11,-348711460,7,-348711460,18,2]) ++ ([1,243061242893,0,1,2,3451157180921,19,3,1,243148420758,0,2,18,-261533595,3,3449825658754,23,4,1,242613426472,0,2,19,2139977144,7,3449738480889,27,4,1,242613426472,0,2,19,4146159086745,11,-348711460,31,5,1,242700604337,0,3,27,-435889325,23,-435889325,15,-435889325] ++ ([45,4,1,233444933572,0,1,13,38813948744,47,5,1,232909939286,0,2,45,2674971430,15,48517435930,63,6,1,232997117151,0,2,47,-523067190,31,58220923116,83,4,1,10151303607,0,1,19,1240087567506,87,5,1,9616309321,0,2,83,2674971430,23,1473084684657,91,5] ++ [1,9616309321,0,2,83,4146694081031,27,1473084684657,95,6,1,9703487186,0,3,91,-523067190,87,-523067190,31,1706081801808,127,7,1,0,0,2,95,67924410302,63,1630979820057])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,83,87,91,95,127],23,127,-5157712756453,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,244131231465,0,1681835443053,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,83,87,91,95,127]⟩] [⟨1,243596237179,0,1681300448767,[(0, 534994286)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,83,87,91,95,127]⟩]) (HAppend.hAppend [⟨2,243596237179,0,1681300448767,[(0, 534994286)],[2,3,7,11,15,18,19,23,27,31,47,63,83,87,91,95,127]⟩] (HAppend.hAppend [⟨3,243061242893,0,1680230460195,[(2, 1069988572),(1, 1069988572)],[3,7,11,15,19,23,27,31,47,63,83,87,91,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,243061242893,0,1671684139446,[(1, 1849931995505)],[5,7,13,15,23,31,45,47,63,87,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,242526248607,0,1678625477337,[(5, 1604982858),(3, 1604982858)],[7,15,23,31,47,63,87,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,243061242893,0,1541742299167,[(1, 4145089098173)],[9,11,13,15,27,31,45,47,63,91,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,242526248607,0,1540137316309,[(9, 1604982858),(3, 4145624092459)],[11,15,27,31,47,63,91,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,243148420758,0,1671945673041,[(9, 1848600473338),(5, -261533595)],[13,15,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,242613426472,0,1678974188797,[(13, 2139977144),(11, -348711460),(7, -348711460)],[15,31,47,63,95,127]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨10,243061242893,0,1309902348453,[(2, 3451157180921)],[18,19,23,27,31,63,83,87,91,95,127]⟩] (HAppend.hAppend [⟨11,243148420758,0,1310163882048,[(18, -261533595),(3, 3449825658754)],[19,23,27,31,63,83,87,91,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,242613426472,0,1540486027769,[(19, 2139977144),(7, 3449738480889)],[23,31,63,87,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,242613426472,0,1540486027769,[(19, 4146159086745),(11, -348711460)],[27,31,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,242700604337,0,1689200743173,[(27, -435889325),(23, -435889325),(15, -435889325)],[31,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨15,233444933572,0,1633131724297,[(13, 38813948744)],[45,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,232909939286,0,1630456752867,[(45, 2674971430),(15, 48517435930)],[47,63,127]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,232997117151,0,1630979820057,[(47, -523067190),(31, 58220923116)],[63,127]⟩] (List.replicate 19 (default : Site))) (HAppend.hAppend [⟨18,10151303607,0,70076314542,[(19, 1240087567506)],[83,87,91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,9616309321,0,67401343112,[(83, 2674971430),(23, 1473084684657)],[87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,9616309321,0,67401343112,[(83, 4146694081031),(27, 1473084684657)],[91,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,9703487186,0,67924410302,[(91, -523067190),(87, -523067190),(31, 1706081801808)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(95, 67924410302),(63, 1630979820057)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,45,47,63,83,87,91,95]⟩
def initial : Sparse.Cells := [(22, 68, 42475686727931),(21, 38, 34135106719870),(20, 9, 24167140446954),(19, 9, -929907955475),(18, 3, -1398583642005),(17, 30, -43169942185125),(16, 10, -21114783377196),(15, 2, -2393367593425),(14, 20, -23214346598349),(13, 6, 4287133737924),(12, 6, -8377857335702),(11, 3, -5118846344523),(10, 1, -1706020581246),(9, 8, -19114905214071),(8, 2, -2470995490913),(7, 3, -3031451043408),(6, 1, -1012088663994),(5, 3, -13614646365278),(4, 1, -3307245766662),(3, 2, -10312215547190),(2, 1, -5157177762167),(1, 1, -5157177762167),(0, 1, -5157712756453)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,46,[42,43]⟩,⟨2,46,[41,42]⟩]
def batchB002 : List Choice := [⟨3,32,[25,26]⟩,⟨5,17,[]⟩,⟨7,10,[]⟩,⟨9,0,[]⟩,⟨11,3,[]⟩,⟨13,4,[]⟩,⟨15,2,[]⟩,⟨18,11,[3,4,5]⟩]
def batchB010 : List Choice := [⟨19,10,[2,3,4]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,2,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨83,55,[1,2,3,4,5,6,10,11,12,13,14,18,19,20,21,22,23,25,26,27,28,29,30,32,33,34,35,36,37,39,40,41,42,43,44,46,47,48,49,50,52,53,54]⟩,⟨87,1,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB010))⟩
end NOTTKernel.R00543

namespace NOTTKernel.R00543
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00543

namespace NOTTKernel.R00543
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00543

namespace NOTTKernel.R00543
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00543

namespace NOTTKernel.R00543
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00543

namespace NOTTKernel.R00543
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00543

namespace NOTTKernel.R00543
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00543

namespace NOTTKernel.R00543
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB010))
end NOTTKernel.R00543

namespace NOTTKernel.R00543
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,13,19],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00543
