import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06325
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,13,47],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008787134308,[],[[237192897587400000,0,1,2],[30401061594300000,0,4,5],[171254982138600000,4,1,2],[21864109440260000,7,2,3],[30967217468650000,2,4,5],[1093205472013000000000,5,3,5],[1712549821386000000,27,7958],[12553049010000000,1,0],[12553049010000000,1,1],[12553049010000000,1,2],[12553049010000000,1,3],[12553049010000000,1,4],[12553049010000000,1,5],[12553049010000000,1,6]]⟩
def wire : List Int := (([7,6,-12762470916924,17,0,0,0,1846010582688,-10275298928316,0,1,1,0,3606066816935,-10275298928316,1,0,-1760056234247,2,1,1,7531829405,0,1,0,1838478753283,3,2,1,1767588063652,0,2,2,-3520112468494,1,3676957506566,5,2,1,2462844322260,-10275298928316,1,1,4658373965224,7,3,1,624365568977] ++ [0,2,5,5515436259849,3,3429667484025,9,2,1,3604811512034,-10275298928316,1,1,2510609802,11,3,1,1766332758751,0,2,9,5515436259849,3,3765914703,13,3,1,2461589017359,-10275298928316,2,9,5801596459899,5,3765914703,15,4,1,623110264076,0,3,13,7353915013132,11,4572889978700,7,5021219604,23,4]) ++ ([1,3765914703,0,1,7,2482398617096,31,5,1,2510609802,0,2,23,6276524505,15,3102998271370,45,4,1,4172883533844,-10275298928316,1,13,-6541167449997,47,5,1,2334404780561,0,2,45,9192393766415,15,-8252461966482,63,6,1,1713805126287,0,2,47,3723597925644,31,-10267767098910,111,6,1,620599654274] ++ [0,1,47,10282830757722,127,7,1,0,0,2,111,4344197579918,63,11996635884009]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,111,127],17,127,-12762470916924,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1846010582688,-10275298928316,5965577695514,[],[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,111,127]⟩] (HAppend.hAppend [⟨1,3606066816935,-10275298928316,11324168917291,[(0, -1760056234247)],[1,3,5,7,9,11,13,15,23,31,45,47,63,111,127]⟩] [⟨2,7531829405,0,4127098942231,[(0, 1838478753283)],[2,3,7,11,15,23,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1767588063652,0,7647211410725,[(2, -3520112468494),(1, 3676957506566)],[3,7,11,15,23,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2462844322260,-10275298928316,9732980186549,[(1, 4658373965224)],[5,7,13,15,23,31,45,47,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,624365568977,0,4217543926700,[(5, 5515436259849),(3, 3429667484025)],[7,15,23,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,3604811512034,-10275298928316,14920193295018,[(1, 2510609802)],[9,11,13,15,31,45,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1766332758751,0,9404757035169,[(9, 5515436259849),(3, 3765914703)],[11,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,2461589017359,-10275298928316,12185782069601,[(9, 5801596459899),(5, 3765914703)],[13,15,31,45,47,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,623110264076,0,4831867056469,[(13, 7353915013132),(11, 4572889978700),(7, 5021219604)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3765914703,0,1735145309604,[(7, 2482398617096)],[23,31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,2510609802,0,1728868785099,[(23, 6276524505),(15, 3102998271370)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨12,4172883533844,-10275298928316,23819422104055,[(13, -6541167449997)],[45,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,2334404780561,0,14627028337640,[(45, 9192393766415),(15, -8252461966482)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1713805126287,0,11996635884009,[(47, 3723597925644),(31, -10267767098910)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,620599654274,0,4344197579918,[(47, 10282830757722)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,0,0,0,[(111, 4344197579918),(63, 11996635884009)],[127]⟩])))))).toArray,[2,3,5,7,9,11,13,15,23,31,45,47,63,111]⟩
def initial : Sparse.Cells := [(16, 31, 31799964480986),(15, 10, -23670765569694),(14, 21, -239900599312689),(13, 10, -126499073146914),(12, 2, -52211740109340),(11, 11, -37692067334205),(10, 3, -15331860383500),(9, 8, -47203022695180),(8, 2, -39129405209346),(7, 3, -34286722728854),(6, 1, -24795315469685),(5, 3, -22779056234788),(4, 1, -20139452114263),(3, 2, -25289674276740),(2, 1, -10923992163641),(1, 1, -24797826079487),(0, 1, -23037769845240)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,72,[]⟩]
def batchB001 : List Choice := [⟨3,27,[]⟩,⟨5,48,[]⟩,⟨7,14,[]⟩]
def batchB004 : List Choice := [⟨9,18,[]⟩,⟨11,3,[]⟩,⟨13,8,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R06325

namespace NOTTKernel.R06325
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06325

namespace NOTTKernel.R06325
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06325

namespace NOTTKernel.R06325
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06325

namespace NOTTKernel.R06325
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06325

namespace NOTTKernel.R06325
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06325

namespace NOTTKernel.R06325
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06325

namespace NOTTKernel.R06325
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R06325

namespace NOTTKernel.R06325
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,13,47],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06325
