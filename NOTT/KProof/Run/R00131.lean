import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00131
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,0,7,7,8],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10019305731004,[],[[129962359889400000,4,1,2],[43501882005530000,7,2,3],[24394419243630000000,1,6],[1913504237762000000000,5,3,6],[27579615720000000,1,0],[27579615720000000,1,1],[27579615720000000,1,2],[27579615720000000,1,3],[27579615720000000,1,4],[27579615720000000,1,5]]⟩
def wire : List Int := (([7,3,-17613323638335,27,0,0,0,5545345806802,0,0,1,1,1,5637200443230,0,1,0,-91854636428,2,1,1,4148351648337,0,1,0,1396994158465,3,2,1,4240206284765,0,2,2,-183709272856,1,2793988316930,5,2,1,1408026004753,0,1,1,8458348876954,7,3,1,11031846288] ++ ([0,2,5,4190982475395,3,12687523315431,8,1,1,6065767570259,0,1,0,-520421763457,9,2,1,6157622206687,0,2,8,-183709272856,1,-1040843526914,10,2,1,4668773411794,0,2,8,2793988316930,2,-1040843526914,11,3,1,4760628048222,0,3,10,-275563909284,9,4190982475395,3,-1561265290371,13,3] ++ [1,1928447768210,0,2,9,12687523315431,5,-1561265290371,15,4,1,531453609745,0,3,13,5587976633860,11,16916697753908,7,-2081687053828,23,4,1,8273884716,0,1,7,11031846288,31,5,1,528695648173,0,2,23,-2602108817285,15,13789807860,39,4,1,8273884716,0,1,7,11031846288,47,5])) ++ ([1,528695648173,0,2,39,-2602108817285,15,13789807860,55,5,1,5515923144,0,2,39,13789807860,23,13789807860,63,6,1,525937686601,0,3,55,-3122530580742,47,16547769432,31,16547769432,72,2,1,5539829883658,0,1,8,1051875373202,73,3,1,5631684520086,0,2,72,-275563909284,9,1577813059803] ++ ([74,3,1,4142835725193,0,2,72,4190982475395,10,1577813059803,75,4,1,4234690361621,0,3,74,-367418545712,73,5587976633860,11,2103750746404,77,4,1,1402510081609,0,2,73,16916697753908,13,2103750746404,79,5,1,5515923144,0,3,77,6984970792325,75,21145872192385,15,2629688433005,95,6,1,2757961572] ++ [0,2,79,16547769432,31,3155626119606,111,6,1,2757961572,0,2,79,16547769432,47,3155626119606,127,7,1,0,0,3,111,19305731004,95,19305731004,63,3681563806207])))
def view : Image := ⟨[0,1,2,3,5,7,8,9,10,11,13,15,23,31,39,47,55,63,72,73,74,75,77,79,95,111,127],27,127,-17613323638335,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5545345806802,0,13141331595534,[],[0,1,2,3,5,7,8,9,10,11,13,15,23,31,39,47,55,63,72,73,74,75,77,79,95,111,127]⟩] [⟨1,5637200443230,0,13233186231962,[(0, -91854636428)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,4148351648337,0,13087668922188,[(0, 1396994158465)],[2,3,7,10,11,15,23,31,39,47,55,63,74,75,79,95,111,127]⟩] (HAppend.hAppend [⟨3,4240206284765,0,13271378195044,[(2, -183709272856),(1, 2793988316930)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1408026004753,0,4774837355008,[(1, 8458348876954)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,11031846288,0,583854879613,[(5, 4190982475395),(3, 12687523315431)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩] (HAppend.hAppend [⟨6,6065767570259,0,20757332609876,[(0, -520421763457)],[8,9,10,11,13,15,31,47,63,72,73,74,75,77,79,95,111,127]⟩] [⟨7,6157622206687,0,20941041882732,[(8, -183709272856),(1, -1040843526914)],[9,11,13,15,31,47,63,73,75,77,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,4668773411794,0,19306675778065,[(8, 2793988316930),(2, -1040843526914)],[10,11,15,31,47,63,74,75,79,95,111,127]⟩] [⟨9,4760628048222,0,19582239687349,[(10, -275563909284),(9, 4190982475395),(3, -1561265290371)],[11,15,31,47,63,75,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨10,1928447768210,0,8253518567301,[(9, 12687523315431),(5, -1561265290371)],[13,15,31,47,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,531453609745,0,2665541933441,[(13, 5587976633860),(11, 16916697753908),(7, -2081687053828)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,8273884716,0,572823033325,[(7, 11031846288)],[23,31,55,63,95,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,528695648173,0,3174931850610,[(23, -2602108817285),(15, 13789807860)],[31,63,95,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,8273884716,0,572823033325,[(7, 11031846288)],[39,47,55,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,528695648173,0,3174931850610,[(39, -2602108817285),(15, 13789807860)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5515923144,0,559033225465,[(39, 13789807860),(23, 13789807860)],[55,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,525937686601,0,3681563806207,[(55, -3122530580742),(47, 16547769432),(31, 16547769432)],[63,127]⟩] (List.replicate 8 (default : Site)))) (HAppend.hAppend [⟨18,5539829883658,0,23661958137385,[(8, 1051875373202)],[72,73,74,75,77,79,95,111,127]⟩] (HAppend.hAppend [⟨19,5631684520086,0,23937522046669,[(72, -275563909284),(9, 1577813059803)],[73,75,77,79,95,111,127]⟩] [⟨20,4142835725193,0,20814307147109,[(72, 4190982475395),(10, 1577813059803)],[74,75,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,4234690361621,0,21181725692821,[(74, -367418545712),(73, 5587976633860),(11, 2103750746404)],[75,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨22,1402510081609,0,7020824292761,[(73, 16916697753908),(13, 2103750746404)],[77,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨23,5515923144,0,35853500436,[(77, 6984970792325),(75, 21145872192385),(15, 2629688433005)],[79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨24,2757961572,0,19305731004,[(79, 16547769432),(31, 3155626119606)],[95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨25,2757961572,0,19305731004,[(79, 16547769432),(47, 3155626119606)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(111, 19305731004),(95, 19305731004),(63, 3681563806207)],[127]⟩]))))))).toArray,[1,2,3,5,7,8,9,10,11,13,15,23,31,39,47,55,63,72,73,74,75,77,79,95,111]⟩
def initial : Sparse.Cells := [(26, 126, 306944419463038),(25, 45, 142704851785068),(24, 45, 142704851785068),(23, 30, 131206636128060),(22, 6, -16700463327300),(21, 12, -161576625804010),(20, 3, -42332191525235),(19, 3, -51265284294593),(18, 1, -17081870028590),(17, 36, -112739096920910),(16, 6, -21835128079334),(15, 15, -36332609220042),(14, 3, -10958933463247),(13, 15, -36332609220042),(12, 3, -10958933463247),(11, 12, -17732826999260),(10, 3, -22496524533643),(9, 6, -96263328727050),(8, 2, -32596930091646),(7, 2, -37063476476325),(6, 1, -18133745401792),(5, 3, -10992029002111),(4, 1, -9246829397809),(3, 2, -31311228710559),(2, 1, -16216329479870),(1, 1, -17705178274763),(0, 1, -17613323638335)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,36,[]⟩,⟨2,27,[]⟩,⟨3,26,[]⟩]
def batchB003 : List Choice := [⟨5,52,[]⟩,⟨7,21,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩]
def batchB017 : List Choice := [⟨72,0,[]⟩,⟨73,0,[]⟩,⟨74,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB017))⟩
end NOTTKernel.R00131

namespace NOTTKernel.R00131
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00131

namespace NOTTKernel.R00131
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00131

namespace NOTTKernel.R00131
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00131

namespace NOTTKernel.R00131
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00131

namespace NOTTKernel.R00131
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00131

namespace NOTTKernel.R00131
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00131

namespace NOTTKernel.R00131
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB017))
end NOTTKernel.R00131

namespace NOTTKernel.R00131
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,0,7,7,8],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00131
