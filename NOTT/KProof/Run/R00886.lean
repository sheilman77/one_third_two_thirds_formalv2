import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00886
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,39],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10071044922119,[],[[49283978097040000,7,4,5],[2317759881611000000000,5,5,7],[7160219029550000,25,6,20000,159707],[130531896404650000000,25,7,20,173],[88806152650000000,1,0],[88806152650000000,1,1],[88806152650000000,1,2],[88806152650000000,1,3],[88806152650000000,1,4],[88806152650000000,1,5],[88806152650000000,1,6],[88806152650000000,1,7]]⟩
def wire : List Int := (([8,4,-22499982701949,26,0,0,0,2824887230803,0,0,1,1,1,2816006615538,0,1,0,8880615265,2,1,1,6358719772751,0,1,0,-3533832541948,3,2,1,6349839157486,0,2,2,17761230530,1,-7067665083896,5,2,1,2807126000273,0,1,1,17761230530,7,3,1,6340958542221] ++ ([0,2,5,-10601497625844,3,26641845795,9,2,1,2807126000273,0,1,1,17761230530,11,3,1,6340958542221,0,2,9,-10601497625844,3,26641845795,13,3,1,2798245385008,0,2,9,26641845795,5,26641845795,15,4,1,6332077926956,0,3,13,-14135330167792,11,35522461060,7,35522461060,23,4] ++ [1,178726841651,0,1,7,24648926802280,31,5,1,169846226386,0,2,23,44403076325,15,30811158502850,34,2,1,6642717203968,0,1,2,-567994862434,35,3,1,6633836588703,0,2,34,26641845795,3,-851992293651,39,4,1,6624955973438,0,2,35,35522461060,7,-1135989724868,43,4,1,6624955973438])) ++ ([0,2,35,35522461060,11,-1135989724868,47,5,1,6616075358173,0,3,43,44403076325,39,44403076325,15,-1419987156085,55,5,1,462724272868,0,2,39,30811158502850,23,-1419987156085,63,6,1,453843657603,0,3,55,53283691590,47,36973390203420,31,-1703984587302,95,6,1,17761230530,0,1,31,912509975136] ++ ([127,7,1,301758661747,0,2,95,-1987982018519,63,1064594970992,167,5,1,6323197311691,0,1,39,1508793308735,175,6,1,6314316696426,0,2,167,53283691590,47,1810551970482,183,6,1,160965611121,0,2,167,36973390203420,55,1810551970482,191,7,1,152084995856,0,3,183,62164306855,175,43135621903990] ++ [63,2112310632229,255,8,1,0,0,2,191,1216679966848,127,2414069293976])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,167,175,183,191,255],26,255,-22499982701949,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2824887230803,0,15457071349149,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,167,175,183,191,255]⟩] [⟨1,2816006615538,0,15448190733884,[(0, 8880615265)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,167,175,183,191,255]⟩]) (HAppend.hAppend [⟨2,6358719772751,0,26076330205523,[(0, -3533832541948)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend [⟨3,6349839157486,0,26058568974993,[(2, 17761230530),(1, -7067665083896)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2807126000273,0,15430429503354,[(1, 17761230530)],[5,7,13,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6340958542221,0,26031927129198,[(5, -10601497625844),(3, 26641845795)],[7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,2807126000273,0,18041067431446,[(1, 17761230530)],[9,11,13,15,31,43,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6340958542221,0,32185278214503,[(9, -10601497625844),(3, 26641845795)],[11,15,31,43,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2798245385008,0,18014425585651,[(9, 26641845795),(5, 26641845795)],[13,15,31,47,63,95,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6332077926956,0,32149755753443,[(13, -14135330167792),(11, 35522461060),(7, 35522461060)],[15,31,47,63,95,127,175,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,178726841651,0,1383000326918,[(7, 24648926802280)],[23,31,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,169846226386,0,1338597250593,[(23, 44403076325),(15, 30811158502850)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨12,6642717203968,0,33962719053890,[(2, -567994862434)],[34,35,39,43,47,55,63,127,167,175,183,191,255]⟩] [⟨13,6633836588703,0,33936077208095,[(34, 26641845795),(3, -851992293651)],[35,39,43,47,55,63,127,167,175,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,6624955973438,0,33900554747035,[(35, 35522461060),(7, -1135989724868)],[39,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,6624955973438,0,40346783878822,[(35, 35522461060),(11, -1135989724868)],[43,47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,6616075358173,0,40302380802497,[(43, 44403076325),(39, 44403076325),(15, -1419987156085)],[47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,462724272868,0,3089396244185,[(39, 30811158502850),(23, -1419987156085)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,453843657603,0,3328990599077,[(55, 53283691590),(47, 36973390203420),(31, -1703984587302)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,17761230530,0,426087275457,[(31, 912509975136)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,301758661747,0,2414069293976,[(95, -1987982018519),(63, 1064594970992)],[127,255]⟩] (List.replicate 39 (default : Site)))) (HAppend.hAppend [⟨21,6323197311691,0,38252234477123,[(39, 1508793308735)],[167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,6314316696426,0,44352301870838,[(167, 53283691590),(47, 1810551970482)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,160965611121,0,1278844273703,[(167, 36973390203420),(55, 1810551970482)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,152084995856,0,1216679966848,[(183, 62164306855),(175, 43135621903990),(63, 2112310632229)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(191, 1216679966848),(127, 2414069293976)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,167,175,183,191]⟩
def initial : Sparse.Cells := [(25, 132, 921730223942604),(24, 81, 606714664431863),(23, 15, 61641959193470),(22, 26, -742642489852534),(21, 6, -166698991945154),(20, 51, 93346948203277),(19, 11, -8133184127896),(18, 40, 80764135695202),(17, 9, -9794357816234),(16, 20, -612474239466560),(15, 6, -175751751797564),(14, 6, -175751751797564),(13, 3, -83853974031785),(12, 1, -26601810106331),(11, 11, -18170793854392),(10, 3, -14649595567515),(9, 8, -250143675538652),(8, 2, -44893398020718),(7, 3, -88596375974355),(6, 1, -22473340856154),(5, 3, -88596375974355),(4, 1, -22473340856154),(3, 2, -55574821183947),(2, 1, -26033815243897),(1, 1, -22491102086684),(0, 1, -22499982701949)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,7,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,2,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,14,[]⟩,⟨31,2,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00886

namespace NOTTKernel.R00886
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00886

namespace NOTTKernel.R00886
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00886

namespace NOTTKernel.R00886
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00886

namespace NOTTKernel.R00886
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00886

namespace NOTTKernel.R00886
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00886

namespace NOTTKernel.R00886
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,39],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00886
