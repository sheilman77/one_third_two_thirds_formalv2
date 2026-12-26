import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,127,15],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10039742764525,[],[[49048336548040000,7,7,8],[5095166345196000000,27,9418],[44158627250000000,1,0],[44158627250000000,1,1],[44158627250000000,1,2],[44158627250000000,1,3],[44158627250000000,1,4],[44158627250000000,1,5],[44158627250000000,1,6],[44158627250000000,1,7],[44158627250000000,1,8]]⟩
def wire : List Int := (([9,6,-45583318449082,26,0,0,0,5134909109720,-30570998071176,0,1,1,0,5130493246995,-30570998071176,1,0,4415862725,2,1,1,5130493246995,0,1,0,4415862725,3,2,1,5126077384270,0,2,2,8831725450,1,8831725450,5,2,1,5126077384270,-30570998071176,1,1,8831725450,7,3,1,5121661521545] ++ ([0,2,5,13247588175,3,13247588175,9,2,1,5126077384270,-30570998071176,1,1,8831725450,11,3,1,5121661521545,0,2,9,13247588175,3,13247588175,13,3,1,5121661521545,-30570998071176,2,9,13247588175,5,13247588175,15,4,1,6336342063722,0,3,13,-4858722168708,11,-4858722168708,7,-4858722168708,23,4] ++ [1,5117245658820,0,1,7,17663450900,31,5,1,6331926200997,0,2,23,-6073402710885,15,22079313625,39,4,1,5117245658820,0,1,7,17663450900,47,5,1,6331926200997,0,2,39,-6073402710885,15,22079313625,55,5,1,5112829796095,0,2,39,22079313625,23,22079313625,63,6,1,6327510338272])) ++ ([0,3,55,-7288083253062,47,26495176350,31,26495176350,95,6,1,6327510338272,0,1,31,26495176350,127,7,1,6323094475547,0,2,95,30911039075,63,30911039075,255,8,1,194748553117,0,1,127,49026767379440,271,5,1,6141593510605,0,1,15,973742765585,287,6,1,6137177647880,0,2] ++ ([271,26495176350,31,1168491318702,303,6,1,6137177647880,0,2,271,26495176350,47,1168491318702,319,7,1,6132761785155,0,3,303,30911039075,287,30911039075,63,1363239871819,351,7,1,6132761785155,0,2,287,30911039075,95,1363239871819,383,8,1,6128345922430,0,3,351,35326901800,319,35326901800,127,1557988424936] ++ [511,9,1,0,0,2,383,55155113301870,255,1752736978053])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,271,287,303,319,351,383,511],26,511,-45583318449082,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5134909109720,-30570998071176,43588570084381,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,271,287,303,319,351,383,511]⟩] (HAppend.hAppend [⟨1,5130493246995,-30570998071176,43584154221656,[(0, 4415862725)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,271,287,303,319,351,383,511]⟩] [⟨2,5130493246995,0,43584154221656,[(0, 4415862725)],[2,3,7,11,15,23,31,39,47,55,63,95,127,255,271,287,303,319,351,383,511]⟩])) (HAppend.hAppend [⟨3,5126077384270,0,43575322496206,[(2, 8831725450),(1, 8831725450)],[3,7,11,15,23,31,39,47,55,63,95,127,255,271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5126077384270,-30570998071176,43575322496206,[(1, 8831725450)],[5,7,13,15,23,31,39,47,55,63,95,127,255,271,287,303,319,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5121661521545,0,43562074908031,[(5, 13247588175),(3, 13247588175)],[7,15,23,31,39,47,55,63,95,127,255,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,5126077384270,-30570998071176,46013515306010,[(1, 8831725450)],[9,11,13,15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5121661521545,0,46000267717835,[(9, 13247588175),(3, 13247588175)],[11,15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5121661521545,-30570998071176,46000267717835,[(9, 13247588175),(5, 13247588175)],[13,15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6336342063722,0,50858989886543,[(13, -4858722168708),(11, -4858722168708),(7, -4858722168708)],[15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5117245658820,0,43544411457131,[(7, 17663450900)],[23,31,55,63,95,127,255,287,319,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,6331926200997,0,50836910572918,[(23, -6073402710885),(15, 22079313625)],[31,63,95,127,255,287,319,351,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨12,5117245658820,0,43544411457131,[(7, 17663450900)],[39,47,55,63,127,255,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,6331926200997,0,50836910572918,[(39, -6073402710885),(15, 22079313625)],[47,63,127,255,303,319,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,5112829796095,0,43522332143506,[(39, 22079313625),(23, 22079313625)],[55,63,127,255,319,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,6327510338272,0,50810415396568,[(55, -7288083253062),(47, 26495176350),(31, 26495176350)],[63,127,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,6327510338272,0,50810415396568,[(31, 26495176350)],[95,127,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,6323094475547,0,50779504357493,[(95, 30911039075),(63, 30911039075)],[127,255,383,511]⟩] (List.replicate 127 (default : Site)))) (HAppend.hAppend [⟨18,194748553117,0,1752736978053,[(127, 49026767379440)],[255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,6141593510605,0,55247846419095,[(15, 973742765585)],[271,287,303,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,6137177647880,0,55221351242745,[(271, 26495176350),(31, 1168491318702)],[287,319,351,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,6137177647880,0,55221351242745,[(271, 26495176350),(47, 1168491318702)],[303,319,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,6132761785155,0,55190440203670,[(303, 30911039075),(287, 30911039075),(63, 1363239871819)],[319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,6132761785155,0,55190440203670,[(287, 30911039075),(95, 1363239871819)],[351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,6128345922430,0,55155113301870,[(351, 35326901800),(319, 35326901800),(127, 1557988424936)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨25,0,0,0,[(383, 55155113301870),(255, 1752736978053)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,255,271,287,303,319,351,383]⟩
def initial : Sparse.Cells := [(25, 174, 756731150952849),(24, 135, -6680902453655676),(23, 30, -1482565493459376),(22, 66, -3273782530255452),(21, 19, -940454472110989),(20, 19, -940454472110989),(19, 8, -395534421406840),(18, 39, -76663433287992),(17, 39, -1988707361086152),(16, 11, -557693969680821),(15, 28, -1432218921929256),(14, 6, -273102483049242),(13, 11, -557985416620671),(12, 3, -136617479465496),(11, 11, -557985416620671),(10, 3, -136617479465496),(9, 8, -403324363531520),(8, 2, -152255642687816),(7, 3, -136670469818196),(6, 1, -76141068932083),(5, 3, -136670469818196),(4, 1, -76141068932083),(3, 2, -91140141721814),(2, 1, -45578902586357),(1, 1, -76149900657533),(0, 1, -76154316520258)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,9,[]⟩,⟨7,0,[]⟩,⟨9,6,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,1,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06271

namespace NOTTKernel.R06271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06271

namespace NOTTKernel.R06271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06271

namespace NOTTKernel.R06271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06271

namespace NOTTKernel.R06271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06271

namespace NOTTKernel.R06271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06271

namespace NOTTKernel.R06271
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,127,15],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06271
