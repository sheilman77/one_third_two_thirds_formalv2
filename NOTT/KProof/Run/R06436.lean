import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,15,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037120557521,[],[[447891147361200000,4,5,6],[685688523044000000000,5,3,6],[1042177052777000000000,5,6,7],[3793222950568000000,27,8688],[46400696900000000,1,0],[46400696900000000,1,1],[46400696900000000,1,2],[46400696900000000,1,3],[46400696900000000,1,4],[46400696900000000,1,5],[46400696900000000,1,6],[46400696900000000,1,7]]⟩
def wire : List Int := (([8,6,-31431198799552,19,0,0,0,3830343508086,-22759337703408,0,1,1,0,4511391961440,-22759337703408,1,0,-681048453354,2,1,1,3825703438396,0,1,0,4640069690,3,2,1,4506751891750,0,2,2,-1362096906708,1,9280139380,5,2,1,4506751891750,-22759337703408,1,1,9280139380,7,3,1,4502111822060] ++ [0,2,5,13920209070,3,13920209070,9,2,1,3135374845662,-22759337703408,1,1,2752034231556,11,3,1,3130734775972,0,2,9,13920209070,3,4128051347334,13,3,1,3130734775972,-22759337703408,2,9,13920209070,5,4128051347334,15,4,1,4494336514338,0,3,13,-5454406953464,11,-5454406953464,7,31101230888,23,4]) ++ ([1,4823536507649,0,1,7,-1285698742356,31,5,1,4815761199927,0,2,23,38876538610,15,-1607123427945,55,5,1,13920209069,0,1,23,24048081492900,63,6,1,6144901347,0,2,55,46651846332,31,28857697791480,79,5,1,7243877580472,0,1,15,-13747705330670,95,6,1,7565302266061,0,2] ++ [79,-1928548113534,31,-16497246396804,127,7,1,2755685967481,0,2,95,33667314090060,63,-19246787462938,223,7,1,4809616298580,0,1,95,19289801772367,255,8,1,0,0,2,223,38476930388640,127,22045487739848]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,223,255],19,255,-31431198799552,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3830343508086,-22759337703408,24264198245838,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,223,255]⟩] [⟨1,4511391961440,-22759337703408,25630935222236,[(0, -681048453354)],[1,3,5,7,9,11,13,15,23,31,55,63,79,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,3825703438396,0,24259558176148,[(0, 4640069690)],[2,3,7,11,15,23,31,55,63,79,95,127,223,255]⟩] [⟨3,4506751891750,0,25621655082856,[(2, -1362096906708),(1, 9280139380)],[3,7,11,15,23,31,55,63,79,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4506751891750,-22759337703408,25621655082856,[(1, 9280139380)],[5,7,13,15,23,31,55,63,79,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4502111822060,0,25607734873786,[(5, 13920209070),(3, 13920209070)],[7,15,23,31,55,63,79,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3135374845662,-22759337703408,24608787896051,[(1, 2752034231556)],[9,11,13,15,31,63,79,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3130734775972,0,24594867686981,[(9, 13920209070),(3, 4128051347334)],[11,15,31,63,79,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3130734775972,-22759337703408,24594867686981,[(9, 13920209070),(5, 4128051347334)],[13,15,31,63,79,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4494336514338,0,30049274640445,[(13, -5454406953464),(11, -5454406953464),(7, 31101230888)],[15,31,63,79,95,127,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,4823536507649,0,26893433616142,[(7, -1285698742356)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4815761199927,0,31656398068390,[(23, 38876538610),(15, -1607123427945)],[31,63,95,127,223,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,13920209069,0,2845352123242,[(23, 24048081492900)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,6144901347,0,2798700276910,[(55, 46651846332),(31, 28857697791480)],[63,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,7243877580472,0,53784253716374,[(15, -13747705330670)],[79,95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,7565302266061,0,55712801829908,[(79, -1928548113534),(31, -16497246396804)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,2755685967481,0,22045487739848,[(95, 33667314090060),(63, -19246787462938)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨17,4809616298580,0,38476930388640,[(95, 19289801772367)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(223, 38476930388640),(127, 22045487739848)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,223]⟩
def initial : Sparse.Cells := [(18, 52, 192618665527799),(17, 19, -588792951029209),(16, 33, -677151156242136),(15, 19, -955299184704182),(14, 8, -377416224402608),(13, 14, -92075914767962),(12, 3, -28665680984780),(11, 11, -380984865028458),(10, 3, -100809925463480),(9, 8, -267434581757248),(8, 2, -102839883985288),(7, 3, -85981812867708),(6, 1, -52119550724758),(5, 3, -96952829236412),(4, 1, -54862304816934),(3, 2, -64891622750096),(2, 1, -31426558729862),(1, 1, -54871584956314),(0, 1, -54190536502960)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,29,[]⟩,⟨7,8,[]⟩,⟨9,16,[]⟩,⟨11,4,[]⟩,⟨13,4,[]⟩,⟨15,3,[]⟩]
def batchB008 : List Choice := [⟨23,6,[]⟩,⟨31,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R06436

namespace NOTTKernel.R06436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06436

namespace NOTTKernel.R06436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06436

namespace NOTTKernel.R06436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06436

namespace NOTTKernel.R06436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06436

namespace NOTTKernel.R06436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06436

namespace NOTTKernel.R06436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R06436

namespace NOTTKernel.R06436
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,15,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06436
