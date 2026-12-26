import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,31,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014041829953,[],[[88390132352000000,4,5,6],[28827225837740000,7,6,7],[28916493461570000,7,7,8],[16708633732750000000,32,8,200,1849,9245,3],[15602033280000000,1,0],[15602033280000000,1,1],[15602033280000000,1,2],[15602033280000000,1,3],[15602033280000000,1,4],[15602033280000000,1,5],[15602033280000000,1,6],[15602033280000000,1,7],[15602033280000000,1,8]]⟩
def wire : List Int := (([9,7,-28113758028386,26,0,0,0,3355768576498,0,0,1,1,0,3354208373170,0,1,0,1560203328,2,1,0,3354208373170,0,1,0,1560203328,3,2,1,3352648169842,0,2,2,3120406656,1,3120406656,5,2,1,3352648169842,0,1,1,3120406656,7,3,1,3351087966514] ++ ([0,2,5,4680609984,3,4680609984,15,4,1,4132595224527,0,1,7,-3126029032052,31,5,1,4911883735750,0,1,15,-3896442556115,47,5,1,3182785681327,0,1,15,4749047716000,63,6,1,3962074192550,0,2,47,-4675731067338,31,5698857259200,95,6,1,2130653557619,0,1,31,16687381068786] ++ [127,7,1,1180844014419,0,2,95,6648666802400,63,19468611246917,159,6,1,4182677325052,0,1,31,4375238464188,191,7,1,3232867781852,0,2,159,6648666802400,63,5104444874886,223,7,1,1401447146921,0,2,159,19468611246917,95,5104444874886,255,8,1,451637603721,0,3,223,7598476345600,191,22249841425048])) ++ ([127,5833651285584,271,5,1,3680957620806,0,1,15,2258188018605,287,6,1,4460246132029,0,2,271,-4675731067338,31,2709825622326,303,6,1,2731148077606,0,2,271,5698857259200,47,2709825622326,319,7,1,3510436588829,0,3,303,-5455019578561,287,6648666802400,63,3161463226047,351,7,1,1679015953898,0,2] ++ ([287,19468611246917,95,3161463226047,383,8,1,729206410698,0,3,351,7598476345600,319,22249841425048,127,3613100829768,415,7,1,3731039721331,0,2,287,5104444874886,159,3161463226047,447,8,1,2781230178131,0,3,415,7598476345600,319,5833651285584,191,3613100829768,479,8,1,949809543200,0,3,415,22249841425048,351,5833651285584] ++ [223,3613100829768,511,9,1,0,0,4,479,8548285888800,447,25031071603179,383,6562857696282,255,4064738433489])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511],26,511,-28113758028386,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3355768576498,0,26221327222060,[],[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,3354208373170,0,26219767018732,[(0, 1560203328)],[1,3,5,7,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] [⟨2,3354208373170,0,26219767018732,[(0, 1560203328)],[2,3,7,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,3352648169842,0,26216646612076,[(2, 3120406656),(1, 3120406656)],[3,7,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3352648169842,0,26216646612076,[(1, 3120406656)],[5,7,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3351087966514,0,26211966002092,[(5, 4680609984),(3, 4680609984)],[7,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,4132595224527,0,29337995034144,[(7, -3126029032052)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,4911883735750,0,33234437590259,[(15, -3896442556115)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,3182785681327,0,24691269898652,[(15, 4749047716000)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,3962074192550,0,29367000965990,[(47, -4675731067338),(31, 5698857259200)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,2130653557619,0,16547056521473,[(31, 16687381068786)],[95,127,223,255,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,1180844014419,0,9898389719073,[(95, 6648666802400),(63, 19468611246917)],[127,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,4182677325052,0,31131826026006,[(31, 4375238464188)],[159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,3232867781852,0,26314579858537,[(159, 6648666802400),(63, 5104444874886)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,1401447146921,0,11663214779089,[(159, 19468611246917),(95, 5104444874886)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨15,451637603721,0,4064738433489,[(223, 7598476345600),(191, 22249841425048),(127, 5833651285584)],[255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,3680957620806,0,28954214221461,[(15, 2258188018605)],[271,287,303,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,4460246132029,0,33629945288799,[(271, -4675731067338),(31, 2709825622326)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,2731148077606,0,23357679542769,[(271, 5698857259200),(47, 2709825622326)],[303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,3510436588829,0,28812699121330,[(303, -5455019578561),(287, 6648666802400),(63, 3161463226047)],[319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,1679015953898,0,14161334041882,[(287, 19468611246917),(95, 3161463226047)],[351,383,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,729206410698,0,6562857696282,[(351, 7598476345600),(319, 22249841425048),(127, 3613100829768)],[383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,3731039721331,0,30798127313848,[(287, 5104444874886),(159, 3161463226047)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,2781230178131,0,25031071603179,[(415, 7598476345600),(319, 5833651285584),(191, 3613100829768)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,949809543200,0,8548285888800,[(415, 22249841425048),(351, 5833651285584),(223, 3613100829768)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(479, 8548285888800),(447, 25031071603179),(383, 6562857696282),(255, 4064738433489)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(25, 120, 179940112761030),(24, 24, -176980449715143),(23, 36, -762821061742626),(22, 9, -250338865860120),(21, 36, -221086787140314),(20, 9, -127217439814140),(19, 18, -494954532473076),(18, 6, -141134799194427),(17, 6, -198195034990386),(16, 3, -86916713465595),(15, 24, -99265627156419),(14, 6, -73854183415179),(13, 9, -223437581128254),(12, 3, -92254889797191),(11, 9, -100316155082274),(10, 3, -55318461983397),(9, 6, -181755360987579),(8, 3, -79444134373410),(7, 3, -105380605189755),(6, 3, -93691277521410),(5, 3, -84313190425254),(4, 1, -28109077418402),(3, 2, -56218154836804),(2, 1, -28112197825058),(1, 1, -28112197825058),(0, 1, -28113758028386)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10624

namespace NOTTKernel.R10624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10624

namespace NOTTKernel.R10624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10624

namespace NOTTKernel.R10624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10624

namespace NOTTKernel.R10624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10624

namespace NOTTKernel.R10624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10624

namespace NOTTKernel.R10624
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,31,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10624
