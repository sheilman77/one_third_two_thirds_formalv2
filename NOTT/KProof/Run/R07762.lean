import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07762
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,63,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[49524624387190000,7,7,8],[475375612810000,8,7,8],[250000000000000000000,26,8,20,177],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,1,-39980808317759,29,0,0,0,5090909090908,0,0,1,1,1,5080808080807,0,1,0,10101010101,2,1,1,5080808080807,0,1,0,10101010101,3,2,1,5070707070706,0,2,2,20202020202,1,20202020202,5,2,1,5070707070706,0,1,1,20202020202,7,3,1,6291540599749] ++ ([0,2,5,-3662500587129,3,-3662500587129,15,4,1,6281439589648,0,1,7,40404040404,23,4,1,6281439589648,0,1,7,40404040404,31,5,1,6271338579547,0,2,23,50505050505,15,50505050505,47,5,1,6271338579547,0,1,15,50505050505,63,6,1,6261237569446,0,2,47,60606060606] ++ [31,60606060606,79,5,1,6271338579547,0,1,15,50505050505,95,6,1,6261237569446,0,2,79,60606060606,31,60606060606,111,6,1,6261237569446,0,2,79,60606060606,47,60606060606,127,7,1,6251136559345,0,3,111,70707070707,95,70707070707,63,70707070707,191,7,1,20202020202,0,1])) ++ ([63,43687248844708,255,8,1,10101010101,0,2,191,80808080808,127,49928284393952,263,4,1,6281439589648,0,1,7,40404040404,271,5,1,6271338579547,0,2,263,50505050505,15,50505050505,279,5,1,6271338579547,0,2,263,50505050505,23,50505050505,287,6,1,6261237569446,0,3,279,60606060606] ++ ([271,60606060606,31,60606060606,303,6,1,6261237569446,0,2,271,60606060606,47,60606060606,319,7,1,6251136559345,0,3,303,70707070707,287,70707070707,63,70707070707,335,6,1,6261237569446,0,2,271,60606060606,79,60606060606,351,7,1,6251136559345,0,3,335,70707070707,287,70707070707,95,70707070707] ++ [367,7,1,6251136559345,0,3,335,70707070707,303,70707070707,111,70707070707,383,8,1,6241035549244,0,4,367,80808080808,351,80808080808,319,80808080808,127,80808080808,447,8,1,10101010101,0,2,319,49928284393952,191,80808080808,511,9,1,0,0,3,447,90909090909,383,56169319943196,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511],29,511,-39980808317759,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5090909090908,0,40378283611114,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,5080808080807,0,40368182601013,[(0, 10101010101)],[1,3,5,7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] [⟨2,5080808080807,0,40368182601013,[(0, 10101010101)],[2,3,7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend [⟨3,5070707070706,0,40347980580811,[(2, 20202020202),(1, 20202020202)],[3,7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5070707070706,0,40347980580811,[(1, 20202020202)],[5,7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6291540599749,0,44010481167940,[(5, -3662500587129),(3, -3662500587129)],[7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,6281439589648,0,43970077127536,[(7, 40404040404)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,6281439589648,0,43970077127536,[(7, 40404040404)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,6271338579547,0,43919572077031,[(23, 50505050505),(15, 50505050505)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,6271338579547,0,43919572077031,[(15, 50505050505)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6261237569446,0,43858966016425,[(47, 60606060606),(31, 60606060606)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6271338579547,0,50150506616174,[(15, 50505050505)],[79,95,111,127,255,335,351,367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,6261237569446,0,50089900555568,[(79, 60606060606),(31, 60606060606)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6261237569446,0,50089900555568,[(79, 60606060606),(47, 60606060606)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,6251136559345,0,50019193484861,[(111, 70707070707),(95, 70707070707),(63, 70707070707)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,20202020202,0,171717171717,[(63, 43687248844708)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,10101010101,0,90909090909,[(191, 80808080808),(127, 49928284393952)],[255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,6281439589648,0,50201011666679,[(7, 40404040404)],[263,271,279,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,6271338579547,0,50150506616174,[(263, 50505050505),(15, 50505050505)],[271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,6271338579547,0,50150506616174,[(263, 50505050505),(23, 50505050505)],[279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,6261237569446,0,50089900555568,[(279, 60606060606),(271, 60606060606),(31, 60606060606)],[287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6261237569446,0,50089900555568,[(271, 60606060606),(47, 60606060606)],[303,319,367,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,6251136559345,0,50019193484861,[(303, 70707070707),(287, 70707070707),(63, 70707070707)],[319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,6261237569446,0,56320835094711,[(271, 60606060606),(79, 60606060606)],[335,351,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,6251136559345,0,56250128024004,[(335, 70707070707),(287, 70707070707),(95, 70707070707)],[351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,6251136559345,0,56250128024004,[(335, 70707070707),(303, 70707070707),(111, 70707070707)],[367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,6241035549244,0,56169319943196,[(367, 80808080808),(351, 80808080808),(319, 80808080808),(127, 80808080808)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,10101010101,0,90909090909,[(319, 49928284393952),(191, 80808080808)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 90909090909),(383, 56169319943196),(255, 90909090909)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,191,255,263,271,279,287,303,319,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(28, 198, 1947980469827190),(27, 45, 238109122519218),(26, 120, -5197197068586600),(25, 24, -1041378807656712),(24, 36, -1562068211485068),(23, 9, -391153416507630),(22, 36, -1562068211485068),(21, 9, -391153416507630),(20, 18, -782306833015260),(19, 6, -261132580702056),(18, 6, -261132580702056),(17, 3, -130717805502543),(16, 33, 159659113620150),(15, 9, 2031823094742),(14, 24, -1041378807656712),(13, 6, -260768944338420),(12, 9, -391153416507630),(11, 3, -130566290351028),(10, 9, -391153416507630),(9, 3, -130566290351028),(8, 6, -261132580702056),(7, 3, -130717805502543),(6, 3, -130717805502543),(5, 3, -130839017623755),(4, 1, -39950505287456),(3, 2, -79901010574912),(2, 1, -39970707307658),(1, 1, -39970707307658),(0, 1, -39980808317759)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07762

namespace NOTTKernel.R07762
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07762

namespace NOTTKernel.R07762
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07762

namespace NOTTKernel.R07762
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07762

namespace NOTTKernel.R07762
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07762

namespace NOTTKernel.R07762
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07762

namespace NOTTKernel.R07762
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,63,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07762
