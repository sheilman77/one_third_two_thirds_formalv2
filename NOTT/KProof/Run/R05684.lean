import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,9,77],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024435822495,[],[[27312486327310000,7,4,5],[362871291248900000,4,5,6],[139017970679000000000,5,3,6],[34927494196220000000,1,7],[11325542290000000000,5,6,7],[30544778120000000,1,0],[30544778120000000,1,1],[30544778120000000,1,2],[30544778120000000,1,3],[30544778120000000,1,4],[30544778120000000,1,5],[30544778120000000,1,6]]⟩
def wire : List Int := (([8,6,-30485616651532,28,0,0,0,3514130764304,0,0,1,1,0,3650094257171,0,1,0,-135963492867,2,1,1,3511076286492,0,1,0,3054477812,3,2,1,3647039779359,0,2,2,-271926985734,1,6108955624,5,2,1,3647039779359,0,1,1,6108955624,7,3,1,4587007449242] ++ ([0,2,5,-2819903009649,3,-2819903009649,9,2,1,3644499680321,0,1,1,11189153700,11,3,1,3641445202509,0,2,9,9163433436,3,16783730550,13,3,1,3641445202509,0,2,9,9163433436,5,16783730550,15,4,1,4581412872392,0,3,13,-3759870679532,11,-3759870679532,7,22378307400,23,4] ++ [1,1173852491034,0,1,7,13652619832832,31,5,1,1168257914184,0,2,23,27972884250,15,17065774791040,39,4,1,3422318391643,0,1,7,4658756230396,47,5,1,3416723814793,0,2,39,27972884250,15,5823445287995,55,5,1,9163433435,0,2,39,17065774791040,23,5823445287995,63,6,1,3568856585])) ++ ([0,3,55,33567461100,47,20478929749248,31,6988134345594,73,3,1,7122354701068,0,1,9,-10433565062241,75,4,1,7119300223256,0,2,73,12217911248,11,-13911420082988,77,4,1,7119300223256,0,2,73,12217911248,13,-13911420082988,79,5,1,8059267893139,0,3,77,-4699838349415,75,-4699838349415,15,-17389275103735] ++ ([95,6,1,4646112934931,0,2,79,20478929749248,31,-20867130124482,111,6,1,6894578835540,0,2,79,6988134345594,47,-20867130124482,127,7,1,3481423877332,0,3,111,23892084707456,95,8152823403193,63,-24344985145229,205,5,1,3637876345924,0,1,77,17407119386660,207,6,1,4577844015807,0,2,205,-5639806019298] ++ [79,20888543263992,223,7,1,1164689057599,0,2,207,23892084707456,95,24369967141324,239,7,1,3413154958208,0,2,207,8152823403193,111,24369967141324,255,8,1,0,0,3,239,27305239665664,223,9317512460792,127,27851391018656])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,205,207,223,239,255],28,255,-30485616651532,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3514130764304,0,19927262937783,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,205,207,223,239,255]⟩] (HAppend.hAppend [⟨1,3650094257171,0,20202244401329,[(0, -135963492867)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,205,207,223,239,255]⟩] [⟨2,3511076286492,0,19924208459971,[(0, 3054477812)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,3647039779359,0,20196135445705,[(2, -271926985734),(1, 6108955624)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3647039779359,0,20196135445705,[(1, 6108955624)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,205,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4587007449242,0,23016038455354,[(5, -2819903009649),(3, -2819903009649)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3644499680321,0,23809607763965,[(1, 11189153700)],[9,11,13,15,31,47,63,73,75,77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,3641445202509,0,23800444330529,[(9, 9163433436),(3, 16783730550)],[11,15,31,47,63,75,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3641445202509,0,23800444330529,[(9, 9163433436),(5, 16783730550)],[13,15,31,47,63,77,79,95,111,127,205,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4581412872392,0,27560315010061,[(13, -3759870679532),(11, -3759870679532),(7, 22378307400)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1173852491034,0,9363418622522,[(7, 13652619832832)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,1168257914184,0,10494540219021,[(23, 27972884250),(15, 17065774791040)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,3422318391643,0,20605748125567,[(7, 4658756230396)],[39,47,55,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3416723814793,0,23985335622675,[(39, 27972884250),(15, 5823445287995)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,9163433435,0,3539973334527,[(39, 17065774791040),(23, 5823445287995)],[55,63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,3568856585,0,3506405873427,[(55, 33567461100),(47, 20478929749248),(31, 6988134345594)],[63,127,255]⟩] (List.replicate 9 (default : Site)))) (HAppend.hAppend [⟨16,7122354701068,0,44989128446858,[(9, -10433565062241)],[73,75,77,79,95,111,127,205,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,7119300223256,0,49398302082825,[(73, 12217911248),(11, -13911420082988)],[75,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,7119300223256,0,44976910535610,[(73, 12217911248),(13, -13911420082988)],[77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,8059267893139,0,54098140432240,[(77, -4699838349415),(75, -4699838349415),(15, -17389275103735)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,4646112934931,0,33687479602116,[(79, 20478929749248),(31, -20867130124482)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6894578835540,0,51675206806988,[(79, 6988134345594),(47, -20867130124482)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,3481423877332,0,27851391018656,[(111, 23892084707456),(95, 8152823403193),(63, -24344985145229)],[127,255]⟩])) (HAppend.hAppend (List.replicate 77 (default : Site)) (HAppend.hAppend [⟨23,3637876345924,0,27569791148950,[(77, 17407119386660)],[205,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,4577844015807,0,33209597168248,[(205, -5639806019298),(79, 20888543263992)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,1164689057599,0,9317512460792,[(207, 23892084707456),(95, 24369967141324)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,3413154958208,0,27305239665664,[(207, 8152823403193),(111, 24369967141324)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 27305239665664),(223, 9317512460792),(127, 27851391018656)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,205,207,223,239]⟩
def initial : Sparse.Cells := [(27, 168, 386697557525217),(26, 44, -936055290804588),(25, 44, -333466429441376),(24, 18, -530510480196470),(23, 3, -77833135163176),(22, 80, -2183293097285363),(21, 26, -1185914777540016),(20, 26, -866632619653538),(19, 15, -749086075935280),(18, 3, -130054493323156),(17, 4, -174703618835048),(16, 1, -41043956052940),(15, 28, -282253726902271),(14, 6, -77288492705113),(13, 11, -312112285419344),(12, 3, -86468871874763),(11, 11, -195192058587676),(10, 3, -59487281067455),(9, 8, -272314894501291),(8, 2, -61199915015488),(7, 3, -91937620444392),(6, 1, -30610390990699),(5, 3, -100445140565951),(4, 1, -30615471188775),(3, 2, -61369960348229),(2, 1, -30482562173720),(1, 1, -30621580144399),(0, 1, -30485616651532)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,70,[]⟩]
def batchB001 : List Choice := [⟨3,52,[]⟩]
def batchB002 : List Choice := [⟨5,52,[]⟩,⟨7,38,[]⟩]
def batchB004 : List Choice := [⟨9,9,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩,⟨39,12,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R05684

namespace NOTTKernel.R05684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05684

namespace NOTTKernel.R05684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05684

namespace NOTTKernel.R05684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05684

namespace NOTTKernel.R05684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05684

namespace NOTTKernel.R05684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05684

namespace NOTTKernel.R05684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05684

namespace NOTTKernel.R05684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05684

namespace NOTTKernel.R05684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R05684

namespace NOTTKernel.R05684
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,9,77],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05684
