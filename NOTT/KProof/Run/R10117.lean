import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10117
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,15,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007909933104,[],[[113716430296000000,2,1,2],[85639711528600000,4,4,5],[34346371393970000,7,5,6],[22753173475580000000,1,7],[1160308533477000000000,5,6,7],[9887416380000000,1,0],[9887416380000000,1,1],[9887416380000000,1,2],[9887416380000000,1,3],[9887416380000000,1,4],[9887416380000000,1,5],[9887416380000000,1,6]]⟩
def wire : List Int := (([8,7,-18345133260359,20,0,0,0,2282238539021,0,0,1,1,0,2281249797383,0,1,0,988741638,2,1,0,6921191463,0,1,0,2275317347558,3,2,1,5932449825,0,2,2,1977483276,1,4550634695116,5,2,1,4616935371658,0,1,1,-4671371148550,7,3,1,2341618024100] ++ [0,2,5,6825952042674,3,-7007056722825,15,4,1,4416962586930,0,1,7,-8301378251320,21,3,1,3697203804742,0,1,5,2759194700748,23,4,1,1421886457184,0,2,21,9101269390232,7,3678926267664,31,5,1,3497231020014,0,2,23,-10376722814150,15,4598657834580,47,5,1,921709050192,0,1]) ++ ([15,17476267683690,63,6,1,1977483276,0,2,47,5518389401496,31,20971521220428,79,5,1,5529993917735,0,1,15,-5565156654025,95,6,1,4610262350819,0,2,79,5518389401496,31,-6678187984830,111,6,1,2034740380997,0,2,79,20971521220428,47,-6678187984830,127,7,1,1115008814081,0,3,111,6438120968412] ++ [95,24466774757166,63,-7791219315635,207,6,1,4414985103654,0,1,79,6690052884486,223,7,1,3495253536738,0,2,207,6438120968412,95,7805061698567,239,7,1,919731566916,0,2,207,24466774757166,111,7805061698567,255,8,1,0,0,3,239,7357852535328,223,27962028293904,127,8920070512648]))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,207,223,239,255],20,255,-18345133260359,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2282238539021,0,10672813978964,[],[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,207,223,239,255]⟩] [⟨1,2281249797383,0,12946153843246,[(0, 988741638)],[1,3,5,7,15,21,23,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,6921191463,0,8397496631406,[(0, 2275317347558)],[2,3,7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩] [⟨3,5932449825,0,8395519148130,[(2, 1977483276),(1, 4550634695116)],[3,7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4616935371658,0,22228527913629,[(1, -4671371148550)],[5,7,15,21,23,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2341618024100,0,15402575870955,[(5, 6825952042674),(3, -7007056722825)],[7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4416962586930,0,24123508282199,[(7, -8301378251320)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨7,3697203804742,0,20824918993523,[(5, 2759194700748)],[21,23,31,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,1421886457184,0,11723649603291,[(21, 9101269390232),(7, 3678926267664)],[23,31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨9,3497231020014,0,22100372417441,[(23, -10376722814150),(15, 4598657834580)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,921709050192,0,6647240598509,[(15, 17476267683690)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1977483276,0,1128851197013,[(47, 5518389401496),(31, 20971521220428)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5529993917735,0,36134435454323,[(15, -5565156654025)],[79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4610262350819,0,33386845269814,[(79, 5518389401496),(31, -6678187984830)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,2034740380997,0,15162914233895,[(79, 20971521220428),(47, -6678187984830)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1115008814081,0,8920070512648,[(111, 6438120968412),(95, 24466774757166),(63, -7791219315635)],[127,255]⟩] (List.replicate 79 (default : Site))) (HAppend.hAppend [⟨16,4414985103654,0,31824627292494,[(79, 6690052884486)],[207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3495253536738,0,27962028293904,[(207, 6438120968412),(95, 7805061698567)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,919731566916,0,7357852535328,[(207, 24466774757166),(111, 7805061698567)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(239, 7357852535328),(223, 27962028293904),(127, 8920070512648)],[255]⟩]))))))).toArray,[3,5,7,15,21,23,31,47,63,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(19, 48, 87301687540592),(18, 9, -52688764281939),(17, 13, -288949645150655),(16, 3, -81594471385954),(15, 26, -232708776994366),(14, 6, -91324987358885),(13, 10, -304720153655607),(12, 3, -101664630039412),(11, 10, -42047916205656),(10, 3, -32540357026267),(9, 7, -172863375926873),(8, 4, -60183298096676),(7, 1, -20256320966523),(6, 3, -84969160077337),(5, 3, -60065025323377),(4, 1, -23015515667271),(3, 2, -29861348253130),(2, 1, -16069815912801),(1, 1, -18344144518721),(0, 1, -18345133260359)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,12,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩,⟨15,6,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,6,[]⟩,⟨63,2,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10117

namespace NOTTKernel.R10117
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10117

namespace NOTTKernel.R10117
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10117

namespace NOTTKernel.R10117
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10117

namespace NOTTKernel.R10117
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10117

namespace NOTTKernel.R10117
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10117

namespace NOTTKernel.R10117
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,15,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10117
