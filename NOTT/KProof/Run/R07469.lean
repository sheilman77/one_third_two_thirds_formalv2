import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,15,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002443609091,[],[[283759198014200000,0,1,2],[414479644674900000,0,3,4],[285011380125700000,0,4,5],[8374888592600000000,25,6,20,157],[3490870130000000,1,0],[3490870130000000,1,1],[3490870130000000,1,2],[3490870130000000,1,3],[3490870130000000,1,4],[3490870130000000,1,5],[3490870130000000,1,6]]⟩
def wire : List Int := ([7,1,-4609061257302,15,0,0,0,169941380943,0,0,1,1,1,169592293930,0,1,0,349087013,2,1,1,169592293930,0,1,0,349087013,3,2,1,169243206917,0,2,2,698174026,1,698174026,5,2,1,169243206917,0,1,1,2838290154168,7,3,1,168894119904] ++ ([0,2,5,1047261039,3,1047261039,13,3,1,168894119904,0,1,5,1047261039,15,4,1,168545032891,0,2,13,1396348052,7,1396348052,19,3,1,168894119904,0,1,3,4145843707788,23,4,1,168545032891,0,2,19,1396348052,7,4146192794801,31,5,1,168195945878,0,2] ++ [23,1745435065,15,1745435065,47,5,1,168195945878,0,1,15,2851859236322,63,6,1,167846858865,0,2,47,2094522078,31,2094522078,111,6,1,349087013,0,1,47,1007081153190,127,7,1,0,0,2,111,2443609091,63,1174928012055]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,111,127],15,127,-4609061257302,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,169941380943,0,1182258839328,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,111,127]⟩] (HAppend.hAppend [⟨1,169592293930,0,1181909752315,[(0, 349087013)],[1,3,5,7,13,15,19,23,31,47,63,111,127]⟩] [⟨2,169592293930,0,1181909752315,[(0, 349087013)],[2,3,7,15,19,23,31,47,63,111,127]⟩])) (HAppend.hAppend [⟨3,169243206917,0,1181211578289,[(2, 698174026),(1, 698174026)],[3,7,15,19,23,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,169243206917,0,1181211578289,[(1, 2838290154168)],[5,7,13,15,23,31,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,168894119904,0,1180164317250,[(5, 1047261039),(3, 1047261039)],[7,15,23,31,47,63,111,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,168894119904,0,1180164317250,[(5, 1047261039)],[13,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,168545032891,0,1178767969198,[(13, 1396348052),(7, 1396348052)],[15,31,47,63,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,168894119904,0,1180164317250,[(3, 4145843707788)],[19,23,31,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,168545032891,0,1178767969198,[(19, 1396348052),(7, 4146192794801)],[23,31,63,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,168195945878,0,1177022534133,[(23, 1745435065),(15, 1745435065)],[31,63,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,168195945878,0,1009524762281,[(15, 2851859236322)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,167846858865,0,1174928012055,[(47, 2094522078),(31, 2094522078)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨13,349087013,0,2443609091,[(47, 1007081153190)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,0,0,0,[(111, 2443609091),(63, 1174928012055)],[127]⟩])))))).toArray,[1,2,3,5,7,13,15,19,23,31,47,63,111]⟩
def initial : Sparse.Cells := [(14, 17, 4462404311829),(13, 4, 2688663969644),(12, 13, -13510098250894),(11, 4, -1339660643116),(10, 9, -12197666394792),(9, 5, 533722278027),(8, 2, -924340576950),(7, 4, -12747097588404),(6, 1, -1769374755082),(5, 3, -10983308225530),(4, 1, -1770422016121),(3, 2, -9216027992526),(2, 1, -4608712170289),(1, 1, -4608712170289),(0, 1, -4609061257302)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,60,[]⟩]
def batchB001 : List Choice := [⟨2,64,[57]⟩,⟨3,24,[17]⟩]
def batchB003 : List Choice := [⟨5,15,[]⟩,⟨7,10,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R07469

namespace NOTTKernel.R07469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07469

namespace NOTTKernel.R07469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07469

namespace NOTTKernel.R07469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07469

namespace NOTTKernel.R07469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07469

namespace NOTTKernel.R07469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07469

namespace NOTTKernel.R07469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07469

namespace NOTTKernel.R07469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R07469

namespace NOTTKernel.R07469
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,15,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07469
