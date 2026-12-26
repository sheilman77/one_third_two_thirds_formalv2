import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,11,75],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046296756896,[],[[78979813071150000,2,2,3],[38964504155310000,7,5,6],[24743633747860000000,1,7],[1741625589115000000000,5,6,7],[313751453757000,28,4,6,5],[57870946120000000,1,0],[57870946120000000,1,1],[57870946120000000,1,2],[57870946120000000,1,3],[57870946120000000,1,4],[57870946120000000,1,5],[57870946120000000,1,6]]⟩
def wire : List Int := (([8,7,-20601046643000,26,0,0,0,2514873037069,0,0,1,1,0,2509085942457,0,1,0,5787094612,2,1,0,2509085942457,0,1,0,5787094612,3,2,1,2503298847845,0,2,2,11574189224,1,11574189224,5,2,1,923702586422,0,1,1,3170766712070,7,3,1,917915491810] ++ ([0,2,5,17361283836,3,4756150068105,11,3,1,6787196354552,0,1,3,-12851692520121,15,4,1,5201812998517,0,2,11,6341533424140,7,-17135590026828,21,3,1,604164038053,0,1,5,958615645107,23,4,1,598376943441,0,2,21,23148378448,7,1278154193476,31,5,1,4882274450148,0,2] ++ [23,-21419487533535,15,1597692741845,43,4,1,1916496093629,0,1,11,19482801043692,47,5,1,331112737594,0,2,43,7926916780175,15,24353501304615,63,6,1,11574189225,0,2,47,1917231290214,31,29224201565538,75,4,1,7508359950998,0,1,11,-2884654385784,79,5,1,5922976594963,0,2,75,7926916780175])) ++ ([15,-3605817982230,95,6,1,5603438046594,0,2,79,1917231290214,31,-4326981578676,107,5,1,2637659690075,0,2,75,24353501304615,43,-3605817982230,111,6,1,1052276334040,0,3,107,9512300136210,79,29224201565538,47,-4326981578676,127,7,1,732737785671,0,3,111,2236769838583,95,34094901826461,63,-5048145175122,203,5] ++ ([1,6775622165327,0,1,75,3663688928355,207,6,1,5190238809292,0,2,203,9512300136210,79,4396426714026,223,7,1,4870700260923,0,2,207,2236769838583,95,5129164499697,235,6,1,1904921904404,0,2,203,29224201565538,107,4396426714026,239,7,1,319538548369,0,3,235,11097683492245,207,34094901826461,111,5129164499697] ++ [255,8,1,0,0,3,239,2556308386952,223,38965602087384,127,5861902285368])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,203,207,223,235,239,255],26,255,-20601046643000,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2514873037069,0,12776788972486,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,203,207,223,235,239,255]⟩] (HAppend.hAppend [⟨1,2509085942457,0,12771001877874,[(0, 5787094612)],[1,3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,203,207,223,235,239,255]⟩] [⟨2,2509085942457,0,14664349593054,[(0, 5787094612)],[2,3,7,11,15,23,31,43,47,63,75,79,95,107,111,127,203,207,223,235,239,255]⟩])) (HAppend.hAppend [⟨3,2503298847845,0,14652775403830,[(2, 11574189224),(1, 11574189224)],[3,7,11,15,23,31,43,47,63,75,79,95,107,111,127,203,207,223,235,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,923702586422,0,9600235165804,[(1, 3170766712070)],[5,7,15,21,23,31,47,63,79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,917915491810,0,9896625335725,[(5, 17361283836),(3, 4756150068105)],[7,15,23,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,6787196354552,0,30140706224327,[(3, -12851692520121)],[11,15,31,43,47,63,75,79,95,107,111,127,203,207,223,235,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5201812998517,0,27084489705075,[(11, 6341533424140),(7, -17135590026828)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,604164038053,0,8641619520697,[(5, 958615645107)],[21,23,31,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,598376943441,0,8618471142249,[(21, 23148378448),(7, 1278154193476)],[23,31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4882274450148,0,30037958675784,[(23, -21419487533535),(15, 1597692741845)],[31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨11,1916496093629,0,10657905180635,[(11, 19482801043692)],[43,47,63,107,111,127,235,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,331112737594,0,2730988400460,[(43, 7926916780175),(15, 24353501304615)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,11574189225,0,813757110246,[(47, 1917231290214),(31, 29224201565538)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨14,7508359950998,0,41551274327474,[(11, -2884654385784)],[75,79,95,107,111,127,203,207,223,235,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,5922976594963,0,36909674452187,[(75, 7926916780175),(15, -3605817982230)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5603438046594,0,39956804111829,[(79, 1917231290214),(31, -4326981578676)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨17,2637659690075,0,17197773022859,[(75, 24353501304615),(43, -3605817982230)],[107,111,127,235,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨18,1052276334040,0,7685472886649,[(107, 9512300136210),(79, 29224201565538),(47, -4326981578676)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,732737785671,0,5861902285368,[(111, 2236769838583),(95, 34094901826461),(63, -5048145175122)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 75 (default : Site)) (HAppend.hAppend [⟨20,6775622165327,0,42878193444735,[(75, 3663688928355)],[203,207,223,235,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨21,5190238809292,0,36651210213413,[(203, 9512300136210),(79, 4396426714026)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,4870700260923,0,38965602087384,[(207, 2236769838583),(95, 5129164499697)],[223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨23,1904921904404,0,13653991879197,[(203, 29224201565538),(107, 4396426714026)],[235,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨24,319538548369,0,2556308386952,[(235, 11097683492245),(207, 34094901826461),(111, 5129164499697)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,0,0,0,[(239, 2556308386952),(223, 38965602087384),(127, 5861902285368)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,203,207,223,235,239]⟩
def initial : Sparse.Cells := [(25, 108, 483462035250303),(24, 33, 51319100911098),(23, 6, -48328428242802),(22, 25, -691798333966861),(21, 9, -244985081409138),(20, 2, -65312686673428),(19, 50, -227652074916350),(18, 18, -121132567823127),(17, 4, -59049851556554),(16, 16, -549010813100122),(15, 7, -229471982006312),(14, 2, -72640064530138),(13, 16, -62518657509019),(12, 7, -44940474713135),(11, 2, -27905153671186),(10, 9, -294016615917224),(9, 4, -61670468366935),(8, 1, -16465877191211),(7, 5, -154656661125374),(6, 2, -66870755758570),(5, 3, -49062202134600),(4, 1, -17424492836318),(3, 2, -41167370718328),(2, 1, -20595259548388),(1, 1, -20595259548388),(0, 1, -20601046643000)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,16,[]⟩,⟨5,18,[]⟩,⟨7,10,[]⟩,⟨11,0,[]⟩,⟨15,6,[]⟩,⟨21,6,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨43,8,[]⟩,⟨47,6,[]⟩,⟨63,3,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨203,0,[]⟩]
def batchB018 : List Choice := [⟨207,0,[]⟩,⟨223,0,[]⟩,⟨235,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB018)⟩
end NOTTKernel.R08639

namespace NOTTKernel.R08639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08639

namespace NOTTKernel.R08639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08639

namespace NOTTKernel.R08639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08639

namespace NOTTKernel.R08639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08639

namespace NOTTKernel.R08639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08639

namespace NOTTKernel.R08639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB018)
end NOTTKernel.R08639

namespace NOTTKernel.R08639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,11,75],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08639
