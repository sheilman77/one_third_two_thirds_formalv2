import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07382
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,7,31,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001971046183,[],[[775380248192300000,0,0,1],[194535967530400000,0,5,6],[15041892138700000000,25,6,20,157],[2815780260000000,1,0],[2815780260000000,1,1],[2815780260000000,1,2],[2815780260000000,1,3],[2815780260000000,1,4],[2815780260000000,1,5],[2815780260000000,1,6]]⟩
def wire : List Int := ([7,1,-5608752295181,14,0,0,0,302808888956,0,0,1,1,1,302527310930,0,1,0,281578026,2,1,1,302527310930,0,1,0,7754084059949,3,2,1,302245732904,0,2,2,563156052,1,563156052,5,2,1,302245732904,0,1,1,563156052,7,3,1,301964154878] ++ ([0,2,5,844734078,3,844734078,11,3,1,301964154878,0,1,3,844734078,15,4,1,301682576852,0,2,11,1126312104,7,1126312104,23,4,1,301682576852,0,1,7,1126312104,31,5,1,301400998826,0,2,23,1407890130,15,1407890130,63,6,1,301119420800,0,1] ++ [31,1689468156,79,5,1,563156052,0,1,15,3450956779304,95,6,1,281578026,0,2,79,1689468156,31,3752076200104,127,7,1,0,0,2,95,1971046182,63,2107835945600]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,63,79,95,127],14,127,-5608752295181,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,302808888956,0,2113749084146,[],[0,1,2,3,5,7,11,15,23,31,63,79,95,127]⟩] (HAppend.hAppend [⟨1,302527310930,0,2113467506120,[(0, 281578026)],[1,3,5,7,11,15,23,31,63,79,95,127]⟩] [⟨2,302527310930,0,2113467506120,[(0, 7754084059949)],[2,3,7,11,15,23,31,63,79,95,127]⟩])) (HAppend.hAppend [⟨3,302245732904,0,2112904350068,[(2, 563156052),(1, 563156052)],[3,7,11,15,23,31,63,79,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,302245732904,0,2112904350068,[(1, 563156052)],[5,7,15,23,31,63,79,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,301964154878,0,2112059615990,[(5, 844734078),(3, 844734078)],[7,15,23,31,63,79,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,301964154878,0,2112059615990,[(3, 844734078)],[11,15,31,63,79,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,301682576852,0,2110933303886,[(11, 1126312104),(7, 1126312104)],[15,31,63,79,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,301682576852,0,2110933303886,[(7, 1126312104)],[23,31,63,95,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨9,301400998826,0,2109525413756,[(23, 1407890130),(15, 1407890130)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,301119420800,0,2107835945600,[(31, 1689468156)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,563156052,0,3660514338,[(15, 3450956779304)],[79,95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,281578026,0,1971046182,[(79, 1689468156),(31, 3752076200104)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,0,0,0,[(95, 1971046182),(63, 2107835945600)],[127]⟩])))))).toArray,[1,2,3,5,7,11,15,23,31,63,79,95]⟩
def initial : Sparse.Cells := [(13, 21, 8509947032669),(12, 13, 13182941674814),(11, 5, 4732706285761),(10, 8, -21561305807311),(9, 8, -21574821552559),(8, 3, -9064007062840),(7, 5, -12522077610759),(6, 2, -3460323172127),(5, 3, -9067385999152),(4, 1, -5607907561103),(3, 2, -3462012640283),(2, 1, 2145331764768),(1, 1, -5608470717155),(0, 1, -5608752295181)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,38,40,54,56,73,75,80,96]
def hB000P00000_2 : List Nat := [98,105,107,127,129,139,157,158]
def batchB000 : List Choice := [⟨1,159,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,0,[]⟩,⟨3,7,[]⟩,⟨5,36,[1,18,35]⟩,⟨7,6,[5]⟩,⟨11,4,[]⟩,⟨15,3,[]⟩,⟨23,4,[3]⟩,⟨31,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R07382

namespace NOTTKernel.R07382
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07382

namespace NOTTKernel.R07382
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07382

namespace NOTTKernel.R07382
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07382

namespace NOTTKernel.R07382
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 12, 12556460933572283799866418196602562965448716487327341068994766498532088927470633593449818660974442592183904042678587704664137802658422375808501996836480233964517959923044851997837943470118862595986441724385737987260018787582812263536159008506684450729372363448633341135805546349410776944920274916722302627671291338821836180178940248999739476877100424112129041550806042743253746999406605)] 9 19502241903936826328473409537)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(1125899906842624, 2, 4259888749316643291159718395936163613544413371822094255977455591437)] 1 63),(Sparse.frame 127 [(281474976710656, 12, 12556460933572283799866418196602562965448716487327341068994766498532088927470633593449818660974442592183904042678587704664137802658422375808501996836480233964517959923044851997837943470118862595986441724385737987260018787582812263536159008506684450729372363448633341135805546349410776944920274916722302627671291338821836180178940248999739476877100424112129041550806042743253746999406605)] 8 9522579054656653480699907)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 159 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 63 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07382

namespace NOTTKernel.R07382
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07382

namespace NOTTKernel.R07382
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07382

namespace NOTTKernel.R07382
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R07382

namespace NOTTKernel.R07382
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,7,31,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07382
