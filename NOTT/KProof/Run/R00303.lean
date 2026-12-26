import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,7,7],0)
def packet : Insertion.Rows.Replay.Packet := ⟨1122393674713080000000000,11226572595202918438274697600,[1,1,1,2,1,3,2,5,3,8,3,8,6,22],[[438060957879028492047737544000000,0,0,1],[201745378430094813556092312000000,0,3,4],[205278218325826527666533364000000,0,4,5],[3692325606625288853228685600000,7,0,1],[467035380760339422797119200000,7,4,5],[70997233620641613107910450000000000,10,0],[303967220894568000000,24,5,1214711769170000,7714446721778647],[4393080123938709373539600000000,1,0],[4393080123938709373539600000000,1,1],[4393080123938709373539600000000,1,2],[4393080123938709373539600000000,1,3],[4393080123938709373539600000000,1,4],[4393080123938709373539600000000,1,5],[1,33,0,1,70997233620641613107910450000000000],[1,34,0,1,1916925307757323553913582150000000000],[1,33,1,1,70997233620641613107910450000000000],[1,34,1,0,70997233620641613107910450000000000],[1,33,2,1,70997233620641613107910450000000000],[1,34,2,0,70997233620641613107910450000000000],[1,33,3,1,141994467241283226215820900000000000],[1,34,3,0,70997233620641613107910450000000000],[1,33,5,1,70997233620641613107910450000000000],[1,34,5,0,70997233620641613107910450000000000],[1,33,7,1,212991700861924839323731350000000000],[1,34,7,0,70997233620641613107910450000000000],[1,33,11,1,141994467241283226215820900000000000],[1,34,11,0,70997233620641613107910450000000000],[1,33,15,1,354986168103208065539552250000000000],[1,34,15,0,70997233620641613107910450000000000],[1,33,23,1,212991700861924839323731350000000000],[1,34,23,0,70997233620641613107910450000000000],[1,33,31,1,567977868965132904863283600000000000],[1,34,31,0,70997233620641613107910450000000000],[1,33,39,1,212991700861924839323731350000000000],[1,34,39,0,70997233620641613107910450000000000],[1,33,47,1,567977868965132904863283600000000000],[1,34,47,0,70997233620641613107910450000000000],[1,33,55,1,425983401723849678647462700000000000],[1,34,55,0,70997233620641613107910450000000000],[1,33,63,1,1561939139654115488374029900000000000],[1,34,63,0,70997233620641613107910450000000000]]⟩
def wire : List Int := ([6,0,-4489714549075,14,0,0,1,413082479110,-1707890333797,0,1,1,1,1957013934,63255197548,1,0,411125465176,2,1,1,741659930105,63255197548,1,0,3574339749523,3,2,1,330534464929,63255197548,2,2,822250930352,1,-657154901990,5,2,1,1565611147,63255197548,1,1,782805574,7,3,1,340485390909] ++ ([63255197548,2,5,-1016759339286,3,-29852777940,11,3,1,330143062142,63255197548,1,3,1174208361,15,4,1,340093988122,63255197548,2,11,-39803703920,7,1565611148,23,4,1,288141002482,63255197548,1,7,2006834034222,31,5,1,287749599695,63255197548,2,23,1957013935,15,261721942135,39,4,1,52735791214,63255197548,1] ++ [7,2979930821963,47,5,1,52344388427,63255197548,2,39,1957013935,15,3267680421658,55,5,1,391402787,63255197548,2,39,2059178422649,23,1438747998475,63,6,1,0,63255197548,3,55,2348416722,47,314066330562,31,1726497598170]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,39,47,55,63],14,63,-4489714549075,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,413082479110,-1707890333797,1384934082917,[],[0,1,2,3,5,7,11,15,23,31,39,47,55,63]⟩] (HAppend.hAppend [⟨1,1957013934,63255197548,973808617741,[(0, 411125465176)],[1,3,5,7,11,15,23,31,39,47,55,63]⟩] [⟨2,741659930105,63255197548,2771840975098,[(0, 3574339749523)],[2,3,7,11,15,23,31,39,47,55,63]⟩])) (HAppend.hAppend [⟨3,330534464929,63255197548,1949590044746,[(2, 822250930352),(1, -657154901990)],[3,7,11,15,23,31,39,47,55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1565611147,63255197548,973025812167,[(1, 782805574)],[5,7,15,23,31,39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,340485390909,63255197548,1989785151453,[(5, -1016759339286),(3, -29852777940)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,330143062142,63255197548,1948415836385,[(3, 1174208361)],[11,15,31,47,63]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,340093988122,63255197548,1988219540305,[(11, -39803703920),(7, 1565611148)],[15,31,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,288141002482,63255197548,1441096415197,[(7, 2006834034222)],[23,31,55,63]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨9,287749599695,63255197548,1726497598170,[(23, 1957013935),(15, 261721942135)],[31,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,52735791214,63255197548,316023344497,[(7, 2979930821963)],[39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,52344388427,63255197548,314066330562,[(39, 1957013935),(15, 3267680421658)],[47,63]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,391402787,63255197548,2348416722,[(39, 2059178422649),(23, 1438747998475)],[55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,0,63255197548,0,[(55, 2348416722),(47, 314066330562),(31, 1726497598170)],[63]⟩])))))).toArray,[0,1,2,3,5,7,11,15,23,31,39,47,55]⟩
def initial : Sparse.Cells := [(13, 22, 6101644382295),(12, 6, 5867326960055),(11, 8, 922399126445),(10, 3, -853580970047),(9, 8, -17026683634393),(8, 3, -3772871333270),(7, 5, -14568293053603),(6, 2, -4700009043271),(5, 3, -9793373435936),(4, 1, -4014551080777),(3, 2, -4702357459993),(2, 1, -852119602004),(1, 1, -4015333886351),(0, 1, -6197604882872)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [43,93]
def hB000P00000_2 : List Nat := [127]
def batchB000 : List Choice := [⟨0,129,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨1,53,[51]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,12,[]⟩,⟨7,4,[]⟩,⟨11,3,[]⟩,⟨15,3,[2]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩]
def batchB012 : List Choice := [⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB012))⟩
end NOTTKernel.R00303

namespace NOTTKernel.R00303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00303

namespace NOTTKernel.R00303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00303

namespace NOTTKernel.R00303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00303

namespace NOTTKernel.R00303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 14, 360405338963279420004179638482405974307700819574353775262470373605468613177264000539071785624972876912597854853970877501453022832394948655878077592411847718196310773252712507571980166001505726577877122579418422290003450984892457509950759558534578148529424636337602732495551078721910253545471968439007276460402386303745445431199623536629178552635988341928700720497108830806856769139343180274916783645812104638016262005508176436506875480919626264190989)] 11 50644550075440880645638357543553024)]
theorem rootB000 : Sparse.beginGate view 0 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 14, 360405338963279420004179638482405974307700819574353775262470373605468613177264000539071785624972876912597854853970877501453022832394948655878077592411847718196310773252712507571980166001505726577877122579418422290003450984892457509950759558534578148529424636337602732495551078721910253545471968439007276460402386303745445431199623536629178552635988341928700720497108830806856769139343180274916783645812104638016262005508176436506875480919626264190989)] 8 5895801595812765956581379)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 129 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 33 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00303

namespace NOTTKernel.R00303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 0 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00303

namespace NOTTKernel.R00303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00303

namespace NOTTKernel.R00303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00303

namespace NOTTKernel.R00303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB012))
end NOTTKernel.R00303

namespace NOTTKernel.R00303
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,7,7],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00303
