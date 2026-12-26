import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07187
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,47,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028843946964,[],[[234480114836900000,4,6,7],[37635233646820000,7,7,8],[194583774347450000000,26,8,20,177],[32048829960000000,1,0],[32048829960000000,1,1],[32048829960000000,1,2],[32048829960000000,1,3],[32048829960000000,1,4],[32048829960000000,1,5],[32048829960000000,1,6],[32048829960000000,1,7],[32048829960000000,1,8]]⟩
def wire : List Int := (([9,1,-31675122679811,29,0,0,0,3920519433910,0,0,1,1,1,3917314550914,0,1,0,3204882996,2,1,1,3917314550914,0,1,0,3204882996,3,2,1,3914109667918,0,2,2,6409765992,1,6409765992,5,2,1,3914109667918,0,1,1,6409765992,7,3,1,3910904784922] ++ ([0,2,5,9614648988,3,9614648988,11,3,1,3910904784922,0,1,3,9614648988,15,4,1,4843123634218,0,2,11,-3728875397184,7,-3728875397184,21,3,1,4081606308524,0,1,5,-502489921818,23,4,1,4078401425528,0,2,21,12819531984,7,-669986562424,31,5,1,5010620274824,0,2] ++ [23,-4661094246480,15,-837483203030,47,5,1,5010620274824,0,1,15,-837483203030,63,6,1,5178116915430,0,2,47,-1004979843636,31,-1004979843636,85,4,1,1562898753558,0,1,21,10074830219864,87,5,1,1559693870562,0,2,85,16024414980,23,12593537774830,95,6,1,2491912719858,0,2,87,-5593313095776])) ++ ([31,15112245329796,127,7,1,2659409360464,0,2,95,-1172476484242,63,17630952884762,175,6,1,2482567919623,0,1,47,15168314131206,191,7,1,2650064560229,0,2,175,-1172476484242,63,17696366486407,255,8,1,131357005263,0,2,191,20149660439728,127,20224418841608,271,5,1,4711766628955,0,1,15,656785026315] ++ ([287,6,1,4879263269561,0,2,271,-1004979843636,31,788142031578,303,6,1,4879263269561,0,2,271,-1004979843636,47,788142031578,319,7,1,5046759910167,0,3,303,-1172476484242,287,-1172476484242,63,919499036841,351,7,1,2360555714595,0,2,287,17630952884762,95,919499036841,383,8,1,2528052355201,0,3] ++ [351,-1339973124848,319,20149660439728,127,1050856042104,431,7,1,2351210914360,0,2,303,17696366486407,175,919499036841,447,8,1,2518707554966,0,3,431,-1339973124848,319,20224418841608,191,1050856042104,511,9,1,0,0,3,447,22668367994694,383,22752471196809,255,1182213047367])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,271,287,303,319,351,383,431,447,511],29,511,-31675122679811,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3920519433910,0,24238821670971,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend [⟨1,3917314550914,0,24235616787975,[(0, 3204882996)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] [⟨2,3917314550914,0,26580417936343,[(0, 3204882996)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩])) (HAppend.hAppend [⟨3,3914109667918,0,26574008170351,[(2, 6409765992),(1, 6409765992)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3914109667918,0,24229207021983,[(1, 6409765992)],[5,7,15,21,23,31,47,63,85,87,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3910904784922,0,26564393521363,[(5, 9614648988),(3, 9614648988)],[7,15,23,31,47,63,87,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3910904784922,0,30761352533845,[(3, 9614648988)],[11,15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,4843123634218,0,34490227931029,[(11, -3728875397184),(7, -3728875397184)],[15,31,47,63,95,127,175,191,255,271,287,303,319,351,383,431,447,511]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4081606308524,0,24731696943801,[(5, -502489921818)],[21,23,31,63,85,87,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4078401425528,0,27234380083787,[(21, 12819531984),(7, -669986562424)],[23,31,63,87,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5010620274824,0,35346400734529,[(23, -4661094246480),(15, -837483203030)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,5010620274824,0,35327711134059,[(15, -837483203030)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,5178116915430,0,39028239973502,[(47, -1004979843636),(31, -1004979843636)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1562898753558,0,14656866723937,[(21, 10074830219864)],[85,87,95,127,255,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,1559693870562,0,14640842308957,[(85, 16024414980),(23, 12593537774830)],[87,95,127,255,351,383,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2491912719858,0,20234155404733,[(87, -5593313095776),(31, 15112245329796)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,2659409360464,0,21406631888975,[(95, -1172476484242),(63, 17630952884762)],[127,255,383,511]⟩])) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨17,2482567919623,0,20159397002853,[(47, 15168314131206)],[175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,2650064560229,0,21331873487095,[(175, -1172476484242),(63, 17696366486407)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,131357005263,0,1182213047367,[(191, 20149660439728),(127, 20224418841608)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,4711766628955,0,38019781512617,[(15, 656785026315)],[271,287,303,319,351,383,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,4879263269561,0,39043450956723,[(271, -1004979843636),(31, 788142031578)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,4879263269561,0,39024761356253,[(271, -1004979843636),(47, 788142031578)],[303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,5046759910167,0,42892786836302,[(303, -1172476484242),(287, -1172476484242),(63, 919499036841)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,2360555714595,0,21412498071961,[(287, 17630952884762),(95, 919499036841)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,2528052355201,0,22752471196809,[(351, -1339973124848),(319, 20149660439728),(127, 1050856042104)],[383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨26,2351210914360,0,21328394869846,[(303, 17696366486407),(175, 919499036841)],[431,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,2518707554966,0,22668367994694,[(431, -1339973124848),(319, 20224418841608),(191, 1050856042104)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,0,0,0,[(447, 22668367994694),(383, 22752471196809),(255, 1182213047367)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,271,287,303,319,351,383,431,447]⟩
def initial : Sparse.Cells := [(28, 213, 662724282168229),(27, 72, -1294232931326044),(26, 15, -279543896939995),(25, 94, -1815805103637677),(24, 28, -562434291076881),(23, 38, -1395631244557934),(22, 10, -355835367734055),(21, 14, -500459994847097),(20, 5, -173639918763520),(19, 47, -53656484212313),(18, 19, -387452373736475),(17, 5, -105269689254215),(16, 28, -615331386395694),(15, 14, -321680623132226),(14, 5, -100835810471911),(13, 1, -22093167732777),(12, 14, -524069432870748),(11, 5, -181111259910245),(10, 9, -328888455149599),(9, 4, -129132818253434),(8, 1, -32167997952641),(7, 5, -176923843895095),(6, 2, -63311786763670),(5, 3, -94967680145505),(4, 1, -31665508030823),(3, 2, -63331016061646),(2, 1, -31671917796815),(1, 1, -31671917796815),(0, 1, -31675122679811)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,8,[]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,6,[]⟩,⟨7,3,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,2,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨85,3,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07187

namespace NOTTKernel.R07187
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07187

namespace NOTTKernel.R07187
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07187

namespace NOTTKernel.R07187
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07187

namespace NOTTKernel.R07187
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07187

namespace NOTTKernel.R07187
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07187

namespace NOTTKernel.R07187
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,47,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07187
