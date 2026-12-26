import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07753
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,47,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024822531585,[],[[86467462252300000,4,4,5],[4135325377477000,12,4,6],[43233731126150000,26,7,20000,163707],[206766268873850000000,26,8,20,177],[27580590650000000,1,0],[27580590650000000,1,1],[27580590650000000,1,2],[27580590650000000,1,3],[27580590650000000,1,4],[27580590650000000,1,5],[27580590650000000,1,6],[27580590650000000,1,7],[27580590650000000,1,8]]⟩
def wire : List Int := (([9,1,-37853828352242,21,0,0,0,5024822531583,0,0,1,1,1,5022064472518,0,1,0,2758059065,2,1,1,5022064472518,0,1,0,2758059065,3,2,1,5019306413453,0,2,2,5516118130,1,5516118130,5,2,1,5019306413453,0,1,1,5516118130,7,3,1,5079496666908] ++ [0,2,5,-180570760365,3,-180570760365,15,4,1,5139686920363,0,1,7,-240761013820,23,4,1,13790295324,0,1,7,20262825486336,31,5,1,73980548779,0,2,23,-300951267275,15,25328531857920,47,5,1,5938655171302,0,1,15,-3994841254695,63,6,1,872948799718,0,2,47,30394238229504]) ++ ([31,-4793809505634,79,5,1,9272254238775,0,1,15,-20662836592060,95,6,1,4206547867191,0,2,79,30394238229504,31,-24795403910472,111,6,1,10071222489714,0,2,79,-4793809505634,47,-24795403910472,127,7,1,5005516118130,0,3,111,35459944601088,95,-5592777756573,63,-28927971228884,175,6,1,5071222489714,0,1] ++ ([47,5204596089528,191,7,1,5516118130,0,2,175,35459944601088,63,6072028771116,239,7,1,9203789808126,0,2,175,-28927971228884,111,6072028771116,255,8,1,4138083436542,0,3,239,40525650972672,191,-33060538547296,127,6939461452704,383,8,1,867432681588,0,1,127,33104667492336,511,9,1,0,0,2] ++ [383,7806894134292,255,37242750928878])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,383,511],21,511,-37853828352242,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5024822531583,0,25250009282955,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,383,511]⟩] [⟨1,5022064472518,0,25247251223890,[(0, 2758059065)],[1,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,383,511]⟩]) (HAppend.hAppend [⟨2,5022064472518,0,25247251223890,[(0, 2758059065)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,383,511]⟩] [⟨3,5019306413453,0,25241735105760,[(2, 5516118130),(1, 5516118130)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5019306413453,0,25241735105760,[(1, 5516118130)],[5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5079496666908,0,25422305866125,[(5, -180570760365),(3, -180570760365)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5139686920363,0,30788963504984,[(7, -240761013820)],[15,31,47,63,79,95,111,127,175,191,239,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,13790295324,0,5159480379789,[(7, 20262825486336)],[23,31,63,95,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,73980548779,0,5460431647064,[(23, -300951267275),(15, 25328531857920)],[31,63,95,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,5938655171302,0,40648479382202,[(15, -3994841254695)],[47,63,111,127,175,191,239,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,872948799718,0,10254241152698,[(47, 30394238229504),(31, -4793809505634)],[63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,9272254238775,0,65713022099559,[(15, -20662836592060)],[79,95,111,127,239,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,4206547867191,0,35318783870055,[(79, 30394238229504),(31, -24795403910472)],[95,127,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,10071222489714,0,76371506227716,[(79, -4793809505634),(47, -24795403910472)],[111,127,239,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,5005516118130,0,40911561626628,[(111, 35459944601088),(95, -5592777756573),(63, -28927971228884)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,5071222489714,0,39642156982670,[(47, 5204596089528)],[175,191,239,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5516118130,0,4182212381582,[(175, 35459944601088),(63, 6072028771116)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨17,9203789808126,0,77768401901550,[(175, -28927971228884),(111, 6072028771116)],[239,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4138083436542,0,37242750928878,[(239, 40525650972672),(191, -33060538547296),(127, 6939461452704)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨19,867432681588,0,7806894134292,[(127, 33104667492336)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(383, 7806894134292),(255, 37242750928878)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,383]⟩
def initial : Sparse.Cells := [(20, 69, 180913395127281),(19, 24, -180516872131743),(18, 45, -1501858983763494),(17, 9, -553865123887128),(16, 12, -107516438979951),(15, 3, -111171393343197),(14, 24, -975028891947807),(13, 6, -392341989483975),(12, 9, -327386690821185),(11, 3, -176789167623876),(10, 9, -157373138380062),(9, 3, -126785181611781),(8, 6, -93007814422989),(7, 3, -53289898347228),(6, 3, -114800657847696),(5, 3, -114078374806236),(4, 1, -37845554175047),(3, 2, -75691108350094),(2, 1, -37851070293177),(1, 1, -37851070293177),(0, 1, -37853828352242)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,77,[]⟩]
def batchB001 : List Choice := [⟨2,68,[]⟩]
def batchB002 : List Choice := [⟨3,59,[]⟩]
def batchB003 : List Choice := [⟨5,59,[]⟩]
def batchB004 : List Choice := [⟨7,52,[]⟩,⟨15,16,[]⟩]
def batchB006 : List Choice := [⟨23,43,[]⟩,⟨31,14,[]⟩,⟨47,6,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,2,[]⟩,⟨191,1,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB006)))⟩
end NOTTKernel.R07753

namespace NOTTKernel.R07753
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07753

namespace NOTTKernel.R07753
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07753

namespace NOTTKernel.R07753
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07753

namespace NOTTKernel.R07753
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07753

namespace NOTTKernel.R07753
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07753

namespace NOTTKernel.R07753
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07753

namespace NOTTKernel.R07753
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07753

namespace NOTTKernel.R07753
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07753

namespace NOTTKernel.R07753
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07753

namespace NOTTKernel.R07753
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB004 passB006)))
end NOTTKernel.R07753

namespace NOTTKernel.R07753
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,47,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07753
