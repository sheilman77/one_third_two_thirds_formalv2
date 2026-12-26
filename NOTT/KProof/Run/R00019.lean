import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,0,1,1,13],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003197542590,[],[[237584143547900000,0,0,1],[427083175451000000,0,1,2],[317946075931900000,0,2,3],[1743989744570000000,1,5],[5329237650000000,1,0],[5329237650000000,1,1],[5329237650000000,1,2],[5329237650000000,1,3],[5329237650000000,1,4]]⟩
def wire : List Int := (([6,3,-4574175098968,24,0,0,0,177063593282,0,0,1,1,1,176530669517,0,1,0,532923765,2,1,1,176530669517,0,1,0,2376374359244,3,2,1,175997745752,0,2,2,1065847530,1,1065847530,4,1,1,176530669517,0,1,0,4271364678275,5,2,1,175997745752] ++ ([0,2,4,1065847530,1,4271897602040,6,2,1,175997745752,0,2,4,2376907283009,2,1065847530,7,3,1,175464821987,0,3,6,1598771295,5,1598771295,3,1598771295,9,2,1,175997745752,0,1,1,3180526606849,11,3,1,175464821987,0,2,9,1598771295,3,3181059530614,13,3] ++ [1,175464821987,0,2,9,4272430525805,5,1598771295,15,4,1,174931898222,0,3,13,2131695060,11,2131695060,7,2131695060,17,2,1,175997745752,0,1,1,1065847530,19,3,1,175464821987,0,2,17,1598771295,3,1598771295,21,3,1,175464821987,0,2,17,4272430525805,5,1598771295])) ++ ([23,4,1,174931898222,0,3,21,2131695060,19,2131695060,7,2131695060,25,3,1,175464821987,0,2,17,3181059530614,9,1598771295,27,4,1,174931898222,0,3,25,2131695060,19,3181592454379,11,2131695060,29,4,1,174931898222,0,3,25,4272963449570,21,2131695060,13,2131695060,31,5] ++ ([1,174398974457,0,4,29,2664618825,27,2664618825,23,2664618825,15,2664618825,45,4,1,1065847530,0,1,13,697595897828,47,5,1,532923765,0,2,45,2664618825,15,871994872285,61,5,1,532923765,0,2,45,2664618825,29,871994872285,63,6,1,0,0,3,61,3197542590] ++ [47,3197542590,31,1046393846742])))
def view : Image := ⟨[0,1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,45,47,61,63],24,63,-4574175098968,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,177063593282,0,880521652525,[],[0,1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,45,47,61,63]⟩] [⟨1,176530669517,0,879988728760,[(0, 532923765)],[1,3,5,7,9,11,13,15,17,19,21,23,25,27,29,31,45,47,61,63]⟩]) (HAppend.hAppend [⟨2,176530669517,0,879988728760,[(0, 2376374359244)],[2,3,6,7,11,15,19,23,27,31,47,63]⟩] (HAppend.hAppend [⟨3,175997745752,0,878922881230,[(2, 1065847530),(1, 1065847530)],[3,7,11,15,19,23,27,31,47,63]⟩] [⟨4,176530669517,0,706122678068,[(0, 4271364678275)],[4,5,6,7,13,15,21,23,29,31,45,47,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨5,175997745752,0,705056830538,[(4, 1065847530),(1, 4271897602040)],[5,7,13,15,21,23,29,31,45,47,61,63]⟩] [⟨6,175997745752,0,878922881230,[(4, 2376907283009),(2, 1065847530)],[6,7,15,23,31,47,63]⟩]) (HAppend.hAppend [⟨7,175464821987,0,877324109935,[(6, 1598771295),(5, 1598771295),(3, 1598771295)],[7,15,23,31,47,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,175997745752,0,878922881230,[(1, 3180526606849)],[9,11,13,15,25,27,29,31,45,47,61,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,175464821987,0,877324109935,[(9, 1598771295),(3, 3181059530614)],[11,15,27,31,47,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨10,175464821987,0,703458059243,[(9, 4272430525805),(5, 1598771295)],[13,15,29,31,45,47,61,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,174931898222,0,875192414875,[(13, 2131695060),(11, 2131695060),(7, 2131695060)],[15,31,47,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨12,175997745752,0,1052788931922,[(1, 1065847530)],[17,19,21,23,25,27,29,31,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,175464821987,0,1051190160627,[(17, 1598771295),(3, 1598771295)],[19,23,27,31,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,175464821987,0,877324109935,[(17, 4272430525805),(5, 1598771295)],[21,23,29,31,61,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,174931898222,0,1049058465567,[(21, 2131695060),(19, 2131695060),(7, 2131695060)],[23,31,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨16,175464821987,0,1051190160627,[(17, 3181059530614),(9, 1598771295)],[25,27,29,31,61,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨17,174931898222,0,1049058465567,[(25, 2131695060),(19, 3181592454379),(11, 2131695060)],[27,31,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,174931898222,0,875192414875,[(25, 4272963449570),(21, 2131695060),(13, 2131695060)],[29,31,61,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,174398974457,0,1046393846742,[(29, 2664618825),(27, 2664618825),(23, 2664618825),(15, 2664618825)],[31,63]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨20,1065847530,0,5862161415,[(13, 697595897828)],[45,47,61,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨21,532923765,0,3197542590,[(45, 2664618825),(15, 871994872285)],[47,63]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨22,532923765,0,3197542590,[(45, 2664618825),(29, 871994872285)],[61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨23,0,0,0,[(61, 3197542590),(47, 3197542590),(31, 1046393846742)],[63]⟩]))))))).toArray,[1,2,3,4,5,6,7,9,11,13,15,17,19,21,23,25,27,29,31,45,47,61]⟩
def initial : Sparse.Cells := [(23, 66, 42532426759052),(22, 11, 18510033305447),(21, 15, 7863792341530),(20, 3, 4371811047199),(19, 40, -25780288864945),(18, 8, 7154269423493),(17, 8, -6363397945034),(16, 2, -2783033594118),(15, 12, -19697794066840),(14, 3, -900437405604),(13, 3, -11337091233655),(12, 1, -4572576327673),(11, 12, -6979951029564),(10, 3, 2279023353715),(9, 3, -1798708955698),(8, 1, -1393115568354),(7, 6, -7485845768301),(6, 2, -122638029878),(5, 2, -603489146326),(4, 1, -302810420693),(3, 2, -6769311219867),(2, 1, -2197800739724),(1, 1, -4573642175203),(0, 1, -4574175098968)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,56,[26]⟩,⟨2,22,[]⟩]
def batchB002 : List Choice := [⟨3,16,[]⟩,⟨4,0,[]⟩,⟨5,0,[]⟩,⟨6,3,[]⟩,⟨7,2,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨17,13,[]⟩,⟨19,4,[]⟩,⟨21,2,[]⟩,⟨23,1,[]⟩,⟨25,1,[]⟩,⟨27,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨61,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R00019

namespace NOTTKernel.R00019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00019

namespace NOTTKernel.R00019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00019

namespace NOTTKernel.R00019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00019

namespace NOTTKernel.R00019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00019

namespace NOTTKernel.R00019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00019

namespace NOTTKernel.R00019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R00019

namespace NOTTKernel.R00019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,0,1,1,13],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00019
