import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07831
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10081353999000,[],[[50000000000000000,7,6,7],[250000000000000000000,25,7,20,173],[101692498750000000,1,0],[101692498750000000,1,1],[101692498750000000,1,2],[101692498750000000,1,3],[101692498750000000,1,4],[101692498750000000,1,5],[101692498750000000,1,6],[101692498750000000,1,7]]⟩
def wire : List Int := (([8,1,-38936484444222,21,0,0,0,5081353999000,0,0,1,1,1,5071184749125,0,1,0,10169249875,2,1,1,6313934749125,0,1,0,-1232580750125,3,2,1,6303765499250,0,2,2,20338499750,1,-2465161500250,5,2,1,5061015499250,0,1,1,20338499750,7,3,1,6293596249375] ++ [0,2,5,-3697742250375,3,30507749625,15,4,1,6283426999500,0,1,7,40676999500,23,4,1,6283426999500,0,1,7,40676999500,31,5,1,6273257749625,0,2,23,50846249375,15,50846249375,47,5,1,6273257749625,0,1,15,50846249375,63,6,1,6263088499750,0,2,47,61015499250]) ++ ([31,61015499250,127,7,1,10169249875,0,1,63,43770434749125,130,2,1,6303765499250,0,1,2,20338499750,131,3,1,6293596249375,0,2,130,30507749625,3,30507749625,135,4,1,6283426999500,0,2,131,40676999500,7,40676999500,143,5,1,6273257749625,0,2,135,50846249375,15,50846249375] ++ ([151,5,1,6273257749625,0,2,135,50846249375,23,50846249375,159,6,1,6263088499750,0,3,151,61015499250,143,61015499250,31,61015499250,175,6,1,6263088499750,0,2,143,61015499250,47,61015499250,191,7,1,6252919249875,0,3,175,71184749125,159,71184749125,63,71184749125,255,8,1,0] ++ [0,2,191,50023353999000,127,81353999000])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,130,131,135,143,151,159,175,191,255],21,255,-38936484444222,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5081353999000,0,40337092995500,[],[0,1,2,3,5,7,15,23,31,47,63,127,130,131,135,143,151,159,175,191,255]⟩] [⟨1,5071184749125,0,40326923745625,[(0, 10169249875)],[1,3,5,7,15,23,31,47,63,127,131,135,143,151,159,175,191,255]⟩]) (HAppend.hAppend [⟨2,6313934749125,0,44055173745625,[(0, -1232580750125)],[2,3,7,15,23,31,47,63,127,130,131,135,143,151,159,175,191,255]⟩] [⟨3,6303765499250,0,44034835245875,[(2, 20338499750),(1, -2465161500250)],[3,7,15,23,31,47,63,127,131,135,143,151,159,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5061015499250,0,40306585245875,[(1, 20338499750)],[5,7,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6293596249375,0,44004327496250,[(5, -3697742250375),(3, 30507749625)],[7,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6283426999500,0,43963650496750,[(7, 40676999500)],[15,31,47,63,127,143,159,175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,6283426999500,0,43963650496750,[(7, 40676999500)],[23,31,63,127,151,159,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,6273257749625,0,43912804247375,[(23, 50846249375),(15, 50846249375)],[31,63,127,159,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨9,6273257749625,0,43912804247375,[(15, 50846249375)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,6263088499750,0,43851788748125,[(47, 61015499250),(31, 61015499250)],[63,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,10169249875,0,81353999000,[(63, 43770434749125)],[127,255]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,6303765499250,0,50277585245875,[(2, 20338499750)],[130,131,135,143,151,159,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,6293596249375,0,50247077496250,[(130, 30507749625),(3, 30507749625)],[131,135,143,151,159,175,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,6283426999500,0,50206400496750,[(131, 40676999500),(7, 40676999500)],[135,143,151,159,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6273257749625,0,50155554247375,[(135, 50846249375),(15, 50846249375)],[143,159,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,6273257749625,0,50155554247375,[(135, 50846249375),(23, 50846249375)],[151,159,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,6263088499750,0,50094538748125,[(151, 61015499250),(143, 61015499250),(31, 61015499250)],[159,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,6263088499750,0,50094538748125,[(143, 61015499250),(47, 61015499250)],[175,191,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,6252919249875,0,50023353999000,[(175, 71184749125),(159, 71184749125),(63, 71184749125)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(191, 50023353999000),(127, 81353999000)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,127,130,131,135,143,151,159,175,191]⟩
def initial : Sparse.Cells := [(20, 54, 431121611769012),(19, 45, -1843719545147490),(18, 12, -492015662362164),(17, 24, -984031324724328),(16, 9, -368939511264873),(15, 9, -368939511264873),(14, 6, -245436251672832),(13, 3, -121597406834916),(12, 1, -40148726694597),(11, 9, 23058040970502),(10, 9, -370875871771623),(9, 3, -123808337088291),(8, 6, -247616674176582),(7, 3, -123960875836416),(6, 3, -123960875836416),(5, 3, -124082906834916),(4, 1, -38905976694597),(3, 2, -81540203389194),(2, 1, -40169065194347),(1, 1, -38926315194347),(0, 1, -38936484444222)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨130,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07831

namespace NOTTKernel.R07831
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07831

namespace NOTTKernel.R07831
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07831

namespace NOTTKernel.R07831
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07831

namespace NOTTKernel.R07831
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07831

namespace NOTTKernel.R07831
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07831

namespace NOTTKernel.R07831
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07831
