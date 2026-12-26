import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,23,63,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨6044220000000000,60451670415784120200,[1,1,1,2,1,3,2,5,1,4,9,5,14,4,13,27,14,41,41],[[2287260600412733946000000,0,3,4],[760316348601407052000000,0,6,7],[971838452827464768000000,15],[8112769250346469800000000,32,8,100,997,9970,5],[10522684204578000000000,1,0],[10522684204578000000000,1,1],[10522684204578000000000,1,2],[10522684204578000000000,1,3],[10522684204578000000000,1,4],[10522684204578000000000,1,5],[10522684204578000000000,1,6],[10522684204578000000000,1,7],[10522684204578000000000,1,8],[1,33,5,0,29155153584823943040000000000],[1,34,5,1,29155153584823943040000000000],[1,33,7,0,29155153584823943040000000000],[1,34,7,1,9718384528274647680000000000],[1,33,15,0,29155153584823943040000000000],[1,34,15,1,5831030716964788608000000000],[1,33,21,0,29155153584823943040000000000],[1,34,21,1,29155153584823943040000000000],[1,33,23,0,58310307169647886080000000000],[1,34,23,1,14577576792411971520000000000],[1,33,31,0,87465460754471829120000000000],[1,34,31,1,9718384528274647680000000000],[1,33,47,0,29155153584823943040000000000],[1,34,47,1,5831030716964788608000000000],[1,33,63,0,116620614339295772160000000000],[1,34,63,1,8330043881378269440000000000],[1,33,87,0,58310307169647886080000000000],[1,34,87,1,14577576792411971520000000000],[1,33,95,0,145775767924119715200000000000],[1,34,95,1,11213520609547670400000000000],[1,33,127,0,262396382263415487360000000000],[1,34,127,1,9718384528274647680000000000],[1,33,191,0,116620614339295772160000000000],[1,34,191,1,8330043881378269440000000000],[1,33,255,0,379016996602711259520000000000],[1,34,255,1,9244316990310030720000000000],[1,33,511,0,379016996602711259520000000000],[1,34,511,1,9244316990310030720000000000]]⟩
def wire : List Int := (([9,7,-1426391336514,19,0,0,0,135790447869,0,0,1,1,0,135616352879,0,1,0,174094990,2,1,0,135616352879,0,1,0,174094990,3,2,1,135442257889,0,2,2,348189980,1,348189980,5,2,1,135442257889,-4823642022432,1,1,348189980,7,3,1,135268162899] ++ [-1607880674144,2,5,522284970,3,522284970,11,3,1,135268162899,0,1,3,522284970,15,4,1,135094067909,-964728404487,2,11,696379960,7,696379960,21,3,1,135268162899,-4823642022432,1,5,3784733647913,23,4,1,135094067909,-2411821011216,2,21,696379960,7,3784907742903,31,5,1,134919972919,-1607880674144,2]) ++ ([23,870474950,15,870474950,47,5,1,134919972919,-964728404487,1,15,870474950,63,6,1,134745877929,-1378183434981,2,47,1044569940,31,1044569940,87,5,1,134919972919,-2411821011216,1,23,870474950,95,6,1,134745877929,-1855246931705,2,87,1044569940,31,1044569940,127,7,1,134571782939,-1607880674144,2,95,1218664930] ++ [63,1218664930,191,7,1,134571782939,-1378183434981,1,63,1259141686596,255,8,1,134397687949,-1529447470528,2,191,1392759920,127,1392759920,511,9,1,0,-1529447470528,1,255,1209579191541]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,191,255,511],19,511,-1426391336514,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,135790447869,0,1215846611181,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,87,95,127,191,255,511]⟩] [⟨1,135616352879,0,1215672516191,[(0, 174094990)],[1,3,5,7,11,15,21,23,31,47,63,87,95,127,191,255,511]⟩]) (HAppend.hAppend [⟨2,135616352879,0,1215672516191,[(0, 174094990)],[2,3,7,11,15,23,31,47,63,87,95,127,191,255,511]⟩] [⟨3,135442257889,0,1215324326211,[(2, 348189980),(1, 348189980)],[3,7,11,15,23,31,47,63,87,95,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,135442257889,-4823642022432,1215324326211,[(1, 348189980)],[5,7,15,21,23,31,47,63,87,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,135268162899,-1607880674144,1214802041241,[(5, 522284970),(3, 522284970)],[7,15,23,31,47,63,87,95,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,135268162899,0,1214802041241,[(3, 522284970)],[11,15,31,47,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,135094067909,-964728404487,1214105661281,[(11, 696379960),(7, 696379960)],[15,31,47,63,95,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,135268162899,-4823642022432,1214802041241,[(5, 3784733647913)],[21,23,31,63,87,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,135094067909,-2411821011216,1214105661281,[(21, 696379960),(7, 3784907742903)],[23,31,63,87,95,127,191,255,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,134919972919,-1607880674144,1213235186331,[(23, 870474950),(15, 870474950)],[31,63,95,127,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,134919972919,-964728404487,1213235186331,[(15, 870474950)],[47,63,127,191,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,134745877929,-1378183434981,1212190616391,[(47, 1044569940),(31, 1044569940)],[63,127,191,255,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨13,134919972919,-2411821011216,1213235186331,[(23, 870474950)],[87,95,127,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,134745877929,-1855246931705,1212190616391,[(87, 1044569940),(31, 1044569940)],[95,127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,134571782939,-1607880674144,1210971951461,[(95, 1218664930),(63, 1218664930)],[127,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,134571782939,-1378183434981,1210971951461,[(63, 1259141686596)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,134397687949,-1529447470528,1209579191541,[(191, 1392759920),(127, 1392759920)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨18,0,-1529447470528,0,[(255, 1209579191541)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,87,95,127,191,255]⟩
def initial : Sparse.Cells := [(18, 41, 6818624080111),(17, 41, -42774122773070),(16, 14, -6448033809754),(15, 27, -36383192120010),(14, 13, -12340078651033),(13, 4, -205558239748),(12, 14, -24076017422098),(11, 5, -11942541580755),(10, 9, -12148099820500),(9, 4, -209040139548),(8, 1, -2464777426063),(7, 5, -11946893955505),(6, 2, -2850693533148),(5, 3, -9099682322154),(4, 1, -6249511073976),(3, 2, -2851738103088),(2, 1, -1426217241524),(1, 1, -1426217241524),(0, 1, -1426391336514)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,27,[]⟩]
def batchB001 : List Choice := [⟨5,172,[]⟩]
def batchB002 : List Choice := [⟨7,33,[]⟩,⟨11,29,[]⟩,⟨15,31,[]⟩]
def batchB005 : List Choice := [⟨21,6,[]⟩,⟨23,3,[]⟩,⟨31,4,[]⟩,⟨47,8,[]⟩,⟨63,2,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R09441

namespace NOTTKernel.R09441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09441

namespace NOTTKernel.R09441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09441

namespace NOTTKernel.R09441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09441

namespace NOTTKernel.R09441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09441

namespace NOTTKernel.R09441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 14, 51128601513904443455781477437802979420876870056824308639060227630027059136627357245901681012460904242086166238659537976858277742228668427237068710796653767913531036713755239883852469036709673925919852725304506563294447437972834674798776336755976880060345612056127473497959014042461636101431683002806937164710835443558448172571255098213568385230709718851294616916972174154922444234019443158518779606594245557351642139285056697376070073986411766296676666581010)] 11 164915665596711232494083901375920133)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 14, 20403634832506247631290086855776556279067571154737288863438494430681873115872319669273268928826371840214263099501513360132209386161469719764235728743486692572272364221525104151786670123494339661401694120248586383880408446401538959978451040816682706676478940761478916198301193360275977400107993527009884368906477882564341998817311050186138737320395744098056802809250750456946491981577943432150365156289967123202703772852370372532783558396987393350430655335901022632537473042)] 5 2235024036460591),(Sparse.frame 127 [(562949953421312, 14, 51128601513904443455781477437802979420876870056824308639060227630027059136627357245901681012460904242086166238659537976858277742228668427237068710796653767913531036713755239883852469036709673925919852725304506563294447437972834674798776336755976880060345612056127473497959014042461636101431683002806937164710835443558448172571255098213568385230709718851294616916972174154922444234019443158518779606594245557351642139285056697376070073986411766296676666581010)] 10 80525227342144156491251904968711)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 172 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 76 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09441

namespace NOTTKernel.R09441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R09441

namespace NOTTKernel.R09441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09441

namespace NOTTKernel.R09441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09441

namespace NOTTKernel.R09441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R09441

namespace NOTTKernel.R09441
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,23,63,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09441
