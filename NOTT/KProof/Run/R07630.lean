import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07630
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,1,31],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003165923515,[],[[50091939664700000,0,3,4],[531516435347600000,0,4,5],[356263696613400000,0,5,6],[3106396418710000,7,3,4],[3110919166590000000,1,6],[4522747880000000,1,0],[4522747880000000,1,1],[4522747880000000,1,2],[4522747880000000,1,3],[4522747880000000,1,4],[4522747880000000,1,5]]⟩
def wire : List Int := (([7,3,-5640106272417,18,0,0,0,313805565386,0,0,1,1,1,313353290598,0,1,0,452274788,2,1,1,313353290598,0,1,0,452274788,3,2,1,312901015810,0,2,2,904549576,1,904549576,5,2,1,312901015810,0,1,1,904549576,7,3,1,389658224010] ++ [0,2,5,-230271624600,3,-230271624600,15,4,1,1356824364,0,1,7,1553205598584,23,4,1,699845591093,0,1,7,-739830071685,31,5,1,311544191447,0,2,23,1941506998230,15,-1550936835415,33,2,1,312901015810,0,1,1,5316068903052,35,3,1,312448741022,0,2,33,1356824364]) ++ ([3,5316521177840,37,3,1,312448741022,0,2,33,1356824364,5,5316521177840,39,4,1,389205949222,0,3,37,-307028832800,35,-307028832800,7,5316973452628,47,5,1,904549576,0,2,39,1941506998230,15,5317425727416,55,5,1,699393316305,0,2,39,-1050017438768,23,2261373940,63,6,1,311091916659] ++ [0,3,55,2329808397876,47,-1861124202498,31,2713648728,95,6,1,452274788,0,1,31,5429188466088,127,7,1,0,0,2,95,3165923516,63,2177643416613]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,33,35,37,39,47,55,63,95,127],18,127,-5640106272417,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,313805565386,0,1953711028274,[],[0,1,2,3,5,7,15,23,31,33,35,37,39,47,55,63,95,127]⟩] [⟨1,313353290598,0,1953258753486,[(0, 452274788)],[1,3,5,7,15,23,31,33,35,37,39,47,55,63,95,127]⟩]) (HAppend.hAppend [⟨2,313353290598,0,1953258753486,[(0, 452274788)],[2,3,7,15,23,31,35,39,47,55,63,95,127]⟩] [⟨3,312901015810,0,1952354203910,[(2, 904549576),(1, 904549576)],[3,7,15,23,31,35,39,47,55,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,312901015810,0,1952354203910,[(1, 904549576)],[5,7,15,23,31,37,39,47,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,389658224010,0,2182625828510,[(5, -230271624600),(3, -230271624600)],[7,15,23,31,39,47,55,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,1356824364,0,629420229926,[(7, 1553205598584)],[15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,699845591093,0,4121864063571,[(7, -739830071685)],[23,31,55,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,311544191447,0,2180357065341,[(23, 1941506998230),(15, -1550936835415)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,312901015810,0,1952354203909,[(1, 5316068903052)],[33,35,37,39,47,55,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,312448741022,0,1950997379545,[(33, 1356824364),(3, 5316521177840)],[35,39,47,55,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,312448741022,0,1950997379545,[(33, 1356824364),(5, 5316521177840)],[37,39,47,55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,389205949222,0,2258026212345,[(37, -307028832800),(35, -307028832800),(7, 5316973452628)],[39,47,55,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,904549576,0,316519214115,[(39, 1941506998230),(15, 5317425727416)],[47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,699393316305,0,4507451814489,[(39, -1050017438768),(23, 2261373940)],[55,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,311091916659,0,2177643416613,[(55, 2329808397876),(47, -1861124202498),(31, 2713648728)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,452274788,0,3165923516,[(31, 5429188466088)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,0,0,[(95, 3165923516),(63, 2177643416613)],[127]⟩])))))).toArray,[1,2,3,5,7,15,23,31,33,35,37,39,47,55,63,95]⟩
def initial : Sparse.Cells := [(17, 34, 16247492485025),(16, 6, 972841429752),(15, 28, -45718360150987),(14, 11, -33022337196478),(13, 11, 13734458370741),(12, 8, -4802428375140),(11, 2, -644456540426),(10, 3, -966684810639),(9, 1, -323585094577),(8, 6, -31602289366776),(7, 3, -19826553433014),(6, 3, -12947446422207),(5, 3, -17607063217959),(4, 1, -5638749448053),(3, 2, -11277498896106),(2, 1, -5639653997629),(1, 1, -5639653997629),(0, 1, -5640106272417)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,94,[91]⟩]
def batchB001 : List Choice := [⟨2,66,[63]⟩]
def batchB002 : List Choice := [⟨3,38,[35]⟩,⟨5,38,[35]⟩,⟨7,17,[14]⟩]
def batchB005 : List Choice := [⟨15,6,[4,5]⟩,⟨23,5,[4]⟩,⟨31,4,[1]⟩,⟨33,0,[]⟩,⟨35,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R07630

namespace NOTTKernel.R07630
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07630

namespace NOTTKernel.R07630
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07630

namespace NOTTKernel.R07630
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07630

namespace NOTTKernel.R07630
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07630

namespace NOTTKernel.R07630
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07630

namespace NOTTKernel.R07630
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07630

namespace NOTTKernel.R07630
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07630

namespace NOTTKernel.R07630
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R07630

namespace NOTTKernel.R07630
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,1,31],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07630
