import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10056863999000,[],[[50000000000000000,7,6,7],[250000000000000000000,25,7,20,173],[71079998750000000,1,0],[71079998750000000,1,1],[71079998750000000,1,2],[71079998750000000,1,3],[71079998750000000,1,4],[71079998750000000,1,5],[71079998750000000,1,6],[71079998750000000,1,7]]⟩
def wire : List Int := ([8,1,-38792973044197,16,0,0,0,5056863999000,0,0,1,1,1,5049755999125,0,1,0,7107999875,2,1,1,5049755999125,0,1,0,7107999875,3,2,1,5042647999250,0,2,2,14215999750,1,14215999750,5,2,1,6285397999250,0,1,1,-2471284000250,7,3,1,6278289999375] ++ ([0,2,5,21323999625,3,-3706926000375,15,4,1,6271181999500,0,1,7,28431999500,31,5,1,6264073999625,0,1,15,35539999375,63,6,1,6256965999750,0,1,31,42647999250,127,7,1,7107999875,0,1,63,43749005999125,133,3,1,6278289999375,0,1,5,21323999625,135,4] ++ [1,6271181999500,0,2,133,28431999500,7,28431999500,143,5,1,6264073999625,0,2,135,35539999375,15,35539999375,159,6,1,6256965999750,0,2,143,42647999250,31,42647999250,191,7,1,6249857999875,0,2,159,49755999125,63,49755999125,255,8,1,0,0,2,191,49998863999000,127,56863999000]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,133,135,143,159,191,255],16,255,-38792973044197,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5056863999000,0,40226887995500,[],[0,1,2,3,5,7,15,31,63,127,133,135,143,159,191,255]⟩] (HAppend.hAppend [⟨1,5049755999125,0,40219779995625,[(0, 7107999875)],[1,3,5,7,15,31,63,127,133,135,143,159,191,255]⟩] [⟨2,5049755999125,0,40219779995625,[(0, 7107999875)],[2,3,7,15,31,63,127,135,143,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5042647999250,0,40205563995875,[(2, 14215999750),(1, 14215999750)],[3,7,15,31,63,127,135,143,159,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6285397999250,0,43933813995875,[(1, -2471284000250)],[5,7,15,31,63,127,133,135,143,159,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6278289999375,0,43912489996250,[(5, 21323999625),(3, -3706926000375)],[7,15,31,63,127,135,143,159,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6271181999500,0,43884057996750,[(7, 28431999500)],[15,31,63,127,143,159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6264073999625,0,43848517997375,[(15, 35539999375)],[31,63,127,159,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,6256965999750,0,43805869998125,[(31, 42647999250)],[63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨9,7107999875,0,56863999000,[(63, 43749005999125)],[127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6278289999375,0,50155239996250,[(5, 21323999625)],[133,135,143,159,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,6271181999500,0,50126807996750,[(133, 28431999500),(7, 28431999500)],[135,143,159,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,6264073999625,0,50091267997375,[(135, 35539999375),(15, 35539999375)],[143,159,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,6256965999750,0,50048619998125,[(143, 42647999250),(31, 42647999250)],[159,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,6249857999875,0,49998863999000,[(159, 49755999125),(63, 49755999125)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,0,0,0,[(191, 49998863999000),(127, 56863999000)],[255]⟩])))))).toArray,[1,2,3,5,7,15,31,63,127,133,135,143,159,191]⟩
def initial : Sparse.Cells := [(15, 16, 111554889220848),(14, 13, -543974837620061),(13, 10, -418748550468220),(12, 7, -293173971322504),(11, 4, -167315072181788),(10, 1, -41235825044947),(9, 3, 5373902856909),(8, 3, -125873115140466),(7, 3, -126001059138216),(6, 3, -126107679136341),(5, 3, -126192975134841),(4, 1, -41257149044572),(3, 2, -77543298089144),(2, 1, -38785865044322),(1, 1, -38785865044322),(0, 1, -38792973044197)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08008

namespace NOTTKernel.R08008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08008

namespace NOTTKernel.R08008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08008

namespace NOTTKernel.R08008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08008

namespace NOTTKernel.R08008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08008

namespace NOTTKernel.R08008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08008

namespace NOTTKernel.R08008
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08008
