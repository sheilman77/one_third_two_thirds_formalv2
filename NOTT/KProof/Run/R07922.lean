import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006815859617,[],[[68329417831700000,2,5,6],[40244885241480000,7,6,7],[230446155960950000000,25,7,20,173],[8519824520000000,1,0],[8519824520000000,1,1],[8519824520000000,1,2],[8519824520000000,1,3],[8519824520000000,1,4],[8519824520000000,1,5],[8519824520000000,1,6],[8519824520000000,1,7]]⟩
def wire : List Int := (([8,1,-35981462706385,19,0,0,0,4615738978834,0,0,1,1,1,4614886996382,0,1,0,851982452,2,1,1,4614886996382,0,1,0,851982452,3,2,1,4614035013930,0,2,2,1703964904,1,1703964904,5,2,1,4614035013930,0,1,1,1703964904,7,3,1,5613469654155] ++ [0,2,5,-2998303920675,3,-2998303920675,15,4,1,5612617671703,0,1,7,3407929808,31,5,1,5611765689251,0,1,15,4259912260,47,5,1,4245177332617,0,1,15,6837201695430,63,6,1,4244325350165,0,2,47,5111894712,31,8204642034516,95,6,1,1952726916609,0,1,31,21954232635852]) ++ ([127,7,1,585286577523,0,2,95,9572082373602,63,25613271408494,135,4,1,5028183076632,0,1,7,2341146310092,143,5,1,5027331094180,0,2,135,4259912260,15,2926432887615,159,6,1,5026479111728,0,2,143,5111894712,31,3511719465138,175,6,1,3659890755094,0,2,143,8204642034516,47,3511719465138] ++ [191,7,1,3659038772642,0,3,175,5963877164,159,9572082373602,63,4097006042661,223,7,1,1367440339086,0,2,159,25613271408494,95,4097006042661,255,8,1,0,0,3,223,10939522712688,191,29272310181136,127,4682292620184]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,135,143,159,175,191,223,255],19,255,-35981462706385,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4615738978834,0,33220527498387,[],[0,1,2,3,5,7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩] [⟨1,4614886996382,0,33219675515935,[(0, 851982452)],[1,3,5,7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend [⟨2,4614886996382,0,33219675515935,[(0, 851982452)],[2,3,7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩] [⟨3,4614035013930,0,33217971551031,[(2, 1703964904),(1, 1703964904)],[3,7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4614035013930,0,33217971551031,[(1, 1703964904)],[5,7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5613469654155,0,36216275471706,[(5, -2998303920675),(3, -2998303920675)],[7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5612617671703,0,36212867541898,[(7, 3407929808)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5611765689251,0,36208607629638,[(15, 4259912260)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,4245177332617,0,30300675923390,[(15, 6837201695430)],[47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,4244325350165,0,30295564028678,[(47, 5111894712),(31, 8204642034516)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,1952726916609,0,14254374993786,[(31, 21954232635852)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,585286577523,0,4682292620184,[(95, 9572082373602),(63, 25613271408494)],[127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,5028183076632,0,36562165928154,[(7, 2341146310092)],[135,143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,5027331094180,0,36557906015894,[(135, 4259912260),(15, 2926432887615)],[143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5026479111728,0,36552794121182,[(143, 5111894712),(31, 3511719465138)],[159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,3659890755094,0,29278274058300,[(143, 8204642034516),(47, 3511719465138)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,3659038772642,0,29272310181136,[(175, 5963877164),(159, 9572082373602),(63, 4097006042661)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,1367440339086,0,10939522712688,[(159, 25613271408494),(95, 4097006042661)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(223, 10939522712688),(191, 29272310181136),(127, 4682292620184)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,135,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(18, 45, 29025979446258),(17, 12, -132615791509044),(16, 24, -656969354603670),(15, 9, -254684315519787),(14, 9, -324380321708121),(13, 6, -218037522958899),(12, 3, -109908193108836),(11, 9, -57339224922204),(10, 3, -51045930605352),(9, 6, -188689169888622),(8, 3, -96409803163398),(7, 3, -116908628512908),(6, 3, -116921408249688),(5, 3, -116931632039112),(4, 1, -35978906759029),(3, 2, -71957813518058),(2, 1, -35980610723933),(1, 1, -35980610723933),(0, 1, -35981462706385)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,3,[2]⟩,⟨127,2,[1]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07922

namespace NOTTKernel.R07922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07922

namespace NOTTKernel.R07922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07922

namespace NOTTKernel.R07922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07922

namespace NOTTKernel.R07922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07922

namespace NOTTKernel.R07922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07922

namespace NOTTKernel.R07922
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07922
