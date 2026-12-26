import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07134
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,79],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10071907911896,[],[[50000000000000000,7,5,6],[2166825210745000000000,5,6,7],[141658739462750000000,25,7,20,173],[89884889870000000,1,0],[89884889870000000,1,1],[89884889870000000,1,2],[89884889870000000,1,3],[89884889870000000,1,4],[89884889870000000,1,5],[89884889870000000,1,6],[89884889870000000,1,7]]⟩
def wire : List Int := (([8,1,-23262592300839,22,0,0,0,2905082701151,0,0,1,1,1,2896094212164,0,1,0,8988488987,2,1,1,2896094212164,0,1,0,8988488987,3,2,1,2887105723177,0,2,2,17976977974,1,17976977974,5,2,1,2887105723177,0,1,1,17976977974,7,3,1,2878117234190] ++ [0,2,5,26965466961,3,26965466961,11,3,1,6287692444935,0,1,3,-10201760165274,15,4,1,6278703955948,0,2,11,35953955948,7,-13602346887032,21,3,1,2878117234190,0,1,5,26965466961,23,4,1,2869128745203,0,2,21,35953955948,7,35953955948,31,5,1,6269715466961,0,2]) ++ ([23,-17002933608790,15,44942444935,47,5,1,26965466961,0,1,15,31258692444935,63,6,1,17976977974,0,2,47,53930933922,31,37510430933922,75,4,1,6945053534458,0,1,11,-2629444358092,79,5,1,6936065045471,0,2,75,44942444935,15,-3286805447615,95,6,1,6927076556484,0,2,79,53930933922] ++ ([31,-3944166537138,111,6,1,684326556484,0,2,79,37510430933922,47,-3944166537138,127,7,1,675338067497,0,3,111,62919422909,95,43762169422909,63,-4601527626661,207,6,1,6260726977974,0,1,79,4052028404982,223,7,1,6251738488987,0,2,207,62919422909,95,4727366472479,239,7,1,8988488987,0,2] ++ [207,43762169422909,111,4727366472479,255,8,1,0,0,3,239,71907911896,223,50013907911896,127,5402704539976])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,207,223,239,255],22,255,-23262592300839,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2905082701151,0,18565384339062,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,207,223,239,255]⟩] [⟨1,2896094212164,0,18556395850075,[(0, 8988488987)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,2896094212164,0,18556395850075,[(0, 8988488987)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,2887105723177,0,18538418872101,[(2, 17976977974),(1, 17976977974)],[3,7,11,15,23,31,47,63,75,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2887105723177,0,18538418872101,[(1, 17976977974)],[5,7,15,21,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2878117234190,0,18511453405140,[(5, 26965466961),(3, 26965466961)],[7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,6287692444935,0,32149754248120,[(3, -10201760165274)],[11,15,31,47,63,75,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6278703955948,0,32113800292172,[(11, 35953955948),(7, -13602346887032)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,2878117234190,0,21344628194395,[(5, 26965466961)],[21,23,31,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2869128745203,0,21308674238447,[(21, 35953955948),(7, 35953955948)],[23,31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,6269715466961,0,38311607847237,[(23, -17002933608790),(15, 44942444935)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,26965466961,0,855107847237,[(15, 31258692444935)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,17976977974,0,801176913315,[(47, 53930933922),(31, 37510430933922)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨13,6945053534458,0,42354647763232,[(11, -2629444358092)],[75,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,6936065045471,0,42309705318297,[(75, 44942444935),(15, -3286805447615)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,6927076556484,0,49164873962885,[(79, 53930933922),(31, -3944166537138)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,684326556484,0,4799274384375,[(79, 37510430933922),(47, -3944166537138)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,675338067497,0,5402704539976,[(111, 62919422909),(95, 43762169422909),(63, -4601527626661)],[127,255]⟩]) (HAppend.hAppend (List.replicate 79 (default : Site)) (HAppend.hAppend [⟨18,6260726977974,0,43834077334805,[(79, 4052028404982)],[207,223,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,6251738488987,0,50013907911896,[(207, 62919422909),(95, 4727366472479)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,8988488987,0,71907911896,[(207, 43762169422909),(111, 4727366472479)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(239, 71907911896),(223, 50013907911896),(127, 5402704539976)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(21, 84, 594075607607292),(20, 19, 81910145871273),(19, 23, -799818618466399),(18, 7, -237349497076074),(17, 42, -66615642776206),(16, 12, -43803940682764),(15, 16, -638547420910352),(14, 7, -265713695910948),(13, 2, -72133662714488),(12, 14, -20792638251288),(11, 5, -20942428623580),(10, 9, -337713742702616),(9, 4, -92690829643876),(8, 1, -23208661366917),(7, 5, -177235890848255),(6, 2, -66874773998304),(5, 3, -69625984100751),(4, 1, -23235626833878),(3, 2, -46471253667756),(2, 1, -23253603811852),(1, 1, -23253603811852),(0, 1, -23262592300839)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,7,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,6,[]⟩,⟨7,5,[]⟩,⟨11,0,[]⟩,⟨15,4,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,7,[1]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07134

namespace NOTTKernel.R07134
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07134

namespace NOTTKernel.R07134
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07134

namespace NOTTKernel.R07134
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07134

namespace NOTTKernel.R07134
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07134

namespace NOTTKernel.R07134
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07134

namespace NOTTKernel.R07134
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,79],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07134
