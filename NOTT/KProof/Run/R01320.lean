import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040754081376,[],[[37866615857970000,7,5,6],[31627134963450000,7,6,7],[305062491785800000,6,7],[50942601720000000,1,0],[50942601720000000,1,1],[50942601720000000,1,2],[50942601720000000,1,3],[50942601720000000,1,4],[50942601720000000,1,5],[50942601720000000,1,6],[50942601720000000,1,7]]⟩
def wire : List Int := (([8,3,-26863366360994,30,0,0,0,3091378999231,0,0,1,1,1,4156085295937,0,1,0,-1064706296706,2,1,1,3086284739059,0,1,0,5094260172,3,2,1,4150991035765,0,2,2,-2129412593412,1,10188520344,5,2,1,4150991035765,0,1,1,10188520344,7,3,1,4145896775593] ++ ([0,2,5,15282780516,3,15282780516,9,2,1,4150991035765,0,1,1,10188520344,11,3,1,4145896775593,0,2,9,15282780516,3,15282780516,13,3,1,4145896775593,0,2,9,15282780516,5,15282780516,15,4,1,4140802515421,0,3,13,20377040688,11,20377040688,7,20377040688,23,4] ++ [1,5081977252571,0,1,7,-3744321907912,31,5,1,5076882992399,0,2,23,25471300860,15,-4680402384890,63,6,1,343952409281,0,1,31,28397583498708,87,5,1,4914738642335,0,1,23,836193051180,95,6,1,4909644382163,0,2,87,30565561032,31,1003431661416,127,7,1,176713799045,0,2])) ++ (([95,33130514081826,63,1170670271652,129,2,1,3979371496892,0,1,1,353427598090,131,3,1,3974277236720,0,2,129,15282780516,3,530141397135,133,3,1,3974277236720,0,2,129,15282780516,5,530141397135,135,4,1,3969182976548,0,3,133,20377040688,131,20377040688,7,706855196180,137,3,1,3974277236720] ++ [0,2,129,15282780516,9,530141397135,139,4,1,3969182976548,0,3,137,20377040688,131,20377040688,11,706855196180,141,4,1,3969182976548,0,3,137,20377040688,133,20377040688,13,706855196180,143,5,1,3964088716376,0,4,141,25471300860,139,25471300860,135,25471300860,15,883568995225,151,5,1,4905263453526]) ++ ([0,2,135,-4680402384890,23,883568995225,159,6,1,4900169193354,0,3,151,30565561032,143,-5616482861868,31,1060282794270,191,7,1,167238610236,0,2,159,33130514081826,63,1236996593315,215,6,1,4738024843290,0,2,151,1003431661416,87,1060282794270,223,7,1,4732930583118,0,3,215,35659821204,159,1170670271652] ++ [95,1236996593315,255,8,1,0,0,3,223,37863444664944,191,1337908881888,127,1413710392360])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,129,131,133,135,137,139,141,143,151,159,191,215,223,255],30,255,-26863366360994,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3091378999231,0,24203428076985,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,129,131,133,135,137,139,141,143,151,159,191,215,223,255]⟩] (HAppend.hAppend [⟨1,4156085295937,0,26337934930569,[(0, -1064706296706)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,129,131,133,135,137,139,141,143,151,159,191,215,223,255]⟩] [⟨2,3086284739059,0,24198333816813,[(0, 5094260172)],[2,3,7,11,15,23,31,63,87,95,127,131,135,139,143,151,159,191,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4150991035765,0,26327746410225,[(2, -2129412593412),(1, 10188520344)],[3,7,11,15,23,31,63,87,95,127,131,135,139,143,151,159,191,215,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4150991035765,0,26327746410225,[(1, 10188520344)],[5,7,13,15,23,31,63,87,95,127,133,135,141,143,151,159,191,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4145896775593,0,26312463629709,[(5, 15282780516),(3, 15282780516)],[7,15,23,31,63,87,95,127,135,143,151,159,191,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,4150991035765,0,26327746410225,[(1, 10188520344)],[9,11,13,15,31,63,95,127,137,139,141,143,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4145896775593,0,26312463629709,[(9, 15282780516),(3, 15282780516)],[11,15,31,63,95,127,139,143,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4145896775593,0,26312463629709,[(9, 15282780516),(5, 15282780516)],[13,15,31,63,95,127,141,143,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4140802515421,0,26292086589021,[(13, 20377040688),(11, 20377040688),(7, 20377040688)],[15,31,63,95,127,143,159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5081977252571,0,30997960274771,[(7, -3744321907912)],[23,31,63,87,95,127,151,159,191,215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,5076882992399,0,30972488973911,[(23, 25471300860),(15, -4680402384890)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,343952409281,0,2574905475203,[(31, 28397583498708)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,4914738642335,0,34574790035218,[(23, 836193051180)],[87,95,127,215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,4909644382163,0,34544224474186,[(87, 30565561032),(31, 1003431661416)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,176713799045,0,1413710392360,[(95, 33130514081826),(63, 1170670271652)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,3979371496892,0,28913071223910,[(1, 353427598090)],[129,131,133,135,137,139,141,143,151,159,191,215,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3974277236720,0,28897788443394,[(129, 15282780516),(3, 530141397135)],[131,135,139,143,151,159,191,215,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,3974277236720,0,28897788443394,[(129, 15282780516),(5, 530141397135)],[133,135,141,143,151,159,191,215,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3969182976548,0,28877411402706,[(133, 20377040688),(131, 20377040688),(7, 706855196180)],[135,143,151,159,191,215,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,3974277236720,0,28897788443394,[(129, 15282780516),(9, 530141397135)],[137,139,141,143,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,3969182976548,0,28877411402706,[(137, 20377040688),(131, 20377040688),(11, 706855196180)],[139,143,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,3969182976548,0,28877411402706,[(137, 20377040688),(133, 20377040688),(13, 706855196180)],[141,143,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,3964088716376,0,28851940101846,[(141, 25471300860),(139, 25471300860),(135, 25471300860),(15, 883568995225)],[143,159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,4905263453526,0,34498988524746,[(135, -4680402384890),(23, 883568995225)],[151,159,191,215,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,4900169193354,0,34468422963714,[(151, 30565561032),(143, -5616482861868),(31, 1060282794270)],[159,191,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,167238610236,0,1337908881888,[(159, 33130514081826),(63, 1236996593315)],[191,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨27,4738024843290,0,37899104486148,[(151, 1003431661416),(87, 1060282794270)],[215,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,4732930583118,0,37863444664944,[(215, 35659821204),(159, 1170670271652),(95, 1236996593315)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,0,0,0,[(223, 37863444664944),(191, 1337908881888),(127, 1413710392360)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,129,131,133,135,137,139,141,143,151,159,191,215,223]⟩
def initial : Sparse.Cells := [(29, 168, 654473380392333),(28, 80, -2483615055971166),(27, 14, -430993384154934),(26, 63, -174056239275),(25, 52, -1690366398335834),(24, 11, -351709989615726),(23, 30, -823586483601744),(22, 6, -164204194197198),(21, 8, -220906907171147),(20, 2, -54947105019315),(19, 8, -220906907171147),(18, 2, -54947105019315),(17, 3, -83404648316414),(16, 1, -27574645059610),(15, 25, -10444099960690),(14, 14, -440947317409568),(13, 3, -93501991197594),(12, 11, -46201352684858),(11, 11, -358574771170646),(10, 3, -96010570351134),(9, 8, -225197395642972),(8, 2, -55805202713680),(7, 3, -84777604627398),(6, 1, -27917884137356),(5, 3, -84777604627398),(4, 1, -27917884137356),(3, 2, -56905568831590),(2, 1, -26858272100822),(1, 1, -27928072657700),(0, 1, -26863366360994)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,2,[1]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨129,0,[]⟩,⟨131,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨137,0,[]⟩,⟨139,0,[]⟩,⟨141,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01320

namespace NOTTKernel.R01320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01320

namespace NOTTKernel.R01320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01320

namespace NOTTKernel.R01320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01320

namespace NOTTKernel.R01320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01320

namespace NOTTKernel.R01320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01320

namespace NOTTKernel.R01320
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01320
