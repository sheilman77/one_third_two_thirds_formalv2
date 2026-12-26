import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07239
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010633828792,[],[[334657053710500000,0,6,7],[83618836888150000,2,5,6],[22045574819350000,7,6,7],[138824762159850000000,25,7,20,173],[13292285990000000,1,0],[13292285990000000,1,1],[13292285990000000,1,2],[13292285990000000,1,3],[13292285990000000,1,4],[13292285990000000,1,5],[13292285990000000,1,6],[13292285990000000,1,7]]⟩
def wire : List Int := (([8,1,-22890545841270,25,0,0,0,2787129071988,0,0,1,1,1,2785799843389,0,1,0,1329228599,2,1,1,2785799843389,0,1,0,1329228599,3,2,1,3332413376925,0,2,2,-1093227067072,1,-1093227067072,5,2,1,2784470614790,0,1,1,2658457198,7,3,1,3331084148326] ++ ([0,2,5,-1639840600608,3,3987685797,11,3,1,3331084148326,0,1,3,3987685797,15,4,1,3329754919727,0,2,11,5316914396,7,5316914396,21,3,1,2783141386191,0,1,5,3987685797,23,4,1,3329754919727,0,2,21,-2186454134144,7,5316914396,31,5,1,3328425691128,0,2] ++ [23,6646142995,15,6646142995,47,5,1,1656048953365,0,1,15,8368529831810,63,6,1,1654719724766,0,2,47,7975371594,31,10042235798172,95,6,1,2246972956223,0,1,31,6488716409430,127,7,1,573266989861,0,2,95,11715941764534,63,7570169144335,131,3,1,2759146387064,0,1,3,5066371506688])) ++ ([135,4,1,2757817158465,0,2,131,5316914396,7,5639638496549,139,4,1,2757817158465,0,2,131,5316914396,11,5639638496549,143,5,1,2756487929866,0,3,139,6646142995,135,6646142995,15,6212905486410,151,5,1,2756487929866,0,2,135,6646142995,23,6212905486410,159,6,1,2755158701267,0,3] ++ ([151,7975371594,143,7975371594,31,6786172476271,175,6,1,1082781963504,0,2,143,10042235798172,47,6786172476271,191,7,1,1081452734905,0,3,175,9304600193,159,11715941764534,63,7359439466132,223,7,1,1673705966362,0,2,159,7570169144335,95,4012868929027,255,8,1,0,0,3,223,13389647730896,191,8651621879240] ++ [127,4586135918888])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,131,135,139,143,151,159,175,191,223,255],25,255,-22890545841270,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2787129071988,0,18902274266212,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,131,135,139,143,151,159,175,191,223,255]⟩] [⟨1,2785799843389,0,18900945037613,[(0, 1329228599)],[1,3,5,7,11,15,21,23,31,47,63,95,127,131,135,139,143,151,159,175,191,223,255]⟩]) (HAppend.hAppend [⟨2,2785799843389,0,19448887799748,[(0, 1329228599)],[2,3,7,11,15,23,31,47,63,95,127,131,135,139,143,151,159,175,191,223,255]⟩] (HAppend.hAppend [⟨3,3332413376925,0,20542114866820,[(2, -1093227067072),(1, -1093227067072)],[3,7,11,15,23,31,47,63,95,127,131,135,139,143,151,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2784470614790,0,18898286580415,[(1, 2658457198)],[5,7,15,21,23,31,47,63,95,127,135,143,151,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3331084148326,0,20538127181023,[(5, -1639840600608),(3, 3987685797)],[7,15,23,31,47,63,95,127,135,143,151,159,175,191,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,3331084148326,0,20538127181023,[(3, 3987685797)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3329754919727,0,20532810266627,[(11, 5316914396),(7, 5316914396)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,2783141386191,0,20018732870246,[(5, 3987685797)],[21,23,31,63,95,127,151,159,191,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3329754919727,0,22205187004390,[(21, -2186454134144),(7, 5316914396)],[23,31,63,95,127,151,159,191,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,3328425691128,0,22198540861395,[(23, 6646142995),(15, 6646142995)],[31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1656048953365,0,12164280434817,[(15, 8368529831810)],[47,63,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,1654719724766,0,12156305063223,[(47, 7975371594),(31, 10042235798172)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,2246972956223,0,16302077683422,[(31, 6488716409430)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,573266989861,0,4586135918888,[(95, 11715941764534),(63, 7570169144335)],[127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,2759146387064,0,18715125334996,[(3, 5066371506688)],[131,135,139,143,151,159,175,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,2757817158465,0,18709808420600,[(131, 5316914396),(7, 5639638496549)],[135,143,151,159,175,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨17,2757817158465,0,18709808420600,[(131, 5316914396),(11, 5639638496549)],[139,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,2756487929866,0,18703162277605,[(139, 6646142995),(135, 6646142995),(15, 6212905486410)],[143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,2756487929866,0,20375539015368,[(135, 6646142995),(23, 6212905486410)],[151,159,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,2755158701267,0,20367563643774,[(151, 7975371594),(143, 7975371594),(31, 6786172476271)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,1082781963504,0,8660926479433,[(143, 10042235798172),(47, 6786172476271)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,1081452734905,0,8651621879240,[(175, 9304600193),(159, 11715941764534),(63, 7359439466132)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨23,1673705966362,0,13389647730896,[(159, 7570169144335),(95, 4012868929027)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(223, 13389647730896),(191, 8651621879240),(127, 4586135918888)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,131,135,139,143,151,159,175,191,223]⟩
def initial : Sparse.Cells := [(24, 129, 132743159729672),(23, 41, -460973532897406),(22, 65, -468988299296661),(21, 19, -161223172169708),(20, 32, -579843006084704),(19, 9, -166037437715634),(18, 14, -257174346724636),(17, 4, -74499145512112),(16, 5, -93385905771644),(15, 2, -37832144346110),(14, 23, -154107113328021),(13, 9, -159491759792665),(12, 14, -206041197436852),(11, 5, -78570989000835),(10, 9, -217890207477535),(9, 4, -97536384604605),(8, 1, -22882570469676),(7, 5, -120413638159885),(6, 2, -47956911987892),(5, 3, -72483310743973),(4, 1, -22886558155473),(3, 2, -47964887359486),(2, 1, -22889216612671),(1, 1, -22889216612671),(0, 1, -22890545841270)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,8,[]⟩,⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,5,[]⟩,⟨7,3,[]⟩,⟨11,5,[]⟩,⟨15,6,[]⟩,⟨21,1,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨47,5,[3,4]⟩,⟨63,4,[2,3]⟩,⟨95,3,[2]⟩,⟨127,3,[1,2]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07239

namespace NOTTKernel.R07239
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07239

namespace NOTTKernel.R07239
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07239

namespace NOTTKernel.R07239
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07239

namespace NOTTKernel.R07239
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07239

namespace NOTTKernel.R07239
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07239

namespace NOTTKernel.R07239
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07239
