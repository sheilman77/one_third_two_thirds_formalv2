import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01451
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,95],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005287797415,[],[[380047454758700000,0,4,5],[565156673009600000,0,5,6],[5486196969930000000,1,7],[6609746770000000,1,0],[6609746770000000,1,1],[6609746770000000,1,2],[6609746770000000,1,3],[6609746770000000,1,4],[6609746770000000,1,5],[6609746770000000,1,6]]⟩
def wire : List Int := (([8,5,-8314026318104,23,0,0,0,553246519732,0,0,1,1,0,552585545055,0,1,0,660974677,2,1,0,552585545055,0,1,0,660974677,3,2,0,551924570378,0,2,2,1321949354,1,1321949354,5,2,1,551924570378,0,1,1,1321949354,7,3,1,551263595701] ++ [0,2,5,1982924031,3,1982924031,9,2,1,551924570378,0,1,1,1321949354,11,3,1,551263595701,0,2,9,1982924031,3,1982924031,13,3,1,551263595701,0,2,9,1982924031,5,1982924031,15,4,1,550602621024,0,3,13,2643898708,11,2643898708,7,2643898708,23,4]) ++ ([1,550602621024,0,1,7,2643898708,31,5,1,549941646347,0,2,23,3304873385,15,3304873385,39,4,1,550602621024,0,1,7,3803118446295,47,5,1,549941646347,0,2,39,3304873385,15,3803779420972,55,5,1,549941646347,0,2,39,3304873385,23,3304873385,63,6,1,549280671670] ++ ([0,3,55,3965848062,47,3965848062,31,3965848062,75,4,1,550602621024,0,1,11,5654210628804,79,5,1,549941646347,0,2,75,3304873385,15,5654871603481,95,6,1,549280671670,0,2,79,3965848062,31,5655532578158,111,6,1,549280671670,0,2,79,3804440395649,47,3965848062,127,7] ++ [1,548619696993,0,3,111,4626822739,95,4626822739,63,4626822739,223,7,1,660974677,0,1,95,3840337878951,255,8,1,0,0,2,223,5287797416,127,4388957575944])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,223,255],23,255,-8314026318104,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,553246519732,0,4407464866900,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩] [⟨1,552585545055,0,4406803892223,[(0, 660974677)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,552585545055,0,4406803892223,[(0, 660974677)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,551924570378,0,4405481942869,[(2, 1321949354),(1, 1321949354)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,551924570378,0,4405481942869,[(1, 1321949354)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,551263595701,0,4403499018838,[(5, 1982924031),(3, 1982924031)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,551924570378,0,4405481942869,[(1, 1321949354)],[9,11,13,15,31,47,63,75,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,551263595701,0,4403499018838,[(9, 1982924031),(3, 1982924031)],[11,15,31,47,63,75,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,551263595701,0,4403499018838,[(9, 1982924031),(5, 1982924031)],[13,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,550602621024,0,4400855120130,[(13, 2643898708),(11, 2643898708),(7, 2643898708)],[15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,550602621024,0,4400855120130,[(7, 2643898708)],[23,31,55,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,549941646347,0,4397550246745,[(23, 3304873385),(15, 3304873385)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,550602621024,0,4400855120130,[(7, 3803118446295)],[39,47,55,63,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,549941646347,0,4397550246745,[(39, 3304873385),(15, 3803779420972)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,549941646347,0,4397550246745,[(39, 3304873385),(23, 3304873385)],[55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,549280671670,0,4393584398683,[(55, 3965848062),(47, 3965848062),(31, 3965848062)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨16,550602621024,0,3852896397814,[(11, 5654210628804)],[75,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,549941646347,0,3849591524429,[(75, 3304873385),(15, 5654871603481)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,549280671670,0,3845625676367,[(79, 3965848062),(31, 5655532578158)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,549280671670,0,4393584398683,[(79, 3804440395649),(47, 3965848062)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,548619696993,0,4388957575944,[(111, 4626822739),(95, 4626822739),(63, 4626822739)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨21,660974677,0,5287797416,[(95, 3840337878951)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(223, 5287797416),(127, 4388957575944)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(22, 94, 68381385564284),(21, 22, 26218692701520),(20, 72, -273958584148356),(19, 22, -36825534619544),(18, 22, -58268740635402),(17, 11, -29177994646383),(16, 3, -7967549523714),(15, 28, -179197440130618),(14, 6, -38423246544933),(13, 11, -49540008653982),(12, 3, -13520826071241),(11, 11, -91345228677439),(10, 3, -24922249714002),(9, 8, -66459332570672),(8, 2, -16620120940084),(7, 3, -24930181410126),(6, 1, -8312043394073),(5, 3, -24930181410126),(4, 1, -8312043394073),(3, 2, -16624086788146),(2, 1, -8313365343427),(1, 1, -8313365343427),(0, 1, -8314026318104)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,43,[]⟩,⟨7,26,[]⟩]
def batchB002 : List Choice := [⟨9,30,[]⟩,⟨11,16,[]⟩,⟨13,16,[]⟩,⟨15,10,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩]
def batchB008 : List Choice := [⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB008))⟩
end NOTTKernel.R01451

namespace NOTTKernel.R01451
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01451

namespace NOTTKernel.R01451
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01451

namespace NOTTKernel.R01451
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01451

namespace NOTTKernel.R01451
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01451

namespace NOTTKernel.R01451
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01451

namespace NOTTKernel.R01451
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01451

namespace NOTTKernel.R01451
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB008))
end NOTTKernel.R01451

namespace NOTTKernel.R01451
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,95],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01451
