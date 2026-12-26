import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,2,13],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000895009338,[],[[313333966161300000,0,0,1],[329077765348200000,0,1,2],[215955556249800000,0,3,4],[130468705254000000,0,4,5],[1117892380900000000,1,5],[1491682230000000,1,0],[1491682230000000,1,1],[1491682230000000,1,2],[1491682230000000,1,3],[1491682230000000,1,4]]⟩
def wire : List Int := ([6,1,-4125766378291,15,0,0,0,112535079205,0,0,1,1,1,112385910982,0,1,0,149168223,2,1,1,112385910982,0,1,0,3133488829836,3,2,1,112236742759,0,2,2,298336446,1,298336446,5,2,1,112236742759,0,1,1,3291075989928,7,3,1,112087574536] ++ ([0,2,5,447504669,3,447504669,13,3,1,112087574536,0,1,5,447504669,15,4,1,111938406313,0,2,13,596672892,7,596672892,18,2,1,112236742759,0,1,2,2159853898944,19,3,1,112087574536,0,2,18,447504669,3,2160003067167,23,4,1,111938406313,0,2] ++ [19,596672892,7,2160152235390,31,5,1,111789238090,0,2,23,745841115,15,745841115,45,4,1,298336446,0,1,13,1751844004900,47,5,1,149168223,0,2,45,745841115,15,1863633242990,63,6,1,0,0,2,47,895009338,31,670735428540]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,18,19,23,31,45,47,63],15,63,-4125766378291,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,112535079205,0,672972951885,[],[0,1,2,3,5,7,13,15,18,19,23,31,45,47,63]⟩] (HAppend.hAppend [⟨1,112385910982,0,672823783662,[(0, 149168223)],[1,3,5,7,13,15,19,23,31,45,47,63]⟩] [⟨2,112385910982,0,672823783662,[(0, 3133488829836)],[2,3,7,15,18,19,23,31,47,63]⟩])) (HAppend.hAppend [⟨3,112236742759,0,672525447216,[(2, 298336446),(1, 298336446)],[3,7,15,19,23,31,47,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,112236742759,0,672525447216,[(1, 3291075989928)],[5,7,13,15,23,31,45,47,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,112087574536,0,672077942547,[(5, 447504669),(3, 447504669)],[7,15,23,31,47,63]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨6,112087574536,0,672077942547,[(5, 447504669)],[13,15,31,45,47,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,111938406313,0,671481269655,[(13, 596672892),(7, 596672892)],[15,31,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨8,112236742759,0,672525447216,[(2, 2159853898944)],[18,19,23,31,63]⟩] [⟨9,112087574536,0,672077942547,[(18, 447504669),(3, 2160003067167)],[19,23,31,63]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,111938406313,0,671481269655,[(19, 596672892),(7, 2160152235390)],[23,31,63]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,111789238090,0,670735428540,[(23, 745841115),(15, 745841115)],[31,63]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨12,298336446,0,1640850453,[(13, 1751844004900)],[45,47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,149168223,0,895009338,[(45, 745841115),(15, 1863633242990)],[47,63]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,0,0,0,[(47, 895009338),(31, 670735428540)],[63]⟩])))))).toArray,[1,2,3,5,7,13,15,18,19,23,31,45,47]⟩
def initial : Sparse.Cells := [(14, 15, 2430391051353),(13, 5, 1590825286837),(12, 1, 917750289429),(11, 10, -5872263567574),(10, 6, 902481836943),(9, 3, 370731903861),(8, 1, 1167576350489),(7, 4, -6782203815667),(6, 1, -834093715471),(5, 3, -5950496791764),(4, 1, -834541220140),(3, 2, -5117298085631),(2, 1, -992277548455),(1, 1, -4125617210068),(0, 1, -4125766378291)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,35,36,49,56,57,68,77,78,82,83,84]
def hB000P00000_2 : List Nat := [97,98,103,104,115,116,127,131,132,135,136,140,144,145,149]
def batchB000 : List Choice := [⟨1,151,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,42,[17,30,31,38,39]⟩,⟨3,44,[1,2,15,16,21,22,27,31,32,37,38,39,41]⟩]
def batchB003 : List Choice := [⟨5,17,[9,14]⟩,⟨7,10,[4,5]⟩,⟨13,15,[1,6,8,12,14]⟩,⟨15,9,[1,2,4,6,8]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R07420

namespace NOTTKernel.R07420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07420

namespace NOTTKernel.R07420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07420

namespace NOTTKernel.R07420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07420

namespace NOTTKernel.R07420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(70368744177664, 12, 134964337259820273030385892545433350949913891992545779890685156344397839658395859980466847707382284707958964951106462731264068756158063126080722586761140378239921772369264171311591323891421602581783649571021092321473570175735182290664618628252544829227734918477184283523221120007405263372804751291808421807942146441786174292727964892854763438499452761950804537801005416462)] 6 540660713853556737)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(562949953421312, 8, 883289451300477619132874681612923356428672839554318749201181427893324158515960936518144043348009397386783913971027802796222808895163592761708433945433324118079178352226522062897644806592075508495723236899419039424710128808570479522088970595301981878793445502990)] 1 15),(Sparse.frame 125 [(281474976710656, 8, 28105391431917553482397137432692354781423689272047304029666229146725387567441666097766586888690647119848748777358474075073444036626770352210664920556958755927857450921853921853436336065078102464641239917617700157776958313983934528203569488702694670502887438)] 2 30727),(Sparse.frame 126 [(140737488355328, 8, 892789551598644969881981720935874256267933845564334928386070648034082922185361491612330596016877079459626390471692364842313281139997463692594076341093677750959143726449888049005776631934880662055692654891018425278114472639474889686413624385925731536910)] 2 30727),(Sparse.frame 127 [(70368744177664, 12, 134964337259820273030385892545433350949913891992545779890685156344397839658395859980466847707382284707958964951106462731264068756158063126080722586761140378239921772369264171311591323891421602581783649571021092321473570175735182290664618628252544829227734918477184283523221120007405263372804751291808421807942146441786174292727964892854763438499452761950804537801005416462)] 4 128903559173)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 151 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 55 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07420

namespace NOTTKernel.R07420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07420

namespace NOTTKernel.R07420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07420

namespace NOTTKernel.R07420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07420

namespace NOTTKernel.R07420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R07420

namespace NOTTKernel.R07420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,2,13],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07420
