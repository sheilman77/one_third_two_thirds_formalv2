import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,13,13,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000700330824,[],[[313069567701700000,0,1,2],[384237575541400000,0,3,4],[282906067551500000,0,4,5],[4354439611100000,0,6,7],[112589542480000000,1,6],[1432396244010000000,1,7],[875413530000000,1,0],[875413530000000,1,1],[875413530000000,1,2],[875413530000000,1,3],[875413530000000,1,4],[875413530000000,1,5]]⟩
def wire : List Int := (([8,7,-4722902707165,22,0,0,0,155023826767,0,0,1,1,0,154936285414,0,1,0,87541353,2,1,0,154936285414,0,1,0,87541353,3,2,1,154848744061,0,2,2,175082706,1,175082706,5,2,1,154848744061,0,1,1,3130870759723,7,3,1,154761202708] ++ [0,2,5,262624059,3,262624059,13,3,1,154761202708,0,1,5,262624059,15,4,1,154673661355,0,2,13,350165412,7,350165412,19,3,1,154761202708,0,1,3,3842638379473,23,4,1,154673661355,0,2,19,350165412,7,3842725920826,31,5,1,154586120002,0,2]) ++ ([23,437706765,15,437706765,45,4,1,154673661355,0,1,13,2829410840927,47,5,1,154586120002,0,2,45,437706765,15,2829498382280,63,6,1,154498578649,0,2,47,525248118,31,525248118,77,4,1,143502248460,0,1,13,45035816992,79,5,1,143414707107,0,2,77,437706765] ++ ([15,56294771240,95,6,1,143327165754,0,2,79,525248118,31,67553725488,109,5,1,143414707107,0,2,77,2829498382280,45,56294771240,111,6,1,143327165754,0,3,109,525248118,79,2829585923633,47,67553725488,127,7,1,143239624401,0,3,111,612789471,95,612789471,63,78812679736,191,7] ++ [1,11258954248,0,1,63,1046221766918,255,8,1,0,0,2,191,90071633984,127,1145916995208])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,191,255],22,255,-4722902707165,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,155023826767,0,1138131769315,[],[0,1,2,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,191,255]⟩] [⟨1,154936285414,0,1138044227962,[(0, 87541353)],[1,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,191,255]⟩]) (HAppend.hAppend [⟨2,154936285414,0,1138044227962,[(0, 87541353)],[2,3,7,15,19,23,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend [⟨3,154848744061,0,1137869145256,[(2, 175082706),(1, 175082706)],[3,7,15,19,23,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,154848744061,0,1137869145256,[(1, 3130870759723)],[5,7,13,15,23,31,45,47,63,77,79,95,109,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,154761202708,0,1137606521197,[(5, 262624059),(3, 262624059)],[7,15,23,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,154761202708,0,1137606521197,[(5, 262624059)],[13,15,31,45,47,63,77,79,95,109,111,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,154673661355,0,1137256355785,[(13, 350165412),(7, 350165412)],[15,31,47,63,79,95,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,154761202708,0,1137606521197,[(3, 3842638379473)],[19,23,31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,154673661355,0,1137256355785,[(19, 350165412),(7, 3842725920826)],[23,31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,154586120002,0,1136818649020,[(23, 437706765),(15, 437706765)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨11,154673661355,0,1137256355785,[(13, 2829410840927)],[45,47,63,109,111,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,154586120002,0,1136818649020,[(45, 437706765),(15, 2829498382280)],[47,63,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨13,154498578649,0,1136293400902,[(47, 525248118),(31, 525248118)],[63,127,191,255]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,143502248460,0,1147492739562,[(13, 45035816992)],[77,79,95,109,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,143414707107,0,1147055032797,[(77, 437706765),(15, 56294771240)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,143327165754,0,1146529784679,[(79, 525248118),(31, 67553725488)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨17,143414707107,0,1147055032797,[(77, 2829498382280),(45, 56294771240)],[109,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,143327165754,0,1146529784679,[(109, 525248118),(79, 2829585923633),(47, 67553725488)],[111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,143239624401,0,1145916995208,[(111, 612789471),(95, 612789471),(63, 78812679736)],[127,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,11258954248,0,90071633984,[(63, 1046221766918)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(191, 90071633984),(127, 1145916995208)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,191]⟩
def initial : Sparse.Cells := [(21, 54, 10774851184067),(20, 14, 693560211071),(19, 40, -37016391711100),(18, 12, 3045320469677),(17, 2, 2576876247379),(16, 14, -27227477697546),(15, 5, -13947746993819),(14, 1, -1546645965038),(13, 14, -13953544525781),(12, 5, -70557525724),(11, 1, 1237729058897),(10, 9, -13890340473709),(9, 5, -1267562014088),(8, 2, -1760003407266),(7, 4, -12626717820506),(6, 1, -1591681782030),(5, 3, -11036436700124),(4, 1, -1591944406089),(3, 2, -9445280166212),(2, 1, -4722815165812),(1, 1, -4722815165812),(0, 1, -4722902707165)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [84]
def hB000P00000_2 : List Nat := [117]
def batchB000 : List Choice := [⟨3,118,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,65,[]⟩]
def batchB002 : List Choice := [⟨7,41,[]⟩,⟨13,34,[]⟩]
def batchB004 : List Choice := [⟨15,21,[20]⟩,⟨19,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨77,10,[]⟩,⟨79,5,[4]⟩,⟨95,1,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R09827

namespace NOTTKernel.R09827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09827

namespace NOTTKernel.R09827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09827

namespace NOTTKernel.R09827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09827

namespace NOTTKernel.R09827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 14, 76395863441449000764677823247297467687309227587599853286248339702333553736263579153524639125820711311831441199196044061315104166705448614775043246017313709065075789123232659341099242510458704487973966455086766741873512349532670671496515705213674270825681691115774295004448060574948451503378890642382652187979779840899079803047170694887924073176801695095168325513257295188632302796265931536472493112069326239144788808770064923281306393452912037709773672841237)] 8 14361824396348504806537219)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(1125899906842624, 6, 3447161877814232147296539071785574938336501323688197089640780798520464880631036715050381980499686468755007323223228920711697601523160208631711342121207909369875190537743706666640160804071360485437461)] 4 1091320281119),(Sparse.frame 126 [(2251799813685248, 10, 392775917749785287251075513900146835477824705928003976431473732901983466526896520384686966739354604414817365557829175510298713676455549277211661126062339885230179517244602584867914541676765629155880020294665461932314111510528742014822142348707303630121562594257180150561839262685517157773887680145975272652999663044365920858902834362597397)] 2 194639),(Sparse.frame 127 [(562949953421312, 14, 76395863441449000764677823247297467687309227587599853286248339702333553736263579153524639125820711311831441199196044061315104166705448614775043246017313709065075789123232659341099242510458704487973966455086766741873512349532670671496515705213674270825681691115774295004448060574948451503378890642382652187979779840899079803047170694887924073176801695095168325513257295188632302796265931536472493112069326239144788808770064923281306393452912037709773672841237)] 5 1671936409122835)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 118 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 22 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09827

namespace NOTTKernel.R09827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09827

namespace NOTTKernel.R09827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09827

namespace NOTTKernel.R09827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09827

namespace NOTTKernel.R09827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09827

namespace NOTTKernel.R09827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R09827

namespace NOTTKernel.R09827
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,13,13,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09827
