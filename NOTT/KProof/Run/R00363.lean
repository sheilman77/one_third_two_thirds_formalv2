import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1226858886861700000000000,[],[[17579390231219601426968400000,0,6,7],[5194589334289019928651580000,7,6,7],[427639664497400000,24,7,1214711769170000,9492800247880647],[15183897114625000000000000000,1,0],[15183897114625000000000000000,1,1],[15183897114625000000000000000,1,2],[15183897114625000000000000000,1,3],[15183897114625000000000000000,1,4],[15183897114625000000000000000,1,5],[15183897114625000000000000000,1,6],[15183897114625000000000000000,1,7]]⟩
def wire : List Int := (([8,0,-30391364534134,22,0,0,1,4376396644973,0,0,1,1,1,5426795031082,0,1,0,-1050398386109,2,1,1,4363896644973,0,1,0,12500000000,3,2,1,5414295031082,0,2,2,-2100796772218,1,25000000000,5,2,1,5414295031082,0,1,1,25000000000,7,3,1,5401795031082] ++ [0,2,5,37500000000,3,37500000000,15,4,1,5389295031082,0,1,7,50000000000,31,5,1,5376795031082,0,1,15,62500000000,47,5,1,5376795031082,0,1,15,62500000000,63,6,1,5364295031082,0,2,47,75000000000,31,75000000000,95,6,1,25000000000,0,1,31,32110770186492]) ++ ([127,7,1,12500000000,0,2,95,87500000000,63,37462565217574,129,2,1,5414295031082,0,1,1,1472206710052,131,3,1,5401795031082,0,2,129,37500000000,3,1484706710052,133,3,1,5401795031082,0,2,129,37500000000,5,1484706710052,135,4,1,5389295031082,0,3,133,50000000000,131,50000000000] ++ ([7,1497206710052,143,5,1,5376795031082,0,2,135,62500000000,15,1509706710052,159,6,1,5364295031082,0,2,143,75000000000,31,1522206710052,175,6,1,5364295031082,0,2,143,75000000000,47,1522206710052,191,7,1,5351795031082,0,3,175,87500000000,159,87500000000,63,1534706710052,223,7,1,12500000000] ++ [0,2,159,37462565217574,95,87500000000,255,8,1,0,0,3,223,100000000000,191,42814360248656,127,100000000000])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,129,131,133,135,143,159,175,191,223,255],22,255,-30391364534134,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4376396644973,0,30359973414274,[],[0,1,2,3,5,7,15,31,47,63,95,127,129,131,133,135,143,159,175,191,223,255]⟩] [⟨1,5426795031082,0,32473270186492,[(0, -1050398386109)],[1,3,5,7,15,31,47,63,95,127,129,131,133,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend [⟨2,4363896644973,0,30347473414274,[(0, 12500000000)],[2,3,7,15,31,47,63,95,127,131,135,143,159,175,191,223,255]⟩] (HAppend.hAppend [⟨3,5414295031082,0,32448270186492,[(2, -2100796772218),(1, 25000000000)],[3,7,15,31,47,63,95,127,131,135,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5414295031082,0,32448270186492,[(1, 25000000000)],[5,7,15,31,47,63,95,127,133,135,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5401795031082,0,32410770186492,[(5, 37500000000),(3, 37500000000)],[7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5389295031082,0,32360770186492,[(7, 50000000000)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5376795031082,0,32298270186492,[(15, 62500000000)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,5376795031082,0,37637565217574,[(15, 62500000000)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5364295031082,0,37562565217574,[(47, 75000000000),(31, 75000000000)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨10,25000000000,0,187500000000,[(31, 32110770186492)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,12500000000,0,100000000000,[(95, 87500000000),(63, 37462565217574)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,5414295031082,0,37787565217574,[(1, 1472206710052)],[129,131,133,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,5401795031082,0,37750065217574,[(129, 37500000000),(3, 1484706710052)],[131,135,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,5401795031082,0,37750065217574,[(129, 37500000000),(5, 1484706710052)],[133,135,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,5389295031082,0,37700065217574,[(133, 50000000000),(131, 50000000000),(7, 1497206710052)],[135,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,5376795031082,0,37637565217574,[(135, 62500000000),(15, 1509706710052)],[143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,5364295031082,0,37562565217574,[(143, 75000000000),(31, 1522206710052)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,5364295031082,0,42901860248656,[(143, 75000000000),(47, 1522206710052)],[175,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,5351795031082,0,42814360248656,[(175, 87500000000),(159, 87500000000),(63, 1534706710052)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,12500000000,0,100000000000,[(159, 37462565217574),(95, 87500000000)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 100000000000),(191, 42814360248656),(127, 100000000000)],[255]⟩]))))))).toArray,[0,1,2,3,5,7,15,31,47,63,95,127,129,131,133,135,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(21, 60, 582082149842690),(20, 17, 105532155971564),(19, 34, -1018968895007584),(18, 14, -420675380487110),(17, 14, -420675380487110),(16, 11, -331203813470428),(15, 8, -241182246453746),(14, 2, -59864112420382),(13, 3, -90859067016682),(12, 1, -29969556210191),(11, 9, 37230640424406),(10, 3, 1469123412638),(9, 6, -189276374293676),(8, 3, -94863187146838),(7, 3, -94863187146838),(6, 3, -95050687146838),(5, 3, -95200687146838),(4, 1, -31416762920243),(3, 2, -63896424226595),(2, 1, -30378864534134),(1, 1, -31441762920243),(0, 1, -30391364534134)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨129,0,[]⟩,⟨131,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00363

namespace NOTTKernel.R00363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00363

namespace NOTTKernel.R00363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00363

namespace NOTTKernel.R00363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00363

namespace NOTTKernel.R00363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00363

namespace NOTTKernel.R00363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00363

namespace NOTTKernel.R00363
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00363
