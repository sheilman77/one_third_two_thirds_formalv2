import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,15,111],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10044702142488,[],[[49581106110120000,7,4,5],[50474771567990000000,1,7],[55877678110000000,1,0],[55877678110000000,1,1],[55877678110000000,1,2],[55877678110000000,1,3],[55877678110000000,1,4],[55877678110000000,1,5],[55877678110000000,1,6]]⟩
def wire : List Int := (([8,2,-45802244695894,24,0,0,0,5086591531475,0,0,1,1,0,5081003763664,0,1,0,5587767811,2,1,1,5081003763664,0,1,0,5587767811,3,2,1,6307754388221,0,2,2,-2453501249114,1,-2453501249114,5,2,1,5075415995853,0,1,1,11175535622,7,3,1,6302166620410] ++ [0,2,5,-3680251873671,3,16763303433,9,2,1,5075415995853,0,1,1,11175535622,11,3,1,6302166620410,0,2,9,-3680251873671,3,16763303433,13,3,1,5069828228042,0,2,9,16763303433,5,16763303433,15,4,1,6296578852599,0,3,13,-4907002498228,11,22351071244,7,22351071244,23,4]) ++ ([1,106129849220,0,1,7,24784147084760,31,5,1,100542081409,0,2,23,27938839055,15,30980183855950,35,3,1,11260277231422,0,1,3,-14857568529603,39,4,1,11254689463611,0,2,35,22351071244,7,-19810091372804,43,4,1,11254689463611,0,2,35,22351071244,11,-19810091372804,47,5,1,11249101695800] ++ ([0,3,43,27938839055,39,27938839055,15,-24762614216005,55,5,1,5058652692421,0,2,39,30980183855950,23,-24762614216005,63,6,1,5053064924610,0,3,55,33526606866,47,37176220627140,31,-29715137059206,79,5,1,6290991084788,0,1,15,27938839055,95,6,1,94954313598,0,2,79,37176220627140,31,33526606866] ++ [111,6,1,11243513927989,0,2,79,-29715137059206,47,33526606866,127,7,1,5047477156799,0,3,111,43372257398330,95,-34667659902407,63,39114374677,239,7,1,6196036771190,0,1,111,35332340097593,255,8,1,0,0,2,239,49568294169520,127,40379817254392])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,239,255],24,255,-45802244695894,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5086591531475,0,26894281312428,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,239,255]⟩] [⟨1,5081003763664,0,26888693544617,[(0, 5587767811)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,5081003763664,0,28121031936985,[(0, 5587767811)],[2,3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,6307754388221,0,30574533186099,[(2, -2453501249114),(1, -2453501249114)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5075415995853,0,26877518008995,[(1, 11175535622)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6302166620410,0,30557769882666,[(5, -3680251873671),(3, 16763303433)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,5075415995853,0,31835628620006,[(1, 11175535622)],[9,11,13,15,31,43,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6302166620410,0,36748218886045,[(9, -3680251873671),(3, 16763303433)],[11,15,31,43,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,5069828228042,0,31818865316573,[(9, 16763303433),(5, 16763303433)],[13,15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6296578852599,0,36725867814801,[(13, -4907002498228),(11, 22351071244),(7, 22351071244)],[15,31,47,63,79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,106129849220,0,5773622797906,[(7, 24784147084760)],[23,31,55,63,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,100542081409,0,5745683958851,[(23, 27938839055),(15, 30980183855950)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,11260277231422,0,71454993163129,[(3, -14857568529603)],[35,39,43,47,55,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,11254689463611,0,71432642091885,[(35, 22351071244),(7, -19810091372804)],[39,47,55,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,11254689463611,0,77623091095264,[(35, 22351071244),(11, -19810091372804)],[43,47,63,111,127,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,11249101695800,0,77595152256209,[(43, 27938839055),(39, 27938839055),(15, -24762614216005)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5058652692421,0,40452458235935,[(39, 30980183855950),(23, -24762614216005)],[55,63,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,5053064924610,0,40418931629069,[(55, 33526606866),(47, 37176220627140),(31, -29715137059206)],[63,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,6290991084788,0,42888377979125,[(15, 27938839055)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,94954313598,0,5712157351985,[(79, 37176220627140),(31, 33526606866)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,11243513927989,0,83752074652722,[(79, -29715137059206),(47, 33526606866)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,5047477156799,0,40379817254392,[(111, 43372257398330),(95, -34667659902407),(63, 39114374677)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨22,6196036771190,0,49568294169520,[(111, 35332340097593)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(239, 49568294169520),(127, 40379817254392)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(23, 108, 458654368154429),(22, 26, -965306647992796),(21, 82, -3175959647120439),(20, 26, -1883947490530214),(19, 19, -311817487538265),(18, 8, -392858870061928),(17, 37, -1450635055125856),(16, 8, -322500553530829),(15, 18, -1253971002918226),(14, 5, -331533548403184),(13, 5, -331533548403184),(12, 2, -126215453413600),(11, 11, -216737175168983),(10, 3, -71580081759380),(9, 8, -393082380774368),(8, 2, -91537436178056),(7, 3, -145932523013660),(6, 1, -45785481392461),(5, 3, -145932523013660),(4, 1, -45785481392461),(3, 2, -96500316354394),(2, 1, -45796656928083),(1, 1, -45796656928083),(0, 1, -45802244695894)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,81,[]⟩]
def batchB001 : List Choice := [⟨3,61,[]⟩]
def batchB002 : List Choice := [⟨5,63,[]⟩]
def batchB003 : List Choice := [⟨7,36,[]⟩,⟨9,32,[]⟩,⟨11,11,[]⟩]
def batchB006 : List Choice := [⟨13,18,[]⟩,⟨15,10,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB006)))⟩
end NOTTKernel.R04440

namespace NOTTKernel.R04440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04440

namespace NOTTKernel.R04440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04440

namespace NOTTKernel.R04440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04440

namespace NOTTKernel.R04440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04440

namespace NOTTKernel.R04440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04440

namespace NOTTKernel.R04440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04440

namespace NOTTKernel.R04440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04440

namespace NOTTKernel.R04440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04440

namespace NOTTKernel.R04440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB006)))
end NOTTKernel.R04440

namespace NOTTKernel.R04440
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,15,111],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04440
