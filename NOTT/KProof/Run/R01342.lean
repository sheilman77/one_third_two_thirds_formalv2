import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01342
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001706133231,[],[[826308984651700000,0,1,2],[73272764389100000,0,6,7],[4546516411020000,7,7,8],[27476543424500000000,26,8,20,177],[1895703590000000,1,0],[1895703590000000,1,1],[1895703590000000,1,2],[1895703590000000,1,3],[1895703590000000,1,4],[1895703590000000,1,5],[1895703590000000,1,6],[1895703590000000,1,7],[1895703590000000,1,8]]⟩
def wire : List Int := (([9,4,-7724636305804,22,0,0,0,551237001720,0,0,1,1,1,551047431361,0,1,0,189570359,2,1,1,551047431361,0,1,0,189570359,3,2,1,550857861002,0,2,2,379140718,1,379140718,5,2,1,550857861002,0,1,1,8263468987235,7,3,1,550668290643] ++ [0,2,5,568711077,3,568711077,9,2,1,550857861002,0,1,1,379140718,11,3,1,550668290643,0,2,9,568711077,3,568711077,13,3,1,550668290643,0,2,9,8263658557594,5,568711077,15,4,1,550478720284,0,3,13,758281436,11,758281436,7,758281436,23,4]) ++ ([1,550478720284,0,1,7,758281436,31,5,1,550289149925,0,2,23,947851795,15,947851795,63,6,1,663103244962,0,1,31,-676884570222,87,5,1,550289149925,0,1,23,947851795,95,6,1,550099579566,0,2,87,1137422154,31,1137422154,127,7,1,662913674603,0,2] ++ ([95,-789698665259,63,1326992513,191,7,1,95258368106,0,1,63,4707641781883,255,8,1,95068797747,0,2,191,1516562872,127,4542759014848,319,7,1,568034447215,0,1,63,665481584229,383,8,1,567844876856,0,2,319,1516562872,127,760550381976,447,8,1,189570359,0,2,319,5275486658739] ++ [191,760550381976,511,9,1,0,0,3,447,1706133231,383,5110603891704,255,855619179723])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,319,383,447,511],22,511,-7724636305804,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,551237001720,0,4612660506851,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,319,383,447,511]⟩] [⟨1,551047431361,0,4612470936492,[(0, 189570359)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,551047431361,0,4612470936492,[(0, 189570359)],[2,3,7,11,15,23,31,63,87,95,127,191,255,319,383,447,511]⟩] (HAppend.hAppend [⟨3,550857861002,0,4612091795774,[(2, 379140718),(1, 379140718)],[3,7,11,15,23,31,63,87,95,127,191,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,550857861002,0,4612091795774,[(1, 8263468987235)],[5,7,13,15,23,31,63,87,95,127,191,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,550668290643,0,4611523084697,[(5, 568711077),(3, 568711077)],[7,15,23,31,63,87,95,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,550857861002,0,4612091795774,[(1, 379140718)],[9,11,13,15,31,63,95,127,191,255,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,550668290643,0,4611523084697,[(9, 568711077),(3, 568711077)],[11,15,31,63,95,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,550668290643,0,4611523084697,[(9, 8263658557594),(5, 568711077)],[13,15,31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,550478720284,0,4610764803261,[(13, 758281436),(11, 758281436),(7, 758281436)],[15,31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,550478720284,0,4610764803261,[(7, 758281436)],[23,31,63,87,95,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,550289149925,0,4609816951466,[(23, 947851795),(15, 947851795)],[31,63,95,127,191,255,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,663103244962,0,5399705187084,[(31, -676884570222)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨13,550289149925,0,4609816951466,[(23, 947851795)],[87,95,127,255,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,550099579566,0,4608679529312,[(87, 1137422154),(31, 1137422154)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,662913674603,0,5398378194571,[(95, -789698665259),(63, 1326992513)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,95258368106,0,762256515207,[(63, 4707641781883)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,95068797747,0,855619179723,[(191, 1516562872),(127, 4542759014848)],[255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨18,568034447215,0,5112120454576,[(63, 665481584229)],[319,383,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,567844876856,0,5110603891704,[(319, 1516562872),(127, 760550381976)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,189570359,0,1706133231,[(319, 5275486658739),(191, 760550381976)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 1706133231),(383, 5110603891704),(255, 855619179723)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,319,383,447]⟩
def initial : Sparse.Cells := [(21, 94, 20414419944453),(20, 22, 6834582193131),(19, 36, -170130352873563),(18, 11, -52012793714464),(17, 36, -31111374877569),(16, 11, -7549031540270),(15, 25, -137148000900091),(14, 14, -66773725363125),(13, 3, -14902288404740),(12, 11, -59333091140983),(11, 11, -51887360868541),(10, 3, -14905131960125),(9, 8, -36992655278161),(8, 2, 1079181925734),(7, 3, -23170496650950),(6, 1, -7724067594727),(5, 3, -14907406804433),(4, 1, 539022251790),(3, 2, -15448135189454),(2, 1, -7724446735445),(1, 1, -7724446735445),(0, 1, -7724636305804)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,12,[]⟩,⟨2,33,[]⟩,⟨3,17,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01342

namespace NOTTKernel.R01342
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01342

namespace NOTTKernel.R01342
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01342

namespace NOTTKernel.R01342
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01342

namespace NOTTKernel.R01342
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01342

namespace NOTTKernel.R01342
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01342

namespace NOTTKernel.R01342
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01342
