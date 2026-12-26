import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1620000000000,16201859678583660,[1,1,1,2,1,3,3,3,6,3,9,3,12,3,15],[[224335638198468000000,0,3,4],[506193234909372000000,0,4,5],[3632965800759000000,2,1,2],[4604081279220000000000,1,7],[92909736497844000000,31],[2324598231600000000,1,0],[2324598231600000000,1,1],[2324598231600000000,1,2],[2324598231600000000,1,3],[2324598231600000000,1,4],[2324598231600000000,1,5],[2324598231600000000,1,6],[1,34,3,1,4180938142402980000000000],[1,34,5,1,8361876284805960000000000]]⟩
def wire : List Int := ([8,7,-4027697759011,15,0,0,0,285207004126,0,0,1,1,0,285063510408,0,1,0,143493718,2,1,0,240212080769,0,1,0,44994923357,3,2,1,240068587051,-2580826013829,2,2,286987436,1,89989846714,5,2,1,329771446329,-5161652027658,1,1,-89415871842,7,3,1,284776522972] ++ ([0,2,5,134984770071,3,-134123807763,15,4,1,284633029254,0,1,7,573974872,23,4,1,284633029254,0,1,7,1385361864986,31,5,1,284489535536,0,2,23,717468590,15,717468590,47,5,1,284489535536,0,1,15,3125367066796,63,6,1,284346041818,0,2,47,860962308] ++ [31,860962308,111,6,1,284346041818,0,1,47,860962308,127,7,1,284202548100,0,2,111,1004456026,63,1004456026,239,7,1,143493718,0,1,111,1989417836700,255,8,1,0,0,2,239,1147949744,127,2273620384800]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,239,255],15,255,-4027697759011,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,285207004126,0,2187935349626,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,239,255]⟩] (HAppend.hAppend [⟨1,285063510408,0,2232643285547,[(0, 143493718)],[1,3,5,7,15,23,31,47,63,111,127,239,255]⟩] [⟨2,240212080769,0,2142940426269,[(0, 44994923357)],[2,3,7,15,23,31,47,63,111,127,239,255]⟩])) (HAppend.hAppend [⟨3,240068587051,-2580826013829,2142653438833,[(2, 286987436),(1, 89989846714)],[3,7,15,23,31,47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,329771446329,-5161652027658,2411762016667,[(1, -89415871842)],[5,7,15,23,31,47,63,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,284776522972,0,2276777246596,[(5, 134984770071),(3, -134123807763)],[7,15,23,31,47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,284633029254,0,2276203271724,[(7, 573974872)],[15,31,47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,284633029254,0,2276203271724,[(7, 1385361864986)],[23,31,63,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,284489535536,0,2275485803134,[(23, 717468590),(15, 717468590)],[31,63,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,284489535536,0,1991426748752,[(15, 3125367066796)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,284346041818,0,2274624840826,[(47, 860962308),(31, 860962308)],[63,127,255]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,284346041818,0,1990565786444,[(47, 860962308)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,284202548100,0,2273620384800,[(111, 1004456026),(63, 1004456026)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨13,143493718,0,1147949744,[(111, 1989417836700)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,0,0,0,[(239, 1147949744),(127, 2273620384800)],[255]⟩])))))).toArray,[3,5,7,15,23,31,47,63,111,127,239]⟩
def initial : Sparse.Cells := [(14, 15, 4724625343055),(13, 3, 3178446272641),(12, 12, -25740709396418),(11, 3, -2789807237459),(10, 9, -22962955631271),(9, 3, -2792390124383),(8, 6, -20178314167660),(7, 3, -8014127654429),(6, 3, -12168491324771),(5, 3, -12170213249387),(4, 1, -9278622164793),(3, 2, -13081632294455),(2, 1, -3982702835654),(1, 1, -4027554265293),(0, 1, -4027697759011)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,56,[46]⟩]
def batchB001 : List Choice := [⟨5,76,[66]⟩,⟨7,10,[]⟩,⟨15,4,[]⟩]
def batchB004 : List Choice := [⟨23,4,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R10437

namespace NOTTKernel.R10437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10437

namespace NOTTKernel.R10437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10437

namespace NOTTKernel.R10437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10437

namespace NOTTKernel.R10437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10437

namespace NOTTKernel.R10437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10437

namespace NOTTKernel.R10437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10437

namespace NOTTKernel.R10437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R10437

namespace NOTTKernel.R10437
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10437
