import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07846
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,63,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033132710557,[],[[16248813916240000,7,7,8],[1239762150499200000,26,6,5000,37427],[108815392794050000000,26,8,20,177],[36814122840000000,1,0],[36814122840000000,1,1],[36814122840000000,1,2],[36814122840000000,1,3],[36814122840000000,1,4],[36814122840000000,1,5],[36814122840000000,1,6],[36814122840000000,1,7],[36814122840000000,1,8]]⟩
def wire : List Int := (([9,1,-65330297344831,19,0,0,0,8408251318932,0,0,1,1,1,8404569906648,0,1,0,3681412284,2,1,1,8404569906648,0,1,0,3681412284,3,2,1,8400888494364,0,2,2,7362824568,1,7362824568,5,2,1,8400888494364,0,1,1,7362824568,7,3,1,8397207082080] ++ [0,2,5,11044236852,3,11044236852,15,4,1,8393525669796,0,1,7,14725649136,23,4,1,8393525669796,0,1,7,14725649136,31,5,1,8793708527401,0,2,23,-2000914288025,15,-2000914288025,47,5,1,8389844257512,0,1,15,18407061420,63,6,1,8790027115117,0,2,47,-2401097145630]) ++ ([31,22088473704,127,7,1,2587534950337,0,1,63,43417445153460,191,7,1,6757600041321,0,1,63,14226989516572,255,8,1,555107876541,0,2,191,49619937318240,127,16259416590368,287,6,1,8238600650860,0,1,31,3330647259246,319,7,1,8234919238576,0,2,287,25769885988,63,3885755135787,383,8] ++ [1,2032427073796,0,2,319,49619937318240,127,4440863012328,447,8,1,6202492164780,0,2,319,16259416590368,191,4440863012328,511,9,1,0,0,3,447,55822429483020,383,18291843664164,255,4995970888869]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,191,255,287,319,383,447,511],19,511,-65330297344831,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,8408251318932,0,62326956671327,[],[0,1,2,3,5,7,15,23,31,47,63,127,191,255,287,319,383,447,511]⟩] [⟨1,8404569906648,0,62323275259043,[(0, 3681412284)],[1,3,5,7,15,23,31,47,63,127,191,255,287,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,8404569906648,0,62323275259043,[(0, 3681412284)],[2,3,7,15,23,31,47,63,127,191,255,287,319,383,447,511]⟩] [⟨3,8400888494364,0,62315912434475,[(2, 7362824568),(1, 7362824568)],[3,7,15,23,31,47,63,127,191,255,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,8400888494364,0,62315912434475,[(1, 7362824568)],[5,7,15,23,31,47,63,127,191,255,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,8397207082080,0,62304868197623,[(5, 11044236852),(3, 11044236852)],[7,15,23,31,47,63,127,191,255,287,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,8393525669796,0,62290142548487,[(7, 14725649136)],[15,31,47,63,127,191,255,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,8393525669796,0,62694006818376,[(7, 14725649136)],[23,31,63,127,191,255,287,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,8793708527401,0,64694921106401,[(23, -2000914288025),(15, -2000914288025)],[31,63,127,191,255,287,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,8389844257512,0,62271735487067,[(15, 18407061420)],[47,63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,8790027115117,0,64672832632697,[(47, -2401097145630),(31, 22088473704)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,2587534950337,0,21255387479237,[(63, 43417445153460)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,6757600041321,0,54615908207109,[(63, 14226989516572)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,555107876541,0,4995970888869,[(191, 49619937318240),(127, 16259416590368)],[255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,8238600650860,0,67937550868392,[(31, 3330647259246)],[287,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,8234919238576,0,67911780982404,[(287, 25769885988),(63, 3885755135787)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,2032427073796,0,18291843664164,[(319, 49619937318240),(127, 4440863012328)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,6202492164780,0,55822429483020,[(319, 16259416590368),(191, 4440863012328)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 55822429483020),(383, 18291843664164),(255, 4995970888869)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,127,191,255,287,319,383,447]⟩
def initial : Sparse.Cells := [(18, 66, 230023466869062),(17, 24, -1150078912623939),(16, 24, -386957000973867),(15, 15, -955318460103084),(14, 6, -383782501504620),(13, 18, -101610651065190),(12, 9, -478619468487327),(11, 9, -215905367755335),(10, 9, -606662374136475),(9, 3, -195825228481713),(8, 6, -403766385060096),(7, 3, -195880449665973),(6, 3, -195880449665973),(5, 3, -195924626613381),(4, 1, -65319253107979),(3, 2, -130638506215958),(2, 1, -65326615932547),(1, 1, -65326615932547),(0, 1, -65330297344831)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,2,[]⟩,⟨191,0,[]⟩,⟨255,1,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07846

namespace NOTTKernel.R07846
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07846

namespace NOTTKernel.R07846
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07846

namespace NOTTKernel.R07846
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07846

namespace NOTTKernel.R07846
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07846

namespace NOTTKernel.R07846
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07846

namespace NOTTKernel.R07846
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,63,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07846
