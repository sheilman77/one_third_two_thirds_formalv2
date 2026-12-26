import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07918
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012631644121,[],[[47429745703400000,2,5,6],[44597722626520000,7,6,7],[459163282328100000,6,7],[15789555150000000,1,0],[15789555150000000,1,1],[15789555150000000,1,2],[15789555150000000,1,3],[15789555150000000,1,4],[15789555150000000,1,5],[15789555150000000,1,6],[15789555150000000,1,7]]⟩
def wire : List Int := (([8,3,-40712504013118,22,0,0,0,4604264467400,0,0,1,1,1,6138183760333,0,1,0,-1533919292933,2,1,1,4602685511885,0,1,0,1578955515,3,2,1,6136604804818,0,2,2,-3067838585866,1,3157911030,5,2,1,6136604804818,0,1,1,3157911030,7,3,1,6135025849303] ++ [0,2,5,4736866545,3,4736866545,15,4,1,6133446893788,0,1,7,6315822060,31,5,1,6131867938273,0,1,15,7894777575,47,5,1,5183273024205,0,1,15,4750869347915,63,6,1,5181694068690,0,2,47,9473733090,31,5701043217498,95,6,1,1510635238292,0,1,31,27727396199886]) ++ ([127,7,1,560461368709,0,2,95,6651217087081,63,32348628899867,129,2,1,5577722391624,0,1,1,1120922737418,131,3,1,5576143436109,0,2,129,4736866545,3,1681384106127,133,3,1,5576143436109,0,2,129,4736866545,5,1681384106127,135,4,1,5574564480594,0,3,133,6315822060,131,6315822060] ++ ([7,2241845474836,143,5,1,5572985525079,0,2,135,7894777575,15,2802306843545,159,6,1,5571406569564,0,2,143,9473733090,31,3362768212254,175,6,1,4622811655496,0,2,143,5701043217498,47,3362768212254,191,7,1,4621232699981,0,3,175,11052688605,159,6651217087081,63,3923229580963,223,7,1,950173869583] ++ [0,2,159,32348628899867,95,3923229580963,255,8,1,0,0,3,223,7601390956664,191,36969861599848,127,4483690949672])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,129,131,133,135,143,159,175,191,223,255],22,255,-40712504013118,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4604264467400,0,35814992072468,[],[0,1,2,3,5,7,15,31,47,63,95,127,129,131,133,135,143,159,175,191,223,255]⟩] [⟨1,6138183760333,0,38884409613849,[(0, -1533919292933)],[1,3,5,7,15,31,47,63,95,127,129,131,133,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend [⟨2,4602685511885,0,35813413116953,[(0, 1578955515)],[2,3,7,15,31,47,63,95,127,131,135,143,159,175,191,223,255]⟩] (HAppend.hAppend [⟨3,6136604804818,0,38881251702819,[(2, -3067838585866),(1, 3157911030)],[3,7,15,31,47,63,95,127,131,135,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6136604804818,0,38881251702819,[(1, 3157911030)],[5,7,15,31,47,63,95,127,133,135,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6135025849303,0,38876514836274,[(5, 4736866545),(3, 4736866545)],[7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6133446893788,0,38870199014214,[(7, 6315822060)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6131867938273,0,38862304236639,[(15, 7894777575)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,5183273024205,0,36841793582629,[(15, 4750869347915)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5181694068690,0,36832319849539,[(47, 9473733090),(31, 5701043217498)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨10,1510635238292,0,11134908036753,[(31, 27727396199886)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,560461368709,0,4483690949672,[(95, 6651217087081),(63, 32348628899867)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,5577722391624,0,39978441055801,[(1, 1120922737418)],[129,131,133,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,5576143436109,0,39973704189256,[(129, 4736866545),(3, 1681384106127)],[131,135,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,5576143436109,0,39973704189256,[(129, 4736866545),(5, 1681384106127)],[133,135,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,5574564480594,0,39967388367196,[(133, 6315822060),(131, 6315822060),(7, 2241845474836)],[135,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5572985525079,0,39959493589621,[(135, 7894777575),(15, 2802306843545)],[143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,5571406569564,0,39950019856531,[(143, 9473733090),(31, 3362768212254)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,4622811655496,0,36980914288453,[(143, 5701043217498),(47, 3362768212254)],[175,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4621232699981,0,36969861599848,[(175, 11052688605),(159, 6651217087081),(63, 3923229580963)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,950173869583,0,7601390956664,[(159, 32348628899867),(95, 3923229580963)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 7601390956664),(191, 36969861599848),(127, 4483690949672)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,129,131,133,135,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(21, 60, 64526138399426),(20, 17, -145110401863340),(19, 34, -1160878350660376),(18, 14, -487898443729546),(17, 14, -564734631769054),(16, 11, -446718695434835),(15, 8, -326956637818374),(14, 2, -81682644990982),(13, 3, -123780024528324),(12, 1, -41125500568633),(11, 9, -56037268282026),(10, 3, -45026263435313),(9, 6, -225056429507158),(8, 3, -113979528323951),(7, 3, -128208452034971),(6, 3, -128232136367696),(5, 3, -128251083833876),(4, 1, -42243265395021),(3, 2, -86022029038490),(2, 1, -40710925057603),(1, 1, -42246423306051),(0, 1, -40712504013118)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,1,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,8,[1,3,5,6]⟩,⟨127,3,[1,2]⟩,⟨129,0,[]⟩,⟨131,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07918

namespace NOTTKernel.R07918
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07918

namespace NOTTKernel.R07918
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07918

namespace NOTTKernel.R07918
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07918

namespace NOTTKernel.R07918
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07918

namespace NOTTKernel.R07918
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07918

namespace NOTTKernel.R07918
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07918
