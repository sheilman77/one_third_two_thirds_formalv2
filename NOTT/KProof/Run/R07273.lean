import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07273
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,63,31],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008253380736,[],[[71148168644700000,2,6,7],[38609357444820000,7,7,8],[235805044131200000000,26,8,20,177],[9170423040000000,1,0],[9170423040000000,1,1],[9170423040000000,1,2],[9170423040000000,1,3],[9170423040000000,1,4],[9170423040000000,1,5],[9170423040000000,1,6],[9170423040000000,1,7],[9170423040000000,1,8]]⟩
def wire : List Int := (([9,1,-39557940973644,23,0,0,0,4724354263359,0,0,1,1,1,4723437221055,0,1,0,917042304,2,1,1,4723437221055,0,1,0,917042304,3,2,1,4722520178751,0,2,2,1834084608,1,1834084608,5,2,1,4722520178751,0,1,1,1834084608,7,3,1,4721603136447] ++ [0,2,5,2751126912,3,2751126912,11,3,1,4721603136447,0,1,3,2751126912,15,4,1,4720686094143,0,2,11,3668169216,7,3668169216,21,3,1,4721603136447,0,1,5,2751126912,23,4,1,4720686094143,0,2,21,3668169216,7,3668169216,31,5,1,5679404631131,0,2]) ++ ([23,-4793592684940,15,-4793592684940,47,5,1,4719769051839,0,1,15,4585211520,63,6,1,5678487588827,0,2,47,-5752311221928,31,5502253824,95,6,1,4255524215933,0,1,31,8543282491188,127,7,1,4254607173629,0,2,95,6419296128,63,9967162906386,191,7,1,2279962595644,0,1,63,23789674952281] ++ ([255,8,1,856082180446,0,2,191,11391043321584,127,27188199945464,287,6,1,4823322450685,0,1,31,5136493082676,319,7,1,4822405408381,0,2,287,6419296128,63,5992575263122,351,7,1,3399442035487,0,2,287,9967162906386,95,5992575263122,383,8,1,3398524993183,0,3,351,7336338432,319,11391043321584] ++ [127,6848657443568,447,8,1,1423880415198,0,2,319,27188199945464,191,6848657443568,511,9,1,0,0,3,447,12814923736782,383,30586724938647,255,7704739624014])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,287,319,351,383,447,511],23,511,-39557940973644,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4724354263359,0,37146902310511,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩] [⟨1,4723437221055,0,37145985268207,[(0, 917042304)],[1,3,5,7,11,15,21,23,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,4723437221055,0,37145985268207,[(0, 917042304)],[2,3,7,11,15,23,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,4722520178751,0,37144151183599,[(2, 1834084608),(1, 1834084608)],[3,7,11,15,23,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4722520178751,0,37144151183599,[(1, 1834084608)],[5,7,15,21,23,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4721603136447,0,37141400056687,[(5, 2751126912),(3, 2751126912)],[7,15,23,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4721603136447,0,37141400056687,[(3, 2751126912)],[11,15,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4720686094143,0,37137731887471,[(11, 3668169216),(7, 3668169216)],[15,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,4721603136447,0,38101035635979,[(5, 2751126912)],[21,23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4720686094143,0,38097367466763,[(21, 3668169216),(7, 3668169216)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5679404631131,0,42890960151703,[(23, -4793592684940),(15, -4793592684940)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,4719769051839,0,37133146675951,[(15, 4585211520)],[47,63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5678487588827,0,42885457897879,[(47, -5752311221928),(31, 5502253824)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,4255524215933,0,34899358865606,[(31, 8543282491188)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,4254607173629,0,34892939569478,[(95, 6419296128),(63, 9967162906386)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,2279962595644,0,19095782945598,[(63, 23789674952281)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,856082180446,0,7704739624014,[(191, 11391043321584),(127, 27188199945464)],[255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,4823322450685,0,40009542978374,[(31, 5136493082676)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,4822405408381,0,40003123682246,[(287, 6419296128),(63, 5992575263122)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,3399442035487,0,30594061277079,[(287, 9967162906386),(95, 5992575263122)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,3398524993183,0,30586724938647,[(351, 7336338432),(319, 11391043321584),(127, 6848657443568)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,1423880415198,0,12814923736782,[(319, 27188199945464),(191, 6848657443568)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 12814923736782),(383, 30586724938647),(255, 7704739624014)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(22, 138, 121069361844588),(21, 37, -465662215020474),(20, 64, -1814282882511852),(19, 18, -531406914549444),(18, 23, -894413235667492),(17, 9, -352852831375812),(16, 37, -315763481045946),(15, 14, -292458782308606),(14, 23, -808107903985188),(13, 9, -322191726699204),(12, 14, -625514231640540),(11, 5, -197720926695420),(10, 9, -399081269119896),(9, 4, -158195082202416),(8, 1, -39552438719820),(7, 5, -197743852753020),(6, 2, -79104877439640),(5, 3, -118657316159460),(4, 1, -39555189846732),(3, 2, -79110379693464),(2, 1, -39557023931340),(1, 1, -39557023931340),(0, 1, -39557940973644)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07273

namespace NOTTKernel.R07273
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07273

namespace NOTTKernel.R07273
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07273

namespace NOTTKernel.R07273
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07273

namespace NOTTKernel.R07273
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07273

namespace NOTTKernel.R07273
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07273

namespace NOTTKernel.R07273
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,63,31],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07273
