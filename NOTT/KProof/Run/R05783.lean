import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,15,47],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004336787120,[],[[891982775495500000,0,4,5],[33538440014000000,0,6,7],[744787844905000000,27,8688],[5420983900000000,1,0],[5420983900000000,1,1],[5420983900000000,1,2],[5420983900000000,1,3],[5420983900000000,1,4],[5420983900000000,1,5],[5420983900000000,1,6],[5420983900000000,1,7]]⟩
def wire : List Int := (([8,6,-9584594675218,24,0,0,0,749124632025,-4468727069430,0,1,1,0,748582533635,-4468727069430,1,0,542098390,2,1,1,748582533635,0,1,0,542098390,3,2,1,748040435245,0,2,2,1084196780,1,1084196780,5,2,1,748040435245,-4468727069430,1,1,1084196780,7,3,1,747498336855] ++ [0,2,5,1626295170,3,1626295170,9,2,1,748040435245,-4468727069430,1,1,1084196780,11,3,1,747498336855,0,2,9,1626295170,3,1626295170,13,3,1,747498336855,-4468727069430,2,9,1626295170,5,1626295170,15,4,1,746956238465,0,3,13,2168393560,11,2168393560,7,2168393560,23,4]) ++ ([1,746956238465,0,1,7,2168393560,31,5,1,746414140075,0,2,23,2710491950,15,2710491950,39,4,1,746956238465,0,1,7,8921996148515,47,5,1,746414140075,0,2,39,2710491950,15,8922538246905,55,5,1,746414140075,0,2,39,2710491950,23,2710491950,63,6,1,745872041685] ++ ([0,3,55,3252590340,47,3252590340,31,3252590340,79,5,1,746414140075,0,1,15,2710491950,95,6,1,745872041685,0,2,79,3252590340,31,3252590340,111,6,1,745872041685,0,2,79,8923080345295,47,3252590340,127,7,1,745329943295,0,3,111,3794688730,95,3794688730,63,3794688730] ++ [175,6,1,1084196780,0,1,47,4807364059910,191,7,1,542098390,0,2,175,3794688730,63,5552694003205,239,7,1,542098390,0,2,175,3794688730,111,5217309603065,255,8,1,0,0,3,239,4336787120,191,4336787120,127,5962639546360])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255],24,255,-9584594675218,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,749124632025,-4468727069430,5568414856515,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] [⟨1,748582533635,-4468727069430,5567872758125,[(0, 542098390)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,748582533635,0,5567872758125,[(0, 542098390)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨3,748040435245,0,5566788561345,[(2, 1084196780),(1, 1084196780)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,748040435245,-4468727069430,5566788561345,[(1, 1084196780)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,747498336855,0,5565162266175,[(5, 1626295170),(3, 1626295170)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,748040435245,-4468727069430,5566788561345,[(1, 1084196780)],[9,11,13,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,747498336855,0,5565162266175,[(9, 1626295170),(3, 1626295170)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,747498336855,-4468727069430,5565162266175,[(9, 1626295170),(5, 1626295170)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,746956238465,0,5562993872615,[(13, 2168393560),(11, 2168393560),(7, 2168393560)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,746956238465,0,5562993872615,[(7, 2168393560)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,746414140075,0,5560283380665,[(23, 2710491950),(15, 2710491950)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,746956238465,0,4818206027710,[(7, 8921996148515)],[39,47,55,63,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,746414140075,0,4815495535760,[(39, 2710491950),(15, 8922538246905)],[47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,746414140075,0,5560283380665,[(39, 2710491950),(23, 2710491950)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,745872041685,0,5557030790325,[(55, 3252590340),(47, 3252590340),(31, 3252590340)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,746414140075,0,5969686825430,[(15, 2710491950)],[79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,745872041685,0,5966434235090,[(79, 3252590340),(31, 3252590340)],[95,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,745872041685,0,5221646390185,[(79, 8923080345295),(47, 3252590340)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,745329943295,0,5962639546360,[(111, 3794688730),(95, 3794688730),(63, 3794688730)],[127,255]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨20,1084196780,0,8131475850,[(47, 4807364059910)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,542098390,0,4336787120,[(175, 3794688730),(63, 5552694003205)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨22,542098390,0,4336787120,[(175, 3794688730),(111, 5217309603065)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(239, 4336787120),(191, 4336787120),(127, 5962639546360)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,79,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(23, 135, 247023558075055),(22, 30, 132414364577345),(21, 39, 58002879952823),(20, 11, 45658014770467),(19, 66, -337227134826153),(18, 19, -12414274227387),(17, 19, -181891001571532),(16, 8, -76611705594944),(15, 28, -143172308483414),(14, 6, -30699295931343),(13, 11, -7222989888543),(12, 3, -1978037809089),(11, 11, -105341095193048),(10, 3, -28737521073954),(9, 8, -76633389530544),(8, 2, -28100138308616),(7, 3, -28744026254634),(6, 1, -14051695449478),(5, 3, -28744026254634),(4, 1, -14051695449478),(3, 2, -19165936760096),(2, 1, -9584052576828),(1, 1, -14052779646258),(0, 1, -14053321744648)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,49,[]⟩,⟨3,38,[]⟩]
def batchB002 : List Choice := [⟨5,76,[]⟩]
def batchB003 : List Choice := [⟨7,22,[]⟩,⟨9,62,[56]⟩]
def batchB005 : List Choice := [⟨11,17,[]⟩,⟨13,23,[]⟩,⟨15,8,[]⟩,⟨23,13,[1,7]⟩,⟨31,6,[1]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 batchB005))⟩
end NOTTKernel.R05783

namespace NOTTKernel.R05783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05783

namespace NOTTKernel.R05783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05783

namespace NOTTKernel.R05783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05783

namespace NOTTKernel.R05783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05783

namespace NOTTKernel.R05783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05783

namespace NOTTKernel.R05783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05783

namespace NOTTKernel.R05783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05783

namespace NOTTKernel.R05783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 passB005))
end NOTTKernel.R05783

namespace NOTTKernel.R05783
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,15,47],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05783
