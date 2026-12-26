import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,63,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014898809359,[],[[67499619938650000,2,6,7],[43137592989680000,7,7,8],[433624830226000000,6,8],[16554232620000000,1,0],[16554232620000000,1,1],[16554232620000000,1,2],[16554232620000000,1,3],[16554232620000000,1,4],[16554232620000000,1,5],[16554232620000000,1,6],[16554232620000000,1,7],[16554232620000000,1,8]]⟩
def wire : List Int := (([9,7,-42409580356707,22,0,0,0,4351147111617,0,0,1,1,0,4349491688355,0,1,0,1655423262,2,1,0,4349491688355,0,1,0,1655423262,3,2,1,5823292230962,0,2,2,-2947601085214,1,-2947601085214,5,2,1,4347836265093,0,1,1,3310846524,7,3,1,5821636807700] ++ [0,2,5,-4421401627821,3,4966269786,15,4,1,5819981384438,0,1,7,6621693048,31,5,1,5818325961176,0,1,15,8277116310,63,6,1,5816670537914,0,1,31,9932539572,95,6,1,4466678139141,0,1,31,8109886932210,127,7,1,4465022715879,0,2,95,11587962834,63,9461534754245]) ++ ([191,7,1,1779063340699,0,1,63,28263250380505,255,8,1,427415518664,0,2,191,10813182576280,127,32300857577720,259,3,1,5395876712298,0,1,3,1282246555992,263,4,1,5394221289036,0,2,259,6621693048,7,1709662074656,271,5,1,5392565865774,0,2,263,8277116310,15,2137077593320,287,6] ++ ([1,5390910442512,0,2,271,9932539572,31,2564493111984,319,7,1,5389255019250,0,2,287,11587962834,63,2991908630648,351,7,1,4039262620477,0,2,287,9461534754245,95,2991908630648,383,8,1,4037607197215,0,3,351,13243386096,319,10813182576280,127,3419324149312,447,8,1,1351647822035,0,2,319,32300857577720] ++ [191,3419324149312,511,9,1,0,0,3,447,12164830398315,383,36338464774935,255,3846739667976])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,191,255,259,263,271,287,319,351,383,447,511],22,511,-42409580356707,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4351147111617,0,38531568615656,[],[0,1,2,3,5,7,15,31,63,95,127,191,255,259,263,271,287,319,351,383,447,511]⟩] [⟨1,4349491688355,0,38529913192394,[(0, 1655423262)],[1,3,5,7,15,31,63,95,127,191,255,259,263,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,4349491688355,0,40005369158263,[(0, 1655423262)],[2,3,7,15,31,63,95,127,191,255,259,263,271,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,5823292230962,0,42952970243477,[(2, -2947601085214),(1, -2947601085214)],[3,7,15,31,63,95,127,191,255,259,263,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4347836265093,0,38526602345870,[(1, 3310846524)],[5,7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5821636807700,0,42948003973691,[(5, -4421401627821),(3, 4966269786)],[7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5819981384438,0,42941382280643,[(7, 6621693048)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5818325961176,0,42933105164333,[(15, 8277116310)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,5816670537914,0,42923172624761,[(31, 9932539572)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4466678139141,0,36159185208530,[(31, 8109886932210)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨10,4465022715879,0,36147597245696,[(95, 11587962834),(63, 9461534754245)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,1779063340699,0,14659922244256,[(63, 28263250380505)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,427415518664,0,3846739667976,[(191, 10813182576280),(127, 32300857577720)],[255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,5395876712298,0,44502107287799,[(3, 1282246555992)],[259,263,271,287,319,351,383,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,5394221289036,0,44495485594751,[(259, 6621693048),(7, 1709662074656)],[263,271,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,5392565865774,0,44487208478441,[(263, 8277116310),(15, 2137077593320)],[271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5390910442512,0,44477275938869,[(271, 9932539572),(31, 2564493111984)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,5389255019250,0,44465687976035,[(287, 11587962834),(63, 2991908630648)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,4039262620477,0,36351708161031,[(287, 9461534754245),(95, 2991908630648)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4037607197215,0,36338464774935,[(351, 13243386096),(319, 10813182576280),(127, 3419324149312)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,1351647822035,0,12164830398315,[(319, 32300857577720),(191, 3419324149312)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 12164830398315),(383, 36338464774935),(255, 3846739667976)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,95,127,191,255,259,263,271,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(21, 60, 87347362719646),(20, 17, -199837974602225),(19, 34, -1141140990977790),(18, 14, -481395785230623),(17, 14, -609645063114058),(16, 11, -481295615431478),(15, 8, -351586116299592),(14, 5, -220531464527758),(13, 2, -88146558925334),(12, 9, -48604247831268),(11, 3, -52662890024183),(10, 6, -222186051002245),(9, 3, -113152777987784),(8, 3, -137452641165698),(7, 3, -137482438784414),(6, 3, -137507270133344),(5, 3, -137527135212488),(4, 1, -42404614086921),(3, 2, -90711052037318),(2, 1, -42407924933445),(1, 1, -42407924933445),(0, 1, -42409580356707)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,4,[2,3]⟩,⟨255,3,[1,2]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10739

namespace NOTTKernel.R10739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10739

namespace NOTTKernel.R10739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10739

namespace NOTTKernel.R10739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10739

namespace NOTTKernel.R10739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10739

namespace NOTTKernel.R10739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10739

namespace NOTTKernel.R10739
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,63,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10739
