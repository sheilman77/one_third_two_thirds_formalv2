import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,31,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028994823153,[],[[48555923707080000,7,5,6],[25722038146460000000,32,8,200,1849,9245,3],[32216470170000000,1,0],[32216470170000000,1,1],[32216470170000000,1,2],[32216470170000000,1,3],[32216470170000000,1,4],[32216470170000000,1,5],[32216470170000000,1,6],[32216470170000000,1,7],[32216470170000000,1,8]]⟩
def wire : List Int := (([9,7,-46126815019786,20,0,0,0,5173402452444,0,0,1,1,0,5170180805427,0,1,0,3221647017,2,1,0,5170180805427,0,1,0,3221647017,3,2,1,5166959158410,0,2,2,6443294034,1,6443294034,5,2,1,5166959158410,0,1,1,6443294034,7,3,1,5163737511393] ++ [0,2,5,9664941051,3,9664941051,15,4,1,6367373348116,0,1,7,-4814543346892,23,4,1,5160515864376,0,1,7,12886588068,31,5,1,6364151701099,0,2,23,-6018179183615,15,16108235085,47,5,1,301701846652,0,1,15,30328357507320,63,6,1,298480199635,0,2,47,19329882102]) ++ ([31,36394029008784,79,5,1,11219744071807,0,1,15,-24261853618455,95,6,1,11216522424790,0,2,79,19329882102,31,-29114224342146,111,6,1,5154072570343,0,2,79,36394029008784,47,-29114224342146,127,7,1,5150850923326,0,3,111,22551529119,95,42459700510248,63,-33966595065837,159,6,1,6360930054082,0,1] ++ [31,19329882102,191,7,1,295258552618,0,2,159,42459700510248,63,22551529119,223,7,1,11213300777773,0,2,159,-33966595065837,95,22551529119,255,8,1,5147629276309,0,3,223,48525372011712,191,-38818965789528,127,25773176136,511,9,1,0,0,1,255,46328663486781]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,511],20,511,-46126815019786,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5173402452444,0,33084723151004,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,511]⟩] [⟨1,5170180805427,0,33081501503987,[(0, 3221647017)],[1,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,511]⟩]) (HAppend.hAppend [⟨2,5170180805427,0,33081501503987,[(0, 3221647017)],[2,3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,511]⟩] [⟨3,5166959158410,0,33075058209953,[(2, 6443294034),(1, 6443294034)],[3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5166959158410,0,33075058209953,[(1, 6443294034)],[5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5163737511393,0,33065393268902,[(5, 9664941051),(3, 9664941051)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6367373348116,0,37879936615794,[(7, -4814543346892)],[15,31,47,63,79,95,111,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,5160515864376,0,37908099051541,[(7, 12886588068)],[23,31,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,6364151701099,0,43926278235156,[(23, -6018179183615),(15, 16108235085)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,301701846652,0,7551579108474,[(15, 30328357507320)],[47,63,111,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,298480199635,0,7532249226372,[(47, 19329882102),(31, 36394029008784)],[63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,11219744071807,0,82771017200820,[(15, -24261853618455)],[79,95,111,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,11216522424790,0,88814137173165,[(79, 19329882102),(31, -29114224342146)],[95,127,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,5154072570343,0,46376988192036,[(79, 36394029008784),(47, -29114224342146)],[111,127,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,5150850923326,0,46354436662917,[(111, 22551529119),(95, 42459700510248),(63, -33966595065837)],[127,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,6360930054082,0,49969398207501,[(31, 19329882102)],[159,191,223,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,295258552618,0,7509697697253,[(159, 42459700510248),(63, 22551529119)],[191,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,11213300777773,0,94854035498493,[(159, -33966595065837),(95, 22551529119)],[223,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,5147629276309,0,46328663486781,[(223, 48525372011712),(191, -38818965789528),(127, 25773176136)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨19,0,0,0,[(255, 46328663486781)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255]⟩
def initial : Sparse.Cells := [(19, 54, 169226741969658),(18, 54, -2332521086316516),(17, 15, -1221771817952334),(16, 15, -206393891012919),(15, 6, -308940114655554),(14, 24, -1050570026911287),(13, 6, -265493245240947),(12, 9, -709235096663829),(11, 3, -225551646309093),(10, 9, -152414943180924),(9, 3, -61781012931768),(8, 6, -309056093948166),(7, 3, -138283795648848),(6, 3, -152766085453728),(5, 3, -138322455413052),(4, 1, -46117150078735),(3, 2, -92234300157470),(2, 1, -46123593372769),(1, 1, -46123593372769),(0, 1, -46126815019786)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,28,[]⟩,⟨5,28,[]⟩,⟨7,23,[]⟩]
def batchB003 : List Choice := [⟨15,16,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R10299

namespace NOTTKernel.R10299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10299

namespace NOTTKernel.R10299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10299

namespace NOTTKernel.R10299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10299

namespace NOTTKernel.R10299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10299

namespace NOTTKernel.R10299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10299

namespace NOTTKernel.R10299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R10299

namespace NOTTKernel.R10299
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,31,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10299
