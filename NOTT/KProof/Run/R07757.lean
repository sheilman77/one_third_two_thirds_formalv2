import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,47,255],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048868180911,[],[[500000000000000000,4,4,5],[250000000000000000000,26,8,20,177],[54297978790000000,1,0],[54297978790000000,1,1],[54297978790000000,1,2],[54297978790000000,1,3],[54297978790000000,1,4],[54297978790000000,1,5],[54297978790000000,1,6],[54297978790000000,1,7],[54297978790000000,1,8]]⟩
def wire : List Int := (([9,1,-42616301640643,20,0,0,0,5048868180911,0,0,1,1,1,5043438383032,0,1,0,5429797879,2,1,1,5043438383032,0,1,0,5429797879,3,2,1,5038008585153,0,2,2,10859595758,1,10859595758,5,2,1,5038008585153,0,1,1,10859595758,7,3,1,5396578787274] ++ [0,2,5,-1075710606363,3,-1075710606363,15,4,1,5755148989395,0,1,7,-1434280808484,23,4,1,27148989395,0,1,7,21477719191516,31,5,1,385719191516,0,2,23,-1792851010605,15,26847148989395,47,5,1,10385719191516,0,1,15,-23152851010605,63,6,1,5016289393637,0,2,47,32216578787274]) ++ ([31,-27783421212726,79,5,1,5749719191516,0,1,15,27148989395,95,6,1,380289393637,0,2,79,32216578787274,31,32578787274,111,6,1,10380289393637,0,2,79,-27783421212726,47,32578787274,127,7,1,5010859595758,0,3,111,37586008585153,95,-32413991414847,63,38008585153,175,6,1,10380289393637,0,1] ++ [47,32578787274,191,7,1,5010859595758,0,2,175,37586008585153,63,38008585153,239,7,1,10374859595758,0,2,175,38008585153,111,38008585153,255,8,1,5005429797879,0,3,239,42955438383032,191,43438383032,127,43438383032,511,9,1,0,0,1,255,45048868180911]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,511],20,511,-42616301640643,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5048868180911,0,31336340904555,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩] [⟨1,5043438383032,0,31330911106676,[(0, 5429797879)],[1,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩]) (HAppend.hAppend [⟨2,5043438383032,0,31330911106676,[(0, 5429797879)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩] [⟨3,5038008585153,0,31320051510918,[(2, 10859595758),(1, 10859595758)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5038008585153,0,31320051510918,[(1, 10859595758)],[5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5396578787274,0,32395762117281,[(5, -1075710606363),(3, -1075710606363)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5755148989395,0,39558042925765,[(7, -1434280808484)],[15,31,47,63,79,95,111,127,175,191,239,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,27148989395,0,10918042925765,[(7, 21477719191516)],[23,31,63,95,127,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,385719191516,0,12710893936370,[(23, -1792851010605),(15, 26847148989395)],[31,63,95,127,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,10385719191516,0,77346893936370,[(15, -23152851010605)],[47,63,111,127,175,191,239,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5016289393637,0,45130315149096,[(47, 32216578787274),(31, -27783421212726)],[63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,5749719191516,0,44894893936370,[(15, 27148989395)],[79,95,111,127,239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,380289393637,0,12678315149096,[(79, 32216578787274),(31, 32578787274)],[95,127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,10380289393637,0,82678315149096,[(79, -27783421212726),(47, 32578787274)],[111,127,239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,5010859595758,0,45092306563943,[(111, 37586008585153),(95, -32413991414847),(63, 38008585153)],[127,255,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,10380289393637,0,82678315149096,[(47, 32578787274)],[175,191,239,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,5010859595758,0,45092306563943,[(175, 37586008585153),(63, 38008585153)],[191,255,511]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,10374859595758,0,88004306563943,[(175, 38008585153),(111, 38008585153)],[239,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,5005429797879,0,45048868180911,[(239, 42955438383032),(191, 43438383032),(127, 43438383032)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨19,0,0,0,[(255, 45048868180911)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255]⟩
def initial : Sparse.Cells := [(19, 45, 238609766876040),(18, 45, -1788589301264955),(17, 9, -627638405700279),(16, 12, -493191207600372),(15, 3, -204690827655552),(14, 24, -1055922415200744),(13, 6, -423289655311104),(12, 9, -165164482966656),(11, 3, -135248564017374),(10, 9, -401600482966656),(9, 3, -204788564017374),(8, 6, -126761128034748),(7, 3, -66594010985559),(6, 3, -135330010985559),(5, 3, -131027168560107),(4, 1, -42600012247006),(3, 2, -85200024494012),(2, 1, -42610871842764),(1, 1, -42610871842764),(0, 1, -42616301640643)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,32,[]⟩,⟨2,27,[]⟩,⟨3,22,[]⟩]
def batchB003 : List Choice := [⟨5,22,[]⟩,⟨7,18,[]⟩,⟨15,6,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R07757

namespace NOTTKernel.R07757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07757

namespace NOTTKernel.R07757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07757

namespace NOTTKernel.R07757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07757

namespace NOTTKernel.R07757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07757

namespace NOTTKernel.R07757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07757

namespace NOTTKernel.R07757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R07757

namespace NOTTKernel.R07757
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,47,255],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07757
