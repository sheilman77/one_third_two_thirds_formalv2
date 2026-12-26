import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06897
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009151765351,[],[[233756962310200000,4,3,4],[38312151884490000,7,4,5],[1493645565346000000000,5,5,7],[116878481155100000000,25,7,20,173],[11439706690000000,1,0],[11439706690000000,1,1],[11439706690000000,1,2],[11439706690000000,1,3],[11439706690000000,1,4],[11439706690000000,1,5],[11439706690000000,1,6],[11439706690000000,1,7]]⟩
def wire : List Int := (([8,1,-18088156428349,21,0,0,0,2346721388452,0,0,1,1,1,2345577417783,0,1,0,1143970669,2,1,1,2345577417783,0,1,0,1143970669,3,2,1,2514608515676,0,2,2,-338062195786,1,-338062195786,5,2,1,4960502616111,0,1,1,-5229850396656,7,3,1,5129533714004] ++ [0,2,5,-507093293679,3,-7844775594984,11,3,1,5719853344,0,1,3,7526665986996,15,4,1,2620645051672,0,2,11,-10459700793312,7,10035554649328,21,3,1,2343289476445,0,1,5,7851639418998,23,4,1,2512320574338,0,2,21,-676124391572,7,10468852558664,31,5,1,3431912006,0,2]) ++ ([23,12544443311660,15,13086065698330,37,3,1,5803282703199,0,1,5,-2528340261264,39,4,1,5972313801092,0,2,37,-676124391572,7,-3371120348352,47,5,1,3463425138760,0,2,39,12544443311660,15,-4213900435440,53,4,1,3186069563533,0,2,37,10468852558664,21,-3371120348352,55,5,1,3355100661426,0,3] ++ ([53,-845155489465,39,13086065698330,23,-4213900435440,63,6,1,846211999094,0,3,55,15053331973992,47,15703278837996,31,-5056680522528,95,6,1,2287941337,0,1,31,6863824014,127,7,1,845068028425,0,2,95,-5899460609616,63,8007794683,191,7,1,1143970669,0,1,63,5915476198975,255,8,1,0] ++ [0,2,191,9151765352,127,6760544227400])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,191,255],21,255,-18088156428349,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2346721388452,0,10684060108695,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,191,255]⟩] [⟨1,2345577417783,0,10682916138026,[(0, 1143970669)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,191,255]⟩]) (HAppend.hAppend [⟨2,2345577417783,0,10682916138026,[(0, 1143970669)],[2,3,7,11,15,23,31,39,47,55,63,95,127,191,255]⟩] [⟨3,2514608515676,0,11020978333812,[(2, -338062195786),(1, -338062195786)],[3,7,11,15,23,31,39,47,55,63,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4960502616111,0,20587905780884,[(1, -5229850396656)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5129533714004,0,23881243312122,[(5, -507093293679),(3, -7844775594984)],[7,15,23,31,39,47,55,63,95,127,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5719853344,0,3494312346816,[(3, 7526665986996)],[11,15,31,47,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,2620645051672,0,13954013140128,[(11, -10459700793312),(7, 10035554649328)],[15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2343289476445,0,12736266361886,[(5, 7851639418998)],[21,23,31,53,55,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2512320574338,0,13412390753458,[(21, -676124391572),(7, 10468852558664)],[23,31,55,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,3431912006,0,867947441798,[(23, 12544443311660),(15, 13086065698330)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,5803282703199,0,30601657007518,[(5, -2528340261264)],[37,39,47,53,55,63,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨12,5972313801092,0,34064025636649,[(37, -676124391572),(7, -3371120348352)],[39,47,55,63,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,3463425138760,0,21627906802323,[(39, 12544443311660),(15, -4213900435440)],[47,63,127,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,3186069563533,0,20132804448854,[(37, 10468852558664),(21, -3371120348352)],[53,55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,3355100661426,0,20977959938319,[(53, -845155489465),(39, 13086065698330),(23, -4213900435440)],[55,63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,846211999094,0,5924627964327,[(55, 15053331973992),(47, 15703278837996),(31, -5056680522528)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,2287941337,0,861083617784,[(31, 6863824014)],[95,127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,845068028425,0,6760544227400,[(95, -5899460609616),(63, 8007794683)],[127,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,1143970669,0,9151765352,[(63, 5915476198975)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(191, 9151765352),(127, 6760544227400)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,191]⟩
def initial : Sparse.Cells := [(20, 65, 57786461721472),(19, 28, 30148059471224),(18, 37, -222757983593408),(17, 9, -34401782257912),(16, 28, -135485274100076),(15, 10, -174511136260972),(14, 2, -34212694340626),(13, 9, -172863285744198),(12, 4, -112998345197143),(11, 1, -25845203115600),(10, 9, -34463556674038),(9, 4, -61098446795833),(8, 1, -15465223435338),(7, 5, -88973211616495),(6, 2, -21796817332940),(5, 3, -76363656644915),(4, 1, -23316862854336),(3, 2, -36850149306932),(2, 1, -18087012457680),(1, 1, -18087012457680),(0, 1, -18088156428349)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,21,[]⟩,⟨2,24,[]⟩,⟨3,20,[]⟩,⟨5,7,[]⟩,⟨7,7,[]⟩]
def batchB005 : List Choice := [⟨11,24,[]⟩,⟨15,8,[]⟩,⟨21,13,[]⟩,⟨23,8,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R06897

namespace NOTTKernel.R06897
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06897

namespace NOTTKernel.R06897
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06897

namespace NOTTKernel.R06897
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06897

namespace NOTTKernel.R06897
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06897

namespace NOTTKernel.R06897
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06897

namespace NOTTKernel.R06897
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R06897

namespace NOTTKernel.R06897
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06897
