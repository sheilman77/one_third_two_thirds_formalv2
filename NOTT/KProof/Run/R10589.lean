import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10589
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,63,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10051998280364,[],[[26260297105130000,7,4,5],[18032973752300000,3,6,7,6],[34981979425310000,7,7,8],[18477213047170000000,32,8,200,1849,9245,3],[57775867070000000,1,0],[57775867070000000,1,1],[57775867070000000,1,2],[57775867070000000,1,3],[57775867070000000,1,4],[57775867070000000,1,5],[57775867070000000,1,6],[57775867070000000,1,7],[57775867070000000,1,8]]⟩
def wire : List Int := (([9,7,-30917806679818,26,0,0,0,3747440889794,0,0,1,1,0,3741663303087,0,1,0,5777586707,2,1,0,3741663303087,0,1,0,5777586707,3,2,1,3735885716380,0,2,2,11555173414,1,11555173414,5,2,1,3735885716380,0,1,1,11555173414,7,3,1,3730108129673] ++ ([0,2,5,17332760121,3,17332760121,15,4,1,5263277991722,0,1,7,-6132679448196,31,5,1,1978771009954,0,1,15,16422534908840,47,5,1,7883530115528,0,1,15,-13101260619030,63,6,1,4599023133760,0,2,47,19707041890608,31,-15721512742836,79,5,1,5060400001903,0,1,15,1014389949095] ++ [95,6,1,1775893020135,0,2,79,19707041890608,31,1217267938914,111,6,1,7680652125709,0,2,79,-15721512742836,47,1217267938914,127,7,1,4396145143941,0,3,111,22991548872376,95,-18341764866642,63,1420145928733,191,7,1,405900243429,0,1,63,29351860232317,255,8,1,203022253610,0,2,191,1623023918552])) ++ ([127,33544983122648,271,5,1,5060255738112,0,1,15,1015111268050,287,6,1,1775748756344,0,2,271,19707041890608,31,1218133521660,303,6,1,7680507861918,0,2,271,-15721512742836,47,1218133521660,319,7,1,4396000880150,0,3,303,22991548872376,287,-18341764866642,63,1421155775270,335,6,1,4857377748293,0,2] ++ ([271,1217267938914,79,1218133521660,351,7,1,1572870766525,0,3,335,22991548872376,287,1420145928733,95,1421155775270,367,7,1,7477629872099,0,3,335,-18341764866642,303,1420145928733,111,1421155775270,383,8,1,4193122890331,0,4,367,26276055854144,351,-20962016990448,319,1623023918552,127,1624178028880,447,8,1,202877989819,0,2] ++ [319,33544983122648,191,1624178028880,511,9,1,0,0,3,447,1825901908371,383,37738106012979,255,1827200282490])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511],26,511,-30917806679818,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3747440889794,0,27404948407618,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend [⟨1,3741663303087,0,27399170820911,[(0, 5777586707)],[1,3,5,7,15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] [⟨2,3741663303087,0,27399170820911,[(0, 5777586707)],[2,3,7,15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend [⟨3,3735885716380,0,27387615647497,[(2, 11555173414),(1, 11555173414)],[3,7,15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3735885716380,0,27387615647497,[(1, 11555173414)],[5,7,15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3730108129673,0,27370282887376,[(5, 17332760121),(3, 17332760121)],[7,15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,5263277991722,0,33502962335572,[(7, -6132679448196)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,1978771009954,0,17080427426732,[(15, 16422534908840)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,7883530115528,0,52508982060176,[(15, -13101260619030)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,4599023133760,0,32801940169568,[(47, 19707041890608),(31, -15721512742836)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5060400001903,0,36737460429104,[(15, 1014389949095)],[79,95,111,127,255,335,351,367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,1775893020135,0,17030418538496,[(79, 19707041890608),(31, 1217267938914)],[95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,7680652125709,0,58363732277514,[(79, -15721512742836),(47, 1217267938914)],[111,127,255,367,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4396145143941,0,35372183405138,[(111, 22991548872376),(95, -18341764866642),(63, 1420145928733)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨14,405900243429,0,3450079937251,[(63, 29351860232317)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨15,203022253610,0,1827200282490,[(191, 1623023918552),(127, 33544983122648)],[255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5060255738112,0,36736162054985,[(15, 1015111268050)],[271,287,303,319,335,351,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,1775748756344,0,17029120164377,[(271, 19707041890608),(31, 1218133521660)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,7680507861918,0,58362433903395,[(271, -15721512742836),(47, 1218133521660)],[303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,4396000880150,0,35370885031019,[(303, 22991548872376),(287, -18341764866642),(63, 1421155775270)],[319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,4857377748293,0,39767637894907,[(271, 1217267938914),(79, 1218133521660)],[335,351,367,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,1572870766525,0,16776089022531,[(335, 22991548872376),(287, 1420145928733),(95, 1421155775270)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,7477629872099,0,64014161867123,[(335, -18341764866642),(303, 1420145928733),(111, 1421155775270)],[367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,4193122890331,0,37738106012979,[(367, 26276055854144),(351, -20962016990448),(319, 1623023918552),(127, 1624178028880)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,202877989819,0,1825901908371,[(319, 33544983122648),(191, 1624178028880)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 1825901908371),(383, 37738106012979),(255, 1827200282490)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447]⟩
def initial : Sparse.Cells := [(25, 120, 674234223156840),(24, 24, 16872569550840),(23, 72, -2164306496308596),(22, 18, -905434774020612),(21, 18, -267720790618620),(20, 6, -208700215613475),(19, 18, -572618842890120),(18, 6, -301863509363100),(17, 6, -107006458879158),(16, 3, -108002128019166),(15, 24, 16850064399444),(14, 6, -24063351939984),(13, 18, -572634423379548),(12, 6, -301868270068203),(11, 6, -107011219584261),(10, 3, -108004291976031),(9, 6, -200174513333886),(8, 3, -150351243680406),(7, 3, -61779857096796),(6, 3, -111047461823316),(5, 3, -92649423478728),(4, 1, -30900473919697),(3, 2, -61800947839394),(2, 1, -30912029093111),(1, 1, -30912029093111),(0, 1, -30917806679818)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,1,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10589

namespace NOTTKernel.R10589
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10589

namespace NOTTKernel.R10589
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10589

namespace NOTTKernel.R10589
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10589

namespace NOTTKernel.R10589
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10589

namespace NOTTKernel.R10589
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10589

namespace NOTTKernel.R10589
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,63,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10589
