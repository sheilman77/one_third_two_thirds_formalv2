import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,5,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002153907984,[],[[210275632005100000,0,0,1],[370359777454300000,0,1,2],[148097964769900000,0,3,4],[242960251040600000,0,4,5],[556538740920000000,1,4],[2281278425370000000,1,5],[3589846640000000,1,0],[3589846640000000,1,1],[3589846640000000,1,2],[3589846640000000,1,3]]⟩
def wire : List Int := (([6,1,-5281063921038,18,0,0,0,285217655285,0,0,1,1,1,284858670621,0,1,0,358984664,2,1,1,284858670621,0,1,0,2103115304715,3,2,1,284499685957,0,2,2,717969328,1,717969328,5,2,1,284499685957,0,1,1,3704315743871,7,3,1,284140701293] ++ [0,2,5,1076953992,3,1076953992,13,3,1,284140701293,0,1,5,1076953992,15,4,1,283781716629,0,2,13,1435938656,7,1435938656,21,3,1,228845811865,0,1,5,1647941269975,23,4,1,228486827201,0,2,21,1435938656,7,1703595144067,29,4,1,228486827201,0,2]) ++ ([21,1435938656,13,222615496368,31,5,1,228127842537,0,3,29,1794923320,23,1794923320,15,278269370460,34,2,1,56730828084,0,1,2,2885858195480,35,3,1,56371843420,0,2,34,1076953992,3,3113986038017,39,4,1,56012858756,0,2,35,1435938656,7,3342113880554,47,5,1,55653874092] ++ [0,2,39,1794923320,15,3570241723091,55,5,1,358984664,0,2,39,1759249018159,23,1140639212685,63,6,1,0,0,3,55,2153907984,47,333923244552,31,1368767055222]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,21,23,29,31,34,35,39,47,55,63],18,63,-5281063921038,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,285217655285,0,1650626272322,[],[0,1,2,3,5,7,13,15,21,23,29,31,34,35,39,47,55,63]⟩] (HAppend.hAppend [⟨1,284858670621,0,1650267287658,[(0, 358984664)],[1,3,5,7,13,15,21,23,29,31,35,39,47,55,63]⟩] [⟨2,284858670621,0,1650267287658,[(0, 2103115304715)],[2,3,7,15,23,31,34,35,39,47,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,284499685957,0,1649549318330,[(2, 717969328),(1, 717969328)],[3,7,15,23,31,35,39,47,55,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,284499685957,0,1594254428902,[(1, 3704315743871)],[5,7,13,15,21,23,29,31,39,47,55,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,284140701293,0,1648472364338,[(5, 1076953992),(3, 1076953992)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨6,284140701293,0,1593177474910,[(5, 1076953992)],[13,15,29,31,47,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,283781716629,0,1647036425682,[(13, 1435938656),(7, 1435938656)],[15,31,47,63]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,228845811865,0,1144229059325,[(5, 1647941269975)],[21,23,29,31,55,63]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,228486827201,0,1142793120669,[(21, 1435938656),(7, 1703595144067)],[23,31,55,63]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨10,228486827201,0,1370561978542,[(21, 1435938656),(13, 222615496368)],[29,31,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,228127842537,0,1368767055222,[(29, 1794923320),(23, 1794923320),(15, 278269370460)],[31,63]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨12,56730828084,0,338231060520,[(2, 2885858195480)],[34,35,39,47,55,63]⟩] [⟨13,56371843420,0,337154106528,[(34, 1076953992),(3, 3113986038017)],[35,39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,56012858756,0,335718167872,[(35, 1435938656),(7, 3342113880554)],[39,47,55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,55653874092,0,333923244552,[(39, 1794923320),(15, 3570241723091)],[47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,358984664,0,2153907984,[(39, 1759249018159),(23, 1140639212685)],[55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,0,0,0,[(55, 2153907984),(47, 333923244552),(31, 1368767055222)],[63]⟩])))))).toArray,[1,2,3,5,7,13,15,21,23,29,31,34,35,39,47,55]⟩
def initial : Sparse.Cells := [(17, 30, 8369302932323),(16, 10, 7751462971659),(15, 10, 171806512033),(14, 6, -2519985491796),(13, 3, -2520259004858),(12, 1, -292090420843),(11, 10, -16602408628949),(10, 2, -1279708726015),(9, 4, -4846602496239),(8, 1, 71552077472),(7, 4, -11599944428455),(6, 1, -1575312238511),(5, 3, -10030375944568),(4, 1, -1576389192503),(3, 2, -8457217614041),(2, 1, -3177948616323),(1, 1, -5280704936374),(0, 1, -5281063921038)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,40,[36]⟩]
def batchB001 : List Choice := [⟨2,65,[1,24,26,42,45,53,55,57,58,61,62]⟩]
def batchB002 : List Choice := [⟨3,57,[1,2,12,24,25,30,40,42,44,45,47,50,51]⟩,⟨5,4,[]⟩,⟨7,9,[8]⟩,⟨13,4,[]⟩,⟨15,3,[2]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,1,[]⟩]
def batchB011 : List Choice := [⟨34,10,[]⟩,⟨35,7,[1]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB011))⟩
end NOTTKernel.R07475

namespace NOTTKernel.R07475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07475

namespace NOTTKernel.R07475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07475

namespace NOTTKernel.R07475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07475

namespace NOTTKernel.R07475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07475

namespace NOTTKernel.R07475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07475

namespace NOTTKernel.R07475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07475

namespace NOTTKernel.R07475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07475

namespace NOTTKernel.R07475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB011))
end NOTTKernel.R07475

namespace NOTTKernel.R07475
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,5,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07475
