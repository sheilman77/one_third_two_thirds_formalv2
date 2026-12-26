import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08111
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,11,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028583242775,[],[[20550983378060000,7,4,5],[191421231166700000,4,5,6],[30153446752630000,7,6,7],[19173882275310000000,1,8],[1101132363596000000000,5,7,8],[31759158640000000,1,0],[31759158640000000,1,1],[31759158640000000,1,2],[31759158640000000,1,3],[31759158640000000,1,4],[31759158640000000,1,5],[31759158640000000,1,6],[31759158640000000,1,7]]⟩
def wire : List Int := (([9,7,-17579373725143,33,0,0,0,1942795554439,0,0,1,1,0,1939619638575,0,1,0,3175915864,2,1,0,1939619638575,0,1,0,3175915864,3,2,1,1936443722711,0,2,2,6351831728,1,6351831728,5,2,1,2586593070863,0,1,1,-1293946864576,7,3,1,2583417154999] ++ ([0,2,5,9527747592,3,-1940920296864,11,3,1,3923218745770,0,1,3,-5960325069177,15,4,1,4570192178058,0,2,11,-2587893729152,7,-7947100092236,21,3,1,17524125332,0,1,5,7707206836593,23,4,1,14348209468,0,2,21,12703663456,7,10276275782124,31,5,1,2001123232527,0,2] ++ [23,-9933875115295,15,12845344727655,37,3,1,2584948524849,0,1,5,4933638042,39,4,1,2581772608985,0,2,37,12703663456,7,6578184056,47,5,1,4568547632044,0,2,39,-9933875115295,15,8222730070,53,4,1,15879579318,0,2,37,10276275782124,21,6578184056,55,5,1,12703663454,0,3])) ++ (([53,15879579320,39,12845344727655,23,8222730070,63,6,1,1999478686513,0,3,55,-11920650138354,47,15414413673186,31,9867276084,75,4,1,1930091890985,0,1,11,7972507419140,79,5,1,2577065323273,0,2,75,-3234867161440,15,9965634273925,95,6,1,7996377742,0,2,79,15414413673186,31,11958761128710,111,6] ++ [1,2575420777259,0,2,79,9867276084,47,11958761128710,127,7,1,6351831728,0,3,111,17983482618717,95,11511822098,63,13951887983495,139,4,1,4733122777977,0,1,11,-3239616128828,143,5,1,5380096210265,0,2,139,-3234867161440,15,-4049520161035,159,6,1,2811027264734,0,2,143,15414413673186,31,-4859424193242]) ++ ([175,6,1,5378451664251,0,2,143,9867276084,47,-4859424193242,191,7,1,2809382718720,0,3,175,17983482618717,159,11511822098,63,-5669328225449,203,5,1,2739995923192,0,2,139,9965634273925,75,-4049520161035,207,6,1,3386969355480,0,3,203,-3881840593728,143,11958761128710,79,-4859424193242,223,7,1,817900409949] ++ [0,3,207,17983482618717,159,13951887983495,95,-5669328225449,239,7,1,3385324809466,0,3,207,11511822098,175,13951887983495,111,-5669328225449,255,8,1,816255863935,0,4,239,20552551564248,223,13156368112,191,15945014838280,127,-6479232257656,511,9,1,0,0,1,255,7346302775415])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,511],33,511,-17579373725143,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1942795554439,0,9332607904609,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,511]⟩] (HAppend.hAppend [⟨1,1939619638575,0,9329431988745,[(0, 3175915864)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,511]⟩] [⟨2,1939619638575,0,11245175670260,[(0, 3175915864)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1936443722711,0,11238823838532,[(2, 6351831728),(1, 6351831728)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2586593070863,0,10623378853321,[(1, -1293946864576)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,2583417154999,0,13179744135396,[(5, 9527747592),(3, -1940920296864)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,3923218745770,0,21030636270743,[(3, -5960325069177)],[11,15,31,47,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,4570192178058,0,25682688196222,[(11, -2587893729152),(7, -7947100092236)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,17524125332,0,2916172016728,[(5, 7707206836593)],[21,23,31,53,55,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,14348209468,0,2903468353272,[(21, 12703663456),(7, 10276275782124)],[23,31,55,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,2001123232527,0,12837343468567,[(23, -9933875115295),(15, 12845344727655)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,2584948524849,0,13190463724344,[(5, 4933638042)],[37,39,47,53,55,63,111,127,175,191,239,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨12,2581772608985,0,15743653090555,[(37, 12703663456),(7, 6578184056)],[39,47,55,63,111,127,175,191,239,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,4568547632044,0,30233372174440,[(39, -9933875115295),(15, 8222730070)],[47,63,111,127,175,191,239,255,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,15879579318,0,2914187942220,[(37, 10276275782124),(21, 6578184056)],[53,55,63,127,191,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,12703663454,0,2898308362900,[(53, 15879579320),(39, 12845344727655),(23, 8222730070)],[55,63,127,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,1999478686513,0,14818958501254,[(55, -11920650138354),(47, 15414413673186),(31, 9867276084)],[63,127,191,255,511]⟩] (List.replicate 11 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,1930091890985,0,13058128851603,[(11, 7972507419140)],[75,79,95,111,127,203,207,223,239,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,2577065323273,0,16292996013043,[(75, -3234867161440),(15, 9965634273925)],[79,95,111,127,207,223,239,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,7996377742,0,878582339857,[(79, 15414413673186),(31, 11958761128710)],[95,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,2575420777259,0,18850553136476,[(79, 9867276084),(47, 11958761128710)],[111,127,239,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6351831728,0,867070517759,[(111, 17983482618717),(95, 11511822098),(63, 13951887983495)],[127,255,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨22,4733122777977,0,31426735442441,[(11, -3239616128828)],[139,143,159,175,191,203,207,223,239,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,5380096210265,0,36725760800208,[(139, -3234867161440),(15, -4049520161035)],[143,159,175,191,207,223,239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,2811027264734,0,21311347127022,[(143, 15414413673186),(31, -4859424193242)],[159,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,5378451664251,0,41274800232412,[(143, 9867276084),(47, -4859424193242)],[175,191,239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,2809382718720,0,23291317613695,[(175, 17983482618717),(159, 11511822098),(63, -5669328225449)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨27,2739995923192,0,21461101168516,[(139, 9965634273925),(75, -4049520161035)],[203,207,223,239,255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,3386969355480,0,25342941762244,[(203, -3881840593728),(143, 11958761128710),(79, -4859424193242)],[207,223,239,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,817900409949,0,7359459143527,[(207, 17983482618717),(159, 13951887983495),(95, -5669328225449)],[223,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,3385324809466,0,27898854339663,[(207, 11511822098),(175, 13951887983495),(111, -5669328225449)],[239,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,816255863935,0,7346302775415,[(239, 20552551564248),(223, 13156368112),(191, 15945014838280),(127, -6479232257656)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨32,0,0,0,[(255, 7346302775415)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255]⟩
def initial : Sparse.Cells := [(32, 220, 688214921901506),(31, 220, -927971688689794),(30, 50, -1014498027405042),(29, 50, -269944951545112),(28, 18, -374587635501864),(27, 4, -72822673380508),(26, 60, -1138441244691060),(25, 16, -508251123998991),(24, 16, -297722323238597),(23, 7, -214216488782728),(22, 2, -53539574351112),(21, 60, -101319816504020),(20, 16, -264387436830687),(19, 16, -53858636070293),(18, 7, -121716469511992),(17, 2, -31115327255176),(16, 28, -461646518193940),(15, 10, -83217744515164),(14, 2, -19745294906895),(13, 9, -250368888409673),(12, 4, -76714922295282),(11, 1, -18865211035813),(10, 9, -147671912428993),(9, 4, -38203556302527),(8, 1, -11162937837262),(7, 5, -133959579303561),(6, 2, -47060342093456),(5, 3, -57882149475093),(4, 1, -18870144673855),(3, 2, -35139691955102),(2, 1, -17576197809279),(1, 1, -17576197809279),(0, 1, -17579373725143)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,32,[]⟩]
def batchB001 : List Choice := [⟨5,80,[]⟩]
def batchB002 : List Choice := [⟨7,22,[]⟩,⟨11,0,[]⟩,⟨15,6,[]⟩]
def batchB005 : List Choice := [⟨21,80,[]⟩]
def batchB006 : List Choice := [⟨23,25,[]⟩,⟨31,6,[]⟩,⟨37,12,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,11,[]⟩,⟨55,6,[]⟩,⟨63,2,[]⟩,⟨75,5,[]⟩,⟨79,4,[]⟩,⟨95,4,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def batchB024 : List Choice := [⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB005 (HAppend.hAppend batchB006 batchB024)))⟩
end NOTTKernel.R08111

namespace NOTTKernel.R08111
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08111

namespace NOTTKernel.R08111
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08111

namespace NOTTKernel.R08111
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08111

namespace NOTTKernel.R08111
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08111

namespace NOTTKernel.R08111
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08111

namespace NOTTKernel.R08111
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08111

namespace NOTTKernel.R08111
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08111

namespace NOTTKernel.R08111
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08111

namespace NOTTKernel.R08111
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB024 : batchB024.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08111

namespace NOTTKernel.R08111
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB005 (Sparse.both passB006 passB024)))
end NOTTKernel.R08111

namespace NOTTKernel.R08111
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,11,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08111
