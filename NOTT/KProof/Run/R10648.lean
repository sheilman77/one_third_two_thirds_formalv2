import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10648
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,63,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10048631617477,[],[[19841649436400000,4,6,7],[47849637109390000,7,7,8],[10033239589394000000,32,8,500,4721,9442,3],[54035130530000000,1,0],[54035130530000000,1,1],[54035130530000000,1,2],[54035130530000000,1,3],[54035130530000000,1,4],[54035130530000000,1,5],[54035130530000000,1,6],[54035130530000000,1,7],[54035130530000000,1,8]]⟩
def wire : List Int := (([9,7,-43014822540809,23,0,0,0,5065251412172,0,0,1,1,0,5059847899119,0,1,0,5403513053,2,1,0,5059847899119,0,1,0,5403513053,3,2,1,5054444386066,0,2,2,10807026106,1,10807026106,5,2,1,5054444386066,0,1,1,10807026106,7,3,1,6238343603367] ++ [0,2,5,-3551697651903,3,-3551697651903,15,4,1,6232940090314,0,1,7,21614052212,31,5,1,6241981298051,0,1,15,-45206038685,47,5,1,6227536577261,0,1,15,27017565265,63,6,1,6251022505788,0,2,47,-140915571162,31,-54247246422,95,6,1,6023716569845,0,1,31,1309588369236]) ++ ([127,7,1,6032757777582,0,2,95,-63288454159,63,1527853097442,191,7,1,455324325017,0,1,63,40569887265397,255,8,1,237059596811,0,2,191,1746117825648,127,46365585446168,263,4,1,6001284006556,0,1,7,948238387244,271,5,1,5995880493503,0,2,263,27017565265,15,1185297984055,287,6] ++ ([1,6004921701240,0,2,271,-54247246422,31,1422357580866,303,6,1,5990476980450,0,2,271,32421078318,47,1422357580866,319,7,1,6013962908977,0,3,303,-164401499689,287,-63288454159,63,1659417177677,351,7,1,5786656973034,0,2,287,1527853097442,95,1659417177677,383,8,1,5795698180771,0,3,351,-72329661896] ++ [319,1746117825648,127,1896476774488,447,8,1,218264728206,0,2,319,46365585446168,191,1896476774488,511,9,1,0,0,3,447,1964382553854,383,52161283626939,255,2133536371299])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,191,255,263,271,287,303,319,351,383,447,511],23,511,-43014822540809,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5065251412172,0,40802975527310,[],[0,1,2,3,5,7,15,31,47,63,95,127,191,255,263,271,287,303,319,351,383,447,511]⟩] [⟨1,5059847899119,0,40797572014257,[(0, 5403513053)],[1,3,5,7,15,31,47,63,95,127,191,255,263,271,287,303,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,5059847899119,0,40797572014257,[(0, 5403513053)],[2,3,7,15,31,47,63,95,127,191,255,263,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,5054444386066,0,40786764988151,[(2, 10807026106),(1, 10807026106)],[3,7,15,31,47,63,95,127,191,255,263,271,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5054444386066,0,40786764988151,[(1, 10807026106)],[5,7,15,31,47,63,95,127,191,255,263,271,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6238343603367,0,44338462640054,[(5, -3551697651903),(3, -3551697651903)],[7,15,31,47,63,95,127,191,255,263,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6232940090314,0,44316848587842,[(7, 21614052212)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6241981298051,0,44376499347317,[(15, -45206038685)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,6227536577261,0,44289831022577,[(15, 27017565265)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6251022505788,0,44430746593739,[(47, -140915571162),(31, -54247246422)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,6023716569845,0,48435833363308,[(31, 1309588369236)],[95,127,255,351,383,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,6032757777582,0,48499121817467,[(95, -63288454159),(63, 1527853097442)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,455324325017,0,3860859328342,[(63, 40569887265397)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,237059596811,0,2133536371299,[(191, 1746117825648),(127, 46365585446168)],[255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,6001284006556,0,48225005143916,[(7, 948238387244)],[263,271,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5995880493503,0,48197987578651,[(263, 27017565265),(15, 1185297984055)],[271,287,303,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,6004921701240,0,48266679545863,[(271, -54247246422),(31, 1422357580866)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,5990476980450,0,48165566500333,[(271, 32421078318),(47, 1422357580866)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,6013962908977,0,48329968000022,[(303, -164401499689),(287, -63288454159),(63, 1659417177677)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,5786656973034,0,52088953965043,[(287, 1527853097442),(95, 1659417177677)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,5795698180771,0,52161283626939,[(351, -72329661896),(319, 1746117825648),(127, 1896476774488)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,218264728206,0,1964382553854,[(319, 46365585446168),(191, 1896476774488)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 1964382553854),(383, 52161283626939),(255, 2133536371299)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,191,255,263,271,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(22, 90, 460099834709007),(21, 30, -479184995058),(20, 45, -1962359423702766),(19, 12, -525599480013363),(18, 24, -1088239192461342),(17, 9, -407798788850712),(16, 9, -408535469611002),(15, 6, -272755353954990),(14, 3, -136806213798927),(13, 15, -15253841990529),(12, 6, -36392903888676),(11, 9, -406627914071253),(10, 3, -135792939812370),(9, 6, -279812227481058),(8, 3, -139505034108228),(7, 3, -139721704920078),(6, 3, -139586086804023),(5, 3, -139650928960659),(4, 1, -42998612001650),(3, 2, -85997224003300),(2, 1, -43009419027756),(1, 1, -43009419027756),(0, 1, -43014822540809)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,2,[1]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10648

namespace NOTTKernel.R10648
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10648

namespace NOTTKernel.R10648
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10648

namespace NOTTKernel.R10648
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10648

namespace NOTTKernel.R10648
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10648

namespace NOTTKernel.R10648
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10648

namespace NOTTKernel.R10648
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,63,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10648
