import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01869
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,3,27],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003864333501,[],[[80907516860500000,0,2,3],[781247867741500000,0,3,4],[6487242592950000,7,2,3],[815496830330000000,1,5],[6492763069380000000,1,6],[5520476430000000,1,0],[5520476430000000,1,1],[5520476430000000,1,2],[5520476430000000,1,3],[5520476430000000,1,4]]⟩
def wire : List Int := (([7,2,-8701080273179,27,0,0,0,733586228185,0,0,1,1,0,894274595190,0,1,0,-160688367005,2,1,1,733034180542,0,1,0,552047643,3,2,1,893722547547,0,2,2,-321376734010,1,1104095286,5,2,1,83757873605,0,1,1,1621033443170,7,3,1,83205825962] ++ ([0,2,5,1656142929,3,2431550164755,9,2,1,1542446806842,0,1,1,-487269254699,11,3,1,1541894759199,0,2,9,1656142929,3,-1135441466351,13,3,1,731930085257,0,2,9,2431550164755,5,-1944516634956,15,4,1,731378037614,0,3,13,2208190572,11,3242066886340,7,-2592688846608,18,2] ++ [1,732482132899,0,1,2,7813582772701,19,3,1,893170499904,0,2,18,-482065101015,3,7814134820344,23,4,1,82653778319,0,2,19,3242066886340,7,7814686867987,27,4,1,1541342711556,0,2,19,-1783613678003,11,2208190572,31,5,1,730825989971,0,3,27,4052583607925,23,-3240861058260,15,2760238215])) ++ ([35,3,1,812172864514,0,1,3,244649049099,39,4,1,1656142929,0,2,35,3242066886340,7,326198732132,43,4,1,1460345076166,0,2,35,-1783613678003,11,326198732132,47,5,1,649828354581,0,3,43,4052583607925,39,-3240861058260,15,407748415165,51,4,1,811620816871,0,2,35,7814686867987] ++ ([19,326198732132,55,5,1,1104095286,0,3,51,4052583607925,39,7815238915630,23,407748415165,59,5,1,1459793028523,0,3,51,-2431785889655,43,2760238215,27,407748415165,63,6,1,649276306938,0,4,59,4863100329510,55,-3889033269912,47,3312285858,31,489298098198,91,5,1,892066404618,0,1,27,3246381534690] ++ [95,6,1,81549683033,0,2,91,4863100329510,31,3895657841628,123,6,1,810516721585,0,2,91,489298098198,59,3895657841628,127,7,1,0,0,3,123,5673617051095,95,570847781231,63,4544934148566])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,91,95,123,127],27,127,-8701080273179,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,733586228185,0,3095585327390,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,91,95,123,127]⟩] (HAppend.hAppend [⟨1,894274595190,0,3256273694395,[(0, -160688367005)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,91,95,123,127]⟩] [⟨2,733034180542,0,3743757539041,[(0, 552047643)],[2,3,7,11,15,18,19,23,27,31,35,39,43,47,51,55,59,63,91,95,123,127]⟩])) (HAppend.hAppend [⟨3,893722547547,0,4065134273051,[(2, -321376734010),(1, 1104095286)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,91,95,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,83757873605,0,1635240251225,[(1, 1621033443170)],[5,7,13,15,23,31,39,47,55,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,83205825962,0,1633584108296,[(5, 1656142929),(3, 2431550164755)],[7,15,23,31,39,47,55,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1542446806842,0,6903024216401,[(1, -487269254699)],[9,11,13,15,27,31,43,47,59,63,91,95,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1541894759199,0,7711332747414,[(9, 1656142929),(3, -1135441466351)],[11,15,27,31,43,47,59,63,91,95,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,731930085257,0,4471474051646,[(9, 2431550164755),(5, -1944516634956)],[13,15,31,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,731378037614,0,4469265861074,[(13, 2208190572),(11, 3242066886340),(7, -2592688846608)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,732482132899,0,3823651079144,[(2, 7813582772701)],[18,19,23,27,31,51,55,59,63,91,95,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨11,893170499904,0,4305716180159,[(18, -482065101015),(3, 7814134820344)],[19,23,27,31,51,55,59,63,91,95,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,82653778319,0,1063649293819,[(19, 3242066886340),(7, 7814686867987)],[23,31,55,63,95,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,1541342711556,0,8519089230784,[(19, -1783613678003),(11, 2208190572)],[27,31,59,63,91,95,123,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,730825989971,0,4466505622859,[(27, 4052583607925),(23, -3240861058260),(15, 2760238215)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,812172864514,0,4549452262504,[(3, 244649049099)],[35,39,43,47,51,55,59,63,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,1656142929,0,1307385376164,[(35, 3242066886340),(7, 326198732132)],[39,47,55,63,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,1460345076166,0,8600830042349,[(35, -1783613678003),(11, 326198732132)],[43,47,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,649828354581,0,4548246434424,[(43, 4052583607925),(39, -3240861058260),(15, 407748415165)],[47,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,811620816871,0,4708484486579,[(35, 7814686867987),(19, 326198732132)],[51,55,59,63,123,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1104095286,0,655900878654,[(51, 4052583607925),(39, 7815238915630),(23, 407748415165)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,1459793028523,0,9408034478076,[(51, -2431785889655),(43, 2760238215),(27, 407748415165)],[59,63,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,649276306938,0,4544934148566,[(59, 4863100329510),(55, -3889033269912),(47, 3312285858),(31, 489298098198)],[63,127]⟩] (List.replicate 27 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,892066404618,0,5433948110741,[(27, 3246381534690)],[91,95,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,81549683033,0,570847781231,[(91, 4863100329510),(31, 3895657841628)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 27 (default : Site)) [⟨25,810516721585,0,5673617051095,[(91, 489298098198),(59, 3895657841628)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,0,0,0,[(123, 5673617051095),(95, 570847781231),(63, 4544934148566)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,91,95,123]⟩
def initial : Sparse.Cells := [(26, 118, 137320178956985),(25, 22, -55782105287270),(24, 26, -95425780049),(23, 6, -18990071860859),(22, 70, -264609297811412),(21, 16, -102058347481647),(20, 16, 36476304167450),(19, 5, -4408611891482),(18, 18, -136260797831377),(17, 5, -49482736754956),(16, 5, -30189089666189),(15, 2, -17393271406246),(14, 20, -88197112728810),(13, 6, -38468361068999),(12, 6, 9288402616356),(11, 3, -3623310417606),(10, 1, -886945452835),(9, 8, -63909571479877),(8, 2, -16102739562098),(7, 3, -29500834189100),(6, 1, -9349037894883),(5, 3, -20258548229019),(4, 1, -7240735197014),(3, 2, -17882569504444),(2, 1, -8700528225536),(1, 1, -8861768640184),(0, 1, -8701080273179)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,61,[]⟩,⟨3,32,[]⟩]
def batchB002 : List Choice := [⟨5,76,[1,24,50,51,56,64,66]⟩,⟨7,14,[]⟩]
def batchB004 : List Choice := [⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,13,[1,7]⟩,⟨15,3,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨35,10,[]⟩,⟨39,4,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R01869

namespace NOTTKernel.R01869
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01869

namespace NOTTKernel.R01869
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01869

namespace NOTTKernel.R01869
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01869

namespace NOTTKernel.R01869
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01869

namespace NOTTKernel.R01869
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01869

namespace NOTTKernel.R01869
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01869

namespace NOTTKernel.R01869
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB004))
end NOTTKernel.R01869

namespace NOTTKernel.R01869
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,3,27],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01869
