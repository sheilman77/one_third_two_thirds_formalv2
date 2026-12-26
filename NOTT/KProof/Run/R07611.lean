import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,15,79],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040360863272,[],[[35676797207520000,7,5,6],[1720569867789000000000,5,6,7],[1432320279248000,12,4,6],[163971506610550000000,25,7,20,173],[50451079090000000,1,0],[50451079090000000,1,1],[50451079090000000,1,2],[50451079090000000,1,3],[50451079090000000,1,4],[50451079090000000,1,5],[50451079090000000,1,6],[50451079090000000,1,7]]⟩
def wire : List Int := (([8,1,-25460468560410,20,0,0,0,3319790995482,0,0,1,1,1,3314745887573,0,1,0,5045107909,2,1,1,3314745887573,0,1,0,5045107909,3,2,1,3309700779664,0,2,2,10090215818,1,10090215818,5,2,1,3309700779664,0,1,1,10090215818,7,3,1,3304655671755] ++ [0,2,5,15135323727,3,15135323727,15,4,1,5906927226228,0,1,7,-10409086217892,21,3,1,1872335392507,0,1,5,4312096161471,23,4,1,1867290284598,0,2,21,20180431636,7,5749461548628,31,5,1,4469561839071,0,2,23,-13011357772365,15,7186826935785,47,5,1,1447455602975,0,1]) ++ ([15,22297358116265,63,6,1,10090215818,0,2,47,8624192322942,31,26756829739518,79,5,1,7460742382741,0,1,15,-7769075782565,95,6,1,6023376995584,0,2,79,8624192322942,31,-9322890939078,111,6,1,3001270759488,0,2,79,26756829739518,47,-9322890939078,127,7,1,1563905372331,0,3,111,10061557710099] ++ [95,31216301362771,63,-10876706095591,207,6,1,5896837010410,0,1,79,9383432233986,223,7,1,4459471623253,0,2,207,10061557710099,95,10947337606317,239,7,1,1437365387157,0,2,207,31216301362771,111,10947337606317,255,8,1,0,0,3,239,11498923097256,223,35675772986024,127,12511242978648]))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,207,223,239,255],20,255,-25460468560410,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3319790995482,0,19727420767044,[],[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,207,223,239,255]⟩] [⟨1,3314745887573,0,19722375659135,[(0, 5045107909)],[1,3,5,7,15,21,23,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,3314745887573,0,21154695938383,[(0, 5045107909)],[2,3,7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩] [⟨3,3309700779664,0,21144605722565,[(2, 10090215818),(1, 10090215818)],[3,7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3309700779664,0,19712285443317,[(1, 10090215818)],[5,7,15,21,23,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3304655671755,0,21129470398838,[(5, 15135323727),(3, 15135323727)],[7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5906927226228,0,32556087322264,[(7, -10409086217892)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨7,1872335392507,0,15400189281846,[(5, 4312096161471)],[21,23,31,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,1867290284598,0,15380008850210,[(21, 20180431636),(7, 5749461548628)],[23,31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨9,4469561839071,0,28391366622575,[(23, -13011357772365),(15, 7186826935785)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,1447455602975,0,10258729205999,[(15, 22297358116265)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,10090215818,0,1634536883057,[(47, 8624192322942),(31, 26756829739518)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,7460742382741,0,49203090443091,[(15, -7769075782565)],[79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,6023376995584,0,43727544341419,[(79, 8624192322942),(31, -9322890939078)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,3001270759488,0,22446260703573,[(79, 26756829739518),(47, -9322890939078)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1563905372331,0,12511242978648,[(111, 10061557710099),(95, 31216301362771),(63, -10876706095591)],[127,255]⟩] (List.replicate 79 (default : Site))) (HAppend.hAppend [⟨16,5896837010410,0,42715224460027,[(79, 9383432233986)],[207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4459471623253,0,35675772986024,[(207, 10061557710099),(95, 10947337606317)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,1437365387157,0,11498923097256,[(207, 31216301362771),(111, 10947337606317)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(239, 11498923097256),(223, 35675772986024),(127, 12511242978648)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(19, 48, 189321226326800),(18, 9, -62490894694734),(17, 13, -351387541600982),(16, 3, -102674783038281),(15, 26, -289368011515948),(14, 6, -119149041382668),(13, 10, -388370807756168),(12, 3, -130825079740239),(11, 10, -45613461309506),(10, 3, -40625778043749),(9, 7, -218158068411209),(8, 4, -80155265736560),(7, 1, -21133237075212),(6, 3, -107517852392544),(5, 3, -76290593738868),(4, 1, -25445333236683),(3, 2, -50890666473366),(2, 1, -25455423452501),(1, 1, -25455423452501),(0, 1, -25460468560410)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,10,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07611

namespace NOTTKernel.R07611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07611

namespace NOTTKernel.R07611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07611

namespace NOTTKernel.R07611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07611

namespace NOTTKernel.R07611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07611

namespace NOTTKernel.R07611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07611

namespace NOTTKernel.R07611
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,15,79],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07611
