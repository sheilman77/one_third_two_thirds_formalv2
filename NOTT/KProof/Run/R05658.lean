import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,7,55],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003201046400,[],[[145116696064000000,0,3,4],[631801016498300000,0,4,5],[152551956344700000,0,6,7],[705303310930000000,27,8688],[4001308000000000,1,0],[4001308000000000,1,1],[4001308000000000,1,2],[4001308000000000,1,3],[4001308000000000,1,4],[4001308000000000,1,5],[4001308000000000,1,6],[4001308000000000,1,7]]⟩
def wire : List Int := (([8,6,-9248073592410,28,0,0,0,708504357330,-4231819865580,0,1,1,0,708104226530,-4231819865580,1,0,400130800,2,1,1,708104226530,0,1,0,400130800,3,2,1,707704095730,0,2,2,800261600,1,800261600,5,2,1,707704095730,-4231819865580,1,1,800261600,7,3,1,707303964930] ++ ([0,2,5,1200392400,3,1200392400,9,2,1,707704095730,-4231819865580,1,1,800261600,11,3,1,707303964930,0,2,9,1200392400,3,1200392400,13,3,1,707303964930,-4231819865580,2,9,1200392400,5,1200392400,15,4,1,706903834130,0,3,13,1600523200,11,1600523200,7,1600523200,23,4] ++ [1,706903834130,0,1,7,1452767483840,31,5,1,706503703330,0,2,23,2000654000,15,2000654000,39,4,1,706903834130,0,1,7,6319610688183,47,5,1,706503703330,0,2,39,2000654000,15,6320010818983,55,5,1,706503703330,0,2,39,1453167614640,23,2000654000,63,6,1,706103572530])) ++ ([0,3,55,2400784800,47,2400784800,31,2400784800,71,4,1,706903834130,0,1,7,1600523200,79,5,1,706503703330,0,2,71,2000654000,15,2000654000,87,5,1,706503703330,0,2,71,1453167614640,23,2000654000,95,6,1,706103572530,0,3,87,2400784800,79,2400784800,31,2400784800] ++ ([103,5,1,706503703330,0,2,71,6320010818983,39,2000654000,111,6,1,706103572530,0,3,103,2400784800,79,6320410949783,47,2400784800,119,6,1,706103572530,0,3,103,1453567745440,87,2400784800,55,2400784800,127,7,1,705703441730,0,4,119,2800915600,111,2800915600,95,2800915600,63,2800915600] ++ [183,6,1,800261600,0,1,55,5759740213827,191,7,1,400130800,0,2,183,2800915600,63,6465443655557,247,7,1,400130800,0,2,183,2800915600,119,4939924092110,255,8,1,0,0,3,247,3201046400,191,3201046400,127,5645627533840])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255],28,255,-9248073592410,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,708504357330,-4231819865580,5656831196240,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] (HAppend.hAppend [⟨1,708104226530,-4231819865580,5656431065440,[(0, 400130800)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] [⟨2,708104226530,0,5656431065440,[(0, 400130800)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩])) (HAppend.hAppend [⟨3,707704095730,0,5655630803840,[(2, 800261600),(1, 800261600)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,707704095730,-4231819865580,5655630803840,[(1, 800261600)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,707303964930,0,5654430411440,[(5, 1200392400),(3, 1200392400)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,707704095730,-4231819865580,5655630803840,[(1, 800261600)],[9,11,13,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,707303964930,0,5654430411440,[(9, 1200392400),(3, 1200392400)],[11,15,31,47,63,79,95,111,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,707303964930,-4231819865580,5654430411440,[(9, 1200392400),(5, 1200392400)],[13,15,31,47,63,79,95,111,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,706903834130,0,5652829888240,[(13, 1600523200),(11, 1600523200),(7, 1600523200)],[15,31,47,63,79,95,111,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,706903834130,0,4947526577310,[(7, 1452767483840)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,706503703330,0,5650829234240,[(23, 2000654000),(15, 2000654000)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,706903834130,0,5652829888240,[(7, 6319610688183)],[39,47,55,63,103,111,119,127,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,706503703330,0,5650829234240,[(39, 2000654000),(15, 6320010818983)],[47,63,111,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,706503703330,0,4945525923310,[(39, 1453167614640),(23, 2000654000)],[55,63,119,127,183,191,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,706103572530,0,5648428449440,[(55, 2400784800),(47, 2400784800),(31, 2400784800)],[63,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,706903834130,0,5652829888240,[(7, 1600523200)],[71,79,87,95,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,706503703330,0,5650829234240,[(71, 2000654000),(15, 2000654000)],[79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,706503703330,0,4945525923310,[(71, 1453167614640),(23, 2000654000)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,706103572530,0,5648428449440,[(87, 2400784800),(79, 2400784800),(31, 2400784800)],[95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,706503703330,0,5650829234240,[(71, 6320010818983),(39, 2000654000)],[103,111,119,127,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,706103572530,0,5648428449440,[(103, 2400784800),(79, 6320410949783),(47, 2400784800)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,706103572530,0,4943125138510,[(103, 1453567745440),(87, 2400784800),(55, 2400784800)],[119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,705703441730,0,5645627533840,[(119, 2800915600),(111, 2800915600),(95, 2800915600),(63, 2800915600)],[127,255]⟩] (List.replicate 55 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,800261600,0,6001962000,[(55, 5759740213827)],[183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,400130800,0,3201046400,[(183, 2800915600),(63, 6465443655557)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨26,400130800,0,3201046400,[(183, 2800915600),(119, 4939924092110)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,0,0,0,[(247, 3201046400),(191, 3201046400),(127, 5645627533840)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,183,191,247]⟩
def initial : Sparse.Cells := [(27, 160, 51329102632220),(26, 24, 12371504466258),(25, 34, 30618132886929),(24, 6, 6767043759291),(23, 102, -567700203863847),(22, 18, -83330978444613),(21, 28, -81806499057556),(20, 6, -17544368792562),(19, 28, -245650281031320),(18, 6, -46745428018620),(17, 11, -101662787934510),(16, 3, -27732216853230),(15, 28, -157198138721558),(14, 6, -27791397523671),(13, 11, -32164676119697),(12, 3, -8778186358281),(11, 11, -97309287052590),(10, 3, -23378715971310),(9, 8, -73952578275280),(8, 2, -26954985346380),(7, 3, -27737018422830),(6, 1, -13478693065590),(5, 3, -27737018422830),(4, 1, -13478693065590),(3, 2, -18493746400020),(2, 1, -9247673461610),(1, 1, -13479493327190),(0, 1, -13479893457990)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,57,[]⟩]
def batchB001 : List Choice := [⟨3,45,[]⟩]
def batchB002 : List Choice := [⟨5,84,[]⟩]
def batchB003 : List Choice := [⟨7,24,[]⟩,⟨9,64,[]⟩]
def batchB005 : List Choice := [⟨11,14,[]⟩,⟨13,23,[]⟩,⟨15,8,[]⟩,⟨23,8,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,8,[]⟩,⟨79,2,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB005)))⟩
end NOTTKernel.R05658

namespace NOTTKernel.R05658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05658

namespace NOTTKernel.R05658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05658

namespace NOTTKernel.R05658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05658

namespace NOTTKernel.R05658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05658

namespace NOTTKernel.R05658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05658

namespace NOTTKernel.R05658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05658

namespace NOTTKernel.R05658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05658

namespace NOTTKernel.R05658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05658

namespace NOTTKernel.R05658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB005)))
end NOTTKernel.R05658

namespace NOTTKernel.R05658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,7,55],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05658
