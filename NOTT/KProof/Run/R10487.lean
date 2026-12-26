import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,63,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007224989489,[],[[133430864597700000,2,4,5],[23078362017530000,7,6,7],[23549292143380000,7,7,8],[13343086459770000000,32,8,200,1849,9245,3],[8027766100000000,1,0],[8027766100000000,1,1],[8027766100000000,1,2],[8027766100000000,1,3],[8027766100000000,1,4],[8027766100000000,1,5],[8027766100000000,1,6],[8027766100000000,1,7],[8027766100000000,1,8]]⟩
def wire : List Int := (([9,7,-21390221025811,19,0,0,0,2675842281442,0,0,1,1,0,2675039504832,0,1,0,802776610,2,1,0,2675039504832,0,1,0,802776610,3,2,1,2674236728222,0,2,2,1605553220,1,1605553220,5,2,1,2674236728222,0,1,1,1605553220,7,3,1,2673433951612] ++ [0,2,5,2408329830,3,2408329830,15,4,1,2672631175002,0,1,7,3211106440,23,4,1,4013883048,0,1,7,10677680274256,31,5,1,3211106438,0,2,23,4013883050,15,13347100342820,47,5,1,5925763346570,0,1,15,-16265660857840,63,6,1,3829955965952,0,2,47,12574844283708]) ++ ([31,-22960469157084,127,7,1,947704299644,0,1,63,20175761664156,191,7,1,3196742520534,0,1,63,4432494117926,255,8,1,314490854226,0,2,191,23058013330464,127,5065707563344,303,6,1,5611272492344,0,1,47,1886945125356,319,7,1,3515465111726,0,2,303,14670651664326,63,2201435979582,383,8] ++ [1,633213445418,0,2,319,23058013330464,127,2515926833808,447,8,1,2882251666308,0,2,319,5065707563344,191,2515926833808,511,9,1,0,0,3,447,25940264996772,383,5698921008762,255,2830417688034]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,191,255,303,319,383,447,511],19,511,-21390221025811,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2675842281442,0,15797928575416,[],[0,1,2,3,5,7,15,23,31,47,63,127,191,255,303,319,383,447,511]⟩] [⟨1,2675039504832,0,15797125798806,[(0, 802776610)],[1,3,5,7,15,23,31,47,63,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,2675039504832,0,15797125798806,[(0, 802776610)],[2,3,7,15,23,31,47,63,127,191,255,303,319,383,447,511]⟩] [⟨3,2674236728222,0,15795520245586,[(2, 1605553220),(1, 1605553220)],[3,7,15,23,31,47,63,127,191,255,303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2674236728222,0,15795520245586,[(1, 1605553220)],[5,7,15,23,31,47,63,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2673433951612,0,15793111915756,[(5, 2408329830),(3, 2408329830)],[7,15,23,31,47,63,127,191,255,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,2672631175002,0,18458518101270,[(7, 3211106440)],[15,31,47,63,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4013883048,0,5115431641500,[(7, 10677680274256)],[23,31,63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,3211106438,0,5111417758450,[(23, 4013883050),(15, 13347100342820)],[31,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,5925763346570,0,40646731199242,[(15, -16265660857840)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,3829955965952,0,28071886915534,[(47, 12574844283708),(31, -22960469157084)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,947704299644,0,7896125251378,[(63, 20175761664156)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3196742520534,0,25888431018498,[(63, 4432494117926)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,314490854226,0,2830417688034,[(191, 23058013330464),(127, 5065707563344)],[255,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5611272492344,0,43427586003552,[(47, 1886945125356)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,3515465111726,0,28756934339226,[(303, 14670651664326),(63, 2201435979582)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,633213445418,0,5698921008762,[(319, 23058013330464),(127, 2515926833808)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,2882251666308,0,25940264996772,[(319, 5065707563344),(191, 2515926833808)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 25940264996772),(383, 5698921008762),(255, 2830417688034)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,127,191,255,303,319,383,447]⟩
def initial : Sparse.Cells := [(18, 60, 92098631094630),(17, 21, -458530076484117),(16, 21, -100932999362607),(15, 12, -312656101988610),(14, 3, -107282726976585),(13, 18, -63808717559472),(12, 9, -229305806759907),(11, 9, -87616398843837),(10, 9, -269198253821241),(9, 3, -112943562352653),(8, 6, -56216409377208),(7, 3, -32123172275685),(6, 3, -64146579779133),(5, 3, -64156213098453),(4, 1, -21387812695981),(3, 2, -42775625391962),(2, 1, -21389418249201),(1, 1, -21389418249201),(0, 1, -21390221025811)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,18,[]⟩,⟨5,20,[]⟩,⟨7,12,[]⟩,⟨15,2,[]⟩,⟨23,6,[]⟩,⟨31,3,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,3,[2]⟩,⟨191,0,[]⟩,⟨255,2,[1]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10487

namespace NOTTKernel.R10487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10487

namespace NOTTKernel.R10487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10487

namespace NOTTKernel.R10487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10487

namespace NOTTKernel.R10487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10487

namespace NOTTKernel.R10487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10487

namespace NOTTKernel.R10487
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,63,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10487
