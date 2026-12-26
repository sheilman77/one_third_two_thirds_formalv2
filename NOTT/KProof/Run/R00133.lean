import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,0,7,7,10],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013632206014,[],[[32817278955500000,0,4,5],[103288132690600000,4,1,2],[43194729417690000,7,2,3],[24089300557630000000,1,6],[1912490344009000000000,5,3,6],[19474580020000000,1,0],[19474580020000000,1,1],[19474580020000000,1,2],[19474580020000000,1,3],[19474580020000000,1,4],[19474580020000000,1,5]]⟩
def wire : List Int := (([7,3,-17564488239051,24,0,0,0,5481903908058,0,0,1,1,1,5555150210655,0,1,0,-73246302597,2,1,1,4371881362552,0,1,0,1110022545506,3,2,1,4445127665149,0,2,2,-146492605194,1,2220045091012,5,2,1,1117812377515,0,1,1,8874675666280,7,3,1,7789832009] ++ [0,2,5,3330067636518,3,13312013499420,8,1,1,5974448703807,0,1,0,-492544795749,9,2,1,6047695006404,0,2,8,-146492605194,1,-985089591498,10,2,1,4864426158301,0,2,8,2220045091012,2,-985089591498,11,3,1,4937672460898,0,3,10,-219738907791,9,3330067636518,3,-1477634387247,13,3]) ++ ([1,1610357173264,0,2,9,13312013499420,5,-1477634387247,15,4,1,500334627758,0,3,13,4440090182024,11,17749351332560,7,-1970179182996,23,4,1,5842374007,0,1,7,7789832008,31,5,1,498387169756,0,2,23,-2462723978745,15,9737290010,39,4,1,5842374007,0,1,7,335962621563,47,5] ++ ([1,498387169756,0,2,39,-2462723978745,15,337910079565,55,5,1,3894916005,0,2,39,9737290010,23,9737290010,63,6,1,496439711754,0,3,55,-2955268774494,47,11684748012,31,11684748012,74,3,1,4367986446547,0,1,10,1489319135262,75,4,1,4441232749144,0,2,74,-292985210388,11,1985758847016] ++ [79,5,1,3894916004,0,2,75,22186689165700,15,2482198558770,95,6,1,1947458002,0,2,79,11684748012,31,2978638270524,111,6,1,1947458002,0,2,79,339857537567,47,2978638270524,127,7,1,0,0,3,111,13632206014,95,13632206014,63,3475077982278])))
def view : Image := ⟨[0,1,2,3,5,7,8,9,10,11,13,15,23,31,39,47,55,63,74,75,79,95,111,127],24,127,-17564488239051,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5481903908058,0,12668833330001,[],[0,1,2,3,5,7,8,9,10,11,13,15,23,31,39,47,55,63,74,75,79,95,111,127]⟩] [⟨1,5555150210655,0,12742079632598,[(0, -73246302597)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,4371881362552,0,13702857224026,[(0, 1110022545506)],[2,3,7,10,11,15,23,31,39,47,55,63,74,75,79,95,111,127]⟩] [⟨3,4445127665149,0,13849349829220,[(2, -146492605194),(1, 2220045091012)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1117812377515,0,3867403966318,[(1, 8874675666280)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,7789832009,0,537336329800,[(5, 3330067636518),(3, 13312013499420)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩] [⟨6,5974448703807,0,20113126589046,[(0, -492544795749)],[8,9,10,11,13,15,31,47,63,74,75,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6047695006404,0,20259619194240,[(8, -146492605194),(1, -985089591498)],[9,11,13,15,31,47,63,75,79,95,111,127]⟩] [⟨8,4864426158301,0,20037127937565,[(8, 2220045091012),(2, -985089591498)],[10,11,15,31,47,63,74,75,79,95,111,127]⟩]) (HAppend.hAppend [⟨9,4937672460898,0,20256866845356,[(10, -219738907791),(9, 3330067636518),(3, -1477634387247)],[11,15,31,47,63,75,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,1610357173264,0,6947605694820,[(9, 13312013499420),(5, -1477634387247)],[13,15,31,47,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,500334627758,0,2507515512796,[(13, 4440090182024),(11, 17749351332560),(7, -1970179182996)],[15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,5842374007,0,529546497793,[(7, 7789832008)],[23,31,55,63,95,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,498387169756,0,2992270476538,[(23, -2462723978745),(15, 9737290010)],[31,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,5842374007,0,529546497793,[(7, 335962621563)],[39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,498387169756,0,2992270476538,[(39, -2462723978745),(15, 337910079565)],[47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3894916005,0,519809207784,[(39, 9737290010),(23, 9737290010)],[55,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,496439711754,0,3475077982278,[(55, -2955268774494),(47, 11684748012),(31, 11684748012)],[63,127]⟩] (List.replicate 10 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,4367986446547,0,21919020909338,[(10, 1489319135262)],[74,75,79,95,111,127]⟩] [⟨19,4441232749144,0,22212006119726,[(74, -292985210388),(11, 1985758847016)],[75,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,3894916004,0,25316954026,[(75, 22186689165700),(15, 2482198558770)],[79,95,111,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨21,1947458002,0,13632206014,[(79, 11684748012),(31, 2978638270524)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨22,1947458002,0,13632206014,[(79, 339857537567),(47, 2978638270524)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(111, 13632206014),(95, 13632206014),(63, 3475077982278)],[127]⟩]))))))).toArray,[1,2,3,5,7,8,9,10,11,13,15,23,31,39,47,55,63,74,75,79,95,111]⟩
def initial : Sparse.Cells := [(23, 106, 203626567131915),(22, 35, 95336293164032),(21, 35, 83850245529607),(20, 20, 73233482563225),(19, 8, -117825474365373),(18, 2, -30297904958307),(17, 36, -101617033344712),(16, 6, -20565542877997),(15, 15, -29373914208393),(14, 3, -9819724124696),(13, 15, -34296506051718),(12, 3, -10804242493361),(11, 12, -16220939102242),(10, 3, -20443016036915),(9, 6, -98856152068386),(8, 2, -33276543228831),(7, 2, -36826349773140),(6, 1, -18057033034800),(5, 3, -10827611989385),(4, 1, -8763058875368),(3, 2, -32018647749375),(2, 1, -16454465693545),(1, 1, -17637734541648),(0, 1, -17564488239051)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,47,[]⟩,⟨2,22,[]⟩]
def batchB002 : List Choice := [⟨3,26,[]⟩]
def batchB003 : List Choice := [⟨5,70,[41]⟩]
def batchB004 : List Choice := [⟨7,26,[]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,5,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨74,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R00133

namespace NOTTKernel.R00133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00133

namespace NOTTKernel.R00133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00133

namespace NOTTKernel.R00133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00133

namespace NOTTKernel.R00133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00133

namespace NOTTKernel.R00133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00133

namespace NOTTKernel.R00133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00133

namespace NOTTKernel.R00133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00133

namespace NOTTKernel.R00133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 passB004))
end NOTTKernel.R00133

namespace NOTTKernel.R00133
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,0,7,7,10],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00133
