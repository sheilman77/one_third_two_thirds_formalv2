import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00361
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,0],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1226858886861700000000000,[],[[59610236809130139199117600000,0,6,7],[3093047005393493040044120000,7,6,7],[254632175623600000,24,7,1214711769170000,9492800247880647],[15183897114625000000000000000,1,0],[15183897114625000000000000000,1,1],[15183897114625000000000000000,1,2],[15183897114625000000000000000,1,3],[15183897114625000000000000000,1,4],[15183897114625000000000000000,1,5],[15183897114625000000000000000,1,6],[15183897114625000000000000000,1,7]]⟩
def wire : List Int := (([8,0,-18622427161957,24,0,0,1,3279210028748,0,0,1,1,1,3266710028748,0,1,0,12500000000,2,1,1,3266710028748,0,1,0,12500000000,3,2,1,3254210028748,0,2,2,25000000000,1,25000000000,5,2,1,3254210028748,0,1,1,25000000000,7,3,1,3241710028748] ++ [0,2,5,37500000000,3,37500000000,15,4,1,3229210028748,0,1,7,50000000000,31,5,1,3216710028748,0,1,15,62500000000,47,5,1,3216710028748,0,1,15,62500000000,63,6,1,3204210028748,0,2,47,75000000000,31,75000000000,95,6,1,25000000000,0,1,31,19150260172488]) ++ ([127,7,1,12500000000,0,2,95,87500000000,63,22341970201236,128,1,1,3266710028748,0,1,0,4919856487528,129,2,1,3254210028748,0,2,128,25000000000,1,4932356487528,130,2,1,3254210028748,0,2,128,25000000000,2,4932356487528,131,3,1,3241710028748,0,3,130,37500000000,129,37500000000] ++ ([3,4944856487528,133,3,1,3241710028748,0,2,129,37500000000,5,4944856487528,135,4,1,3229210028748,0,3,133,50000000000,131,50000000000,7,4957356487528,143,5,1,3216710028748,0,2,135,62500000000,15,4969856487528,159,6,1,3204210028748,0,2,143,75000000000,31,4982356487528,175,6,1,3204210028748] ++ [0,2,143,75000000000,47,4982356487528,191,7,1,3191710028748,0,3,175,87500000000,159,87500000000,63,4994856487528,223,7,1,12500000000,0,2,159,22341970201236,95,87500000000,255,8,1,0,0,3,223,100000000000,191,25533680229984,127,100000000000])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,128,129,130,131,133,135,143,159,175,191,223,255],24,255,-18622427161957,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3279210028748,0,19525260172488,[],[0,1,2,3,5,7,15,31,47,63,95,127,128,129,130,131,133,135,143,159,175,191,223,255]⟩] [⟨1,3266710028748,0,19512760172488,[(0, 12500000000)],[1,3,5,7,15,31,47,63,95,127,129,131,133,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend [⟨2,3266710028748,0,19512760172488,[(0, 12500000000)],[2,3,7,15,31,47,63,95,127,130,131,135,143,159,175,191,223,255]⟩] (HAppend.hAppend [⟨3,3254210028748,0,19487760172488,[(2, 25000000000),(1, 25000000000)],[3,7,15,31,47,63,95,127,131,135,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3254210028748,0,19487760172488,[(1, 25000000000)],[5,7,15,31,47,63,95,127,133,135,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3241710028748,0,19450260172488,[(5, 37500000000),(3, 37500000000)],[7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3229210028748,0,19400260172488,[(7, 50000000000)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,3216710028748,0,19337760172488,[(15, 62500000000)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,3216710028748,0,22516970201236,[(15, 62500000000)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3204210028748,0,22441970201236,[(47, 75000000000),(31, 75000000000)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨10,25000000000,0,187500000000,[(31, 19150260172488)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,12500000000,0,100000000000,[(95, 87500000000),(63, 22341970201236)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,3266710028748,0,22691970201236,[(0, 4919856487528)],[128,129,130,131,133,135,143,159,175,191,223,255]⟩] [⟨13,3254210028748,0,22666970201236,[(128, 25000000000),(1, 4932356487528)],[129,131,133,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend [⟨14,3254210028748,0,22666970201236,[(128, 25000000000),(2, 4932356487528)],[130,131,135,143,159,175,191,223,255]⟩] (HAppend.hAppend [⟨15,3241710028748,0,22629470201236,[(130, 37500000000),(129, 37500000000),(3, 4944856487528)],[131,135,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨16,3241710028748,0,22629470201236,[(129, 37500000000),(5, 4944856487528)],[133,135,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨17,3229210028748,0,22579470201236,[(133, 50000000000),(131, 50000000000),(7, 4957356487528)],[135,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,3216710028748,0,22516970201236,[(135, 62500000000),(15, 4969856487528)],[143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,3204210028748,0,22441970201236,[(143, 75000000000),(31, 4982356487528)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,3204210028748,0,25621180229984,[(143, 75000000000),(47, 4982356487528)],[175,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨21,3191710028748,0,25533680229984,[(175, 87500000000),(159, 87500000000),(63, 4994856487528)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨22,12500000000,0,100000000000,[(159, 22341970201236),(95, 87500000000)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 100000000000),(191, 25533680229984),(127, 100000000000)],[255]⟩]))))))).toArray,[0,1,2,3,5,7,15,31,47,63,95,127,128,129,130,131,133,135,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(23, 72, 702800049114696),(22, 21, 162417690514119),(21, 42, -561332968326018),(20, 18, -242146272139722),(19, 18, -242146272139722),(18, 15, -202913560116435),(17, 12, -163080848093148),(16, 3, -40920212023287),(15, 6, -81840424046574),(14, 2, -27355141348858),(13, 2, -27355141348858),(12, 1, -13702570674429),(11, 9, 26300757267267),(10, 3, 2145999031593),(9, 6, -110159562971742),(8, 3, -55304781485871),(7, 3, -55304781485871),(6, 3, -55492281485871),(5, 3, -55642281485871),(4, 1, -18584927161957),(3, 2, -37169854323914),(2, 1, -18609927161957),(1, 1, -18609927161957),(0, 1, -18622427161957)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨128,0,[]⟩,⟨129,0,[]⟩,⟨130,0,[]⟩,⟨131,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00361

namespace NOTTKernel.R00361
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00361

namespace NOTTKernel.R00361
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00361

namespace NOTTKernel.R00361
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00361

namespace NOTTKernel.R00361
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00361

namespace NOTTKernel.R00361
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00361

namespace NOTTKernel.R00361
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,0],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00361
