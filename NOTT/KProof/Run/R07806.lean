import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,63,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10084203730153,[],[[50000000000000000,7,7,8],[250000000000000000000,26,8,20,177],[93559700170000000,1,0],[93559700170000000,1,1],[93559700170000000,1,2],[93559700170000000,1,3],[93559700170000000,1,4],[93559700170000000,1,5],[93559700170000000,1,6],[93559700170000000,1,7],[93559700170000000,1,8]]⟩
def wire : List Int := (([9,1,-39995285733858,25,0,0,0,5084203730153,0,0,1,1,1,5074847760136,0,1,0,9355970017,2,1,1,5074847760136,0,1,0,9355970017,3,2,1,5065491790119,0,2,2,18711940034,1,18711940034,5,2,1,5065491790119,0,1,1,18711940034,7,3,1,6298885820102] ++ [0,2,5,-3700182089949,3,-3700182089949,15,4,1,6289529850085,0,1,7,37423880068,23,4,1,6289529850085,0,1,7,37423880068,31,5,1,6280173880068,0,2,23,46779850085,15,46779850085,47,5,1,6280173880068,0,1,15,46779850085,63,6,1,6270817910051,0,2,47,56135820102]) ++ ([31,56135820102,95,6,1,6270817910051,0,1,31,56135820102,127,7,1,6261461940034,0,2,95,65491790119,63,65491790119,191,7,1,18711940034,0,1,63,43764741790119,255,8,1,9355970017,0,2,191,74847760136,127,50016847760136,263,4,1,6289529850085,0,1,7,37423880068,271,5] ++ ([1,6280173880068,0,2,263,46779850085,15,46779850085,279,5,1,6280173880068,0,2,263,46779850085,23,46779850085,287,6,1,6270817910051,0,3,279,56135820102,271,56135820102,31,56135820102,303,6,1,6270817910051,0,2,271,56135820102,47,56135820102,319,7,1,6261461940034,0,3,303,65491790119] ++ [287,65491790119,63,65491790119,351,7,1,6261461940034,0,2,287,65491790119,95,65491790119,383,8,1,6252105970017,0,3,351,74847760136,319,74847760136,127,74847760136,447,8,1,9355970017,0,2,319,50016847760136,191,74847760136,511,9,1,0,0,3,447,84203730153,383,56268953730153,255,84203730153])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511],25,511,-39995285733858,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5084203730153,0,40392018650765,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] [⟨1,5074847760136,0,40382662680748,[(0, 9355970017)],[1,3,5,7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,5074847760136,0,40382662680748,[(0, 9355970017)],[2,3,7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,5065491790119,0,40363950740714,[(2, 18711940034),(1, 18711940034)],[3,7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5065491790119,0,40363950740714,[(1, 18711940034)],[5,7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6298885820102,0,44064132830663,[(5, -3700182089949),(3, -3700182089949)],[7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,6289529850085,0,44026708950595,[(7, 37423880068)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6289529850085,0,44026708950595,[(7, 37423880068)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6280173880068,0,43979929100510,[(23, 46779850085),(15, 46779850085)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,6280173880068,0,43979929100510,[(15, 46779850085)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,6270817910051,0,43923793280408,[(47, 56135820102),(31, 56135820102)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,6270817910051,0,50166543280408,[(31, 56135820102)],[95,127,255,351,383,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨12,6261461940034,0,50101051490289,[(95, 65491790119),(63, 65491790119)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,18711940034,0,159051490289,[(63, 43764741790119)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨14,9355970017,0,84203730153,[(191, 74847760136),(127, 50016847760136)],[255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6289529850085,0,50269458950595,[(7, 37423880068)],[263,271,279,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,6280173880068,0,50222679100510,[(263, 46779850085),(15, 46779850085)],[271,287,303,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,6280173880068,0,50222679100510,[(263, 46779850085),(23, 46779850085)],[279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,6270817910051,0,50166543280408,[(279, 56135820102),(271, 56135820102),(31, 56135820102)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,6270817910051,0,50166543280408,[(271, 56135820102),(47, 56135820102)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,6261461940034,0,50101051490289,[(303, 65491790119),(287, 65491790119),(63, 65491790119)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,6261461940034,0,56343801490289,[(287, 65491790119),(95, 65491790119)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,6252105970017,0,56268953730153,[(351, 74847760136),(319, 74847760136),(127, 74847760136)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,9355970017,0,84203730153,[(319, 50016847760136),(191, 74847760136)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 84203730153),(383, 56268953730153),(255, 84203730153)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(24, 144, 1311922290034608),(23, 45, 238802813403930),(22, 75, -3254004060993450),(21, 24, -1043077645761168),(20, 36, -1564616468641752),(19, 9, -391743543271509),(18, 18, -783487086543018),(17, 6, -261499177101618),(16, 6, -261499177101618),(15, 3, -130889928101064),(14, 24, 101141950482096),(13, 9, 2139132839562),(12, 15, -651923528600730),(11, 6, -261162362181006),(10, 9, -391743543271509),(9, 3, -130749588550809),(8, 6, -261499177101618),(7, 3, -130889928101064),(6, 3, -130889928101064),(5, 3, -131002199741268),(4, 1, -39967217823807),(3, 2, -79934435647614),(2, 1, -39985929763841),(1, 1, -39985929763841),(0, 1, -39995285733858)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07806

namespace NOTTKernel.R07806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07806

namespace NOTTKernel.R07806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07806

namespace NOTTKernel.R07806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07806

namespace NOTTKernel.R07806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07806

namespace NOTTKernel.R07806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07806

namespace NOTTKernel.R07806
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,63,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07806
