import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07944
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,63,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10082546665759,[],[[50000000000000000,7,7,8],[250000000000000000000,26,8,20,177],[91718517510000000,1,0],[91718517510000000,1,1],[91718517510000000,1,2],[91718517510000000,1,3],[91718517510000000,1,4],[91718517510000000,1,5],[91718517510000000,1,6],[91718517510000000,1,7],[91718517510000000,1,8]]⟩
def wire : List Int := (([9,1,-39984746804310,23,0,0,0,5082546665759,0,0,1,1,1,5073374814008,0,1,0,9171851751,2,1,1,5073374814008,0,1,0,9171851751,3,2,1,5064202962257,0,2,2,18343703502,1,18343703502,5,2,1,5064202962257,0,1,1,18343703502,7,3,1,6297781110506] ++ [0,2,5,-3700734444747,3,-3700734444747,15,4,1,6288609258755,0,1,7,36687407004,31,5,1,6279437407004,0,1,15,45859258755,47,5,1,6279437407004,0,1,15,45859258755,63,6,1,6270265555253,0,2,47,55031110506,31,55031110506,95,6,1,6270265555253,0,1,31,55031110506]) ++ ([127,7,1,6261093703502,0,2,95,64202962257,63,64202962257,191,7,1,18343703502,0,1,63,43763452962257,255,8,1,9171851751,0,2,191,73374814008,127,50015374814008,263,4,1,6288609258755,0,1,7,36687407004,271,5,1,6279437407004,0,2,263,45859258755,15,45859258755,287,6] ++ ([1,6270265555253,0,2,271,55031110506,31,55031110506,303,6,1,6270265555253,0,2,271,55031110506,47,55031110506,319,7,1,6261093703502,0,3,303,64202962257,287,64202962257,63,64202962257,351,7,1,6261093703502,0,2,287,64202962257,95,64202962257,383,8,1,6251921851751,0,3,351,73374814008] ++ [319,73374814008,127,73374814008,447,8,1,9171851751,0,2,319,50015374814008,191,73374814008,511,9,1,0,0,3,447,82546665759,383,56267296665759,255,82546665759])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,191,255,263,271,287,303,319,351,383,447,511],23,511,-39984746804310,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5082546665759,0,40383733328795,[],[0,1,2,3,5,7,15,31,47,63,95,127,191,255,263,271,287,303,319,351,383,447,511]⟩] [⟨1,5073374814008,0,40374561477044,[(0, 9171851751)],[1,3,5,7,15,31,47,63,95,127,191,255,263,271,287,303,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,5073374814008,0,40374561477044,[(0, 9171851751)],[2,3,7,15,31,47,63,95,127,191,255,263,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,5064202962257,0,40356217773542,[(2, 18343703502),(1, 18343703502)],[3,7,15,31,47,63,95,127,191,255,263,271,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5064202962257,0,40356217773542,[(1, 18343703502)],[5,7,15,31,47,63,95,127,191,255,263,271,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6297781110506,0,44056952218289,[(5, -3700734444747),(3, -3700734444747)],[7,15,31,47,63,95,127,191,255,263,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6288609258755,0,44020264811285,[(7, 36687407004)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6279437407004,0,43974405552530,[(15, 45859258755)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,6279437407004,0,43974405552530,[(15, 45859258755)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6270265555253,0,43919374442024,[(47, 55031110506),(31, 55031110506)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,6270265555253,0,50162124442024,[(31, 55031110506)],[95,127,255,351,383,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,6261093703502,0,50097921479767,[(95, 64202962257),(63, 64202962257)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,18343703502,0,155921479767,[(63, 43763452962257)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,9171851751,0,82546665759,[(191, 73374814008),(127, 50015374814008)],[255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,6288609258755,0,50263014811285,[(7, 36687407004)],[263,271,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6279437407004,0,50217155552530,[(263, 45859258755),(15, 45859258755)],[271,287,303,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,6270265555253,0,50162124442024,[(271, 55031110506),(31, 55031110506)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,6270265555253,0,50162124442024,[(271, 55031110506),(47, 55031110506)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,6261093703502,0,50097921479767,[(303, 64202962257),(287, 64202962257),(63, 64202962257)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,6261093703502,0,56340671479767,[(287, 64202962257),(95, 64202962257)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,6251921851751,0,56267296665759,[(351, 73374814008),(319, 73374814008),(127, 73374814008)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,9171851751,0,82546665759,[(319, 50015374814008),(191, 73374814008)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 82546665759),(383, 56267296665759),(255, 82546665759)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,191,255,263,271,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(22, 90, 803767037203650),(21, 30, 159319195761780),(20, 45, -1952226456357330),(19, 12, -521474219463384),(18, 24, -1042948438926768),(17, 9, -391683491257851),(16, 9, -391683491257851),(15, 6, -261452514168270),(14, 3, -130863834860400),(13, 15, 60931347880890),(12, 6, 1458390268308),(11, 9, -391105664597538),(10, 3, -130561163752617),(9, 6, -261122327505234),(8, 3, -130726257084135),(7, 3, -130726257084135),(6, 3, -130863834860400),(5, 3, -130973897081412),(4, 1, -39957231249057),(3, 2, -79914462498114),(2, 1, -39975574952559),(1, 1, -39975574952559),(0, 1, -39984746804310)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07944

namespace NOTTKernel.R07944
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07944

namespace NOTTKernel.R07944
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07944

namespace NOTTKernel.R07944
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07944

namespace NOTTKernel.R07944
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07944

namespace NOTTKernel.R07944
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07944

namespace NOTTKernel.R07944
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,63,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07944
