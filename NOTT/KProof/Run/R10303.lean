import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,47,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040590687114,[],[[333791941140800000,4,4,5],[18718686019600000,4,6,7],[31369743169880000,7,7,8],[16689597057040000000,32,8,200,1849,9245,3],[45100763460000000,1,0],[45100763460000000,1,1],[45100763460000000,1,2],[45100763460000000,1,3],[45100763460000000,1,4],[45100763460000000,1,5],[45100763460000000,1,6],[45100763460000000,1,7],[45100763460000000,1,8]]⟩
def wire : List Int := (([9,7,-28047793165593,31,0,0,0,3378510098517,0,0,1,1,0,3374000022171,0,1,0,4510076346,2,1,0,3374000022171,0,1,0,4510076346,3,2,1,3369489945825,0,2,2,9020152692,1,9020152692,5,2,1,3369489945825,0,1,1,9020152692,7,3,1,3607980402630] ++ ([0,2,5,-715471370415,3,-715471370415,15,4,1,4639793029346,0,1,7,-4127250506864,23,4,1,22550381726,0,1,7,14341720083616,31,5,1,1054363008442,0,2,23,-5159063133580,15,17927150104520,47,5,1,7743829034681,0,1,15,-15520180026675,63,6,1,4158399013777,0,2,47,21512580125424] ++ [31,-18624216032010,79,5,1,4434468889382,0,1,15,1026620699820,95,6,1,849038868478,0,2,79,21512580125424,31,1231944839784,111,6,1,7538504894717,0,2,79,-18624216032010,47,1231944839784,127,7,1,3953074873813,0,3,111,25098010146328,95,-21728252037345,63,1437268979748,175,6,1,3996209331634,0,1])) ++ (([47,22485718218282,191,7,1,410779310730,0,2,175,25098010146328,63,26233337921329,239,7,1,3790885191670,0,2,175,1437268979748,111,26233337921329,255,8,1,205455170766,0,3,239,28683440167232,191,1642593119712,127,29980957624376,271,5,1,4434337858580,0,1,15,1027275853830,287,6,1,848907837676,0,2] ++ [271,21512580125424,31,1232731024596,303,6,1,7538373863915,0,2,271,-18624216032010,47,1232731024596,319,7,1,3952943843011,0,3,303,25098010146328,287,-21728252037345,63,1438186195362,335,6,1,4229013718616,0,2,271,1231944839784,79,1232731024596,351,7,1,643583697712,0,3,335,25098010146328,287,1437268979748,95,1438186195362]) ++ ([367,7,1,7333049723951,0,3,335,-21728252037345,303,1437268979748,111,1438186195362,383,8,1,3747619703047,0,4,367,28683440167232,351,-24832288042680,319,1642593119712,127,1643641366128,431,7,1,3790754160868,0,2,303,26233337921329,175,1438186195362,447,8,1,205324139964,0,3,431,28683440167232,319,29980957624376,191,1643641366128] ++ [495,8,1,3585430020904,0,3,431,1642593119712,367,29980957624376,239,1643641366128,511,9,1,0,0,4,495,32268870188136,447,1847917259676,383,33728577327423,255,1849096536894])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,271,287,303,319,335,351,367,383,431,447,495,511],31,511,-28047793165593,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3378510098517,0,19581396323782,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,271,287,303,319,335,351,367,383,431,447,495,511]⟩] (HAppend.hAppend [⟨1,3374000022171,0,19576886247436,[(0, 4510076346)],[1,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,271,287,303,319,335,351,367,383,431,447,495,511]⟩] [⟨2,3374000022171,0,19576886247436,[(0, 4510076346)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,271,287,303,319,335,351,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3369489945825,0,19567866094744,[(2, 9020152692),(1, 9020152692)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,271,287,303,319,335,351,367,383,431,447,495,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3369489945825,0,19567866094744,[(1, 9020152692)],[5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,271,287,303,319,335,351,367,383,431,447,495,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3607980402630,0,20283337465159,[(5, -715471370415),(3, -715471370415)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,271,287,303,319,335,351,367,383,431,447,495,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4639793029346,0,29027830619643,[(7, -4127250506864)],[15,31,47,63,79,95,111,127,175,191,239,255,271,287,303,319,335,351,367,383,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,22550381726,0,5941617381543,[(7, 14341720083616)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,1054363008442,0,11100680515123,[(23, -5159063133580),(15, 17927150104520)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,7743829034681,0,51075286990414,[(15, -15520180026675)],[47,63,111,127,175,191,239,255,303,319,367,383,431,447,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,4158399013777,0,29724896547133,[(47, 21512580125424),(31, -18624216032010)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,4434468889382,0,31614382249349,[(15, 1026620699820)],[79,95,111,127,239,255,335,351,367,383,495,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,849038868478,0,10101802123925,[(79, 21512580125424),(31, 1231944839784)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,7538504894717,0,56765874625455,[(79, -18624216032010),(47, 1231944839784)],[111,127,239,255,367,383,495,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,3953074873813,0,31830054161270,[(111, 25098010146328),(95, -21728252037345),(63, 1437268979748)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨15,3996209331634,0,28589568772132,[(47, 22485718218282)],[175,191,239,255,431,447,495,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,410779310730,0,3491558625804,[(175, 25098010146328),(63, 26233337921329)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨17,3790885191670,0,30532536704126,[(175, 1437268979748),(111, 26233337921329)],[239,255,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,205455170766,0,1849096536894,[(239, 28683440167232),(191, 1642593119712),(127, 29980957624376)],[255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,4434337858580,0,31613202972131,[(15, 1027275853830)],[271,287,303,319,335,351,367,383,431,447,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,848907837676,0,10100622846707,[(271, 21512580125424),(31, 1232731024596)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,7538373863915,0,56764695348237,[(271, -18624216032010),(47, 1232731024596)],[303,319,367,383,431,447,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨22,3952943843011,0,31828874884052,[(303, 25098010146328),(287, -21728252037345),(63, 1438186195362)],[319,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,4229013718616,0,33994299431071,[(271, 1231944839784),(79, 1232731024596)],[335,351,367,383,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,643583697712,0,8896289284743,[(335, 25098010146328),(287, 1437268979748),(95, 1438186195362)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,7333049723951,0,62249827812512,[(335, -21728252037345),(303, 1437268979748),(111, 1438186195362)],[367,383,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,3747619703047,0,33728577327423,[(367, 28683440167232),(351, -24832288042680),(319, 1642593119712),(127, 1643641366128)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨27,3790754160868,0,30531357426908,[(303, 26233337921329),(175, 1438186195362)],[431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,205324139964,0,1847917259676,[(431, 28683440167232),(319, 29980957624376),(191, 1643641366128)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨29,3585430020904,0,32268870188136,[(431, 1642593119712),(367, 29980957624376),(239, 1643641366128)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(495, 32268870188136),(447, 1847917259676),(383, 33728577327423),(255, 1849096536894)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,271,287,303,319,335,351,367,383,431,447,495]⟩
def initial : Sparse.Cells := [(30, 216, 947392876675776),(29, 36, -731300838071136),(28, 45, -21860375179176),(27, 9, -208934830176402),(26, 90, -2641163525833158),(25, 18, -882657449666352),(24, 24, -261577189855674),(23, 6, -183706191628914),(22, 24, -748053131214627),(21, 6, -292915076423781),(20, 9, -127165736554908),(19, 3, -95549126880012),(18, 45, -21899291327370),(17, 9, -208941905839710),(16, 12, -62290054671795),(15, 3, -77734339866681),(14, 24, -748072392742521),(13, 6, -292919400440247),(12, 9, -127172419125810),(11, 3, -95551092342042),(10, 9, -295949786536059),(9, 3, -145191494521527),(8, 6, -103550736198744),(7, 3, -43224042670062),(6, 3, -98630954441502),(5, 3, -86249202920910),(4, 1, -28034262936555),(3, 2, -56068525873110),(2, 1, -28043283089247),(1, 1, -28043283089247),(0, 1, -28047793165593)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,23,[]⟩,⟨5,32,[]⟩,⟨7,28,[]⟩,⟨15,6,[]⟩]
def batchB004 : List Choice := [⟨23,41,[33]⟩,⟨31,17,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨79,2,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,1,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨271,2,[]⟩,⟨287,2,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,1,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R10303

namespace NOTTKernel.R10303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10303

namespace NOTTKernel.R10303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10303

namespace NOTTKernel.R10303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10303

namespace NOTTKernel.R10303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10303

namespace NOTTKernel.R10303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10303

namespace NOTTKernel.R10303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R10303

namespace NOTTKernel.R10303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,47,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10303
