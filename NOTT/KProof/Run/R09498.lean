import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,47,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009206852607,[],[[226421849427150000,2,6,7],[54715630114570000000,32,8,100,953,9530,5],[10229836230000000,1,0],[10229836230000000,1,1],[10229836230000000,1,2],[10229836230000000,1,3],[10229836230000000,1,4],[10229836230000000,1,5],[10229836230000000,1,6],[10229836230000000,1,7],[10229836230000000,1,8]]⟩
def wire : List Int := (([9,7,-49192725447340,20,0,0,0,5480769864064,0,0,1,1,0,5479746880441,0,1,0,1022983623,2,1,0,5479746880441,0,1,0,1022983623,3,2,1,5478723896818,0,2,2,2045967246,1,2045967246,5,2,1,5478723896818,0,1,1,2045967246,7,3,1,5477700913195] ++ [0,2,5,3068950869,3,3068950869,11,3,1,5477700913195,0,1,3,3068950869,15,4,1,5476677929572,0,2,11,4091934492,7,4091934492,21,3,1,5477700913195,0,1,5,3068950869,23,4,1,5476677929572,0,2,21,4091934492,7,4091934492,31,5,1,5475654945949,0,2]) ++ ([23,5114918115,15,5114918115,47,5,1,5475654945949,0,1,15,5114918115,63,6,1,5474631962326,0,2,47,6137901738,31,6137901738,95,6,1,946194973783,0,1,31,27176759832996,127,7,1,945171990160,0,2,95,7160885361,63,31706219805162,175,6,1,10003068950869,0,1,47,-27164484029520] ++ [191,7,1,10002045967246,0,2,175,7160885361,63,-31691898034440,255,8,1,5472585995080,0,2,191,36235679777328,127,-36219312039360,447,8,1,4529459972166,0,1,191,43780687960640,511,9,1,0,0,2,447,40765139749494,255,49253273955720]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,447,511],20,511,-49192725447340,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5480769864064,0,40233227389062,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,447,511]⟩] [⟨1,5479746880441,0,40232204405439,[(0, 1022983623)],[1,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,5479746880441,0,40232204405439,[(0, 1022983623)],[2,3,7,11,15,23,31,47,63,95,127,175,191,255,447,511]⟩] [⟨3,5478723896818,0,40230158438193,[(2, 2045967246),(1, 2045967246)],[3,7,11,15,23,31,47,63,95,127,175,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5478723896818,0,40230158438193,[(1, 2045967246)],[5,7,15,21,23,31,47,63,95,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5477700913195,0,40227089487324,[(5, 3068950869),(3, 3068950869)],[7,15,23,31,47,63,95,127,175,191,255,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5477700913195,0,40227089487324,[(3, 3068950869)],[11,15,31,47,63,95,127,175,191,255,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5476677929572,0,40222997552832,[(11, 4091934492),(7, 4091934492)],[15,31,47,63,95,127,175,191,255,447,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,5477700913195,0,40227089487324,[(5, 3068950869)],[21,23,31,63,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,5476677929572,0,40222997552832,[(21, 4091934492),(7, 4091934492)],[23,31,63,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5475654945949,0,40217882634717,[(23, 5114918115),(15, 5114918115)],[31,63,95,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,5475654945949,0,44746319623260,[(15, 5114918115)],[47,63,127,175,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5474631962326,0,44740181721522,[(47, 6137901738),(31, 6137901738)],[63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,946194973783,0,13041122801721,[(31, 27176759832996)],[95,127,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,945171990160,0,13033961916360,[(95, 7160885361),(63, 31706219805162)],[127,255,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,10003068950869,0,84552988595495,[(47, -27164484029520)],[175,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,10002045967246,0,84545827710134,[(175, 7160885361),(63, -31691898034440)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5472585995080,0,49253273955720,[(191, 36235679777328),(127, -36219312039360)],[255,511]⟩] (List.replicate 191 (default : Site))) (HAppend.hAppend [⟨18,4529459972166,0,40765139749494,[(191, 43780687960640)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,0,0,[(447, 40765139749494),(255, 49253273955720)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,447]⟩
def initial : Sparse.Cells := [(19, 61, 60475528428610),(18, 19, -681924419493368),(17, 42, -2100775213458648),(16, 19, -1513757490745528),(15, 5, -381709323612575),(14, 23, -442451461577072),(13, 9, -198005587739991),(12, 14, -688397399077598),(11, 5, -245886903464975),(10, 9, -442596426236955),(9, 4, -196729982444440),(8, 1, -49186587545602),(7, 5, -245912478055550),(6, 2, -98373175091204),(5, 3, -147559762636806),(4, 1, -49189656496471),(3, 2, -98379312992942),(2, 1, -49191702463717),(1, 1, -49191702463717),(0, 1, -49192725447340)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,12,[]⟩,⟨5,12,[]⟩,⟨7,10,[]⟩,⟨11,9,[]⟩,⟨15,8,[]⟩,⟨21,8,[]⟩,⟨23,7,[]⟩,⟨31,6,[]⟩,⟨47,3,[]⟩,⟨63,2,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def batchB014 : List Choice := [⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB014)⟩
end NOTTKernel.R09498

namespace NOTTKernel.R09498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09498

namespace NOTTKernel.R09498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09498

namespace NOTTKernel.R09498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09498

namespace NOTTKernel.R09498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09498

namespace NOTTKernel.R09498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09498

namespace NOTTKernel.R09498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB014)
end NOTTKernel.R09498

namespace NOTTKernel.R09498
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,47,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09498
