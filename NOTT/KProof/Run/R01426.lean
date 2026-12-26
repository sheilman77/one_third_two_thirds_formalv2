import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,23,23,479],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017981836439,[],[[99961084579300000,4,5,6],[195035172459200000,4,6,7],[35250187148070000,7,7,8],[19521499082360000000,1,9],[1574666990215000000000,5,8,9],[17981836440000000,1,0],[17981836440000000,1,1],[17981836440000000,1,2],[17981836440000000,1,3],[17981836440000000,1,4],[17981836440000000,1,5],[17981836440000000,1,6],[17981836440000000,1,7],[17981836440000000,1,8]]⟩
def wire : List Int := ((([10,5,-19957750570901,41,0,0,0,1968333561028,0,0,1,1,0,1966535377384,0,1,0,1798183644,2,1,0,1966535377384,0,1,0,1798183644,3,2,0,1964737193740,0,2,2,3596367288,1,3596367288,5,2,1,1964737193740,0,1,1,3596367288,7,3,1,2035710679670] ++ [0,2,5,-212920457790,3,-212920457790,9,2,1,1964737193740,0,1,1,3596367288,11,3,1,2177696285221,0,2,9,-638877274443,3,-638877274443,13,3,1,1962939010096,0,2,9,5394550932,5,5394550932,15,4,1,2248669771151,0,3,13,-1142923044220,11,-283893943720,7,-851836365924,23,4]) ++ ([1,4626708493358,0,1,7,-10363991254752,31,5,1,4839667584839,0,2,23,-1064795457405,15,-12954989068440,39,4,1,961529980660,0,1,7,4296722796040,47,5,1,1174489072141,0,2,39,-1064795457405,15,5370903495050,55,5,1,3552527794348,0,2,39,-12954989068440,23,5370903495050,63,6,1,3765486885829] ++ [0,3,55,-1277754548886,47,-15545986882128,31,6445084194060,75,4,1,1010399947654,0,1,11,4669185350268,79,5,1,1081373433584,0,2,75,-354867429650,15,5836481687835,95,6,1,3672371247272,0,2,79,-15545986882128,31,7003778025402,111,6,1,7192734574,0,2,79,6445084194060,47,7003778025402,127,7])) ++ (([1,2598190548262,0,3,111,-18136984695816,95,7519264893070,63,8171074362969,151,5,1,2032114312384,0,1,23,12972970904870,159,6,1,2245073403865,0,2,151,-1277754548886,31,15567565085844,183,6,1,957933613374,0,2,151,6445084194060,55,15567565085844,191,7,1,1170892704855,0,3,183,-1490713640367,159,7519264893070] ++ [63,18162159266818,223,7,1,1077777066298,0,2,159,8171074362969,95,18162159266818,255,8,1,3596367288,0,3,223,8593445592080,191,9338370700536,127,20756753447792,279,5,1,5000595044091,0,1,23,-1869432753665,287,6,1,5213554135572,0,2,279,-1277754548886,31,-2243319304398,311,6,1,3926414345081,0,2]) ++ ([279,6445084194060,55,-2243319304398,319,7,1,4139373436562,0,3,311,-1490713640367,287,7519264893070,63,-2617205855131,351,7,1,4046257798005,0,2,287,8171074362969,95,-2617205855131,383,8,1,2972077098995,0,3,351,8593445592080,319,9338370700536,127,-2991092405864,407,6,1,2406000863117,0,2,279,15567565085844,151,-2243319304398] ++ ([415,7,1,2618959954598,0,3,407,-1490713640367,287,18162159266818,159,-2617205855131,439,7,1,1331820164107,0,3,407,7519264893070,311,18162159266818,183,-2617205855131,447,8,1,1544779255588,0,4,439,-1703672731848,415,8593445592080,319,20756753447792,191,-2991092405864,479,8,1,1451663617031,0,3,415,9338370700536,351,20756753447792] ++ [223,-2991092405864,511,9,1,377482918021,0,4,479,9667626291090,447,10505667038103,383,23351347628766,255,-3364978956597,991,9,1,1074180699010,0,1,479,3397346262189,1023,10,1,0,0,2,991,10741806990100,511,3774829180210]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,991,1023],41,1023,-19957750570901,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1968333561028,0,13057798432768,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,991,1023]⟩] [⟨1,1966535377384,0,13056000249124,[(0, 1798183644)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,991,1023]⟩]) (HAppend.hAppend [⟨2,1966535377384,0,13056000249124,[(0, 1798183644)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,991,1023]⟩] [⟨3,1964737193740,0,13052403881836,[(2, 3596367288),(1, 3596367288)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,991,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1964737193740,0,13052403881836,[(1, 3596367288)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2035710679670,0,13265324339626,[(5, -212920457790),(3, -212920457790)],[7,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,991,1023]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1964737193740,0,13150143815824,[(1, 3596367288)],[9,11,13,15,31,47,63,75,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2177696285221,0,13789021090267,[(9, -638877274443),(3, -638877274443)],[11,15,31,47,63,75,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1962939010096,0,14168261813264,[(9, 5394550932),(5, 5394550932)],[13,15,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2248669771151,0,15311184857484,[(13, -1142923044220),(11, -283893943720),(7, -851836365924)],[15,31,47,63,79,95,111,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4626708493358,0,27675562382712,[(7, -10363991254752)],[23,31,55,63,95,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,991,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,4839667584839,0,32741935264506,[(23, -1064795457405),(15, -12954989068440)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,961529980660,0,8968601543586,[(7, 4296722796040)],[39,47,55,63,111,127,183,191,255,311,319,383,439,447,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1174489072141,0,10033397000991,[(39, -1064795457405),(15, 5370903495050)],[47,63,111,127,191,255,319,383,447,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,3552527794348,0,23825072369626,[(39, -12954989068440),(23, 5370903495050)],[55,63,127,183,191,255,311,319,383,439,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,3765486885829,0,27910380190967,[(55, -1277754548886),(47, -15545986882128),(31, 6445084194060)],[63,127,191,255,319,383,447,511,1023]⟩] (List.replicate 11 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,1010399947654,0,9119835739999,[(11, 4669185350268)],[75,79,95,111,127,223,255,351,383,479,511,991,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨17,1081373433584,0,9474703169649,[(75, -354867429650),(15, 5836481687835)],[79,95,111,127,223,255,351,383,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,3672371247272,0,27165455082511,[(79, -15545986882128),(31, 7003778025402)],[95,127,223,255,351,383,479,511,991,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,7192734574,0,3029618975589,[(79, 6445084194060),(47, 7003778025402)],[111,127,255,383,511,1023]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,2598190548262,0,21166603671405,[(111, -18136984695816),(95, 7519264893070),(63, 8171074362969)],[127,255,383,511,1023]⟩] (List.replicate 23 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,2032114312384,0,14702591477842,[(23, 12972970904870)],[151,159,183,191,223,255,407,415,439,447,479,511,991,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,2245073403865,0,17174370178662,[(151, -1277754548886),(31, 15567565085844)],[159,191,223,255,415,447,479,511,991,1023]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,957933613374,0,8257507283782,[(151, 6445084194060),(55, 15567565085844)],[183,191,255,439,447,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,1170892704855,0,9748220924149,[(183, -1490713640367),(159, 7519264893070),(63, 18162159266818)],[191,255,447,511,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,1077777066298,0,9003295815693,[(159, 8171074362969),(95, 18162159266818)],[223,255,479,511,991,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,3596367288,0,409850223613,[(223, 8593445592080),(191, 9338370700536),(127, 20756753447792)],[255,511,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨27,5000595044091,0,35663653465379,[(23, -1869432753665)],[279,287,311,319,351,383,407,415,439,447,479,511,991,1023]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨28,5213554135572,0,40942985438654,[(279, -1277754548886),(31, -2243319304398)],[287,319,351,383,415,447,479,511,991,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨29,3926414345081,0,30738982753283,[(279, 6445084194060),(55, -2243319304398)],[311,319,383,439,447,511,1023]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,4139373436562,0,35037249666105,[(311, -1490713640367),(287, 7519264893070),(63, -2617205855131)],[319,383,447,511,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,4046257798005,0,34199208919092,[(287, 8171074362969),(95, -2617205855131)],[351,383,479,511,991,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨32,2972077098995,0,27126176808976,[(351, 8593445592080),(319, 9338370700536),(127, -2991092405864)],[383,511,1023]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨33,2406000863117,0,20096088379535,[(279, 15567565085844),(151, -2243319304398)],[407,415,439,447,479,511,991,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨34,2618959954598,0,22780826171836,[(407, -1490713640367),(287, 18162159266818),(159, -2617205855131)],[415,447,479,511,991,1023]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨35,1331820164107,0,12576823486465,[(407, 7519264893070),(311, 18162159266818),(183, -2617205855131)],[439,447,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨36,1544779255588,0,14280496218313,[(439, -1703672731848),(415, 8593445592080),(319, 20756753447792),(191, -2991092405864)],[447,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨37,1451663617031,0,13442455471300,[(415, 9338370700536),(351, 20756753447792),(223, -2991092405864)],[479,511,991,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨38,377482918021,0,3774829180210,[(479, 9667626291090),(447, 10505667038103),(383, 23351347628766),(255, -3364978956597)],[511,1023]⟩] (List.replicate 479 (default : Site))) (HAppend.hAppend [⟨39,1074180699010,0,10741806990100,[(479, 3397346262189)],[991,1023]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨40,0,0,0,[(991, 10741806990100),(511, 3774829180210)],[1023]⟩])))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,151,159,183,191,223,255,279,287,311,319,351,383,407,415,439,447,479,511,991]⟩
def initial : Sparse.Cells := [(40, 690, 1499638380312701),(39, 106, -760761564578163),(38, 584, -1082731837302376),(37, 106, -1120880268370197),(36, 160, -1870481349246985),(35, 24, -280012538547645),(34, 34, -644729187093012),(33, 6, -109892254597113),(32, 159, -3677988752463179),(31, 36, -1065406227277981),(30, 51, -1538369510655460),(29, 9, -253266485665596),(28, 14, -491984468842791),(27, 3, -97196101458528),(26, 159, -296889199048906),(25, 36, -367813255326836),(24, 51, -564707830655564),(23, 9, -101873968348539),(22, 14, -251537529574524),(21, 3, -52668890482923),(20, 72, -1644475308349746),(19, 22, -197747206205510),(18, 22, -630238270703874),(17, 11, -169995381890661),(16, 3, -47766143832432),(15, 28, -811690077943082),(14, 6, -161945720962860),(13, 11, -175689308728931),(12, 3, -47605661045157),(11, 11, -366278591389227),(10, 3, -91587803197533),(9, 8, -167856489271959),(8, 2, -39893922938074),(7, 3, -61773699883236),(6, 1, -19952356019969),(5, 3, -60495829433277),(4, 1, -19952356019969),(3, 2, -39904712039938),(2, 1, -19955952387257),(1, 1, -19955952387257),(0, 1, -19957750570901)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,42,[]⟩,⟨7,27,[]⟩]
def batchB002 : List Choice := [⟨9,41,[]⟩,⟨11,23,[]⟩,⟨13,18,[]⟩]
def batchB005 : List Choice := [⟨15,12,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨39,14,[]⟩,⟨47,8,[]⟩,⟨55,2,[]⟩,⟨63,0,[]⟩,⟨75,12,[]⟩,⟨79,8,[]⟩,⟨95,4,[]⟩,⟨111,3,[]⟩,⟨127,2,[]⟩,⟨151,6,[]⟩,⟨159,4,[]⟩]
def batchB019 : List Choice := [⟨183,3,[]⟩,⟨191,2,[]⟩,⟨223,2,[]⟩,⟨255,1,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨407,0,[]⟩,⟨415,0,[]⟩,⟨439,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩,⟨991,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB005 batchB019))⟩
end NOTTKernel.R01426

namespace NOTTKernel.R01426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01426

namespace NOTTKernel.R01426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01426

namespace NOTTKernel.R01426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01426

namespace NOTTKernel.R01426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01426

namespace NOTTKernel.R01426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01426

namespace NOTTKernel.R01426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01426

namespace NOTTKernel.R01426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB019 : batchB019.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01426

namespace NOTTKernel.R01426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB005 passB019))
end NOTTKernel.R01426

namespace NOTTKernel.R01426
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,23,23,479],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01426
