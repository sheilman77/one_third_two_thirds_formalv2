import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01111
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,11,13],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004284363771,[],[[129572895075400000,0,5,6],[675630095750400000,0,6,7],[90651486488300000,4,7,8],[52072761342950000000,26,8,20,177],[4760404190000000,1,0],[4760404190000000,1,1],[4760404190000000,1,2],[4760404190000000,1,3],[4760404190000000,1,4],[4760404190000000,1,5],[4760404190000000,1,6],[4760404190000000,1,7],[4760404190000000,1,8]]⟩
def wire : List Int := ((([9,4,-11578546070723,40,0,0,0,1045739590628,0,0,1,1,1,1045263550209,0,1,0,476040419,2,1,1,1045263550209,0,1,0,476040419,3,2,1,1044787509790,0,2,2,952080838,1,952080838,5,2,1,1044787509790,0,1,1,952080838,7,3,1,1044311469371] ++ [0,2,5,1428121257,3,1428121257,9,2,1,1044787509790,0,1,1,952080838,11,3,1,1110305751535,0,2,9,-196554725235,3,-196554725235,13,3,1,1110305751535,0,2,9,-196554725235,5,-196554725235,15,4,1,1175823993280,0,3,13,-262072966980,11,-262072966980,7,-526050095636,23,4]) ++ ([1,1043835428952,0,1,7,1904161676,31,5,1,1175347952861,0,2,23,-657562619545,15,2380202095,39,4,1,1043835428952,0,1,7,1904161676,47,5,1,1175347952861,0,2,39,-657562619545,15,2380202095,55,5,1,1043359388533,0,2,39,2380202095,23,2380202095,63,6,1,1174871912442] ++ [0,3,55,-789075143454,47,2856242514,31,2856242514,87,5,1,1043359388533,0,1,23,1298109152849,95,6,1,1174871912442,0,2,87,-789075143454,31,1298585193268,119,6,1,1042883348114,0,2,87,2856242514,55,2856242514,127,7,1,1174395872023,0,3,119,-920587667363,95,3332282933,63,3332282933])) ++ (([139,4,1,137320564070,0,1,11,10648241707364,143,5,1,202838805815,0,2,139,-327591208725,15,11621226894829,159,6,1,202362765396,0,2,143,2856242514,31,12594212082294,175,6,1,202362765396,0,2,143,2856242514,47,12594212082294,191,7,1,201886724977,0,3,175,3332282933,159,3332282933] ++ [63,13567197269759,223,7,1,201886724977,0,2,159,1299061233687,95,6810896312255,255,8,1,201410684558,0,3,223,3808323352,191,3808323352,127,7783881499720,269,4,1,908895066977,0,1,13,805642738232,271,5,1,974413308722,0,2,269,-327591208725,15,1007053422790,287,6,1,973937268303,0,2]) ++ ([271,2856242514,31,1208464107348,303,6,1,973937268303,0,2,271,2856242514,47,1208464107348,319,7,1,973461227884,0,3,303,3332282933,287,3332282933,63,1409874791906,351,7,1,973461227884,0,2,287,1299061233687,95,1409874791906,383,8,1,972985187465,0,3,351,3808323352,319,3808323352,127,1611285476464] ++ ([399,6,1,1428121257,0,2,271,12594212082294,143,1208464107348,415,7,1,952080838,0,3,399,3332282933,287,13567197269759,159,1409874791906,431,7,1,952080838,0,3,399,3332282933,303,13567197269759,175,1409874791906,447,8,1,476040419,0,4,431,3808323352,415,3808323352,319,14540182457224,191,1611285476464] ++ [479,8,1,476040419,0,3,415,1299537274106,351,7783881499720,223,1611285476464,511,9,1,0,0,4,479,4284363771,447,4284363771,383,8756866687185,255,1812696161022]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,269,271,287,303,319,351,383,399,415,431,447,479,511],40,511,-11578546070723,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1045739590628,0,8685986842178,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,269,271,287,303,319,351,383,399,415,431,447,479,511]⟩] [⟨1,1045263550209,0,8685510801759,[(0, 476040419)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,269,271,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend [⟨2,1045263550209,0,8685510801759,[(0, 476040419)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩] [⟨3,1044787509790,0,8684558720921,[(2, 952080838),(1, 952080838)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1044787509790,0,8684558720921,[(1, 952080838)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,269,271,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1044311469371,0,8683130599664,[(5, 1428121257),(3, 1428121257)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1044787509790,0,9048360340256,[(1, 952080838)],[9,11,13,15,31,47,63,95,127,139,143,159,175,191,223,255,269,271,287,303,319,351,383,399,415,431,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1110305751535,0,9343073421304,[(9, -196554725235),(3, -196554725235)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1110305751535,0,9244915065491,[(9, -196554725235),(5, -196554725235)],[13,15,31,47,63,95,127,143,159,175,191,223,255,269,271,287,303,319,351,383,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1175823993280,0,9605146388284,[(13, -262072966980),(11, -262072966980),(7, -526050095636)],[15,31,47,63,95,127,143,159,175,191,223,255,271,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1043835428952,0,8681226437988,[(7, 1904161676)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,1175347952861,0,9602766186189,[(23, -657562619545),(15, 2380202095)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,1043835428952,0,8681226437988,[(7, 1904161676)],[39,47,55,63,119,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1175347952861,0,9602766186189,[(39, -657562619545),(15, 2380202095)],[47,63,127,175,191,255,303,319,383,431,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,1043359388533,0,8678846235893,[(39, 2380202095),(23, 2380202095)],[55,63,119,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1174871912442,0,9599909943675,[(55, -789075143454),(47, 2856242514),(31, 2856242514)],[63,127,191,255,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,1043359388533,0,7637391009036,[(23, 1298109152849)],[87,95,119,127,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1174871912442,0,8426466152490,[(87, -789075143454),(31, 1298585193268)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,1042883348114,0,8675989993379,[(87, 2856242514),(55, 2856242514)],[119,127,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,1174395872023,0,9596577660742,[(119, -920587667363),(95, 3332282933),(63, 3332282933)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨20,137320564070,0,892297868679,[(11, 10648241707364)],[139,143,159,175,191,223,255,399,415,431,447,479,511]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,202838805815,0,1219889077404,[(139, -327591208725),(15, 11621226894829)],[143,159,175,191,223,255,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,202362765396,0,1417967479029,[(143, 2856242514),(31, 12594212082294)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,202362765396,0,1417967479029,[(143, 2856242514),(47, 12594212082294)],[175,191,255,431,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨24,201886724977,0,1615569840235,[(175, 3332282933),(159, 3332282933),(63, 13567197269759)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨25,201886724977,0,1615569840235,[(159, 1299061233687),(95, 6810896312255)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨26,201410684558,0,1812696161022,[(223, 3808323352),(191, 3808323352),(127, 7783881499720)],[255,511]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨27,908895066977,0,8439272327259,[(13, 805642738232)],[269,271,287,303,319,351,383,399,415,431,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨28,974413308722,0,8766863535984,[(269, -327591208725),(15, 1007053422790)],[271,287,303,319,351,383,399,415,431,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨29,973937268303,0,8764007293470,[(271, 2856242514),(31, 1208464107348)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,973937268303,0,8764007293470,[(271, 2856242514),(47, 1208464107348)],[303,319,383,431,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨31,973461227884,0,8760675010537,[(303, 3332282933),(287, 3332282933),(63, 1409874791906)],[319,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,973461227884,0,7788165863491,[(287, 1299061233687),(95, 1409874791906)],[351,383,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨33,972985187465,0,8756866687185,[(351, 3808323352),(319, 3808323352),(127, 1611285476464)],[383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨34,1428121257,0,11424970056,[(271, 12594212082294),(143, 1208464107348)],[399,415,431,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨35,952080838,0,8092687123,[(399, 3332282933),(287, 13567197269759),(159, 1409874791906)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨36,952080838,0,8092687123,[(399, 3332282933),(303, 13567197269759),(175, 1409874791906)],[431,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨37,476040419,0,4284363771,[(431, 3808323352),(415, 3808323352),(319, 14540182457224),(191, 1611285476464)],[447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨38,476040419,0,4284363771,[(415, 1299537274106),(351, 7783881499720),(223, 1611285476464)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨39,0,0,0,[(479, 4284363771),(447, 4284363771),(383, 8756866687185),(255, 1812696161022)],[511]⟩])))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,269,271,287,303,319,351,383,399,415,431,447,479]⟩
def initial : Sparse.Cells := [(39, 720, 602575495211253),(38, 135, 150126144350505),(37, 270, 612522965832822),(36, 64, 103021184293256),(35, 64, 103021184293256),(34, 21, 20343263766266),(33, 156, -1616706248119712),(32, 35, -335906282576223),(31, 70, -762513591705226),(30, 21, -230856046503454),(29, 21, -230856046503454),(28, 10, -111018762888008),(27, 2, -21936059872938),(26, 159, -199392426982975),(25, 36, -30601272552216),(24, 72, 34681397251392),(23, 22, -2464398998020),(22, 22, -2464398998020),(21, 11, -7873199349494),(20, 3, -3376292902011),(19, 51, -600861807089887),(18, 9, -100229756145054),(17, 14, -152068769066880),(16, 3, -30827029541052),(15, 28, -340417948754872),(14, 6, -69428432786628),(13, 11, -133158951221414),(12, 3, -34721356999599),(11, 11, -133158951221414),(10, 3, -34721356999599),(9, 8, -96483947979940),(8, 2, -23547345349402),(7, 3, -35321018024103),(6, 1, -11577117949466),(5, 3, -34727069484627),(4, 1, -11577117949466),(3, 2, -23154235898932),(2, 1, -11578070030304),(1, 1, -11578070030304),(0, 1, -11578546070723)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,46,[]⟩,⟨2,32,[]⟩]
def batchB002 : List Choice := [⟨3,25,[]⟩,⟨5,21,[]⟩,⟨7,18,[]⟩,⟨9,16,[]⟩]
def batchB006 : List Choice := [⟨11,13,[]⟩,⟨13,14,[]⟩,⟨15,12,[]⟩,⟨23,12,[]⟩,⟨31,8,[]⟩,⟨39,9,[]⟩,⟨47,6,[]⟩,⟨55,6,[]⟩,⟨63,4,[]⟩]
def batchB015 : List Choice := [⟨87,6,[]⟩,⟨95,4,[]⟩,⟨119,3,[]⟩,⟨127,2,[]⟩,⟨139,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨269,7,[]⟩,⟨271,6,[]⟩,⟨287,4,[]⟩,⟨303,3,[]⟩,⟨319,2,[]⟩,⟨351,2,[]⟩,⟨383,1,[]⟩,⟨399,0,[]⟩,⟨415,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB006 batchB015))⟩
end NOTTKernel.R01111

namespace NOTTKernel.R01111
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01111

namespace NOTTKernel.R01111
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01111

namespace NOTTKernel.R01111
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01111

namespace NOTTKernel.R01111
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01111

namespace NOTTKernel.R01111
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01111

namespace NOTTKernel.R01111
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01111

namespace NOTTKernel.R01111
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01111

namespace NOTTKernel.R01111
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB006 passB015))
end NOTTKernel.R01111

namespace NOTTKernel.R01111
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,11,13],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01111
