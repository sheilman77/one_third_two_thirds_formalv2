import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,5,29],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005885089503,[],[[421000991243000000,0,5,6],[282199724026400000,4,1,2],[7098560857300000,3,5,6,5],[144850361936600000000,25,6,20,157],[8407270720000000,1,0],[8407270720000000,1,1],[8407270720000000,1,2],[8407270720000000,1,3],[8407270720000000,1,4],[8407270720000000,1,5],[8407270720000000,1,6]]⟩
def wire : List Int := (([7,4,-23049109250087,26,0,0,0,3108333727325,0,0,1,1,1,3312934399345,0,1,0,-204600672020,2,1,1,80054360898,0,1,0,3028279366427,3,2,1,284655032918,0,2,2,-409201344040,1,6056558732854,5,2,1,5935251175044,0,1,1,-5244633551398,7,3,1,2906971808617] ++ ([0,2,5,9084838099281,3,-7866950327097,9,2,1,3312093672273,0,1,1,1681454144,11,3,1,283814305846,0,2,9,9084838099281,3,2522181216,13,3,1,5934410447972,0,2,9,-7866950327097,5,2522181216,15,4,1,2906131081545,0,3,13,12113117465708,11,-10489267102796,7,3362908288,21,3] ++ [1,5934410447972,0,1,5,2522181216,23,4,1,2906131081545,0,2,21,12113117465708,7,3362908288,29,4,1,5933569720900,0,2,21,3362908288,13,3362908288,31,5,1,2905290354473,0,3,29,15141396832135,23,4203635360,15,4203635360,37,3,1,5856823177802,0,1,5,235283991726,39,4])) ++ ([1,2828543811375,0,2,37,12113117465708,7,313711988968,45,4,1,5855982450730,0,2,37,3362908288,13,313711988968,47,5,1,2827703084303,0,3,45,15141396832135,39,4203635360,15,392139986210,53,4,1,5855982450730,0,2,37,3362908288,21,313711988968,55,5,1,2827703084303,0,3,53,15141396832135] ++ ([39,4203635360,23,392139986210,61,5,1,5855141723658,0,3,53,4203635360,45,4203635360,29,392139986210,63,6,1,2826862357231,0,4,61,18169676198562,55,5044362432,47,5044362432,31,470567983452,93,5,1,3106707363669,0,1,29,18344321698585,95,6,1,78427997242,0,2,93,18169676198562,31,21171184055816] ++ [125,6,1,3028279366427,0,2,93,470567983452,61,16961174143386,127,7,1,0,0,3,125,21197955564989,95,548995980694,63,19788036500617])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,93,95,125,127],26,127,-23049109250087,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3108333727325,0,12317553950066,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,93,95,125,127]⟩] (HAppend.hAppend [⟨1,3312934399345,0,15755034660533,[(0, -204600672020)],[1,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,93,95,125,127]⟩] [⟨2,80054360898,0,9289274583639,[(0, 3028279366427)],[2,3,7,11,15,23,31,39,47,55,63,95,127]⟩])) (HAppend.hAppend [⟨3,284655032918,0,9698475927679,[(2, -409201344040),(1, 6056558732854)],[3,7,11,15,23,31,39,47,55,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5935251175044,0,29195834586658,[(1, -5244633551398)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63,93,95,125,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2906971808617,0,20110996487377,[(5, 9084838099281),(3, -7866950327097)],[7,15,23,31,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3312093672273,0,18780791845744,[(1, 1681454144)],[9,11,13,15,29,31,45,47,61,63,93,95,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,283814305846,0,9695953746463,[(9, 9084838099281),(3, 2522181216)],[11,15,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5934410447972,0,32298338314967,[(9, -7866950327097),(5, 2522181216)],[13,15,29,31,45,47,61,63,93,95,125,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2906131081545,0,20185220849259,[(13, 12113117465708),(11, -10489267102796),(7, 3362908288)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,5934410447972,0,32298338314967,[(5, 2522181216)],[21,23,29,31,53,55,61,63,93,95,125,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,2906131081545,0,20185220849259,[(21, 12113117465708),(7, 3362908288)],[23,31,55,63,95,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,5933569720900,0,35400001316204,[(21, 3362908288),(13, 3362908288)],[29,31,61,63,93,95,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,2905290354473,0,20258604484069,[(29, 15141396832135),(23, 4203635360),(15, 4203635360)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,5856823177802,0,31910401964117,[(5, 235283991726)],[37,39,45,47,53,55,61,63,125,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,2828543811375,0,19797284498409,[(37, 12113117465708),(7, 313711988968)],[39,47,55,63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,5855982450730,0,34934477695184,[(37, 3362908288),(13, 313711988968)],[45,47,61,63,125,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,2827703084303,0,19793080863049,[(45, 15141396832135),(39, 4203635360),(15, 392139986210)],[47,63,127]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨18,5855982450730,0,34934477695184,[(37, 3362908288),(21, 313711988968)],[53,55,61,63,125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,2827703084303,0,19793080863049,[(53, 15141396832135),(39, 4203635360),(23, 392139986210)],[55,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨20,5855141723658,0,37957712699179,[(53, 4203635360),(45, 4203635360),(29, 392139986210)],[61,63,125,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,2826862357231,0,19788036500617,[(61, 18169676198562),(55, 5044362432),(47, 5044362432),(31, 470567983452)],[63,127]⟩] (HAppend.hAppend (List.replicate 29 (default : Site)) [⟨22,3106707363669,0,18718672179256,[(29, 18344321698585)],[93,95,125,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,78427997242,0,548995980694,[(93, 18169676198562),(31, 21171184055816)],[95,127]⟩] (List.replicate 29 (default : Site)))) (HAppend.hAppend [⟨24,3028279366427,0,21197955564989,[(93, 470567983452),(61, 16961174143386)],[125,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,0,0,0,[(125, 21197955564989),(95, 548995980694),(63, 19788036500617)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,37,39,45,47,53,55,61,63,93,95,125]⟩
def initial : Sparse.Cells := [(25, 77, 161152668548103),(24, 11, -126558443540635),(23, 18, 15825925184739),(22, 3, -33067567559019),(21, 48, -921000003992988),(20, 8, -230591973079060),(19, 10, -201704235767888),(18, 2, -56441805876812),(17, 15, -318062536857948),(16, 3, -87247072682904),(15, 4, -87983394494538),(14, 1, -28263059481779),(13, 15, -323183296689168),(12, 3, -88100532654774),(11, 4, -89147203547088),(10, 1, -28495821292289),(9, 8, -191410194608031),(8, 2, -59614800087349),(7, 3, -51789328423203),(6, 1, -23252028467963),(5, 3, -72774588445371),(4, 1, -28498343473505),(3, 2, -37627182416953),(2, 1, -20020829883660),(1, 1, -23253709922107),(0, 1, -23049109250087)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,14,[]⟩,⟨2,33,[]⟩,⟨3,13,[]⟩,⟨5,0,[]⟩,⟨7,4,[]⟩,⟨9,4,[]⟩,⟨11,4,[]⟩,⟨13,0,[]⟩,⟨15,1,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩,⟨63,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩]
def batchB023 : List Choice := [⟨125,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB023)⟩
end NOTTKernel.R00780

namespace NOTTKernel.R00780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00780

namespace NOTTKernel.R00780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00780

namespace NOTTKernel.R00780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00780

namespace NOTTKernel.R00780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00780

namespace NOTTKernel.R00780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB023 : batchB023.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00780

namespace NOTTKernel.R00780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB023)
end NOTTKernel.R00780

namespace NOTTKernel.R00780
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,5,29],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00780
