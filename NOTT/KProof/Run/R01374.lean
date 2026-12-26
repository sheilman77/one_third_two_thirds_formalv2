import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,7,87],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036473408921,[],[[21530775492040000,7,4,5],[33511079498030000,7,5,6],[16801131510170000000,1,7],[1675553974902000000000,5,6,7],[1144706551190000,13,3,5,6],[45591761150000000,1,0],[45591761150000000,1,1],[45591761150000000,1,2],[45591761150000000,1,3],[45591761150000000,1,4],[45591761150000000,1,5],[45591761150000000,1,6]]⟩
def wire : List Int := (([8,5,-12501133432643,28,0,0,0,1712027383820,0,0,1,1,0,1707468207705,0,1,0,4559176115,2,1,0,1707468207705,0,1,0,4559176115,3,2,0,1702909031590,0,2,2,9118352230,1,9118352230,5,2,1,1702909031590,0,1,1,9118352230,7,3,1,4741969136156] ++ ([0,2,5,-9117180313698,3,-9117180313698,9,2,1,558202480400,0,1,1,2298531454610,11,3,1,553643304285,0,2,9,13677528345,3,3447797181915,13,3,1,553643304285,0,2,9,13677528345,5,3447797181915,15,4,1,3592703408851,0,3,13,-12156240418264,11,-12156240418264,7,4597062909220,23,4] ++ [1,2049184985983,0,1,7,10771136600692,31,5,1,899919258678,0,2,23,5746328636525,15,13463920750865,39,4,1,3851168229709,0,1,7,3563203625788,47,5,1,2701902502404,0,2,39,5746328636525,15,4454004532235,55,5,1,1158384079536,0,2,39,13463920750865,23,4454004532235,63,6,1,9118352231])) ++ ([0,3,55,6895594363830,47,16156704901038,31,5344805438682,71,4,1,4737409960040,0,1,7,18236704464,79,5,1,3588144232735,0,2,71,5746328636525,15,22795880580,87,5,1,2044625809867,0,2,71,13463920750865,23,22795880580,95,6,1,895360082562,0,3,87,6895594363830,79,16156704901038,31,27355056696] ++ ([103,5,1,3846609053593,0,2,71,4454004532235,39,22795880580,111,6,1,2697343326288,0,3,103,6895594363830,79,5344805438682,47,27355056696,119,6,1,1153824903420,0,3,103,16156704901038,87,5344805438682,55,27355056696,127,7,1,4559176115,0,4,119,8044860091135,111,18849489051211,95,6235606345129,63,31914232812] ++ [215,6,1,2040066633752,0,1,87,27355056690,223,7,1,890800906447,0,2,215,8044860091135,95,31914232805,247,7,1,1149265727305,0,2,215,6235606345129,119,31914232805,255,8,1,0,0,3,247,9194125818440,223,7126407251576,127,36473408920])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255],28,255,-12501133432643,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1712027383820,0,9037641572085,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend [⟨1,1707468207705,0,9033082395970,[(0, 4559176115)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] [⟨2,1707468207705,0,10177788947160,[(0, 4559176115)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩])) (HAppend.hAppend [⟨3,1702909031590,0,10168670594930,[(2, 9118352230),(1, 9118352230)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1702909031590,0,10168670594930,[(1, 9118352230)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4741969136156,0,21930658317631,[(5, -9117180313698),(3, -9117180313698)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,558202480400,0,6734550941360,[(1, 2298531454610)],[9,11,13,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,553643304285,0,6720873413015,[(9, 13677528345),(3, 3447797181915)],[11,15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,553643304285,0,6720873413015,[(9, 13677528345),(5, 3447797181915)],[13,15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3592703408851,0,18877113831279,[(13, -12156240418264),(11, -12156240418264),(7, 4597062909220)],[15,31,47,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2049184985983,0,11159521716939,[(7, 10771136600692)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,899919258678,0,5413193080414,[(23, 5746328636525),(15, 13463920750865)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,3851168229709,0,20427902756427,[(7, 3563203625788)],[39,47,55,63,103,111,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,2701902502404,0,16225092542770,[(39, 5746328636525),(15, 4454004532235)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1158384079536,0,6963982005562,[(39, 13463920750865),(23, 4454004532235)],[55,63,119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,9118352231,0,68387641732,[(55, 6895594363830),(47, 16156704901038),(31, 5344805438682)],[63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,4737409960040,0,26631594868744,[(7, 18236704464)],[71,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,3588144232735,0,22428784655087,[(71, 5746328636525),(15, 22795880580)],[79,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,2044625809867,0,13167674117879,[(71, 13463920750865),(23, 22795880580)],[87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,895360082562,0,6272079754049,[(87, 6895594363830),(79, 16156704901038),(31, 27355056696)],[95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,3846609053593,0,24238038401093,[(71, 4454004532235),(39, 22795880580)],[103,111,119,127,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,2697343326288,0,18885962460131,[(103, 6895594363830),(79, 5344805438682),(47, 27355056696)],[111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,1153824903420,0,8081333500055,[(103, 16156704901038),(87, 5344805438682),(55, 27355056696)],[119,127,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,4559176115,0,36473408920,[(119, 8044860091135),(111, 18849489051211),(95, 6235606345129),(63, 31914232812)],[127,255]⟩] (List.replicate 87 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,2040066633752,0,15171267342711,[(87, 27355056690)],[215,223,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,890800906447,0,7126407251576,[(215, 8044860091135),(95, 31914232805)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨26,1149265727305,0,9194125818440,[(215, 6235606345129),(119, 31914232805)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,0,0,0,[(247, 9194125818440),(223, 7126407251576),(127, 36473408920)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(27, 160, 580467175712355),(26, 24, -84597793874457),(25, 34, -118345229858486),(24, 6, -56635417158033),(23, 102, 316733045539314),(22, 18, -65950470977688),(21, 28, -372160142106073),(20, 6, -105453095078775),(19, 28, -110872571765803),(18, 6, -56799547498173),(17, 11, -206629474318324),(16, 3, -64759198540596),(15, 28, 17632479132192),(14, 6, -32871020779236),(13, 11, -160544904341112),(12, 3, -54124297776624),(11, 11, -66841775667360),(10, 3, -32500498851912),(9, 8, -159291628731943),(8, 2, -19224023995956),(7, 3, -28263682718339),(6, 1, -10198042801918),(5, 3, -64813908653988),(4, 1, -12487455904298),(3, 2, -24974911808596),(2, 1, -12496574256528),(1, 1, -12496574256528),(0, 1, -12501133432643)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,6,[]⟩,⟨11,1,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01374

namespace NOTTKernel.R01374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01374

namespace NOTTKernel.R01374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01374

namespace NOTTKernel.R01374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01374

namespace NOTTKernel.R01374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01374

namespace NOTTKernel.R01374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01374

namespace NOTTKernel.R01374
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,7,87],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01374
