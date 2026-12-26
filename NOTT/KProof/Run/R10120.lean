import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,15,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨16380000000000,163876311865506240,[1,1,1,2,1,3,3,1,4,7,3,10,3,10,6,26,26],[[2954718625534767000000,2,1,2],[863326149973560000000,4,4,5],[265605142508105400000,7,5,6],[161525740059192600000000,1,7],[10417479228079560000000000,5,6,7],[1431711249598266000000,20],[95389831882800000000,1,0],[95389831882800000000,1,1],[95389831882800000000,1,2],[95389831882800000000,1,3],[95389831882800000000,1,4],[95389831882800000000,1,5],[95389831882800000000,1,6],[1,33,3,0,171805349951791920000000000],[1,34,3,1,85902674975895960000000000]]⟩
def wire : List Int := (([8,7,-13120554733953,17,0,0,0,3612373893538,0,0,1,1,0,3611791538032,0,1,0,582355506,2,1,0,4076488539,0,1,0,3608297404999,3,2,1,3494133033,-5244363551642,2,2,1164711012,1,7216594809998,5,2,1,4635112507308,0,1,1,-2046641938552,7,3,1,1026815102309] ++ [0,2,5,10824892214997,3,-3069962907828,15,4,1,2103619589435,0,1,7,-4307217948504,21,3,1,4069098959073,0,1,5,1698040644705,23,4,1,460801554074,0,2,21,14433189619996,7,2264054192940,31,5,1,1537606041200,0,2,23,-5384022435630,15,2830067741175,47,5,1,567178259247,0,1]) ++ ([15,7682206650940,63,6,1,1164711012,0,2,47,3396081289410,31,9218647981128,79,5,1,2452582764738,0,1,15,-1744815876515,95,6,1,1886569216503,0,2,79,3396081289410,31,-2093779051818,111,6,1,916141434550,0,2,79,9218647981128,47,-2093779051818,127,7,1,350127886315,0,3,111,3962094837645] ++ [95,10755089311316,63,-2442742227121,255,8,1,0,0,1,127,2801023090520]))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,255],17,255,-13120554733953,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3612373893538,0,6996459810020,[],[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend [⟨1,3611791538032,0,10603592504007,[(0, 582355506)],[1,3,5,7,15,21,23,31,47,63,79,95,111,127,255]⟩] [⟨2,4076488539,0,3388162405021,[(0, 3608297404999)],[2,3,7,15,23,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3494133033,-5244363551642,3386997694009,[(2, 1164711012),(1, 7216594809998)],[3,7,15,23,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4635112507308,0,17281852816834,[(1, -2046641938552)],[5,7,15,21,23,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,1026815102309,0,6456960601837,[(5, 10824892214997),(3, -3069962907828)],[7,15,23,31,47,63,79,95,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,2103619589435,0,11436568803749,[(7, -4307217948504)],[15,31,47,63,79,95,111,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,4069098959073,0,18626096028893,[(5, 1698040644705)],[21,23,31,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,460801554074,0,4192906408897,[(21, 14433189619996),(7, 2264054192940)],[23,31,63,95,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,1537606041200,0,9576928844527,[(23, -5384022435630),(15, 2830067741175)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,567178259247,0,3754362152809,[(15, 7682206650940)],[47,63,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1164711012,0,358280863399,[(47, 3396081289410),(31, 9218647981128)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,2452582764738,0,15981765909293,[(15, -1744815876515)],[79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1886569216503,0,13556112401836,[(79, 3396081289410),(31, -2093779051818)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,916141434550,0,6763117928165,[(79, 9218647981128),(47, -2093779051818)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,350127886315,0,2801023090520,[(111, 3962094837645),(95, 10755089311316),(63, -2442742227121)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,0,0,0,[(127, 2801023090520)],[255]⟩])))))).toArray,[3,5,7,15,21,23,31,47,63,79,95,111,127]⟩
def initial : Sparse.Cells := [(16, 26, 11695078007040),(15, 26, -61131522346480),(14, 6, -38448764787917),(13, 10, -118523427119685),(12, 3, -44052219579106),(11, 10, -11055370306698),(10, 3, -15771151996741),(9, 7, -70002998046083),(8, 4, -18139339577527),(7, 1, -13468573672294),(6, 3, -38817771949561),(5, 3, -25896118104049),(4, 1, -15166614316999),(3, 2, -25903197289675),(2, 1, -9512257328954),(1, 1, -13119972378447),(0, 1, -13120554733953)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,47,[]⟩,⟨5,0,[]⟩,⟨7,4,[]⟩,⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10120

namespace NOTTKernel.R10120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10120

namespace NOTTKernel.R10120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10120

namespace NOTTKernel.R10120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10120

namespace NOTTKernel.R10120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10120

namespace NOTTKernel.R10120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10120

namespace NOTTKernel.R10120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,15,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10120
