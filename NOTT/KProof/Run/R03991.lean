import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,13,159],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10080843665122,[],[[50000000000000000,7,6,7],[26873114530150000000,1,8],[2321671176443000000000,5,7,8],[89826294580000000,1,0],[89826294580000000,1,1],[89826294580000000,1,2],[89826294580000000,1,3],[89826294580000000,1,4],[89826294580000000,1,5],[89826294580000000,1,6],[89826294580000000,1,7]]⟩
def wire : List Int := (([9,2,-26595902332308,32,0,0,0,2759172488679,0,0,1,1,0,2750189859221,0,1,0,8982629458,2,1,1,2750189859221,0,1,0,8982629458,3,2,1,2741207229763,0,2,2,17965258916,1,17965258916,5,2,1,2741207229763,0,1,1,17965258916,7,3,1,2732224600305] ++ ([0,2,5,26947888374,3,26947888374,9,2,1,2741207229763,0,1,1,17965258916,11,3,1,2732224600305,0,2,9,26947888374,3,26947888374,13,3,1,6296645776748,0,2,9,-10666315640955,5,-10666315640955,15,4,1,6287663147290,0,3,13,35930517832,11,-14221754187940,7,-14221754187940,23,4] ++ [1,2723241970847,0,1,7,35930517832,31,5,1,6278680517832,0,2,23,-17777192734925,15,44913147290,34,2,1,2741207229763,0,1,2,17965258916,35,3,1,2732224600305,0,2,34,26947888374,3,26947888374,39,4,1,2723241970847,0,2,35,35930517832,7,35930517832,43,4,1,2723241970847])) ++ (([0,2,35,35930517832,11,35930517832,47,5,1,6278680517832,0,3,43,-17777192734925,39,-17777192734925,15,44913147290,55,5,1,2714259341389,0,2,39,44913147290,23,44913147290,63,6,1,6269697888374,0,3,55,-21332631281910,47,53895776748,31,53895776748,95,6,1,26947888374,0,1,31,37510395776748] ++ [127,7,1,17965258916,0,2,95,62878406206,63,43762128406206,141,4,1,6644320794404,0,1,13,-1390700070624,143,5,1,6635338164946,0,2,141,44913147290,15,-1738375088280,159,6,1,6626355535488,0,2,143,53895776748,31,-2086050105936,175,6,1,6626355535488,0,2,143,53895776748,47,-2086050105936]) ++ ([191,7,1,6617372906030,0,3,175,62878406206,159,62878406206,63,-2433725123592,223,7,1,374622906030,0,2,159,43762128406206,95,-2433725123592,255,8,1,365640276572,0,3,223,71861035664,191,50013861035664,127,-2781400141248,415,7,1,6260715258916,0,1,159,2559481936004,447,8,1,6251732629458,0,2] ++ [415,71861035664,191,2925122212576,479,8,1,8982629458,0,2,415,50013861035664,223,2925122212576,511,9,1,0,0,3,479,80843665122,447,56265593665122,255,3290762489148])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,415,447,479,511],32,511,-26595902332308,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2759172488679,0,20395270090509,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend [⟨1,2750189859221,0,20386287461051,[(0, 8982629458)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,415,447,479,511]⟩] [⟨2,2750189859221,0,20386287461051,[(0, 8982629458)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2741207229763,0,20368322202135,[(2, 17965258916),(1, 17965258916)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2741207229763,0,20368322202135,[(1, 17965258916)],[5,7,13,15,23,31,39,47,55,63,95,127,141,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2732224600305,0,20341374313761,[(5, 26947888374),(3, 26947888374)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2741207229763,0,23932743378578,[(1, 17965258916)],[9,11,13,15,31,43,47,63,95,127,141,143,159,175,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2732224600305,0,23905795490204,[(9, 26947888374),(3, 26947888374)],[11,15,31,43,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,6296645776748,0,38163480195976,[(9, -10666315640955),(5, -10666315640955)],[13,15,31,47,63,95,127,141,143,159,175,191,223,255,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6287663147290,0,38127549678144,[(13, 35930517832),(11, -14221754187940),(7, -14221754187940)],[15,31,47,63,95,127,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2723241970847,0,20305443795929,[(7, 35930517832)],[23,31,55,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,6278680517832,0,38082636530854,[(23, -17777192734925),(15, 44913147290)],[31,63,95,127,159,191,223,255,415,447,479,511]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,2741207229763,0,23046651025692,[(2, 17965258916)],[34,35,39,43,47,55,63,127,175,191,255,447,511]⟩] [⟨13,2732224600305,0,23019703137318,[(34, 26947888374),(3, 26947888374)],[35,39,43,47,55,63,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,2723241970847,0,22983772619486,[(35, 35930517832),(7, 35930517832)],[39,47,55,63,127,175,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,2723241970847,0,26548193795929,[(35, 35930517832),(11, 35930517832)],[43,47,63,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,6278680517832,0,44325386530854,[(43, -17777192734925),(39, -17777192734925),(15, 44913147290)],[47,63,127,175,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,2714259341389,0,22938859472196,[(39, 44913147290),(23, 44913147290)],[55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,6269697888374,0,44271490754106,[(55, -21332631281910),(47, 53895776748),(31, 53895776748)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,26947888374,0,572240754106,[(31, 37510395776748)],[95,127,223,255,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,17965258916,0,509362347900,[(95, 62878406206),(63, 43762128406206)],[127,255,511]⟩] (List.replicate 13 (default : Site))) (HAppend.hAppend [⟨21,6644320794404,0,46866903207942,[(13, -1390700070624)],[141,143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,6635338164946,0,46821990060652,[(141, 44913147290),(15, -1738375088280)],[143,159,175,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨23,6626355535488,0,46768094283904,[(143, 53895776748),(31, -2086050105936)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,6626355535488,0,53367501931018,[(143, 53895776748),(47, -2086050105936)],[175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,6617372906030,0,53304623524812,[(175, 62878406206),(159, 62878406206),(63, -2433725123592)],[191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,374622906030,0,3005965877698,[(159, 43762128406206),(95, -2433725123592)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,365640276572,0,3290762489148,[(223, 71861035664),(191, 50013861035664),(127, -2781400141248)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 159 (default : Site)) [⟨28,6260715258916,0,50094704700786,[(159, 2559481936004)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,6251732629458,0,56265593665122,[(415, 71861035664),(191, 2925122212576)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,8982629458,0,80843665122,[(415, 50013861035664),(223, 2925122212576)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,0,0,0,[(479, 80843665122),(447, 56265593665122),(255, 3290762489148)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,141,143,159,175,191,223,255,415,447,479]⟩
def initial : Sparse.Cells := [(31, 339, 2944225295925486),(30, 53, 283161049287011),(29, 112, -4571777128631465),(28, 21, -830180575794285),(27, 174, 354217497413058),(26, 32, -30553367470080),(25, 91, -4009291755930540),(24, 30, -1301253566357670),(23, 21, -883929696450369),(22, 10, -410050358317800),(21, 2, -77251940311026),(20, 51, -17646879369346),(19, 11, -38857391190525),(18, 40, -1729966286895327),(17, 9, -238150466013942),(16, 20, -850021163688630),(15, 6, -159036456226368),(14, 6, -159036456226368),(13, 3, -79626019666680),(12, 1, -26568954443934),(11, 11, -451471744734753),(10, 3, -79518228113184),(9, 8, -318981243595114),(8, 2, -74470540169778),(7, 3, -79626019666680),(6, 1, -26568954443934),(5, 3, -79626019666680),(4, 1, -26568954443934),(3, 2, -53137908887868),(2, 1, -26586919702850),(1, 1, -26586919702850),(0, 1, -26595902332308)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,8,[]⟩,⟨3,6,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,0,[]⟩,⟨34,4,[]⟩,⟨35,3,[]⟩,⟨39,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,11,[1,2,3]⟩,⟨127,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03991

namespace NOTTKernel.R03991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03991

namespace NOTTKernel.R03991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03991

namespace NOTTKernel.R03991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03991

namespace NOTTKernel.R03991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03991

namespace NOTTKernel.R03991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03991

namespace NOTTKernel.R03991
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,13,159],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03991
