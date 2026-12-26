import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06403
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,13,77],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017185076880,[],[[344289360323700000,4,1,2],[311421279352600000,4,5,6],[34450417378470000000,1,7],[21481346100000000,1,0],[21481346100000000,1,1],[21481346100000000,1,2],[21481346100000000,1,3],[21481346100000000,1,4],[21481346100000000,1,5],[21481346100000000,1,6]]⟩
def wire : List Int := (([8,6,-29776130009132,22,0,0,0,3710721334429,0,0,1,1,0,3959215854135,0,1,0,-248494519706,2,1,1,15036942267,0,1,0,3695684392162,3,2,1,263531461973,0,2,2,-496989039412,1,7391368784324,5,2,1,7149318668447,0,1,1,-6380205628624,7,3,1,3453634276285] ++ [0,2,5,11087053176486,3,-9570308442936,9,2,1,3957067719525,0,1,1,4296269220,11,3,1,261383327363,0,2,9,11087053176486,3,6444403830,13,3,1,7373885225206,0,2,9,-10250452517043,5,-673699670277,15,4,1,3678200833044,0,3,13,14782737568648,11,-13667270022724,7,-898266227036,23,4]) ++ ([1,3678200833044,0,1,7,-898266227036,31,5,1,3902767389803,0,2,23,-1122832783795,15,-1122832783795,55,5,1,335125213540,0,1,23,16715378097520,63,6,1,559691770299,0,2,55,-1347399340554,31,20058453717024,77,4,1,10259235192754,0,1,13,-11541399870192,79,5,1,6563550800592,0,2] ++ ([77,18478421960810,15,-14426749837740,95,6,1,6788117357351,0,2,79,-1347399340554,31,-17312099805288,127,7,1,3445041737847,0,2,95,23401529336528,63,-20197449772836,205,5,1,6814193454907,0,1,77,17225208689235,207,6,1,3118509062745,0,2,205,22174106352972,79,20670250427082,223,7,1,3343075619504,0,2] ++ [207,-1571965897313,95,24115292164929,255,8,1,0,0,2,223,26744604956032,127,27560333902776])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,77,79,95,127,205,207,223,255],22,255,-29776130009132,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3710721334429,0,15460983569684,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,77,79,95,127,205,207,223,255]⟩] [⟨1,3959215854135,0,19653657001258,[(0, -248494519706)],[1,3,5,7,9,11,13,15,23,31,55,63,77,79,95,127,205,207,223,255]⟩]) (HAppend.hAppend [⟨2,15036942267,0,11765299177522,[(0, 3695684392162)],[2,3,7,11,15,23,31,55,63,79,95,127,207,223,255]⟩] (HAppend.hAppend [⟨3,263531461973,0,12262288216934,[(2, -496989039412),(1, 7391368784324)],[3,7,11,15,23,31,55,63,79,95,127,207,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,7149318668447,0,32919649836356,[(1, -6380205628624)],[5,7,13,15,23,31,55,63,77,79,95,127,205,207,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3453634276285,0,21832596659870,[(5, 11087053176486),(3, -9570308442936)],[7,15,23,31,55,63,79,95,127,207,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3957067719525,0,23718288216931,[(1, 4296269220)],[9,11,13,15,31,63,77,79,95,127,205,207,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,261383327363,0,12631235040445,[(9, 11087053176486),(3, 6444403830)],[11,15,31,63,79,95,127,207,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,7373885225206,0,41081242631817,[(9, -10250452517043),(5, -673699670277)],[13,15,31,63,77,79,95,127,205,207,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3678200833044,0,26298505063169,[(13, 14782737568648),(11, -13667270022724),(7, -898266227036)],[15,31,63,79,95,127,207,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,3678200833044,0,22730862886906,[(7, -898266227036)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,3902767389803,0,27421337846964,[(23, -1122832783795),(15, -1122832783795)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,335125213540,0,6015484789386,[(23, 16715378097520)],[55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,559691770299,0,7362884129940,[(55, -1347399340554),(31, 20058453717024)],[63,127,255]⟩] (List.replicate 13 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,10259235192754,0,64321311446611,[(13, -11541399870192)],[77,79,95,127,205,207,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,6563550800592,0,45842889485801,[(77, 18478421960810),(15, -14426749837740)],[79,95,127,207,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,6788117357351,0,50859897120961,[(79, -1347399340554),(31, -17312099805288)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,3445041737847,0,27560333902776,[(95, 23401529336528),(63, -20197449772836)],[127,255]⟩]) (HAppend.hAppend (List.replicate 77 (default : Site)) (HAppend.hAppend [⟨18,6814193454907,0,47346745411691,[(77, 17225208689235)],[205,207,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3118509062745,0,25172639058719,[(205, 22174106352972),(79, 20670250427082)],[207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,3343075619504,0,26744604956032,[(207, -1571965897313),(95, 24115292164929)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 26744604956032),(127, 27560333902776)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,77,79,95,127,205,207,223]⟩
def initial : Sparse.Cells := [(21, 68, 108550342731678),(20, 33, -757615911859758),(19, 12, -247100846275130),(18, 2, -65981692966314),(17, 35, -981017395554780),(16, 21, -998072610280381),(15, 10, -432169870285580),(14, 2, -100432110344784),(13, 14, -191612604521783),(12, 3, -46217748656292),(11, 11, -361995648731093),(10, 3, -96363882948852),(9, 8, -253280605160496),(8, 2, -77349310604400),(7, 3, -68131076676368),(6, 1, -30020328259618),(5, 3, -93669084267744),(4, 1, -36404830157462),(3, 2, -49210690400896),(2, 1, -26080445616970),(1, 1, -30024624528838),(0, 1, -29776130009132)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,82,[]⟩]
def batchB001 : List Choice := [⟨3,34,[]⟩,⟨5,15,[]⟩,⟨7,13,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,4,[]⟩,⟨15,3,[]⟩,⟨23,8,[]⟩]
def batchB009 : List Choice := [⟨31,2,[]⟩,⟨55,5,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB009))⟩
end NOTTKernel.R06403

namespace NOTTKernel.R06403
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06403

namespace NOTTKernel.R06403
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06403

namespace NOTTKernel.R06403
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06403

namespace NOTTKernel.R06403
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06403

namespace NOTTKernel.R06403
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06403

namespace NOTTKernel.R06403
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06403

namespace NOTTKernel.R06403
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB009))
end NOTTKernel.R06403

namespace NOTTKernel.R06403
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,13,77],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06403
