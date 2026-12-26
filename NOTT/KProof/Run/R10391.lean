import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10391
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,47,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008633373939,[],[[246575342465750000,2,6,7],[25342465753425000000,32,8,200,1849,9245,3],[9592637710000000,1,0],[9592637710000000,1,1],[9592637710000000,1,2],[9592637710000000,1,3],[9592637710000000,1,4],[9592637710000000,1,5],[9592637710000000,1,6],[9592637710000000,1,7],[9592637710000000,1,8]]⟩
def wire : List Int := (([9,7,-43635401418947,17,0,0,0,5077126524624,0,0,1,1,0,5076167260853,0,1,0,959263771,2,1,0,5076167260853,0,1,0,959263771,3,2,1,5075207997082,0,2,2,1918527542,1,1918527542,5,2,1,5075207997082,0,1,1,1918527542,7,3,1,5074248733311] ++ [0,2,5,2877791313,3,2877791313,15,4,1,5073289469540,0,1,7,3837055084,23,4,1,5073289469540,0,1,7,3837055084,31,5,1,5072330205769,0,2,23,4796318855,15,4796318855,47,5,1,5072330205769,0,1,15,4796318855,63,6,1,5071370941998,0,2,47,5755582626]) ++ ([31,5755582626,95,6,1,139864092683,0,1,31,29594796678516,127,7,1,138904828912,0,2,95,6714846397,63,34527262791602,175,6,1,10002877791313,0,1,47,-29583285513264,191,7,1,10001918527542,0,2,175,6714846397,63,-34513833098808,255,8,1,5069452414456,0,2,191,39459728904688,127,-39444380684352] ++ [511,9,1,0,0,1,255,45625071730104]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,511],17,511,-43635401418947,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5077126524624,0,35796591527230,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,511]⟩] (HAppend.hAppend [⟨1,5076167260853,0,35795632263459,[(0, 959263771)],[1,3,5,7,15,23,31,47,63,95,127,175,191,255,511]⟩] [⟨2,5076167260853,0,35795632263459,[(0, 959263771)],[2,3,7,15,23,31,47,63,95,127,175,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5075207997082,0,35793713735917,[(2, 1918527542),(1, 1918527542)],[3,7,15,23,31,47,63,95,127,175,191,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5075207997082,0,35793713735917,[(1, 1918527542)],[5,7,15,23,31,47,63,95,127,175,191,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5074248733311,0,35790835944604,[(5, 2877791313),(3, 2877791313)],[7,15,23,31,47,63,95,127,175,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,5073289469540,0,35786998889520,[(7, 3837055084)],[15,31,47,63,95,127,175,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,5073289469540,0,35786998889520,[(7, 3837055084)],[23,31,63,95,127,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,5072330205769,0,35782202570665,[(23, 4796318855),(15, 4796318855)],[31,63,95,127,191,255,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,5072330205769,0,40713709419980,[(15, 4796318855)],[47,63,127,175,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5071370941998,0,40707953837354,[(47, 5755582626),(31, 5755582626)],[63,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,139864092683,0,6187405892149,[(31, 29594796678516)],[95,127,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,138904828912,0,6180691045752,[(95, 6714846397),(63, 34527262791602)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,10002877791313,0,85091515481189,[(47, -29583285513264)],[175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,10001918527542,0,85084800634792,[(175, 6714846397),(63, -34513833098808)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,5069452414456,0,45625071730104,[(191, 39459728904688),(127, -39444380684352)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨16,0,0,0,[(255, 45625071730104)],[511]⟩])))))).toArray,[3,5,7,15,23,31,47,63,95,127,175,191,255]⟩
def initial : Sparse.Cells := [(16, 27, 25064461690761),(15, 27, -1206812475022047),(14, 12, -922754559194823),(13, 3, -219612893926938),(12, 15, -165908952418200),(11, 6, -84157294703196),(10, 9, -392537311917804),(9, 3, -130863037387146),(8, 6, -261726074774292),(7, 3, -130877426343711),(6, 3, -130877426343711),(5, 3, -130888937508963),(4, 1, -43632523627634),(3, 2, -87265047255268),(2, 1, -43634442155176),(1, 1, -43634442155176),(0, 1, -43635401418947)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,11,[]⟩,⟨5,11,[]⟩,⟨7,10,[]⟩,⟨15,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,3,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10391

namespace NOTTKernel.R10391
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10391

namespace NOTTKernel.R10391
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10391

namespace NOTTKernel.R10391
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10391

namespace NOTTKernel.R10391
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10391

namespace NOTTKernel.R10391
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10391

namespace NOTTKernel.R10391
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,47,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10391
