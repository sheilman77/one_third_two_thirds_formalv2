import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07494
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,7,3,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003516392272,[],[[362233481720900000,0,1,2],[534966975075300000,0,3,4],[11523040706900000,0,5,6],[22819125624250000,2,1,2],[22819125624250000000,25,6,20,157],[5023417530000000,1,0],[5023417530000000,1,1],[5023417530000000,1,2],[5023417530000000,1,3],[5023417530000000,1,4],[5023417530000000,1,5],[5023417530000000,1,6]]⟩
def wire : List Int := (([7,1,-6330526269829,19,0,0,0,459898904756,0,0,1,1,1,459396563003,0,1,0,502341753,2,1,1,3014050518,0,1,0,456884854238,3,2,1,2511708765,0,2,2,1004683506,1,913769708476,5,2,1,915276733735,0,1,1,2710574475745,7,3,1,458391879497] ++ [0,2,5,1370654562714,3,-1367640512196,13,3,1,914774391982,0,1,5,1507025259,15,4,1,457889537744,0,2,13,1827539416952,7,2009367012,23,4,1,457889537744,0,1,7,5351679117765,31,5,1,457387195991,0,2,23,2511708765,15,2511708765,35,3,1,2009367012,0,1]) ++ ([3,1507025259,39,4,1,457889537744,0,2,35,-1823520682928,7,2009367012,47,5,1,457387195991,0,2,39,2511708765,15,2511708765,55,5,1,457387195991,0,2,39,5352181459518,23,2511708765,63,6,1,456884854238,0,3,55,3014050518,47,3014050518,31,3014050518,87,5,1,1004683506] ++ [0,1,23,2399654678259,95,6,1,502341753,0,2,87,3014050518,31,2856539532497,119,6,1,502341753,0,2,87,3014050518,55,2741309125428,127,7,1,0,0,3,119,3516392271,95,3516392271,63,3198193979666]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,35,39,47,55,63,87,95,119,127],19,127,-6330526269829,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,459898904756,0,1839595619024,[],[0,1,2,3,5,7,13,15,23,31,35,39,47,55,63,87,95,119,127]⟩] [⟨1,459396563003,0,2295475789756,[(0, 502341753)],[1,3,5,7,13,15,23,31,35,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend [⟨2,3014050518,0,1382710764786,[(0, 456884854238)],[2,3,7,15,23,31,35,39,47,55,63,87,95,119,127]⟩] [⟨3,2511708765,0,1381706081280,[(2, 1004683506),(1, 913769708476)],[3,7,15,23,31,35,39,47,55,63,87,95,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,915276733735,0,4235231563259,[(1, 2710574475745)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,458391879497,0,2864577000545,[(5, 1370654562714),(3, -1367640512196)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,914774391982,0,4690107050485,[(5, 1507025259)],[13,15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,457889537744,0,2862567633533,[(13, 1827539416952),(7, 2009367012)],[15,31,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,457889537744,0,2406185121048,[(7, 5351679117765)],[23,31,55,63,87,95,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,457387195991,0,2860055924768,[(23, 2511708765),(15, 2511708765)],[31,63,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2009367012,0,1380199056021,[(3, 1507025259)],[35,39,47,55,63,119,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,457889537744,0,3203719738949,[(35, -1823520682928),(7, 2009367012)],[39,47,55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,457387195991,0,3201208030184,[(39, 2511708765),(15, 2511708765)],[47,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,457387195991,0,2744825517699,[(39, 5352181459518),(23, 2511708765)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,456884854238,0,3198193979666,[(55, 3014050518),(47, 3014050518),(31, 3014050518)],[63,127]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨15,1004683506,0,6530442789,[(23, 2399654678259)],[87,95,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,502341753,0,3516392271,[(87, 3014050518),(31, 2856539532497)],[95,127]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨17,502341753,0,3516392271,[(87, 3014050518),(55, 2741309125428)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,0,0,0,[(119, 3516392271),(95, 3516392271),(63, 3198193979666)],[127]⟩]))))))).toArray,[1,2,3,5,7,13,15,23,31,35,39,47,55,63,87,95,119]⟩
def initial : Sparse.Cells := [(18, 45, 37760579721266),(17, 11, 24271205557161),(16, 10, 8728164075589),(15, 3, 6981034522378),(14, 24, -72069289661159),(13, 8, -4649344120195),(12, 9, -49234593427574),(11, 5, -31199857031681),(10, 2, -11285876901167),(9, 7, -18257689325822),(8, 3, -217929512399),(7, 4, -18057341774778),(6, 1, -3617942427072),(5, 3, -16272966865694),(4, 1, -3619449452331),(3, 2, -11288890951685),(2, 1, -5873641415591),(1, 1, -6330023928076),(0, 1, -6330526269829)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,69,[]⟩]
def hB001P00000_1 : List Nat := [1,94]
def hB001P00000_2 : List Nat := [137,138,156]
def batchB001 : List Choice := [⟨2,157,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨3,45,[28]⟩,⟨5,10,[]⟩,⟨7,10,[]⟩,⟨13,3,[]⟩,⟨15,4,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨35,15,[]⟩]
def batchB010 : List Choice := [⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB010))⟩
end NOTTKernel.R07494

namespace NOTTKernel.R07494
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07494

namespace NOTTKernel.R07494
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07494

namespace NOTTKernel.R07494
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07494

namespace NOTTKernel.R07494
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07494

namespace NOTTKernel.R07494
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 15, 17106356069182912542762012094470848245450639396746684182385037256140436619726003283275016861861133932234690330237985011371974279542465694423678879085631830882127406021208711639714559335253628998357555895502130966375591296663863726106277537838030249588105974543091111214773815797225491768044008490353091855867823760391035549223175600846766019106205648844322965079911331476054255012241839797520370365895728445058870067805525013863696218089760271000302809981388993690461284126482576156393756471791235090)] 7 3469393624796525238274)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 6, 229258370752136541232050444143521009875606369599284322967177929056062865188188094102837119144814731447943439172707482581895684055279868936901872844101156113768012656329020316144698011232150015893748472090642)] 1 47),(Sparse.frame 126 [(2251799813685248, 15, 9179189856862734847509250944193145626784504760167567427343677735588849477358353506836863473941586844393336820458636924588630216490782676102323571025721610021113293445050132927639897373633696587530343598638852618696228167586029507409583835389908059029924139622218136102255809684658430475266260602287313023853948666170516856029314301237036998205407421849832232309142045637756023058269760771251988334815397223637107471844797472817857573724439003504421488405511052472353292004297835424749927205147860780782915602)] 3 197212195),(Sparse.frame 127 [(1125899906842624, 15, 17106356069182912542762012094470848245450639396746684182385037256140436619726003283275016861861133932234690330237985011371974279542465694423678879085631830882127406021208711639714559335253628998357555895502130966375591296663863726106277537838030249588105974543091111214773815797225491768044008490353091855867823760391035549223175600846766019106205648844322965079911331476054255012241839797520370365895728445058870067805525013863696218089760271000302809981388993690461284126482576156393756471791235090)] 6 1694039855857678339)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 157 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 61 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07494

namespace NOTTKernel.R07494
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R07494

namespace NOTTKernel.R07494
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07494

namespace NOTTKernel.R07494
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07494

namespace NOTTKernel.R07494
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB010))
end NOTTKernel.R07494

namespace NOTTKernel.R07494
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,7,3,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07494
