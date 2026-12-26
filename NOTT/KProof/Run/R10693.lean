import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,15,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10022665194272,[],[[38280738763510000,7,5,6],[31997231477570000,7,6,7],[297220297589200000,6,7],[28331492840000000,1,0],[28331492840000000,1,1],[28331492840000000,1,2],[28331492840000000,1,3],[28331492840000000,1,4],[28331492840000000,1,5],[28331492840000000,1,6],[28331492840000000,1,7]]⟩
def wire : List Int := (([8,7,-25807115345841,20,0,0,0,2994868170162,0,0,1,1,0,2992035020878,0,1,0,2833149284,2,1,0,2992035020878,0,1,0,2833149284,3,2,1,2989201871594,0,2,2,5666298568,1,5666298568,5,2,1,4060907936727,0,1,1,-2137745831698,7,3,1,4058074787443] ++ [0,2,5,8499447852,3,-3206618747547,15,4,1,5006709400127,0,1,7,-3794538450736,31,5,1,5003876250843,0,1,15,14165746420,63,6,1,221501463241,0,1,31,28694248725612,79,5,1,4836935791062,0,1,15,848868045325,95,6,1,4834102641778,0,2,79,16998895704,31,1018641654390]) ++ ([127,7,1,51727854176,0,2,95,33476623513214,63,1188415263455,133,3,1,4009180082551,0,1,5,155183562528,135,4,1,4006346933267,0,2,133,11332597136,7,206911416704,143,5,1,4954981545951,0,2,135,-4743173063420,15,258639270880,159,6,1,4952148396667,0,2,143,16998895704,31,310367125056] ++ [191,7,1,169773609065,0,2,159,33476623513214,63,362094979232,207,6,1,4785207936886,0,2,143,1018641654390,79,310367125056,223,7,1,4782374787602,0,3,207,19832044988,159,1188415263455,95,362094979232,255,8,1,0,0,3,223,38258998300816,191,1358188872520,127,413822833408]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,79,95,127,133,135,143,159,191,207,223,255],20,255,-25807115345841,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2994868170162,0,23317994818464,[],[0,1,2,3,5,7,15,31,63,79,95,127,133,135,143,159,191,207,223,255]⟩] [⟨1,2992035020878,0,23315161669180,[(0, 2833149284)],[1,3,5,7,15,31,63,79,95,127,133,135,143,159,191,207,223,255]⟩]) (HAppend.hAppend [⟨2,2992035020878,0,23315161669180,[(0, 2833149284)],[2,3,7,15,31,63,79,95,127,135,143,159,191,207,223,255]⟩] [⟨3,2989201871594,0,23309495370612,[(2, 5666298568),(1, 5666298568)],[3,7,15,31,63,79,95,127,135,143,159,191,207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4060907936727,0,26524613566011,[(1, -2137745831698)],[5,7,15,31,63,79,95,127,133,135,143,159,191,207,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4058074787443,0,26516114118159,[(5, 8499447852),(3, -3206618747547)],[7,15,31,63,79,95,127,135,143,159,191,207,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5006709400127,0,30310652568895,[(7, -3794538450736)],[15,31,63,79,95,127,143,159,191,207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5003876250843,0,30296486822475,[(15, 14165746420)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,221501463241,0,1602238096863,[(31, 28694248725612)],[63,127,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,4836935791062,0,33907445242326,[(15, 848868045325)],[79,95,127,207,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,4834102641778,0,33890446346622,[(79, 16998895704),(31, 1018641654390)],[95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,51727854176,0,413822833408,[(95, 33476623513214),(63, 1188415263455)],[127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,4009180082551,0,30119970815154,[(5, 155183562528)],[133,135,143,159,191,207,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,4006346933267,0,30108638218018,[(133, 11332597136),(7, 206911416704)],[135,143,159,191,207,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,4954981545951,0,34851811281438,[(135, -4743173063420),(15, 258639270880)],[143,159,191,207,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4952148396667,0,34834812385734,[(143, 16998895704),(31, 310367125056)],[159,191,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,169773609065,0,1358188872520,[(159, 33476623513214),(63, 362094979232)],[191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,4785207936886,0,38278830345804,[(143, 1018641654390),(79, 310367125056)],[207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,4782374787602,0,38258998300816,[(207, 19832044988),(159, 1188415263455),(95, 362094979232)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(223, 38258998300816),(191, 1358188872520),(127, 413822833408)],[255]⟩]))))))).toArray,[3,5,7,15,31,63,79,95,127,133,135,143,159,191,207,223]⟩
def initial : Sparse.Cells := [(19, 48, 205265269830588),(18, 26, -814904925242518),(17, 10, -315342579286487),(16, 13, -208035231755),(15, 10, -324858185494004),(14, 7, -228623163154677),(13, 4, -113098775489954),(12, 1, -27786844465727),(11, 9, 4263413640213),(10, 6, -188959203421849),(9, 3, -94781009087708),(8, 3, -11202369807587),(7, 3, -97285115984423),(6, 3, -97327613223683),(5, 3, -85943997871475),(4, 1, -27942028028255),(3, 2, -51597231795978),(2, 1, -25804282196557),(1, 1, -25804282196557),(0, 1, -25807115345841)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,50,[1,2,3,4,5,6,8,9,10,11,12,13,14,16,17,18,19,20,21,22,23,25,26,27,28,29,30,31,32,34,35,36,37,38,39,40,42,43,44,45,46,48,49]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10693

namespace NOTTKernel.R10693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10693

namespace NOTTKernel.R10693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10693

namespace NOTTKernel.R10693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10693

namespace NOTTKernel.R10693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10693

namespace NOTTKernel.R10693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10693

namespace NOTTKernel.R10693
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,15,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10693
