import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008071710504,[],[[34088521935530000,7,0,1],[31822956128940000,7,6,7],[340885219355300000,6,7],[10089638130000000,1,0],[10089638130000000,1,1],[10089638130000000,1,2],[10089638130000000,1,3],[10089638130000000,1,4],[10089638130000000,1,5],[10089638130000000,1,6],[10089638130000000,1,7]]⟩
def wire : List Int := (([8,7,-30336074586049,23,0,0,0,4264194116762,0,0,1,1,0,7062746689,0,1,0,4257131370073,2,1,0,7672037346502,0,1,0,-3407843229740,3,2,1,4522888805015,0,2,2,6298297082974,1,-9031652116652,5,2,1,6053782876,0,1,1,2017927626,7,3,1,4521879841202] ++ [0,2,5,-13547478174978,3,3026891439,11,3,1,4521879841202,0,1,3,3026891439,15,4,1,4520870877389,0,2,11,4035855252,7,4035855252,21,3,1,5044819063,0,1,5,3026891439,23,4,1,4520870877389,0,2,21,-18063304233304,7,4035855252,31,5,1,4519861913576,0,2]) ++ ([23,5044819065,15,5044819065,47,5,1,4519861913576,0,1,15,5044819065,63,6,1,4518852949763,0,2,47,6053782878,31,6053782878,127,7,1,544588798472,0,1,63,27819849059037,131,3,1,3978300006543,0,1,3,1633766395416,135,4,1,3977291042730,0,2,131,4035855252,7,2178355193888] ++ ([139,4,1,3977291042730,0,2,131,4035855252,11,2178355193888,143,5,1,3976282078917,0,3,139,5044819065,135,5044819065,15,2722943992360,151,5,1,3976282078917,0,2,135,5044819065,23,2722943992360,159,6,1,3975273115104,0,3,151,6053782878,143,6053782878,31,3267532790832,175,6,1,3975273115104] ++ [0,2,143,6053782878,47,3267532790832,191,7,1,3974264151291,0,3,175,7062746691,159,7062746691,63,3812121589304,255,8,1,0,0,2,191,31794113210328,127,4356710387776])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,131,135,139,143,151,159,175,191,255],23,255,-30336074586049,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4264194116762,0,18386530004590,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,131,135,139,143,151,159,175,191,255]⟩] [⟨1,7062746689,0,14129398634517,[(0, 4257131370073)],[1,3,5,7,11,15,21,23,31,47,63,127,131,135,139,143,151,159,175,191,255]⟩]) (HAppend.hAppend [⟨2,7672037346502,0,38493017878421,[(0, -3407843229740)],[2,3,7,11,15,23,31,47,63,127,131,135,139,143,151,159,175,191,255]⟩] (HAppend.hAppend [⟨3,4522888805015,0,32194720795447,[(2, 6298297082974),(1, -9031652116652)],[3,7,11,15,23,31,47,63,127,131,135,139,143,151,159,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6053782876,0,14127380706891,[(1, 2017927626)],[5,7,15,21,23,31,47,63,127,135,143,151,159,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4521879841202,0,32191693904008,[(5, -13547478174978),(3, 3026891439)],[7,15,23,31,47,63,127,135,143,151,159,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4521879841202,0,32191693904008,[(3, 3026891439)],[11,15,31,47,63,127,139,143,159,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4520870877389,0,32187658048756,[(11, 4035855252),(7, 4035855252)],[15,31,47,63,127,143,159,175,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,5044819063,0,14124353815452,[(5, 3026891439)],[21,23,31,63,127,151,159,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4520870877389,0,32187658048756,[(21, -18063304233304),(7, 4035855252)],[23,31,63,127,151,159,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4519861913576,0,32182613229691,[(23, 5044819065),(15, 5044819065)],[31,63,127,159,191,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,4519861913576,0,32182613229691,[(15, 5044819065)],[47,63,127,175,191,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,4518852949763,0,32176559446813,[(47, 6053782878),(31, 6053782878)],[63,127,191,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,544588798472,0,4356710387776,[(63, 27819849059037)],[127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,3978300006543,0,31816310414214,[(3, 1633766395416)],[131,135,139,143,151,159,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,3977291042730,0,31812274558962,[(131, 4035855252),(7, 2178355193888)],[135,143,151,159,175,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,3977291042730,0,31812274558962,[(131, 4035855252),(11, 2178355193888)],[139,143,159,175,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,3976282078917,0,31807229739897,[(139, 5044819065),(135, 5044819065),(15, 2722943992360)],[143,159,175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,3976282078917,0,31807229739897,[(135, 5044819065),(23, 2722943992360)],[151,159,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,3975273115104,0,31801175957019,[(151, 6053782878),(143, 6053782878),(31, 3267532790832)],[159,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,3975273115104,0,31801175957019,[(143, 6053782878),(47, 3267532790832)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,3974264151291,0,31794113210328,[(175, 7062746691),(159, 7062746691),(63, 3812121589304)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 31794113210328),(127, 4356710387776)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,131,135,139,143,151,159,175,191]⟩
def initial : Sparse.Cells := [(22, 79, 52863681987390),(21, 65, -1988672131051766),(20, 19, -571695508348466),(19, 32, -995153147147251),(18, 9, -290302772473923),(17, 14, -423438600606045),(16, 4, -117474063458896),(15, 5, -154920111728336),(14, 2, -59288683274611),(13, 14, -86075491061028),(12, 14, -475553377887546),(11, 5, -164679324656873),(10, 9, -310958806190965),(9, 4, -146299660810352),(8, 1, -26073898396911),(7, 5, -164704548752198),(6, 2, -62550162282565),(5, 3, -102174565745893),(4, 1, -26076925288350),(3, 2, -62556216065443),(2, 1, -33743917815789),(1, 1, -26078943215976),(0, 1, -30336074586049)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,3,[1,2]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09628

namespace NOTTKernel.R09628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09628

namespace NOTTKernel.R09628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09628

namespace NOTTKernel.R09628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09628

namespace NOTTKernel.R09628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09628

namespace NOTTKernel.R09628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09628

namespace NOTTKernel.R09628
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09628
