import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005656757096,[],[[686910507142900000,0,3,4],[2264631405500000,0,5,6],[11414216479000000,7,3,4],[8254053187160000,7,6,7],[57071082395000000000,25,7,20,173],[7070946370000000,1,0],[7070946370000000,1,1],[7070946370000000,1,2],[7070946370000000,1,3],[7070946370000000,1,4],[7070946370000000,1,5],[7070946370000000,1,6],[7070946370000000,1,7]]⟩
def wire : List Int := (([8,1,-11550974894332,18,0,0,0,1147078404994,0,0,1,1,1,1146371310357,0,1,0,707094637,2,1,1,1146371310357,0,1,0,707094637,3,2,1,1145664215720,0,2,2,1414189274,1,1414189274,5,2,1,1145664215720,0,1,1,1414189274,7,3,1,1428657471669] ++ [0,2,5,-848979767847,3,-848979767847,15,4,1,2828378547,0,1,7,5703316372488,23,4,1,2774526516899,0,1,7,1485628890509,31,5,1,1348697423777,0,2,23,7129145465610,15,-6729345226150,47,5,1,2121283910,0,1,15,3535473185,63,6,1,1347990329140,0,2,47,-8075214271380]) ++ ([31,4242567822,95,6,1,317430518458,0,1,31,6210247745969,127,7,1,316723423821,0,2,95,4949662459,63,7218868337233,151,5,1,2457803093078,0,1,23,1583617119105,159,6,1,1031973999956,0,2,151,8554974558732,31,1900340542926,191,7,1,1031266905319,0,2,159,4949662459,63,2217063966747] ++ [223,7,1,707094637,0,2,159,7241514651288,95,2217063966747,255,8,1,0,0,3,223,5656757096,191,8250135242552,127,2533787390568]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,151,159,191,223,255],18,255,-11550974894332,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1147078404994,0,6537434818158,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,151,159,191,223,255]⟩] [⟨1,1146371310357,0,6536727723521,[(0, 707094637)],[1,3,5,7,15,23,31,47,63,95,127,151,159,191,223,255]⟩]) (HAppend.hAppend [⟨2,1146371310357,0,6536727723521,[(0, 707094637)],[2,3,7,15,23,31,47,63,95,127,151,159,191,223,255]⟩] [⟨3,1145664215720,0,6535313534247,[(2, 1414189274),(1, 1414189274)],[3,7,15,23,31,47,63,95,127,151,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1145664215720,0,6535313534247,[(1, 1414189274)],[5,7,15,23,31,47,63,95,127,151,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1428657471669,0,7384293302094,[(5, -848979767847),(3, -848979767847)],[7,15,23,31,47,63,95,127,151,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,2828378547,0,1680976929606,[(7, 5703316372488)],[15,31,47,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,2774526516899,0,15562113935422,[(7, 1485628890509)],[23,31,63,95,127,151,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,1348697423777,0,8432968469812,[(23, 7129145465610),(15, -6729345226150)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,2121283910,0,1677441456421,[(15, 3535473185)],[47,63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,1347990329140,0,9752655727801,[(47, -8075214271380),(31, 4242567822)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,317430518458,0,2222720723843,[(31, 6210247745969)],[95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,316723423821,0,2533787390568,[(95, 4949662459),(63, 7218868337233)],[127,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,2457803093078,0,15802145967116,[(23, 1583617119105)],[151,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1031973999956,0,7247171408384,[(151, 8554974558732),(31, 1900340542926)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,1031266905319,0,8250135242552,[(159, 4949662459),(63, 2217063966747)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,707094637,0,5656757096,[(159, 7241514651288),(95, 2217063966747)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,0,0,[(223, 5656757096),(191, 8250135242552),(127, 2533787390568)],[255]⟩])))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,151,159,191,223]⟩
def initial : Sparse.Cells := [(17, 48, 44482283939475),(16, 15, 21577179441204),(15, 18, -118435332038823),(14, 9, -42539558934447),(13, 3, -27985762105962),(12, 15, -45253660043802),(11, 6, -14359277286423),(10, 9, -95893895767230),(9, 3, -20072944597785),(8, 6, -51620763762237),(7, 3, -32736613463277),(6, 3, -20083551017340),(5, 3, -37193500134804),(4, 1, -11548853610421),(3, 2, -23097707220842),(2, 1, -11550267799695),(1, 1, -11550267799695),(0, 1, -11550974894332)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,68,[]⟩]
def batchB001 : List Choice := [⟨2,48,[]⟩,⟨3,28,[]⟩]
def batchB003 : List Choice := [⟨5,28,[]⟩,⟨7,14,[]⟩,⟨15,24,[1,10,12,20,23]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,7,[6]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R07785

namespace NOTTKernel.R07785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07785

namespace NOTTKernel.R07785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07785

namespace NOTTKernel.R07785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07785

namespace NOTTKernel.R07785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07785

namespace NOTTKernel.R07785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07785

namespace NOTTKernel.R07785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07785

namespace NOTTKernel.R07785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R07785

namespace NOTTKernel.R07785
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07785
