import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,13,45],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015207478601,[],[[264931275954800000,4,1,2],[132465637977400000,2,4,5],[1026030860678000,12,1,3],[183767181011300000000,25,6,20,157],[21724969430000000,1,0],[21724969430000000,1,1],[21724969430000000,1,2],[21724969430000000,1,3],[21724969430000000,1,4],[21724969430000000,1,5],[21724969430000000,1,6]]⟩
def wire : List Int := (([7,4,-24741654343788,18,0,0,0,3883421067721,0,0,1,1,1,4074118539674,0,1,0,-190697471953,2,1,1,13034981657,0,1,0,3870386086064,3,2,1,203732453610,0,2,2,-381394943906,1,7740772172128,5,2,1,6528388833384,0,1,1,-4908540587420,7,3,1,2658002747320] ++ [0,2,5,11611158258192,3,-7362810881130,9,2,1,5097976903409,0,1,1,-2047716727470,11,3,1,1227590817345,0,2,9,11611158258192,3,-3071575091205,13,3,1,7552247197119,0,2,9,-7362810881130,5,-3071575091205,15,4,1,3681861111055,0,3,13,15481544344256,11,-9817081174840,7,-4095433454940,23,4]) ++ ([1,6517490829,0,1,7,10605941025964,31,5,1,1030375854564,0,2,23,-5119291818675,15,13257426282455,45,4,1,10199387459724,0,1,13,-10588561050420,47,5,1,6329001373660,0,2,45,19351930430320,15,-13235701313025,63,6,1,3677516117169,0,2,47,15908911538946,31,-15882841575630,109,5,1,6521871342555] ++ [0,1,45,18387580585845,111,6,1,2651485256491,0,2,109,23222316516384,47,22065096703014,127,7,1,0,0,2,111,18560396795437,63,25742612820183]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,109,111,127],18,127,-24741654343788,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3883421067721,0,11472600712870,[],[0,1,2,3,5,7,9,11,13,15,23,31,45,47,63,109,111,127]⟩] [⟨1,4074118539674,0,15724381742840,[(0, -190697471953)],[1,3,5,7,9,11,13,15,23,31,45,47,63,109,111,127]⟩]) (HAppend.hAppend [⟨2,13034981657,0,7602214626806,[(0, 3870386086064)],[2,3,7,11,15,23,31,47,63,111,127]⟩] [⟨3,203732453610,0,7983609570712,[(2, -381394943906),(1, 7740772172128)],[3,7,11,15,23,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6528388833384,0,26957578710034,[(1, -4908540587420)],[5,7,13,15,23,31,45,47,63,109,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2658002747320,0,15346420451842,[(5, 11611158258192),(3, -7362810881130)],[7,15,23,31,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,5097976903409,0,24911274610360,[(1, -2047716727470)],[9,11,13,15,31,45,47,63,109,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1227590817345,0,13300116352168,[(9, 11611158258192),(3, -3071575091205)],[11,15,31,47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,7552247197119,0,38598741871264,[(9, -7362810881130),(5, -3071575091205)],[13,15,31,45,47,63,109,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3681861111055,0,23117197527008,[(13, 15481544344256),(11, -9817081174840),(7, -4095433454940)],[15,31,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6517490829,0,4740479425878,[(7, 10605941025964)],[23,31,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,1030375854564,0,9859771244553,[(23, -5119291818675),(15, 13257426282455)],[31,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨12,10199387459724,0,59977423928771,[(13, -10588561050420)],[45,47,63,109,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,6329001373660,0,40625493498451,[(45, 19351930430320),(15, -13235701313025)],[47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,3677516117169,0,25742612820183,[(47, 15908911538946),(31, -15882841575630)],[63,127]⟩]) (HAppend.hAppend (List.replicate 45 (default : Site)) [⟨15,6521871342555,0,41782713311821,[(45, 18387580585845)],[109,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,2651485256491,0,18560396795437,[(109, 23222316516384),(47, 22065096703014)],[111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,0,0,0,[(111, 18560396795437),(63, 25742612820183)],[127]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,45,47,63,109,111]⟩
def initial : Sparse.Cells := [(17, 33, 74869990290452),(16, 12, -149561630632735),(15, 2, -51657307847857),(14, 21, -538888009845900),(13, 10, -364999922847786),(12, 2, -88432469019547),(11, 11, -158265945055644),(10, 3, -39581775674580),(9, 8, -209385704184679),(8, 2, -67255346918707),(7, 3, -59956303312672),(6, 1, -26980068543211),(5, 3, -71399598752472),(4, 1, -29840892403161),(3, 2, -38444242845243),(2, 1, -20871268257724),(1, 1, -24932351815741),(0, 1, -24741654343788)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,26,[]⟩,⟨2,55,[]⟩]
def batchB002 : List Choice := [⟨3,23,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R01253

namespace NOTTKernel.R01253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01253

namespace NOTTKernel.R01253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01253

namespace NOTTKernel.R01253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01253

namespace NOTTKernel.R01253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01253

namespace NOTTKernel.R01253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01253

namespace NOTTKernel.R01253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R01253

namespace NOTTKernel.R01253
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,13,45],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01253
