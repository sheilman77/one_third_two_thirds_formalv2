import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,13,31],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001267648739,[],[[286316750808700000,0,1,2],[595381293589500000,0,2,3],[88512678718200000,0,5,6],[909089419320000000,1,5],[207164919581000000,27,7958],[1810926770000000,1,0],[1810926770000000,1,1],[1810926770000000,1,2],[1810926770000000,1,3],[1810926770000000,1,4],[1810926770000000,1,6]]⟩
def wire : List Int := (([7,6,-5560763190825,17,0,0,0,299160417575,-1242989517486,0,1,1,0,298979324898,-1242989517486,1,0,181092677,2,1,1,298979324898,0,1,0,181092677,3,2,1,298798232221,0,2,2,362185354,1,362185354,5,2,1,298798232221,-1242989517486,1,1,2863529693441,7,3,1,298617139544] ++ [0,2,5,543278031,3,543278031,9,2,1,298798232221,-1242989517486,1,1,5954175121249,11,3,1,298617139544,0,2,9,543278031,3,5954356213926,13,3,1,298617139544,-1242989517486,2,9,2863710786118,5,543278031,15,4,1,298436046867,0,3,13,724370708,11,724370708,7,724370708,23,4]) ++ ([1,298436046867,0,1,7,724370708,31,5,1,298254954190,0,2,23,905463385,15,905463385,45,4,1,207708197612,-1242989517486,1,13,363635767728,47,5,1,207527104935,0,2,45,905463385,15,454544709660,63,6,1,207346012258,0,2,47,1086556062,31,545453651592,95,6,1,90908941932] ++ [0,1,31,2129202860730,127,7,1,0,0,2,95,636362593524,63,1451422085806]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,95,127],17,127,-5560763190825,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,299160417575,-1242989517486,1908864278298,[],[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,95,127]⟩] (HAppend.hAppend [⟨1,298979324898,-1242989517486,1908683185621,[(0, 181092677)],[1,3,5,7,9,11,13,15,23,31,45,47,63,95,127]⟩] [⟨2,298979324898,0,1908683185621,[(0, 181092677)],[2,3,7,11,15,23,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,298798232221,0,1908321000267,[(2, 362185354),(1, 362185354)],[3,7,11,15,23,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,298798232221,-1242989517486,1817593151012,[(1, 2863529693441)],[5,7,13,15,23,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,298617139544,0,1907777722236,[(5, 543278031),(3, 543278031)],[7,15,23,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,298798232221,-1242989517486,1908321000267,[(1, 5954175121249)],[9,11,13,15,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,298617139544,0,1907777722236,[(9, 543278031),(3, 5954356213926)],[11,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,298617139544,-1242989517486,1817049872981,[(9, 2863710786118),(5, 543278031)],[13,15,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,298436046867,0,1907053351528,[(13, 724370708),(11, 724370708),(7, 724370708)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,298436046867,0,1997781200783,[(7, 724370708)],[23,31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,298254954190,0,1996875737398,[(23, 905463385),(15, 905463385)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨12,207708197612,-1242989517486,1453414105253,[(13, 363635767728)],[45,47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,207527104935,0,1452508641868,[(45, 905463385),(15, 454544709660)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,207346012258,0,1451422085806,[(47, 1086556062),(31, 545453651592)],[63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,90908941932,0,636362593524,[(31, 2129202860730)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,0,0,0,[(95, 636362593524),(63, 1451422085806)],[127]⟩])))))).toArray,[2,3,5,7,9,11,13,15,23,31,45,47,63,95]⟩
def initial : Sparse.Cells := [(16, 32, 8030124441418),(15, 11, -2449361563412),(14, 21, -27000366325860),(13, 10, -7140629022550),(12, 2, -1197912816973),(11, 11, -25870593031442),(10, 3, -13813689284078),(9, 8, -12066863844599),(8, 2, -1925184352429),(7, 3, 1182408903396),(6, 1, -849396494385),(5, 3, -13815862396202),(4, 1, -3940041922193),(3, 2, -11120439825588),(2, 1, -5560582098148),(1, 1, -6803571615634),(0, 1, -6803752708311)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,58,[]⟩,⟨3,26,[]⟩]
def batchB002 : List Choice := [⟨5,27,[]⟩,⟨7,13,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,5,[]⟩,⟨31,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R06323

namespace NOTTKernel.R06323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06323

namespace NOTTKernel.R06323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06323

namespace NOTTKernel.R06323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06323

namespace NOTTKernel.R06323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06323

namespace NOTTKernel.R06323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06323

namespace NOTTKernel.R06323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R06323

namespace NOTTKernel.R06323
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,13,31],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06323
