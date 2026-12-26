import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,63,87],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10067468346802,[],[[50000000000000000,7,5,6],[720799019083000000000,5,6,8],[21396004904585000000,32,8,200,1849,9245,3],[74964829780000000,1,0],[74964829780000000,1,1],[74964829780000000,1,2],[74964829780000000,1,3],[74964829780000000,1,4],[74964829780000000,1,5],[74964829780000000,1,6],[74964829780000000,1,7],[74964829780000000,1,8]]⟩
def wire : List Int := (([9,7,-37283061764306,23,0,0,0,4346669327719,0,0,1,1,0,4339172844741,0,1,0,7496482978,2,1,0,4339172844741,0,1,0,7496482978,3,2,1,4331676361763,0,2,2,14992965956,1,14992965956,5,2,1,4331676361763,0,1,1,14992965956,7,3,1,6287728897868] ++ [0,2,5,-5868157608315,3,-5868157608315,15,4,1,6280232414890,0,1,7,29985931912,23,4,1,6280232414890,0,1,7,29985931912,31,5,1,6272735931912,0,2,23,37482414890,15,37482414890,47,5,1,29985931912,0,1,15,31251232414890,63,6,1,22489448934,0,2,47,44978897868]) ++ ([31,37501478897868,71,4,1,9838634376724,0,1,7,-14203621915424,79,5,1,9831137893746,0,2,71,37482414890,15,-17754527394280,87,5,1,9831137893746,0,2,71,37482414890,23,-17754527394280,95,6,1,9823641410768,0,3,87,44978897868,79,44978897868,31,-21305432873136,111,6,1,3580891410768,0,2] ++ ([79,37501478897868,47,-21305432873136,127,7,1,3573394927790,0,3,111,52475380846,95,43751725380846,63,-24856338351992,191,7,1,14992965956,0,1,63,52475380846,255,8,1,3565898444812,0,2,191,-28407243830848,127,59971863824,343,6,1,6265239448934,0,1,87,21395390668872,351,7,1,6257742965956,0,2] ++ [343,52475380846,95,24961289113684,383,8,1,7496482978,0,2,351,50001971863824,127,28527187558496,511,9,1,0,0,2,383,67468346802,255,32093086003308])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,343,351,383,511],23,511,-37283061764306,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4346669327719,0,29218846638595,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,343,351,383,511]⟩] [⟨1,4339172844741,0,29211350155617,[(0, 7496482978)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,343,351,383,511]⟩]) (HAppend.hAppend [⟨2,4339172844741,0,29211350155617,[(0, 7496482978)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,191,255,343,351,383,511]⟩] (HAppend.hAppend [⟨3,4331676361763,0,29196357189661,[(2, 14992965956),(1, 14992965956)],[3,7,15,23,31,47,63,71,79,87,95,111,127,191,255,343,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4331676361763,0,29196357189661,[(1, 14992965956)],[5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,343,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6287728897868,0,35064514797976,[(5, -5868157608315),(3, -5868157608315)],[7,15,23,31,47,63,71,79,87,95,111,127,191,255,343,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6280232414890,0,35034528866064,[(7, 29985931912)],[15,31,47,63,79,95,111,127,191,255,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,6280232414890,0,41277278866064,[(7, 29985931912)],[23,31,63,87,95,127,191,255,343,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,6272735931912,0,41239796451174,[(23, 37482414890),(15, 37482414890)],[31,63,95,127,191,255,351,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,29985931912,0,3783296451174,[(15, 31251232414890)],[47,63,111,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,22489448934,0,3738317553306,[(47, 44978897868),(31, 37501478897868)],[63,127,191,255,383,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,9838634376724,0,66186092598902,[(7, -14203621915424)],[71,79,87,95,111,127,255,343,351,383,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,9831137893746,0,66148610184012,[(71, 37482414890),(15, -17754527394280)],[79,95,111,127,255,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,9831137893746,0,71517306260344,[(71, 37482414890),(23, -17754527394280)],[87,95,127,255,343,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,9823641410768,0,72346381286144,[(87, 44978897868),(79, 44978897868),(31, -21305432873136)],[95,127,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,3580891410768,0,28647131286144,[(79, 37501478897868),(47, -21305432873136)],[111,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,3573394927790,0,28594655905298,[(111, 52475380846),(95, 43751725380846),(63, -24856338351992)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,14992965956,0,3685842172460,[(63, 52475380846)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,3565898444812,0,32093086003308,[(191, -28407243830848),(127, 59971863824)],[255,511]⟩] (HAppend.hAppend (List.replicate 87 (default : Site)) [⟨19,6265239448934,0,50121915591472,[(87, 21395390668872)],[343,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,6257742965956,0,50069440210626,[(343, 52475380846),(95, 24961289113684)],[351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,7496482978,0,67468346802,[(351, 50001971863824),(127, 28527187558496)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨22,0,0,0,[(383, 67468346802),(255, 32093086003308)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,71,79,87,95,111,127,191,255,343,351,383]⟩
def initial : Sparse.Cells := [(22, 105, 826632235502955),(21, 60, 528109138786770),(20, 24, -871003286873574),(19, 6, -226072078417596),(18, 45, -1149713874240795),(17, 9, -68294015683539),(16, 36, -827913651177288),(15, 9, -228894382393683),(14, 18, -1094549264787366),(13, 6, -354444422430828),(12, 6, -354444422430828),(11, 3, -171997055517333),(10, 9, -68766294111153),(9, 3, -35542534730655),(8, 6, -258367569461310),(7, 3, -129296231975325),(6, 3, -129296231975325),(5, 3, -129386189771061),(4, 1, -37260572315372),(3, 2, -74521144630744),(2, 1, -37275565281328),(1, 1, -37275565281328),(0, 1, -37283061764306)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,16,[]⟩,⟨5,16,[]⟩,⟨7,15,[]⟩,⟨15,15,[]⟩,⟨23,4,[]⟩,⟨31,5,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩]
def batchB008 : List Choice := [⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R10232

namespace NOTTKernel.R10232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10232

namespace NOTTKernel.R10232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10232

namespace NOTTKernel.R10232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10232

namespace NOTTKernel.R10232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10232

namespace NOTTKernel.R10232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10232

namespace NOTTKernel.R10232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R10232

namespace NOTTKernel.R10232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,63,87],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10232
