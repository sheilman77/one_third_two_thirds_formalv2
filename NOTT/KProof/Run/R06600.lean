import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,63,15],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005478048104,[],[[29467142709000000,4,1,2],[34910679378770000,7,2,3],[27231926971560000,7,6,7],[3491067937877000000,27,8688],[6847560130000000,1,0],[6847560130000000,1,1],[6847560130000000,1,2],[6847560130000000,1,3],[6847560130000000,1,4],[6847560130000000,1,5],[6847560130000000,1,6],[6847560130000000,1,7]]⟩
def wire : List Int := (([8,6,-27610379928797,18,0,0,0,3517998065870,-20946407627262,0,1,1,0,4406470325710,-20946407627262,1,0,-888472259840,2,1,1,3201189802875,0,1,0,316808262995,3,2,1,4089662062715,0,2,2,-1776944519680,1,633616525990,5,2,1,320232043059,-20946407627262,1,1,8172476565302,7,3,1,3423780064] ++ [0,2,5,950424788985,3,12258714847953,9,2,1,7896853507574,-20946407627262,1,1,-6980766363728,11,3,1,7580045244579,0,2,9,950424788985,3,-10471149545592,13,3,1,3810615224923,-20946407627262,2,9,12258714847953,5,-10471149545592,15,4,1,4170656506807,0,3,13,-1440165127536,11,13637554951088,7,-16668930906972,23,4]) ++ ([1,2739024051,0,1,7,2739024052,31,5,1,4169971750794,0,2,23,-20836163633715,15,3423780065,63,6,1,4169286994781,0,1,31,4108536078,127,7,1,768559996734,0,1,63,23805088986329,143,5,1,3402096510073,0,1,15,3842799983670,159,6,1,3401411754060,0,2,143,4108536078] ++ [31,4611359980404,191,7,1,3400726998047,0,2,159,4793292091,63,5379919977138,255,8,1,0,0,2,191,27205815984376,127,6148479973872]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,127,143,159,191,255],18,255,-27610379928797,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3517998065870,-20946407627262,17358681981063,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,127,143,159,191,255]⟩] [⟨1,4406470325710,-20946407627262,18247154240903,[(0, -888472259840)],[1,3,5,7,9,11,13,15,23,31,63,127,143,159,191,255]⟩]) (HAppend.hAppend [⟨2,3201189802875,0,19606023214889,[(0, 316808262995)],[2,3,7,11,15,23,31,63,127,143,159,191,255]⟩] [⟨3,4089662062715,0,21382967734569,[(2, -1776944519680),(1, 633616525990)],[3,7,11,15,23,31,63,127,143,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,320232043059,-20946407627262,10074677675601,[(1, 8172476565302)],[5,7,13,15,23,31,63,127,143,159,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3423780064,0,9124252886616,[(5, 950424788985),(3, 12258714847953)],[7,15,23,31,63,127,143,159,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,7896853507574,-20946407627262,40779650996761,[(1, -6980766363728)],[9,11,13,15,31,63,127,143,159,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,7580045244579,0,43598656227432,[(9, 950424788985),(3, -10471149545592)],[11,15,31,63,127,143,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3810615224923,-20946407627262,28520936148808,[(9, 12258714847953),(5, -10471149545592)],[13,15,31,63,127,143,159,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4170656506807,0,29961101276344,[(13, -1440165127536),(11, 13637554951088),(7, -16668930906972)],[15,31,63,127,143,159,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2739024051,0,9121513862564,[(7, 2739024052)],[23,31,63,127,159,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,4169971750794,0,29957677496279,[(23, -20836163633715),(15, 3423780065)],[31,63,127,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,4169286994781,0,29953568960201,[(31, 4108536078)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,768559996734,0,6148479973872,[(63, 23805088986329)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,3402096510073,0,27214717812545,[(15, 3842799983670)],[143,159,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,3401411754060,0,27210609276467,[(143, 4108536078),(31, 4611359980404)],[159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,3400726998047,0,27205815984376,[(159, 4793292091),(63, 5379919977138)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,0,0,0,[(191, 27205815984376),(127, 6148479973872)],[255]⟩])))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,127,143,159,191]⟩
def initial : Sparse.Cells := [(17, 41, 22945457661440),(16, 30, -778301913068538),(15, 19, -493155738003272),(14, 8, -199452004815969),(13, 11, -82560388513894),(12, 11, -344416367363513),(11, 11, -344461561260371),(10, 3, -51786055914417),(9, 8, -230194404685329),(8, 2, -95911244127863),(7, 3, -112407244702693),(6, 1, -56426026179627),(5, 3, -51794272986573),(4, 1, -41272783250597),(3, 2, -56935751848129),(2, 1, -27293571665802),(1, 1, -49445259815899),(0, 1, -48556787556059)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,13,[]⟩,⟨3,8,[]⟩,⟨5,32,[31]⟩,⟨7,4,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,1,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06600

namespace NOTTKernel.R06600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06600

namespace NOTTKernel.R06600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06600

namespace NOTTKernel.R06600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06600

namespace NOTTKernel.R06600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06600

namespace NOTTKernel.R06600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06600

namespace NOTTKernel.R06600
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,63,15],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06600
