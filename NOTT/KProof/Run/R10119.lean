import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,15,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨131040000000000,1311031427051193120,[1,1,1,2,1,3,3,1,4,7,3,10,3,10,6,26,6,32],[[23475803706436536000000,2,1,2],[11877870169685520000000,4,4,5],[1866629557814112000000,7,5,6],[1208156898985545600000000,1,7],[65926194264272160000000000,5,6,7],[11625977087048688000000,20],[789283814155200000000,1,0],[789283814155200000000,1,1],[789283814155200000000,1,2],[789283814155200000000,1,3],[789283814155200000000,1,4],[789283814155200000000,1,5],[789283814155200000000,1,6],[1,33,3,0,1395117250445842560000000000],[1,34,3,1,697558625222921280000000000]]⟩
def wire : List Int := (([8,7,-12560962103764,18,0,0,0,3587816706193,0,0,1,1,0,3587214383380,0,1,0,602322813,2,1,0,4216259687,0,1,0,3583600446506,3,2,1,3613936874,-5323249581982,2,2,1204645626,1,7167200893012,5,2,1,4573973560879,0,1,1,-1973518354998,7,3,1,990373114373] ++ [0,2,5,10750801339518,3,-2960277532497,15,4,1,1912911522691,0,1,7,-3690153633272,21,3,1,3600952196702,0,1,5,2919064092531,23,4,1,17351750196,0,2,21,14334401786024,7,3892085456708,31,5,1,939890158514,0,2,23,-4612692041590,15,4865106820885,47,5,1,974226009803,0,1]) ++ ([15,4693427564440,63,6,1,1204645626,0,2,47,5838128185062,31,5632113077328,79,5,1,2330582759500,0,1,15,-2088356184045,95,6,1,1357561395323,0,2,79,5838128185062,31,-2506027420854,111,6,1,1391897246612,0,2,79,5632113077328,47,-2506027420854,127,7,1,418875882435,0,3,111,6811149549239] ++ [95,6570798590216,63,-2923698657663,239,7,1,973021364177,0,1,111,2932131177045,255,8,1,0,0,2,239,7784170913416,127,3351007059480]))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,239,255],18,255,-12560962103764,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3587816706193,0,5963342453898,[],[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,239,255]⟩] [⟨1,3587214383380,0,9545738254778,[(0, 602322813)],[1,3,5,7,15,21,23,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,4216259687,0,2379742007392,[(0, 3583600446506)],[2,3,7,15,23,31,47,63,79,95,111,127,239,255]⟩] [⟨3,3613936874,-5323249581982,2378537361766,[(2, 1204645626),(1, 7167200893012)],[3,7,15,23,31,47,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4573973560879,0,16089616233781,[(1, -1973518354998)],[5,7,15,21,23,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,990373114373,0,5338814894263,[(5, 10750801339518),(3, -2960277532497)],[7,15,23,31,47,63,79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,1912911522691,0,10924528300030,[(7, -3690153633272)],[15,31,47,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨7,3600952196702,0,15781131223579,[(5, 2919064092531)],[21,23,31,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,17351750196,0,1446729437555,[(21, 14334401786024),(7, 3892085456708)],[23,31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,939890158514,0,6059421479145,[(23, -4612692041590),(15, 4865106820885)],[31,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,974226009803,0,6265436586879,[(15, 4693427564440)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1204645626,0,427308401817,[(47, 5838128185062),(31, 5632113077328)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,2330582759500,0,15759933834758,[(15, -2088356184045)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1357561395323,0,9921805649696,[(79, 5838128185062),(31, -2506027420854)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1391897246612,0,10162156608719,[(79, 5632113077328),(47, -2506027420854)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,418875882435,0,3351007059480,[(111, 6811149549239),(95, 6570798590216),(63, -2923698657663)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨16,973021364177,0,7784170913416,[(111, 2932131177045)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,0,0,0,[(239, 7784170913416),(127, 3351007059480)],[255]⟩])))))).toArray,[3,5,7,15,21,23,31,47,63,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(17, 32, 19663045787861),(16, 6, -35500559148747),(15, 26, -78667604090368),(14, 6, -53093346211017),(13, 10, -90112244616522),(12, 3, -41408477212947),(11, 10, -12799909883793),(10, 3, -21063125967492),(9, 7, -48675960012783),(8, 4, -9677103648266),(7, 1, -11614814043418),(6, 3, -35143408660812),(5, 3, -24072947760996),(4, 1, -14533878135949),(3, 2, -25015815063535),(2, 1, -8977361657258),(1, 1, -12560359780951),(0, 1, -12560962103764)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,75,[]⟩,⟨5,0,[]⟩,⟨7,8,[]⟩,⟨15,4,[]⟩,⟨21,4,[]⟩]
def batchB005 : List Choice := [⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R10119

namespace NOTTKernel.R10119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10119

namespace NOTTKernel.R10119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10119

namespace NOTTKernel.R10119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10119

namespace NOTTKernel.R10119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10119

namespace NOTTKernel.R10119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10119

namespace NOTTKernel.R10119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R10119

namespace NOTTKernel.R10119
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,15,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10119
