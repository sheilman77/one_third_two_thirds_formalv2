import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10211
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,5,87],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10085405076776,[],[[50000000000000000,7,5,6],[25106756345970000000,1,7],[2500000000000000000000,5,6,7],[106756345970000000,1,0],[106756345970000000,1,1],[106756345970000000,1,2],[106756345970000000,1,3],[106756345970000000,1,4],[106756345970000000,1,5],[106756345970000000,1,6]]⟩
def wire : List Int := (([8,7,-21193223759993,21,0,0,0,2585405076776,0,0,1,1,0,2574729442179,0,1,0,10675634597,2,1,0,2574729442179,0,1,0,10675634597,3,2,1,2564053807582,0,2,2,21351269194,1,21351269194,5,2,1,6306803807582,0,1,1,-7464148730806,7,3,1,6296128172985] ++ [0,2,5,32026903791,3,-11196223096209,15,4,1,6285452538388,0,1,7,42702538388,23,4,1,6285452538388,0,1,7,42702538388,31,5,1,6274776903791,0,2,23,53378172985,15,53378172985,47,5,1,32026903791,0,1,15,31267128172985,63,6,1,21351269194,0,2,47,64053807582]) ++ ([31,37520553807582,69,3,1,6296128172985,0,1,5,32026903791,71,4,1,6285452538388,0,2,69,42702538388,7,42702538388,79,5,1,6274776903791,0,2,71,53378172985,15,53378172985,87,5,1,6274776903791,0,2,71,53378172985,23,53378172985,95,6,1,6264101269194,0,3,87,64053807582] ++ ([79,64053807582,31,64053807582,111,6,1,21351269194,0,2,79,37520553807582,47,64053807582,127,7,1,10675634597,0,3,111,74729442179,95,43773979442179,63,74729442179,215,6,1,6264101269194,0,1,87,64053807582,223,7,1,6253425634597,0,2,215,74729442179,95,74729442179,255,8,1,0] ++ [0,2,223,50027405076776,127,85405076776])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,215,223,255],21,255,-21193223759993,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2585405076776,0,20369822845492,[],[0,1,2,3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,215,223,255]⟩] [⟨1,2574729442179,0,20359147210895,[(0, 10675634597)],[1,3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,215,223,255]⟩]) (HAppend.hAppend [⟨2,2574729442179,0,20359147210895,[(0, 10675634597)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] [⟨3,2564053807582,0,20337795941701,[(2, 21351269194),(1, 21351269194)],[3,7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6306803807582,0,31566045941701,[(1, -7464148730806)],[5,7,15,23,31,47,63,69,71,79,87,95,111,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6296128172985,0,31534019037910,[(5, 32026903791),(3, -11196223096209)],[7,15,23,31,47,63,71,79,87,95,111,127,215,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6285452538388,0,31491316499522,[(7, 42702538388)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,6285452538388,0,37734066499522,[(7, 42702538388)],[23,31,63,87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6274776903791,0,37680688326537,[(23, 53378172985),(15, 53378172985)],[31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,32026903791,0,224188326537,[(15, 31267128172985)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,21351269194,0,160134518955,[(47, 64053807582),(31, 37520553807582)],[63,127,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,6296128172985,0,37776769037910,[(5, 32026903791)],[69,71,79,87,95,111,127,215,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨12,6285452538388,0,37734066499522,[(69, 42702538388),(7, 42702538388)],[71,79,87,95,111,127,215,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6274776903791,0,37680688326537,[(71, 53378172985),(15, 53378172985)],[79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,6274776903791,0,43923438326537,[(71, 53378172985),(23, 53378172985)],[87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6264101269194,0,43859384518955,[(87, 64053807582),(79, 64053807582),(31, 64053807582)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,21351269194,0,160134518955,[(79, 37520553807582),(47, 64053807582)],[111,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,10675634597,0,85405076776,[(111, 74729442179),(95, 43773979442179),(63, 74729442179)],[127,255]⟩] (List.replicate 87 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,6264101269194,0,50102134518955,[(87, 64053807582)],[215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,6253425634597,0,50027405076776,[(215, 74729442179),(95, 74729442179)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(223, 50027405076776),(127, 85405076776)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,69,71,79,87,95,111,127,215,223]⟩
def initial : Sparse.Cells := [(20, 66, 879495539642934),(19, 27, -826138761764479),(18, 7, -214152748034192),(17, 39, 351563566340197),(16, 10, 48834895665440),(15, 20, -614003708669120),(14, 7, -214601124687266),(13, 7, -214601124687266),(12, 4, -121773369656092),(11, 1, -28614669952411),(10, 9, 39832931098896),(9, 3, 599982276886),(8, 6, -186082535446228),(7, 3, -93201402242069),(6, 3, -93201402242069),(5, 3, -93329509857233),(4, 1, -28646696856202),(3, 2, -42322393712404),(2, 1, -21182548125396),(1, 1, -21182548125396),(0, 1, -21193223759993)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10211

namespace NOTTKernel.R10211
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10211

namespace NOTTKernel.R10211
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10211

namespace NOTTKernel.R10211
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10211

namespace NOTTKernel.R10211
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10211

namespace NOTTKernel.R10211
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10211

namespace NOTTKernel.R10211
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,5,87],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10211
