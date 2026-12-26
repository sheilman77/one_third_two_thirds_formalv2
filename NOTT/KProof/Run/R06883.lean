import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06883
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035459821040,[],[[376216277632400000,4,3,4],[5789288433600000,3,5,6,5],[30099710187410000,7,6,7],[158498666029950000000,25,7,20,173],[44324776300000000,1,0],[44324776300000000,1,1],[44324776300000000,1,2],[44324776300000000,1,3],[44324776300000000,1,4],[44324776300000000,1,5],[44324776300000000,1,6],[44324776300000000,1,7]]⟩
def wire : List Int := (([8,1,-24509644374979,32,0,0,0,3205433141635,0,0,1,1,1,3201000664005,0,1,0,4432477630,2,1,1,3949128960714,0,1,0,-743695819079,3,2,1,4218581933201,0,2,2,-538905944974,1,-2035162538392,5,2,1,3475837674736,0,1,1,-549674021462,7,3,1,4493418943932] ++ ([0,2,5,-3052743807588,3,-824511032193,11,3,1,178101229131,0,1,3,12121442112210,15,4,1,452938239862,0,2,11,-1099348042924,7,16161922816280,21,3,1,6959682523314,0,1,5,-10451534545734,23,4,1,7977263792510,0,2,21,-4070325076784,7,-13935379394312,31,5,1,3936783088440,0,2] ++ [23,20202403520350,15,-17419224242890,37,3,1,3408128274527,0,1,5,203128200627,39,4,1,4425709543723,0,2,37,-4070325076784,7,270837600836,47,5,1,385228839653,0,2,39,20202403520350,15,338547001045,53,4,1,6891973123105,0,2,37,-13935379394312,21,270837600836,55,5,1,7909554392301,0,3])) ++ (([53,-5087906345980,39,-17419224242890,23,338547001045,63,6,1,3869073688231,0,3,55,24242884224420,47,-20903069091468,31,406256401254,95,6,1,232144179697,0,1,31,22227833452458,127,7,1,164434779488,0,2,95,473965801463,63,25932472361201,130,2,1,3784694181226,0,1,2,328869558976,131,3,1,4054147153713] ++ [0,2,130,-808358917461,3,493304338464,135,4,1,4328984164444,0,2,131,-1099348042924,7,657739117952,139,4,1,13666449643,0,2,131,16161922816280,11,657739117952,143,5,1,288503460374,0,3,139,-1374185053655,135,20202403520350,15,822173897440,151,5,1,7812829013022,0,2,135,-17419224242890,23,822173897440]) ++ ([159,6,1,3772348308952,0,3,151,24242884224420,143,-20903069091468,31,986608676928,167,5,1,4261274764235,0,2,135,338547001045,39,822173897440,175,6,1,220794060165,0,3,167,24242884224420,143,406256401254,47,986608676928,183,6,1,7745119612813,0,3,167,-20903069091468,151,406256401254,55,986608676928,191,7] ++ [1,3704638908743,0,4,183,28283364928490,175,-24386913940046,159,473965801463,63,1151043456416,223,7,1,67709400209,0,2,159,25932472361201,95,1151043456416,255,8,1,0,0,3,223,541675201672,191,29637111269944,127,1315478235904])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,130,131,135,139,143,151,159,167,175,183,191,223,255],32,255,-24509644374979,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3205433141635,0,14945344587150,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,130,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend [⟨1,3201000664005,0,14940912109520,[(0, 4432477630)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩] [⟨2,3949128960714,0,16437168702938,[(0, -743695819079)],[2,3,7,11,15,23,31,39,47,55,63,95,127,130,131,135,139,143,151,159,167,175,183,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4218581933201,0,16976074647912,[(2, -538905944974),(1, -2035162538392)],[3,7,11,15,23,31,39,47,55,63,95,127,131,135,139,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3475837674736,0,19502431377537,[(1, -549674021462)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4493418943932,0,22555175185125,[(5, -3052743807588),(3, -824511032193)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,178101229131,0,4854632535702,[(3, 12121442112210)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,452938239862,0,6393252368845,[(11, -1099348042924),(7, 16161922816280)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,6959682523314,0,40052630554112,[(5, -10451534545734)],[21,23,31,53,55,63,95,127,151,159,183,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,7977263792510,0,44122955630896,[(21, -4070325076784),(7, -13935379394312)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,3936783088440,0,23920552110546,[(23, 20202403520350),(15, -17419224242890)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨11,3408128274527,0,22368884450392,[(5, 203128200627)],[37,39,47,53,55,63,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,4425709543723,0,26439209527176,[(37, -4070325076784),(7, 270837600836)],[39,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,385228839653,0,6236806006826,[(39, 20202403520350),(15, 338547001045)],[47,63,127,175,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,6891973123105,0,46402928475545,[(37, -13935379394312),(21, 270837600836)],[53,55,63,127,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,7909554392301,0,51490834821525,[(53, -5087906345980),(39, -17419224242890),(23, 338547001045)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,3869073688231,0,27247950597105,[(55, 24242884224420),(47, -20903069091468),(31, 406256401254)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,232144179697,0,1692718658088,[(31, 22227833452458)],[95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,164434779488,0,1315478235904,[(95, 473965801463),(63, 25932472361201)],[127,255]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨19,3784694181226,0,19550457316569,[(2, 328869558976)],[130,131,135,139,143,151,159,167,175,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4054147153713,0,20358816234030,[(130, -808358917461),(3, 493304338464)],[131,135,139,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨21,4328984164444,0,25773481991755,[(131, -1099348042924),(7, 657739117952)],[135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,13666449643,0,4196893417750,[(131, 16161922816280),(11, 657739117952)],[139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨23,288503460374,0,5571078471405,[(139, -1374185053655),(135, 20202403520350),(15, 822173897440)],[143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,7812829013022,0,50717031787293,[(135, -17419224242890),(23, 822173897440)],[151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,3772348308952,0,26474147562873,[(151, 24242884224420),(143, -20903069091468),(31, 986608676928)],[159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,4261274764235,0,29493081554318,[(135, 338547001045),(39, 822173897440)],[167,175,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,220794060165,0,5250197329898,[(167, 24242884224420),(143, 406256401254),(47, 986608676928)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,7745119612813,0,57920476198434,[(167, -20903069091468),(151, 406256401254),(55, 986608676928)],[183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,3704638908743,0,29637111269944,[(183, 28283364928490),(175, -24386913940046),(159, 473965801463),(63, 1151043456416)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,67709400209,0,541675201672,[(159, 25932472361201),(95, 1151043456416)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,0,0,0,[(223, 541675201672),(191, 29637111269944),(127, 1315478235904)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,130,131,135,139,143,151,159,167,175,183,191,223]⟩
def initial : Sparse.Cells := [(31, 209, 725187353509441),(30, 44, -18885148723637),(29, 128, -3125285222493679),(28, 30, -1311857832117361),(27, 35, -260449654939299),(26, 10, -265371805352850),(25, 35, -903280973969746),(24, 10, -425191746548265),(23, 16, -161297842718753),(22, 5, -55367331115997),(21, 6, -160492940590862),(20, 3, -77078841450388),(19, 1, -24924470635082),(18, 37, 3301078571909),(17, 9, -33600098503670),(16, 28, -693473741251216),(15, 10, -426192240083386),(14, 2, -74022719976205),(13, 9, -91588429624312),(12, 4, -110198842358018),(11, 1, -24851757718184),(10, 9, -233650599575792),(9, 4, -163472156089823),(8, 1, -35506420464545),(7, 5, -63891936352919),(6, 2, -28089736350353),(5, 3, -82089272365558),(4, 1, -25054885918811),(3, 2, -52332620574773),(2, 1, -25253340194058),(1, 1, -24505211897349),(0, 1, -24509644374979)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,91,[]⟩]
def batchB001 : List Choice := [⟨2,88,[]⟩]
def batchB002 : List Choice := [⟨3,83,[]⟩]
def batchB003 : List Choice := [⟨5,18,[]⟩,⟨7,18,[]⟩]
def hB005P00000_1 : List Nat := [76,77,78,79,81,82,83,84,85,87,88,89,90,91,93,94,95,96]
def hB005P00000_2 : List Nat := [97,99,100,101,102,118,119]
def batchB005 : List Choice := [⟨11,120,(HAppend.hAppend hB005P00000_1 hB005P00000_2)⟩]
def batchB006 : List Choice := [⟨15,24,[18,19]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨37,3,[]⟩,⟨39,4,[]⟩,⟨47,4,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,31,[1,2,3,4,6,7,8,9,10,12,13,14,15,16,18,19,20,21,22,24,25,26,27,29,30]⟩,⟨127,0,[]⟩,⟨130,15,[]⟩]
def batchB019 : List Choice := [⟨131,16,[]⟩,⟨135,4,[]⟩,⟨139,13,[]⟩,⟨143,4,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨167,0,[]⟩,⟨175,1,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB005) (HAppend.hAppend batchB006 batchB019)))⟩
end NOTTKernel.R06883

namespace NOTTKernel.R06883
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06883

namespace NOTTKernel.R06883
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06883

namespace NOTTKernel.R06883
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06883

namespace NOTTKernel.R06883
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06883

namespace NOTTKernel.R06883
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06883

namespace NOTTKernel.R06883
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06883

namespace NOTTKernel.R06883
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06883

namespace NOTTKernel.R06883
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB005P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 14, 10101554661717858523805889212734993161293669827876512853538097900298398188603968837368563989149643653024695355701221197942289587950083406339115751333240627806726162829328305615901808093101421303844309417681199502103382323234191961437211054523136443464738452912304468957747946651740819794947958493857402569650143247199226503528446255409442190217098378496959905968695521689685630474917850622819034140792712457832552699925882830028740053578034242336630925683606139459766251036286537094814305068820721695)] 10 141397225840123525779273122084875)]
theorem rootB005 : Sparse.beginGate view 11 = some sB005P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB005P00000_1 : Sparse.Jobs := [(Sparse.frame 121 [(9007199254740992, 2, 774166613018456667999156849520951404636894031464696080415281355247647)] 1 223),(Sparse.frame 126 [(9007199254740992, 4, 13838887540975812122706265640579113724995354063035717938984748648039816316455096010777781668855962514528013353846260940805591918110816342047)] 1 223),(Sparse.frame 127 [(18014398509481984, 14, 10101554661717858523805889212734993161293669827876512853538097900298398188603968837368563989149643653024695355701221197942289587950083406339115751333240627806726162829328305615901808093101421303844309417681199502103382323234191961437211054523136443464738452912304468957747946651740819794947958493857402569650143247199226503528446255409442190217098378496959905968695521689685630474917850622819034140792712457832552699925882830028740053578034242336630925683606139459766251036286537094814305068820721695)] 5 3924561393645707)]
theorem passB005P00000_1 : Sparse.Segment view sB005P00000_0 0 hB005P00000_1 sB005P00000_1 96 :=
  FilterStep.segment view sB005P00000_0 0 hB005P00000_1 sB005P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB005P00000_2 : Sparse.Segment view sB005P00000_1 96 hB005P00000_2 [] 120 :=
  FilterStep.segment view sB005P00000_1 96 hB005P00000_2 [] 24 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06883

namespace NOTTKernel.R06883
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 11 rootB005 (Sparse.join passB005P00000_1 passB005P00000_2)
end NOTTKernel.R06883

namespace NOTTKernel.R06883
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06883

namespace NOTTKernel.R06883
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB019 : batchB019.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06883

namespace NOTTKernel.R06883
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB005) (Sparse.both passB006 passB019)))
end NOTTKernel.R06883

namespace NOTTKernel.R06883
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06883
