import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,15,63,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007465593591,[],[[796034972552700000,0,5,6],[57076706607900000,4,5,6],[1468883208394000000,27,9418],[8295103990000000,1,0],[8295103990000000,1,1],[8295103990000000,1,2],[8295103990000000,1,3],[8295103990000000,1,4],[8295103990000000,1,5],[8295103990000000,1,6],[8295103990000000,1,7],[8295103990000000,1,8]]⟩
def wire : List Int := (([9,6,-16315820633312,22,0,0,0,1476348801983,-8813299250364,0,1,1,0,1475519291584,-8813299250364,1,0,829510399,2,1,1,1475519291584,0,1,0,829510399,3,2,1,1474689781185,0,2,2,1659020798,1,1659020798,5,2,1,1474689781185,-8813299250364,1,1,1659020798,7,3,1,1473860270786] ++ [0,2,5,2488531197,3,2488531197,9,2,1,1474689781185,-8813299250364,1,1,1659020798,11,3,1,1473860270786,0,2,9,2488531197,3,2488531197,13,3,1,1473860270786,-8813299250364,2,9,2488531197,5,2488531197,15,4,1,1514582602798,0,3,13,-162889328048,11,-162889328048,7,-162889328048,23,4]) ++ ([1,1514582602798,0,1,7,-162889328048,31,5,1,1555304934810,0,2,23,-203611660060,15,-203611660060,55,5,1,901434183910,0,1,23,3065742094440,63,6,1,942156515922,0,2,55,-244333992072,31,3678890513328,79,5,1,2042968316068,0,1,15,5318421159177,95,6,1,2083690648080,0,2] ++ ([79,-244333992072,31,4790035445907,127,7,1,1470542229192,0,2,95,4292038932216,63,-3698699992890,191,7,1,941327005523,0,1,63,5806572793,255,8,1,1469712718793,0,2,191,-4227085706160,127,6636083192,351,7,1,613977929287,0,1,95,10287989031551,383,8,1,829510399,0,2,351,4905187351104] ++ [127,11757701750344,511,9,1,0,0,2,383,7465593591,255,13227414469137])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,191,255,351,383,511],22,511,-16315820633312,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1476348801983,-8813299250364,10729963187759,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,191,255,351,383,511]⟩] [⟨1,1475519291584,-8813299250364,10729133677360,[(0, 829510399)],[1,3,5,7,9,11,13,15,23,31,55,63,79,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend [⟨2,1475519291584,0,10729133677360,[(0, 829510399)],[2,3,7,11,15,23,31,55,63,79,95,127,191,255,351,383,511]⟩] (HAppend.hAppend [⟨3,1474689781185,0,10727474656562,[(2, 1659020798),(1, 1659020798)],[3,7,11,15,23,31,55,63,79,95,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1474689781185,-8813299250364,10727474656562,[(1, 1659020798)],[5,7,13,15,23,31,55,63,79,95,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,1473860270786,0,10724986125365,[(5, 2488531197),(3, 2488531197)],[7,15,23,31,55,63,79,95,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1474689781185,-8813299250364,11381345407462,[(1, 1659020798)],[9,11,13,15,31,63,79,95,127,191,255,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1473860270786,0,11378856876265,[(9, 2488531197),(3, 2488531197)],[11,15,31,63,79,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1473860270786,-8813299250364,11378856876265,[(9, 2488531197),(5, 2488531197)],[13,15,31,63,79,95,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,1514582602798,0,11541746204313,[(13, -162889328048),(11, -162889328048),(7, -162889328048)],[15,31,63,79,95,127,191,255,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,1514582602798,0,10887875453413,[(7, -162889328048)],[23,31,55,63,95,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,1555304934810,0,11745357864373,[(23, -203611660060),(15, -203611660060)],[31,63,95,127,191,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,901434183910,0,7822133358973,[(23, 3065742094440)],[55,63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,942156515922,0,8066467351045,[(55, -244333992072),(31, 3678890513328)],[63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,2042968316068,0,14956307984174,[(15, 5318421159177)],[79,95,127,255,351,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,2083690648080,0,15200641976246,[(79, -244333992072),(31, 4790035445907)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,1470542229192,0,11765167343935,[(95, 4292038932216),(63, -3698699992890)],[127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,941327005523,0,9000328762977,[(63, 5806572793)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨18,1469712718793,0,13227414469137,[(191, -4227085706160),(127, 6636083192)],[255,511]⟩] (List.replicate 95 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,613977929287,0,4912652944695,[(95, 10287989031551)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,829510399,0,7465593591,[(351, 4905187351104),(127, 11757701750344)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(383, 7465593591),(255, 13227414469137)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,79,95,127,191,255,351,383]⟩
def initial : Sparse.Cells := [(21, 99, 81713557474447),(20, 52, 78586347752575),(19, 19, -26485774499728),(18, 47, -618949481194299),(17, 14, -183858676873370),(16, 33, -376130595180025),(15, 19, -221957566099197),(14, 8, -89242493918312),(13, 14, -183939968892472),(12, 3, -40223972413578),(11, 11, -183450790149286),(10, 3, -49421198696898),(9, 8, -131789863191728),(8, 2, -50248285642564),(7, 3, -48932530712754),(6, 1, -25126631352479),(5, 3, -48932530712754),(4, 1, -25126631352479),(3, 2, -32626664204230),(2, 1, -16314991122913),(1, 1, -25128290373277),(0, 1, -25129119883676)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,58,[]⟩]
def batchB001 : List Choice := [⟨3,47,[]⟩]
def batchB002 : List Choice := [⟨5,86,[]⟩]
def batchB003 : List Choice := [⟨7,31,[]⟩,⟨9,59,[]⟩]
def batchB005 : List Choice := [⟨11,19,[]⟩,⟨13,19,[]⟩,⟨15,13,[]⟩,⟨23,18,[]⟩,⟨31,8,[]⟩,⟨55,10,[1]⟩]
def batchB011 : List Choice := [⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB011)))⟩
end NOTTKernel.R06431

namespace NOTTKernel.R06431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06431

namespace NOTTKernel.R06431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06431

namespace NOTTKernel.R06431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06431

namespace NOTTKernel.R06431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06431

namespace NOTTKernel.R06431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06431

namespace NOTTKernel.R06431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06431

namespace NOTTKernel.R06431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06431

namespace NOTTKernel.R06431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06431

namespace NOTTKernel.R06431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06431

namespace NOTTKernel.R06431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB005 passB011)))
end NOTTKernel.R06431

namespace NOTTKernel.R06431
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,15,63,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06431
