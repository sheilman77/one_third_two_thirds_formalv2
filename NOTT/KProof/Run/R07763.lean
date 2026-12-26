import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,63,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10047969838792,[],[[47648320007780000,7,7,8],[47033599844400000,26,6,5000,37427],[250000000000000000000,26,8,20,177],[53299820880000000,1,0],[53299820880000000,1,1],[53299820880000000,1,2],[53299820880000000,1,3],[53299820880000000,1,4],[53299820880000000,1,5],[53299820880000000,1,6],[53299820880000000,1,7],[53299820880000000,1,8]]⟩
def wire : List Int := (([9,1,-43735496439321,27,0,0,0,5283137838013,0,0,1,1,1,5277807855925,0,1,0,5329982088,2,1,1,5277807855925,0,1,0,5329982088,3,2,1,5272477873837,0,2,2,10659964176,1,10659964176,5,2,1,5272477873837,0,1,1,10659964176,7,3,1,5267147891749] ++ ([0,2,5,15989946264,3,15989946264,15,4,1,6446116903455,0,1,7,-4715876046824,23,4,1,5261817909661,0,1,7,21319928352,31,5,1,6440786921367,0,2,23,-5894845058530,15,26649910440,47,5,1,6440786921367,0,1,15,26649910440,63,6,1,6435456939279,0,2,47,31979892528] ++ [31,31979892528,79,5,1,6205618922145,0,1,15,1202489906550,95,6,1,6200288940057,0,2,79,31979892528,31,1442987887860,111,6,1,6200288940057,0,2,79,31979892528,47,1442987887860,127,7,1,6194958957969,0,3,111,37309874616,95,37309874616,63,1683485869170,191,7,1,480995962620,0,1])) ++ ([63,41681226836613,255,8,1,240497981310,0,2,191,1923983850480,127,47635687813272,271,5,1,6205618922145,0,1,15,1202489906550,287,6,1,6200288940057,0,2,271,31979892528,31,1442987887860,303,6,1,6200288940057,0,2,271,31979892528,47,1442987887860,319,7,1,6194958957969,0,3,303,37309874616] ++ ([287,37309874616,63,1683485869170,335,6,1,5965120940835,0,2,271,1442987887860,79,1442987887860,351,7,1,5959790958747,0,3,335,37309874616,287,1683485869170,95,1683485869170,367,7,1,5959790958747,0,3,335,37309874616,303,1683485869170,111,1683485869170,383,8,1,5954460976659,0,4,367,42639856704,351,42639856704] ++ [319,1923983850480,127,1923983850480,447,8,1,240497981310,0,2,319,47635687813272,191,1923983850480,511,9,1,0,0,3,447,2164481831790,383,53590148789931,255,2164481831790])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511],27,511,-43735496439321,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5283137838013,0,39960127173761,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,5277807855925,0,39954797191673,[(0, 5329982088)],[1,3,5,7,15,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] [⟨2,5277807855925,0,39954797191673,[(0, 5329982088)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend [⟨3,5272477873837,0,39944137227497,[(2, 10659964176),(1, 10659964176)],[3,7,15,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5272477873837,0,39944137227497,[(1, 10659964176)],[5,7,15,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5267147891749,0,39928147281233,[(5, 15989946264),(3, 15989946264)],[7,15,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,6446116903455,0,45828322321851,[(7, -4715876046824)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,5261817909661,0,39906827352881,[(7, 21319928352)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,6440786921367,0,45801672411411,[(23, -5894845058530),(15, 26649910440)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,6440786921367,0,45801672411411,[(15, 26649910440)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6435456939279,0,45769692518883,[(47, 31979892528),(31, 31979892528)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,6205618922145,0,49869459412206,[(15, 1202489906550)],[79,95,111,127,255,335,351,367,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,6200288940057,0,49837479519678,[(79, 31979892528),(31, 1442987887860)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,6200288940057,0,49837479519678,[(79, 31979892528),(47, 1442987887860)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6194958957969,0,49800169645062,[(111, 37309874616),(95, 37309874616),(63, 1683485869170)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,480995962620,0,4088465682270,[(63, 41681226836613)],[191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,240497981310,0,2164481831790,[(191, 1923983850480),(127, 47635687813272)],[255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,6205618922145,0,49869459412206,[(15, 1202489906550)],[271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,6200288940057,0,49837479519678,[(271, 31979892528),(31, 1442987887860)],[287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,6200288940057,0,49837479519678,[(271, 31979892528),(47, 1442987887860)],[303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6194958957969,0,49800169645062,[(303, 37309874616),(287, 37309874616),(63, 1683485869170)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,5965120940835,0,53670098521251,[(271, 1442987887860),(79, 1442987887860)],[335,351,367,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,5959790958747,0,53632788646635,[(335, 37309874616),(287, 1683485869170),(95, 1683485869170)],[351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,5959790958747,0,53632788646635,[(335, 37309874616),(303, 1683485869170),(111, 1683485869170)],[367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,5954460976659,0,53590148789931,[(367, 42639856704),(351, 42639856704),(319, 1923983850480),(127, 1923983850480)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,240497981310,0,2164481831790,[(319, 47635687813272),(191, 1923983850480)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(447, 2164481831790),(383, 53590148789931),(255, 2164481831790)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(26, 156, 807967564926204),(25, 33, -35395326456780),(24, 90, -4087210974152166),(23, 18, -819025864656642),(22, 24, -1097729272176288),(21, 6, -274643488795242),(20, 24, -1132298968061922),(19, 6, -282404032769568),(18, 9, -426806194136901),(17, 3, -141650708061201),(16, 33, -35395326456780),(15, 9, -63668720567706),(14, 24, -1132298968061922),(13, 6, -282404032769568),(12, 9, -426806194136901),(11, 3, -141650708061201),(10, 9, -438799762097223),(9, 3, -145178228049531),(8, 6, -293909353080444),(7, 3, -131046589855323),(6, 3, -145258177780851),(5, 3, -131110549640379),(4, 1, -43719506493057),(3, 2, -87439012986114),(2, 1, -43730166457233),(1, 1, -43730166457233),(0, 1, -43735496439321)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,5,[1]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07763

namespace NOTTKernel.R07763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07763

namespace NOTTKernel.R07763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07763

namespace NOTTKernel.R07763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07763

namespace NOTTKernel.R07763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07763

namespace NOTTKernel.R07763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07763

namespace NOTTKernel.R07763
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,63,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07763
