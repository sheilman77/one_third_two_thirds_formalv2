import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,15,7],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002982977684,[],[[506322430216600000,0,2,3],[48852815541300000,0,4,5],[401366222368200000,0,5,6],[174628286290000,7,5,6],[20856124505550000000,25,6,20,157],[4261396690000000,1,0],[4261396690000000,1,1],[4261396690000000,1,2],[4261396690000000,1,3],[4261396690000000,1,4],[4261396690000000,1,5],[4261396690000000,1,6]]⟩
def wire : List Int := (([7,4,-6476561455535,23,0,0,0,420105467793,0,0,1,1,1,419679328124,0,1,0,426139669,2,1,1,419679328124,0,1,0,426139669,3,2,1,419253188455,0,2,2,852279338,1,852279338,5,2,1,419253188455,0,1,1,852279338,7,3,1,423167434842] ++ [0,2,5,-11742739161,3,-11742739161,9,2,1,419253188455,0,1,1,5064076581504,11,3,1,418827048786,0,2,9,1278419007,3,5064502721173,13,3,1,418827048786,0,2,9,1278419007,5,1278419007,15,4,1,422741295173,0,3,13,-15656985548,11,-15656985548,7,1704558676,18,2]) ++ ([1,419253188455,0,1,2,852279338,19,3,1,418827048786,0,2,18,1278419007,3,1278419007,23,4,1,422741295173,0,2,19,-15656985548,7,1704558676,27,4,1,418400909117,0,2,19,5064928860842,11,1704558676,31,5,1,422315155504,0,3,27,-19571231935,23,2130698345,15,2130698345] ++ ([47,5,1,400511940820,0,1,15,599674927178,63,6,1,400085801151,0,2,47,2556838014,31,133376126118,71,4,1,23081633691,0,1,7,5614005428286,79,5,1,22655494022,0,2,71,2130698345,15,6014091229437,87,5,1,22655494022,0,2,71,2130698345,23,6014091229437,95,6] ++ [1,22229354353,0,3,87,2556838014,79,2556838014,31,6414177030588,111,6,1,426139669,0,2,79,621904281531,47,2400514806906,127,7,1,0,0,3,111,2982977683,95,155605480471,63,2800600608057])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,71,79,87,95,111,127],23,127,-6476561455535,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,420105467793,0,2923007284986,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,71,79,87,95,111,127]⟩] [⟨1,419679328124,0,2922581145317,[(0, 426139669)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,71,79,87,95,111,127]⟩]) (HAppend.hAppend [⟨2,419679328124,0,2922581145317,[(0, 426139669)],[2,3,7,11,15,18,19,23,27,31,47,63,71,79,87,95,111,127]⟩] (HAppend.hAppend [⟨3,419253188455,0,2921728865979,[(2, 852279338),(1, 852279338)],[3,7,11,15,19,23,27,31,47,63,71,79,87,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,419253188455,0,2921728865979,[(1, 852279338)],[5,7,13,15,23,31,47,63,71,79,87,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,423167434842,0,2937811991196,[(5, -11742739161),(3, -11742739161)],[7,15,23,31,47,63,71,79,87,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,419253188455,0,2917388479923,[(1, 5064076581504)],[9,11,13,15,27,31,47,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,418827048786,0,2916110060916,[(9, 1278419007),(3, 5064502721173)],[11,15,27,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,418827048786,0,2920450446972,[(9, 1278419007),(5, 1278419007)],[13,15,31,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,422741295173,0,2936107432520,[(13, -15656985548),(11, -15656985548),(7, 1704558676)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨10,419253188455,0,2921728865979,[(2, 852279338)],[18,19,23,27,31,63,87,95,127]⟩] (HAppend.hAppend [⟨11,418827048786,0,2920450446972,[(18, 1278419007),(3, 1278419007)],[19,23,27,31,63,87,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,422741295173,0,2936107432520,[(19, -15656985548),(7, 1704558676)],[23,31,63,87,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,418400909117,0,2914405502240,[(19, 5064928860842),(11, 1704558676)],[27,31,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,422315155504,0,2933976734175,[(27, -19571231935),(23, 2130698345),(15, 2130698345)],[31,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,400511940820,0,2403497784589,[(15, 599674927178)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,400085801151,0,2800600608057,[(47, 2556838014),(31, 133376126118)],[63,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,23081633691,0,160293016830,[(7, 5614005428286)],[71,79,87,95,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,22655494022,0,158162318485,[(71, 2130698345),(15, 6014091229437)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,22655494022,0,158162318485,[(71, 2130698345),(23, 6014091229437)],[87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,22229354353,0,155605480471,[(87, 2556838014),(79, 2556838014),(31, 6414177030588)],[95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,426139669,0,2982977683,[(79, 621904281531),(47, 2400514806906)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(111, 2982977683),(95, 155605480471),(63, 2800600608057)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,47,63,71,79,87,95,111]⟩
def initial : Sparse.Cells := [(22, 87, 52065035575188),(21, 19, 13039776942395),(20, 40, 57611918699024),(19, 9, -5453070030798),(18, 11, 13848686430602),(17, 3, -2619061042209),(16, 28, -103284372886644),(15, 8, -26853975040296),(14, 20, -79118375072820),(13, 6, -8454454540074),(12, 6, -38924948460246),(11, 3, -19422013852563),(10, 1, -6475283036528),(9, 8, -31651374457720),(8, 2, -7884784932876),(7, 3, -4232340946065),(6, 1, -1412058734362),(5, 3, -19461077327067),(4, 1, -6475283036528),(3, 2, -12950566073056),(2, 1, -6476135315866),(1, 1, -6476135315866),(0, 1, -6476561455535)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,94,[28,49,75,78,80,81]⟩]
def batchB001 : List Choice := [⟨2,73,[50,53,55,56]⟩]
def batchB002 : List Choice := [⟨3,44,[24,27,29,30,39,41,43]⟩]
def hB003P00000_1 : List Nat := [1,2,23,24,27,29,40,41,44,62,63,66,68,69,75,76,87,90]
def hB003P00000_2 : List Nat := [103,104,106,108,109,116,120,121,124,131,137,138,144,145,148,150,151,153,154,155,160,164,165,167,168,170,171]
def batchB003 : List Choice := [⟨5,172,(HAppend.hAppend hB003P00000_1 hB003P00000_2)⟩]
def batchB004 : List Choice := [⟨7,82,[1,19,20,23,35,41,47,48,50,52,53,55,56,57,66,70,71,73,74,78,79]⟩,⟨9,0,[]⟩,⟨11,6,[]⟩]
def batchB007 : List Choice := [⟨13,7,[4,6]⟩,⟨15,6,[3,5]⟩,⟨18,18,[14]⟩,⟨19,14,[10]⟩,⟨23,15,[1,7,10,11,13,14]⟩,⟨27,3,[]⟩,⟨31,3,[2]⟩,⟨47,4,[1,3]⟩,⟨63,2,[1]⟩]
def batchB016 : List Choice := [⟨71,85,(steps [(8,62,0,14011393648210007090485323193204100894002052783770210889)])⟩,⟨79,0,[]⟩]
def batchB018 : List Choice := [⟨87,9,[1,2,3,4,5,6]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB007) (HAppend.hAppend batchB016 batchB018)))⟩
end NOTTKernel.R00554

namespace NOTTKernel.R00554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00554

namespace NOTTKernel.R00554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00554

namespace NOTTKernel.R00554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00554

namespace NOTTKernel.R00554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00554

namespace NOTTKernel.R00554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00554

namespace NOTTKernel.R00554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00554

namespace NOTTKernel.R00554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB003P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 14, 6797222420859075964602485750914963927484718965699234452689816175119264476615805650196657745552050775719652803740492016027150554224081949170447077032394635630441069113385989339830653206257031626802075426040697867328336243714047648938716094366179992570313254770609610903854699813399825985758799693548311955333442283767229736604804756937264948860013991873225320588122245351980256946500617655715769089738452130793292372818177133991122594434203994033854209254389936889878)] 10 55164784069385229113504965867525)]
theorem rootB003 : Sparse.beginGate view 5 = some sB003P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB003P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 8, 964816165873565777361157519616795684269253140789692721148411114236053151283383233724223471896722256272295305627998236879500966027223598781762553442897590746884865350185662200864330691061432642168303596537219466851413834393933169953529681667300322106622839556077813219350)] 1 63),(Sparse.frame 126 [(2251799813685248, 12, 31524047029435241346719704327454893713051459013215652869684884191253897645042569210904776501647515161903565161815004892857721406307558488313456138578776038331417374719384857217285640351464621912927634958636217650964855304739509925213151582504274254552213234879172273693021654096692484121756598338360878851548712828760168487597186202317830064765877517060230573547454323107849089966259615399546364493585375254)] 6 3135754927222093847),(Sparse.frame 127 [(1125899906842624, 14, 6797222420859075964602485750914963927484718965699234452689816175119264476615805650196657745552050775719652803740492016027150554224081949170447077032394635630441069113385989339830653206257031626802075426040697867328336243714047648938716094366179992570313254770609610903854699813399825985758799693548311955333442283767229736604804756937264948860013991873225320588122245351980256946500617655715769089738452130793292372818177133991122594434203994033854209254389936889878)] 8 13152309434267337110878221)]
theorem passB003P00000_1 : Sparse.Segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 :=
  Sparse.segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB003P00000_2 : Sparse.Segment view sB003P00000_1 96 hB003P00000_2 [] 172 :=
  Sparse.segment view sB003P00000_1 96 hB003P00000_2 [] 76 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00554

namespace NOTTKernel.R00554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB003 (Sparse.join passB003P00000_1 passB003P00000_2)
end NOTTKernel.R00554

namespace NOTTKernel.R00554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00554

namespace NOTTKernel.R00554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00554

namespace NOTTKernel.R00554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00554

namespace NOTTKernel.R00554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00554

namespace NOTTKernel.R00554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB004 passB007) (Sparse.both passB016 passB018)))
end NOTTKernel.R00554

namespace NOTTKernel.R00554
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,15,7],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00554
