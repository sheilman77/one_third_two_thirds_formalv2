import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10352
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,23,47,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011731603779,[],[[33475668374540000,7,3,4],[165243316254600000,2,6,7],[16737834187270000000,32,8,200,1849,9245,3],[13035115310000000,1,0],[13035115310000000,1,1],[13035115310000000,1,2],[13035115310000000,1,3],[13035115310000000,1,4],[13035115310000000,1,5],[13035115310000000,1,6],[13035115310000000,1,7],[13035115310000000,1,8]]⟩
def wire : List Int := (([9,7,-27711047127439,19,0,0,0,3359298441232,0,0,1,1,0,3357994929701,0,1,0,1303511531,2,1,0,3357994929701,0,1,0,1303511531,3,2,1,3356691418170,0,2,2,2607023062,1,2607023062,5,2,1,3356691418170,0,1,1,2607023062,7,3,1,4187425644089] ++ [0,2,5,-2492202677757,3,-2492202677757,15,4,1,6517557655,0,1,7,16723632345736,23,4,1,7533688970012,0,1,7,-13385053303692,31,5,1,3352780883578,0,2,23,20904540432170,15,-16731316629615,47,5,1,5214046124,0,1,15,6517557655,63,6,1,3351477372047,0,2,47,-20077579955538]) ++ ([31,7821069186,87,5,1,4227519133389,0,1,23,16530849183115,95,6,1,46611046955,0,2,87,25085448518604,31,19837019019738,127,7,1,45307535424,0,2,95,9124580717,63,23143188856361,175,6,1,3308776859685,0,1,47,-19821376881366,191,7,1,6655040185608,0,2,175,-23423843281461,63,-23124939694927] ++ [255,8,1,3348870348985,0,2,191,26449358692984,127,-26428502508488,447,8,1,3306169836623,0,1,191,26790962791880,511,9,1,0,0,2,447,29755528529607,255,30139833140865]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,87,95,127,175,191,255,447,511],19,511,-27711047127439,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3359298441232,0,21018797293427,[],[0,1,2,3,5,7,15,23,31,47,63,87,95,127,175,191,255,447,511]⟩] [⟨1,3357994929701,0,21017493781896,[(0, 1303511531)],[1,3,5,7,15,23,31,47,63,87,95,127,175,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,3357994929701,0,21017493781896,[(0, 1303511531)],[2,3,7,15,23,31,47,63,87,95,127,175,191,255,447,511]⟩] [⟨3,3356691418170,0,21014886758834,[(2, 2607023062),(1, 2607023062)],[3,7,15,23,31,47,63,87,95,127,175,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3356691418170,0,21014886758834,[(1, 2607023062)],[5,7,15,23,31,47,63,87,95,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4187425644089,0,23507089436591,[(5, -2492202677757),(3, -2492202677757)],[7,15,23,31,47,63,87,95,127,175,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6517557655,0,6783457090855,[(7, 16723632345736)],[15,31,47,63,95,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,7533688970012,0,44462014665002,[(7, -13385053303692)],[23,31,63,87,95,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,3352780883578,0,23557474232832,[(23, 20904540432170),(15, -16731316629615)],[31,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,5214046124,0,6776939533200,[(15, 6517557655)],[47,63,127,175,191,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,3351477372047,0,26854519488738,[(47, -20077579955538),(31, 7821069186)],[63,127,191,255,447,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨11,4227519133389,0,28805903731698,[(23, 16530849183115)],[87,95,127,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,46611046955,0,3720455213094,[(87, 25085448518604),(31, 19837019019738)],[95,127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨13,45307535424,0,3711330632377,[(95, 9124580717),(63, 23143188856361)],[127,255,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,3308776859685,0,33122648040026,[(47, -19821376881366)],[175,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,6655040185608,0,56546491321487,[(175, -23423843281461),(63, -23124939694927)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,3348870348985,0,30139833140865,[(191, 26449358692984),(127, -26428502508488)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨17,3306169836623,0,29755528529607,[(191, 26790962791880)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 29755528529607),(255, 30139833140865)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,87,95,127,175,191,255,447]⟩
def initial : Sparse.Cells := [(18, 42, 52962774973614),(17, 12, -316030140984855),(16, 30, -892268420622765),(15, 12, -637521694487415),(14, 3, -99871698745734),(13, 18, -96425985298374),(12, 9, -45542797589121),(11, 3, -81160630173540),(10, 9, -259254008642955),(9, 3, -40407568101636),(8, 6, -158660627089821),(7, 3, -130753177722885),(6, 3, -40427120774601),(5, 3, -90598017811809),(4, 1, -27707136592846),(3, 2, -55414273185692),(2, 1, -27709743615908),(1, 1, -27709743615908),(0, 1, -27711047127439)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,13,[]⟩,⟨5,13,[]⟩,⟨7,8,[]⟩,⟨15,14,[]⟩,⟨23,0,[]⟩,⟨31,6,[]⟩,⟨47,3,[]⟩,⟨63,2,[]⟩,⟨87,3,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10352

namespace NOTTKernel.R10352
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10352

namespace NOTTKernel.R10352
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10352

namespace NOTTKernel.R10352
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10352

namespace NOTTKernel.R10352
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10352

namespace NOTTKernel.R10352
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10352

namespace NOTTKernel.R10352
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,23,47,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10352
