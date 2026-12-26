import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,13,31,255],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004305528964,[],[[356528567122800000,0,5,6],[411211626637700000,0,6,7],[11612990311980000,7,4,5],[7139301952430000000,1,8],[447847228062000000000,5,5,8],[4783921070000000,1,0],[4783921070000000,1,1],[4783921070000000,1,2],[4783921070000000,1,3],[4783921070000000,1,4],[4783921070000000,1,5],[4783921070000000,1,6],[4783921070000000,1,7]]⟩
def wire : List Int := (([9,2,-9593806109034,29,0,0,0,717757332098,0,0,1,1,0,717278939991,0,1,0,478392107,2,1,1,1453767042258,0,1,0,-736009710160,3,2,1,1453288650151,0,2,2,956784214,1,-1472019420320,5,2,1,716800547884,0,1,1,956784214,7,3,1,1452810258044] ++ ([0,2,5,-2208029130480,3,1435176321,9,2,1,716800547884,0,1,1,956784214,11,3,1,1452810258044,0,2,9,-2208029130480,3,1435176321,13,3,1,716322155777,0,2,9,1435176321,5,1435176321,15,4,1,1452331865937,0,3,13,-2944038840640,11,1913568428,7,1913568428,23,4] ++ [1,2391960535,0,1,7,5801673190036,31,5,1,1913568428,0,2,23,2391960535,15,7252091487545,34,2,1,1718893225225,0,1,2,-530252365934,35,3,1,1718414833118,0,2,34,1435176321,3,-795378548901,39,4,1,1717936441011,0,2,35,1913568428,7,-1060504731868,43,4,1,1717936441011])) ++ ([0,2,35,1913568428,11,-1060504731868,47,5,1,1717458048904,0,3,43,2391960535,39,2391960535,15,-1325630914835,55,5,1,267518143502,0,2,39,7252091487545,23,-1325630914835,63,6,1,267039751395,0,3,55,2870352642,47,8702509785054,31,-1590757097802,77,4,1,715843763670,0,1,13,3567199239656] ++ ([79,5,1,1451853473830,0,2,77,-3680048550800,15,3567677631763,95,6,1,1435176321,0,2,79,8702509785054,31,3568156023870,111,6,1,1716979656797,0,2,79,-1590757097802,47,2870352642,127,7,1,266561359288,0,3,111,10152928082563,95,-1855883280769,63,3348744749,159,6,1,1435176321,0,1] ++ [31,4114986619019,191,7,1,266561359288,0,2,159,-1855883280769,63,4115465011126,223,7,1,956784214,0,2,159,3568634415977,95,3348744749,255,8,1,266082967181,0,3,223,-2121009463736,191,3827136856,127,3827136856,511,9,1,0,0,1,255,2394746704629])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,159,191,223,255,511],29,511,-9593806109034,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,717757332098,0,4408636684844,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,159,191,223,255,511]⟩] (HAppend.hAppend [⟨1,717278939991,0,4408158292737,[(0, 478392107)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,77,79,95,111,127,159,191,223,255,511]⟩] [⟨2,1453767042258,0,6617622599538,[(0, -736009710160)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,159,191,223,255,511]⟩])) (HAppend.hAppend [⟨3,1453288650151,0,6616665815324,[(2, 956784214),(1, -1472019420320)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,716800547884,0,4407201508523,[(1, 956784214)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,159,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1452810258044,0,6615230639003,[(5, -2208029130480),(3, 1435176321)],[7,15,23,31,39,47,55,63,79,95,111,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,716800547884,0,5120653311658,[(1, 956784214)],[9,11,13,15,31,43,47,63,77,79,95,111,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1452810258044,0,8065170544405,[(9, -2208029130480),(3, 1435176321)],[11,15,31,43,47,63,79,95,111,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,716322155777,0,5119218135337,[(9, 1435176321),(5, 1435176321)],[13,15,31,47,63,77,79,95,111,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1452331865937,0,8063256975977,[(13, -2944038840640),(11, 1913568428),(7, 1913568428)],[15,31,47,63,79,95,111,127,159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2391960535,0,813557448967,[(7, 5801673190036)],[23,31,55,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,1913568428,0,811165488432,[(23, 2391960535),(15, 7252091487545)],[31,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,1718893225225,0,9660233171170,[(2, -530252365934)],[34,35,39,43,47,55,63,111,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,1718414833118,0,9658797994849,[(34, 1435176321),(3, -795378548901)],[35,39,43,47,55,63,111,127,191,255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,1717936441011,0,9656884426421,[(35, 1913568428),(7, -1060504731868)],[39,47,55,63,111,127,191,255,511]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1717936441011,0,11106824331823,[(35, 1913568428),(11, -1060504731868)],[43,47,63,111,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,1717458048904,0,11104432371288,[(43, 2391960535),(39, 2391960535),(15, -1325630914835)],[47,63,111,127,191,255,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,267518143502,0,2404792938876,[(39, 7252091487545),(23, -1325630914835)],[55,63,127,191,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,267039751395,0,2401922586234,[(55, 2870352642),(47, 8702509785054),(31, -1590757097802)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨19,715843763670,0,5299547219896,[(13, 3567199239656)],[77,79,95,111,127,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,1451853473830,0,8979595770696,[(77, -3680048550800),(15, 3567677631763)],[79,95,111,127,223,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,1435176321,0,277085985642,[(79, 8702509785054),(31, 3568156023870)],[95,127,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,1716979656797,0,12551501924048,[(79, -1590757097802),(47, 2870352642)],[111,127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,266561359288,0,2398573841485,[(111, 10152928082563),(95, -1855883280769),(63, 3348744749)],[127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,1435176321,0,542690560716,[(31, 4114986619019)],[159,191,223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,266561359288,0,2398573841485,[(159, -1855883280769),(63, 4115465011126)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,956784214,0,273737240893,[(159, 3568634415977),(95, 3348744749)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,266082967181,0,2394746704629,[(223, -2121009463736),(191, 3827136856),(127, 3827136856)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨28,0,0,0,[(255, 2394746704629)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,77,79,95,111,127,159,191,223,255]⟩
def initial : Sparse.Cells := [(28, 174, 76620508787914),(27, 174, -340065417817532),(26, 32, 30147384348261),(25, 51, -41265718623707),(24, 11, -3939895270548),(23, 91, -261618234136086),(22, 30, -340598747200380),(21, 21, -5238022596667),(20, 10, -82308088630020),(19, 2, -12047473033472),(18, 40, -181529707709740),(17, 9, -46462165783839),(16, 20, -242440494645180),(15, 6, -70211105651934),(14, 6, -70211105651934),(13, 3, -33843596278836),(12, 1, -10860068185128),(11, 11, -49204748079757),(10, 3, -15786716312670),(9, 8, -91441939549052),(8, 2, -19181871512784),(7, 3, -33191735882778),(6, 1, -9592370932713),(5, 3, -33191735882778),(4, 1, -9592370932713),(3, 2, -21394206172227),(2, 1, -10329815819194),(1, 1, -9593327716927),(0, 1, -9593806109034)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,72,[]⟩]
def batchB001 : List Choice := [⟨3,63,[]⟩]
def batchB002 : List Choice := [⟨5,82,[]⟩]
def batchB003 : List Choice := [⟨7,54,[]⟩,⟨9,26,[]⟩,⟨11,13,[]⟩]
def batchB006 : List Choice := [⟨13,17,[]⟩,⟨15,10,[]⟩,⟨23,53,[]⟩]
def batchB009 : List Choice := [⟨31,14,[]⟩,⟨34,7,[]⟩,⟨35,6,[]⟩,⟨39,7,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨55,8,[]⟩,⟨63,4,[]⟩,⟨77,1,[]⟩,⟨79,0,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB006 batchB009)))⟩
end NOTTKernel.R03722

namespace NOTTKernel.R03722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03722

namespace NOTTKernel.R03722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03722

namespace NOTTKernel.R03722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03722

namespace NOTTKernel.R03722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03722

namespace NOTTKernel.R03722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03722

namespace NOTTKernel.R03722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03722

namespace NOTTKernel.R03722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03722

namespace NOTTKernel.R03722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03722

namespace NOTTKernel.R03722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03722

namespace NOTTKernel.R03722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB006 passB009)))
end NOTTKernel.R03722

namespace NOTTKernel.R03722
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,13,31,255],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03722
