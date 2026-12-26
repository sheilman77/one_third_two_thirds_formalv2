import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,13,23],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005624707365,[],[[301386052931900000,0,7,8],[151482589882700000,4,1,2],[109634392025600000,4,5,6],[14802982525920000,7,6,7],[137984550017900000,4,7,8],[1514825898827000000,27,9418],[6249674850000000,1,0],[6249674850000000,1,1],[6249674850000000,1,2],[6249674850000000,1,3],[6249674850000000,1,4],[6249674850000000,1,5],[6249674850000000,1,6],[6249674850000000,1,7],[6249674850000000,1,8]]⟩
def wire : List Int := (([9,6,-13262861502122,32,0,0,0,1630729931622,-9088955392962,0,1,1,0,1740384289572,-9088955392962,1,0,-109654357950,2,1,1,4999739876,0,1,0,1625730191746,3,2,1,114654097826,0,2,2,-219308715900,1,3251460383492,5,2,1,3144305895480,-9088955392962,1,1,-2807843211816,7,3,1,1518575703734] ++ ([0,2,5,4877190575238,3,-4211764817724,9,2,1,1739759322087,-9088955392962,1,1,1249934970,11,3,1,114029130341,0,2,9,4877190575238,3,1874902455,13,3,1,3612061811090,-9088955392962,2,9,-5616907467009,5,-1403267746830,15,4,1,1986331619344,0,3,13,6502920766984,11,-7489209956012,7,-1871023662440,23,4] ++ [1,1698217326058,0,1,7,-718566489296,31,5,1,2245787079063,0,2,23,-2737848765025,15,-1297277298595,55,5,1,521434600923,0,1,23,5883913625675,63,6,1,1069004353928,0,2,55,-3285418518030,31,7060696350810,95,6,1,1413465811166,0,1,31,4993927607382,127,7,1,236683086031,0,2])) ++ (([95,8237479075945,63,5826248875279,141,4,1,3611436843605,-9088955392962,1,13,2499869940,143,5,1,1985706651859,0,2,141,8128650958730,15,3124837425,159,6,1,2245162111578,0,2,143,-1556732758314,31,3749804910,191,7,1,1068379386443,0,2,159,8237479075945,63,4374772395,223,7,1,1412840843681,0,2] ++ [159,5826248875279,95,4374772395,255,8,1,236058118546,0,3,223,9414261801080,191,6658570143176,127,4999739880,279,5,1,1462159207512,0,1,23,4194151122049,287,6,1,2009728960517,0,2,279,-3285418518030,31,4430209240595,311,6,1,285376482377,0,2,279,7060696350810,55,4430209240595,319,7,1,832946235382]) ++ ([0,3,311,-3832988271035,287,8237479075945,63,4666267359141,351,7,1,1177407692620,0,2,287,5826248875279,95,4666267359141,383,8,1,624967485,0,3,351,9414261801080,319,6658570143176,127,4902325477687,415,7,1,2009103993032,0,2,287,4374772395,159,1652406829822,447,8,1,832321267897,0,3,415,9414261801080] ++ [319,4999739880,191,1888464948368,479,8,1,1176782725135,0,3,415,6658570143176,351,4999739880,223,1888464948368,511,9,1,0,0,4,479,10591044526215,447,7490891411073,383,5624707365,255,2124523066914])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,279,287,311,319,351,383,415,447,479,511],32,511,-13262861502122,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1630729931622,-9088955392962,7030356958544,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,279,287,311,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,1740384289572,-9088955392962,8875395866190,[(0, -109654357950)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,279,287,311,319,351,383,415,447,479,511]⟩] [⟨2,4999739876,0,5404626766798,[(0, 1625730191746)],[2,3,7,11,15,23,31,55,63,95,127,143,159,191,223,255,279,287,311,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,114654097826,0,5623935482698,[(2, -219308715900),(1, 3251460383492)],[3,7,11,15,23,31,55,63,95,127,143,159,191,223,255,279,287,311,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3144305895480,-9088955392962,14712890875660,[(1, -2807843211816)],[5,7,13,15,23,31,55,63,95,127,141,143,159,191,223,255,279,287,311,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,1518575703734,0,9835700300422,[(5, 4877190575238),(3, -4211764817724)],[7,15,23,31,55,63,95,127,143,159,191,223,255,279,287,311,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,1739759322087,-9088955392962,11107171353514,[(1, 1249934970)],[9,11,13,15,31,63,95,127,141,143,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,114029130341,0,6229980778276,[(9, 4877190575238),(3, 1874902455)],[11,15,31,63,95,127,143,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3612061811090,-9088955392962,20222111501272,[(9, -5616907467009),(5, -1403267746830)],[13,15,31,63,95,127,141,143,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,1986331619344,0,13719190734288,[(13, 6502920766984),(11, -7489209956012),(7, -1871023662440)],[15,31,63,95,127,143,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1698217326058,0,10554266789718,[(7, -718566489296)],[23,31,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,2245787079063,0,15016468032883,[(23, -2737848765025),(15, -1297277298595)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,521434600923,0,4670353164043,[(23, 5883913625675)],[55,63,127,191,255,311,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,1069004353928,0,7955771682073,[(55, -3285418518030),(31, 7060696350810)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,1413465811166,0,10367001882739,[(31, 4993927607382)],[95,127,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,236683086031,0,2129522806794,[(95, 8237479075945),(63, 5826248875279)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨16,3611436843605,-9088955392962,23592490486451,[(13, 2499869940)],[141,143,159,191,223,255,415,447,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,1985706651859,0,15463839527721,[(141, 8128650958730),(15, 3124837425)],[143,159,191,223,255,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,2245162111578,0,17020572286035,[(143, -1556732758314),(31, 3749804910)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,1068379386443,0,8783093210090,[(159, 8237479075945),(63, 4374772395)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1412840843681,0,11538784867994,[(159, 5826248875279),(95, 4374772395)],[223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨21,236058118546,0,2124523066914,[(223, 9414261801080),(191, 6658570143176),(127, 4999739880)],[255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,1462159207512,0,9891902930316,[(23, 4194151122049)],[279,287,311,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨23,2009728960517,0,14901673926486,[(279, -3285418518030),(31, 4430209240595)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,285376482377,0,2831206579506,[(279, 7060696350810),(55, 4430209240595)],[311,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,832946235382,0,6664194850541,[(311, -3832988271035),(287, 8237479075945),(63, 4666267359141)],[319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,1177407692620,0,9419886508445,[(287, 5826248875279),(95, 4666267359141)],[351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,624967485,0,5624707365,[(351, 9414261801080),(319, 6658570143176),(127, 4902325477687)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,2009103993032,0,16905153212153,[(287, 4374772395),(159, 1652406829822)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,832321267897,0,7490891411073,[(415, 9414261801080),(319, 4999739880),(191, 1888464948368)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,1176782725135,0,10591044526215,[(415, 6658570143176),(351, 4999739880),(223, 1888464948368)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,0,0,0,[(479, 10591044526215),(447, 7490891411073),(383, 5624707365),(255, 2124523066914)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,95,127,141,143,159,191,223,255,279,287,311,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(31, 372, 493867472018985),(30, 92, -728153488355035),(29, 104, -600259612425358),(28, 35, -489809521205964),(27, 84, 114672023629596),(26, 25, -177112428761897),(25, 34, -188697160291856),(24, 6, -23012875188297),(23, 14, -178671725645898),(22, 3, -31277439736695),(21, 92, -241748851568338),(20, 32, -354837365243110),(19, 35, -317518358314138),(18, 21, -345899585799858),(17, 10, -144103174069070),(16, 2, -54744711256873),(15, 25, -103824454153810),(14, 11, -131337128320456),(13, 14, -144667079922655),(12, 3, -26208152225817),(11, 11, -186270332001658),(10, 3, -43859893102842),(9, 8, -123818674214981),(8, 2, -54749710996753),(7, 3, -30467821047810),(6, 1, -22460221318064),(5, 3, -41704193634954),(4, 1, -25269314464850),(3, 2, -21977495502856),(2, 1, -11637131310376),(1, 1, -22461471253034),(0, 1, -22351816895084)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,60,[]⟩,⟨3,26,[]⟩]
def batchB002 : List Choice := [⟨5,25,[]⟩,⟨7,11,[]⟩,⟨9,13,[]⟩,⟨11,6,[]⟩,⟨13,7,[]⟩,⟨15,5,[]⟩,⟨23,8,[]⟩,⟨31,4,[]⟩]
def batchB010 : List Choice := [⟨55,15,[8,10,13]⟩,⟨63,8,[2,4,7]⟩,⟨95,4,[]⟩,⟨127,8,[1,3,4,6,7]⟩,⟨141,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,2,[1]⟩,⟨279,2,[]⟩,⟨287,0,[]⟩,⟨311,1,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB010))⟩
end NOTTKernel.R06453

namespace NOTTKernel.R06453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06453

namespace NOTTKernel.R06453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06453

namespace NOTTKernel.R06453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06453

namespace NOTTKernel.R06453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06453

namespace NOTTKernel.R06453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06453

namespace NOTTKernel.R06453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06453

namespace NOTTKernel.R06453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB010))
end NOTTKernel.R06453

namespace NOTTKernel.R06453
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,13,23],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06453
