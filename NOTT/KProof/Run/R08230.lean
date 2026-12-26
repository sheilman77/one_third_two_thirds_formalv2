import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,15,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021993236100,[],[[20280291528690000,7,4,5],[188899883836500000,4,5,6],[30414860043830000,7,6,7],[18914425312650000000,1,8],[1152487166018000000000,5,7,8],[24436929000000000,1,0],[24436929000000000,1,1],[24436929000000000,1,2],[24436929000000000,1,3],[24436929000000000,1,4],[24436929000000000,1,5],[24436929000000000,1,6],[24436929000000000,1,7]]⟩
def wire : List Int := (([9,7,-17286364334201,30,0,0,0,1910992074462,0,0,1,1,0,1908548381562,0,1,0,2443692900,2,1,0,1908548381562,0,1,0,2443692900,3,2,1,1906104688662,0,2,2,4887385800,1,4887385800,5,2,1,2547690450041,0,1,1,-1278284136958,7,3,1,2545246757141] ++ ([0,2,5,7331078700,3,-1917426205437,11,3,1,1903660995762,0,1,3,7331078700,15,4,1,4588770692082,0,2,11,-10740438785280,7,-8174095739764,21,3,1,13150958327,0,1,5,7603618475142,23,4,1,10707265427,0,2,21,9774771600,7,10138157966856,31,5,1,2054231200368,0,2] ++ [23,-10217619674705,15,12672697458570,37,3,1,2546757956213,0,1,5,2797481484,39,4,1,2544314263313,0,2,37,9774771600,7,3729975312,47,5,1,4587838198254,0,2,39,-10217619674705,15,4662469140,53,4,1,12218464499,0,2,37,10138157966856,21,3729975312,55,5,1,9774771599,0,3])) ++ (([53,12218464500,39,12672697458570,23,4662469140,63,6,1,2053298706540,0,3,55,-12261143609646,47,15207236950284,31,5594962968,79,5,1,2540359371342,0,1,15,10242056603700,95,6,1,5819879628,0,2,79,15207236950284,31,12290467924440,111,6,1,2539426877514,0,2,79,5594962968,47,12290467924440,127,7] ++ [1,4887385800,0,3,111,17741776441998,95,6527456796,63,14338879245180,143,5,1,5322838671529,0,1,15,-3670339897235,159,6,1,2788299179815,0,2,143,15207236950284,31,-4404407876682,175,6,1,5321906177701,0,2,143,5594962968,47,-4404407876682,191,7,1,2787366685987,0,3,175,17741776441998,159,6527456796]) ++ ([63,-5138475856129,207,6,1,3274427350789,0,2,143,12290467924440,79,-4404407876682,223,7,1,739887859075,0,3,207,17741776441998,159,14338879245180,95,-5138475856129,239,7,1,3273494856961,0,3,207,6527456796,175,14338879245180,111,-5138475856129,255,8,1,738955365247,0,4,239,20276315933712,223,7459950624,191,16387290565920] ++ [127,-5872543835576,511,9,1,0,0,1,255,6650598287223])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,511],30,511,-17286364334201,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1910992074462,0,9194982960862,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩] (HAppend.hAppend [⟨1,1908548381562,0,9192539267962,[(0, 2443692900)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩] [⟨2,1908548381562,0,11083049305397,[(0, 2443692900)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1906104688662,0,11078161919597,[(2, 4887385800),(1, 4887385800)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2547690450041,0,10470823404920,[(1, -1278284136958)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,2545246757141,0,12995588125034,[(5, 7331078700),(3, -1917426205437)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1903660995762,0,15007308506173,[(3, 7331078700)],[11,15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4588770692082,0,25747747291453,[(11, -10740438785280),(7, -8174095739764)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,13150958327,0,2867204929778,[(5, 7603618475142)],[21,23,31,53,55,63,95,127,159,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,10707265427,0,2857430158178,[(21, 9774771600),(7, 10138157966856)],[23,31,55,63,95,127,159,191,223,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,2054231200368,0,13075049832883,[(23, -10217619674705),(15, 12672697458570)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨11,2546757956213,0,13006166518537,[(5, 2797481484)],[37,39,47,53,55,63,111,127,175,191,239,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,2544314263313,0,15528487545751,[(37, 9774771600),(7, 3729975312)],[39,47,55,63,111,127,175,191,239,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4587838198254,0,30324170647111,[(39, -10217619674705),(15, 4662469140)],[47,63,111,127,175,191,239,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,12218464499,0,2868008551681,[(37, 10138157966856),(21, 3729975312)],[53,55,63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,9774771599,0,2855790087181,[(53, 12218464500),(39, 12672697458570),(23, 4662469140)],[55,63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,2053298706540,0,15116933696827,[(55, -12261143609646),(47, 15207236950284),(31, 5594962968)],[63,127,191,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,2540359371342,0,15991818858727,[(15, 10242056603700)],[79,95,111,127,207,223,239,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,5819879628,0,784581908443,[(79, 15207236950284),(31, 12290467924440)],[95,127,223,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2539426877514,0,18519830893645,[(79, 5594962968),(47, 12290467924440)],[111,127,239,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,4887385800,0,778054451647,[(111, 17741776441998),(95, 6527456796),(63, 14338879245180)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,5322838671529,0,36204174433311,[(15, -3670339897235)],[143,159,175,191,207,223,239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,2788299179815,0,20996937483027,[(143, 15207236950284),(31, -4404407876682)],[159,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,5321906177701,0,40779665295141,[(143, 5594962968),(47, -4404407876682)],[175,191,239,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,2787366685987,0,23037888853143,[(175, 17741776441998),(159, 6527456796),(63, -5138475856129)],[191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,3274427350789,0,24399834679845,[(143, 12290467924440),(79, -4404407876682)],[207,223,239,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,739887859075,0,6658058237847,[(207, 17741776441998),(159, 14338879245180),(95, -5138475856129)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,3273494856961,0,26926914220935,[(207, 6527456796),(175, 14338879245180),(111, -5138475856129)],[239,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,738955365247,0,6650598287223,[(239, 20276315933712),(223, 7459950624),(191, 16387290565920),(127, -5872543835576)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨29,0,0,0,[(255, 6650598287223)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩
def initial : Sparse.Cells := [(29, 188, 441333909612350),(28, 188, -808978568385574),(27, 38, -752584094359306),(26, 38, -220526624803246),(25, 10, -202699839758663),(24, 56, -1090237410996626),(23, 14, -449285520665045),(22, 14, -271933030813025),(21, 5, -155846061251064),(20, 56, -105239738730428),(19, 14, -229469655950272),(18, 14, -52117166098252),(17, 5, -86284078746389),(16, 28, -473617790130060),(15, 10, -81610594490942),(14, 2, -19376105657724),(13, 9, -253827763338683),(12, 4, -75486235220674),(11, 1, -18559407296775),(10, 9, -152483483423243),(9, 4, -37482130252384),(8, 1, -10958586303117),(7, 5, -137494361764889),(6, 2, -34543404353602),(5, 3, -56947792621435),(4, 1, -18562204778259),(3, 2, -34558066511002),(2, 1, -17283920641301),(1, 1, -17283920641301),(0, 1, -17286364334201)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,31,[]⟩]
def batchB001 : List Choice := [⟨5,76,[]⟩]
def batchB002 : List Choice := [⟨7,22,[]⟩,⟨11,7,[]⟩,⟨15,6,[]⟩]
def batchB005 : List Choice := [⟨21,79,[]⟩]
def batchB006 : List Choice := [⟨23,25,[]⟩,⟨31,6,[]⟩,⟨37,12,[]⟩,⟨39,2,[]⟩,⟨47,0,[]⟩,⟨53,11,[]⟩,⟨55,6,[]⟩,⟨63,2,[]⟩,⟨79,6,[]⟩,⟨95,4,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB005 batchB006)))⟩
end NOTTKernel.R08230

namespace NOTTKernel.R08230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08230

namespace NOTTKernel.R08230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08230

namespace NOTTKernel.R08230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08230

namespace NOTTKernel.R08230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08230

namespace NOTTKernel.R08230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08230

namespace NOTTKernel.R08230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08230

namespace NOTTKernel.R08230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08230

namespace NOTTKernel.R08230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08230

namespace NOTTKernel.R08230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB005 passB006)))
end NOTTKernel.R08230

namespace NOTTKernel.R08230
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,15,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08230
