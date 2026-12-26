import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,31,55],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002986442087,[],[[469631292688700000,0,3,4],[435766277111500000,0,4,5],[41038979611700000,0,6,7],[26781725294000000000,25,7,20,173],[3733052610000000,1,0],[3733052610000000,1,1],[3733052610000000,1,2],[3733052610000000,1,3],[3733052610000000,1,4],[3733052610000000,1,5],[3733052610000000,1,6],[3733052610000000,1,7]]⟩
def wire : List Int := (([8,1,-7808997801889,20,0,0,0,538620947968,0,0,1,1,1,538247642707,0,1,0,373305261,2,1,1,538247642707,0,1,0,373305261,3,2,1,537874337446,0,2,2,746610522,1,746610522,5,2,1,537874337446,0,1,1,746610522,7,3,1,537501032185] ++ [0,2,5,1119915783,3,1119915783,11,3,1,537501032185,0,1,3,1119915783,15,4,1,537127726924,0,2,11,1493221044,7,1493221044,21,3,1,537501032185,0,1,5,4697432842670,23,4,1,537127726924,0,2,21,1493221044,7,4697806147931,31,5,1,536754421663,0,2]) ++ ([23,1866526305,15,1866526305,39,4,1,537127726924,0,1,7,4359155992159,47,5,1,536754421663,0,2,39,1866526305,15,4359529297420,55,5,1,536754421663,0,2,39,4698179453192,23,1866526305,63,6,1,536381116402,0,3,55,2239831566,47,2239831566,31,2239831566,95,6,1,536381116402] ++ [0,1,31,2239831566,127,7,1,536007811141,0,2,95,2613136827,63,2613136827,183,6,1,746610522,0,1,55,3626436662963,191,7,1,373305261,0,2,183,2613136827,63,4162444474104,255,8,1,0,0,2,191,2986442088,127,4288062489128]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,183,191,255],20,255,-7808997801889,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,538620947968,0,4173270326673,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,183,191,255]⟩] [⟨1,538247642707,0,4172897021412,[(0, 373305261)],[1,3,5,7,11,15,21,23,31,39,47,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,538247642707,0,4172897021412,[(0, 373305261)],[2,3,7,11,15,23,31,39,47,55,63,95,127,183,191,255]⟩] [⟨3,537874337446,0,4172150410890,[(2, 746610522),(1, 746610522)],[3,7,11,15,23,31,39,47,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,537874337446,0,4172150410890,[(1, 746610522)],[5,7,15,21,23,31,39,47,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,537501032185,0,4171030495107,[(5, 1119915783),(3, 1119915783)],[7,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,537501032185,0,4171030495107,[(3, 1119915783)],[11,15,31,47,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,537127726924,0,4169537274063,[(11, 1493221044),(7, 1493221044)],[15,31,47,63,95,127,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,537501032185,0,3635395989227,[(5, 4697432842670)],[21,23,31,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,537127726924,0,3633902768183,[(21, 1493221044),(7, 4697806147931)],[23,31,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,536754421663,0,4167670747758,[(23, 1866526305),(15, 1866526305)],[31,63,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,537127726924,0,4169537274063,[(7, 4359155992159)],[39,47,55,63,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,536754421663,0,4167670747758,[(39, 1866526305),(15, 4359529297420)],[47,63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,536754421663,0,3632036241878,[(39, 4698179453192),(23, 1866526305)],[55,63,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,536381116402,0,4165430916192,[(55, 2239831566),(47, 2239831566),(31, 2239831566)],[63,127,191,255]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,536381116402,0,4290675625955,[(31, 2239831566)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,536007811141,0,4288062489128,[(95, 2613136827),(63, 2613136827)],[127,255]⟩] (List.replicate 55 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,746610522,0,5599578915,[(55, 3626436662963)],[183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,373305261,0,2986442088,[(183, 2613136827),(63, 4162444474104)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(191, 2986442088),(127, 4288062489128)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,183,191]⟩
def initial : Sparse.Cells := [(19, 64, 31616971332341),(18, 31, 28991338501992),(17, 7, 16708447881477),(16, 33, -138973009015603),(15, 9, -51425173815124),(14, 24, -87634068715770),(13, 7, -8676608759264),(12, 8, -27565883614872),(11, 3, -10342805934492),(10, 9, -51445332299218),(9, 4, -12435807289568),(8, 1, -3110445043436),(7, 5, -39026323746395),(6, 2, -15613515940646),(5, 3, -23420273910969),(4, 1, -7807877886106),(3, 2, -15615755772212),(2, 1, -7808624496628),(1, 1, -7808624496628),(0, 1, -7808997801889)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,52,[]⟩]
def batchB001 : List Choice := [⟨2,47,[]⟩,⟨3,26,[]⟩,⟨5,15,[]⟩]
def batchB004 : List Choice := [⟨7,10,[]⟩,⟨11,13,[]⟩,⟨15,8,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R06962

namespace NOTTKernel.R06962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06962

namespace NOTTKernel.R06962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06962

namespace NOTTKernel.R06962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06962

namespace NOTTKernel.R06962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06962

namespace NOTTKernel.R06962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06962

namespace NOTTKernel.R06962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06962

namespace NOTTKernel.R06962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R06962

namespace NOTTKernel.R06962
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,31,55],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06962
