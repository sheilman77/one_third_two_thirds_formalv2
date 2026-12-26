import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,3,75],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10092791321248,[],[[36429452966840000,7,4,5],[31785273516580000,7,5,6],[16008625909850000000,1,7],[1589263675829000000000,5,6,7],[115989151560000000,1,0],[115989151560000000,1,1],[115989151560000000,1,2],[115989151560000000,1,3],[115989151560000000,1,4],[115989151560000000,1,5],[115989151560000000,1,6]]⟩
def wire : List Int := (([8,2,-13146691545571,31,0,0,0,1682054997075,0,0,1,1,0,1670456081919,0,1,0,11598915156,2,1,1,1670456081919,0,1,0,11598915156,3,2,1,4038143815847,0,2,2,-4735375467856,1,-4735375467856,5,2,1,1658857166763,0,1,1,23197830312,7,3,1,4931998954182] ++ ([0,2,5,-9819425362257,3,-2681565415005,9,2,1,1658857166763,0,1,1,23197830312,11,3,1,4026544900691,0,2,9,-7103063201784,3,34796745468,13,3,1,1647258251607,0,2,9,34796745468,5,34796745468,15,4,1,4920400039026,0,3,13,-13092567149676,11,-3575420553340,7,46395660624,23,4] ++ [1,372000688852,0,1,7,18239993061320,31,5,1,360401773696,0,2,23,57994575780,15,22799991326650,39,4,1,4594795010798,0,1,7,1348815773536,47,5,1,4583196095642,0,2,39,57994575780,15,1686019716920,55,5,1,34796745468,0,2,39,22799991326650,23,1686019716920,63,6,1,23197830312])) ++ (([0,3,55,69593490936,47,27359989591980,31,2023223660304,67,3,1,4026544900691,0,1,3,34796745468,71,4,1,4920400039026,0,2,67,-3575420553340,7,46395660624,75,4,1,4014945985535,0,2,67,46395660624,11,46395660624,79,5,1,4908801123870,0,3,75,-4469275691675,71,57994575780,15,57994575780] ++ [87,5,1,360401773696,0,2,71,22799991326650,23,57994575780,95,6,1,348802858540,0,3,87,69593490936,79,27359989591980,31,69593490936,103,5,1,4583196095642,0,2,71,1686019716920,39,57994575780,111,6,1,4571597180486,0,3,103,69593490936,79,2023223660304,47,69593490936,119,6,1,23197830312]) ++ ([0,3,103,27359989591980,87,2023223660304,55,69593490936,127,7,1,11598915156,0,4,119,81192406092,111,31919987857310,95,2360427603688,63,81192406092,203,5,1,4003347070379,0,1,75,57994575780,207,6,1,4897202208714,0,2,203,-5363130830010,79,69593490936,223,7,1,337203943384,0,2,207,31919987857310] ++ [95,81192406092,239,7,1,4559998265330,0,2,207,2360427603688,111,81192406092,255,8,1,0,0,3,239,36479986122640,223,2697631547072,127,92791321248])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,203,207,223,239,255],31,255,-13146691545571,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1682054997075,0,10384961379727,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,203,207,223,239,255]⟩] (HAppend.hAppend [⟨1,1670456081919,0,10373362464571,[(0, 11598915156)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,203,207,223,239,255]⟩] [⟨2,1670456081919,0,12752649113655,[(0, 11598915156)],[2,3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4038143815847,0,17488024581511,[(2, -4735375467856),(1, -4735375467856)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,203,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1658857166763,0,10350164634259,[(1, 23197830312)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4931998954182,0,20169589996516,[(5, -9819425362257),(3, -2681565415005)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1658857166763,0,11939428310086,[(1, 23197830312)],[9,11,13,15,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4026544900691,0,21421778160954,[(9, -7103063201784),(3, 34796745468)],[11,15,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1647258251607,0,11904631564618,[(9, 34796745468),(5, 34796745468)],[13,15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4920400039026,0,24997198714294,[(13, -13092567149676),(11, -3575420553340),(7, 46395660624)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,372000688852,0,1929596935196,[(7, 18239993061320)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,360401773696,0,2197207387644,[(23, 57994575780),(15, 22799991326650)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,4594795010798,0,23043568544926,[(7, 1348815773536)],[39,47,55,63,103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,4583196095642,0,27533973319320,[(39, 57994575780),(15, 1686019716920)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,34796745468,0,243577218276,[(39, 22799991326650),(23, 1686019716920)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,23197830312,0,173983727340,[(55, 69593490936),(47, 27359989591980),(31, 2023223660304)],[63,127,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,4026544900691,0,21421778160954,[(3, 34796745468)],[67,71,75,79,87,95,103,111,119,127,203,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,4920400039026,0,24997198714294,[(67, -3575420553340),(7, 46395660624)],[71,79,87,95,103,111,119,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,4014945985535,0,25343932825241,[(67, 46395660624),(11, 46395660624)],[75,79,95,111,127,203,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,4908801123870,0,29813208516916,[(75, -4469275691675),(71, 57994575780),(15, 57994575780)],[79,95,111,127,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,360401773696,0,2197207387644,[(71, 22799991326650),(23, 57994575780)],[87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,348802858540,0,2453218924936,[(87, 69593490936),(79, 27359989591980),(31, 69593490936)],[95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨22,4583196095642,0,27533973319320,[(71, 1686019716920),(39, 57994575780)],[103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,4571597180486,0,32012779178558,[(103, 69593490936),(79, 2023223660304),(47, 69593490936)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,23197830312,0,173983727340,[(103, 27359989591980),(87, 2023223660304),(55, 69593490936)],[119,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,11598915156,0,92791321248,[(119, 81192406092),(111, 31919987857310),(95, 2360427603688),(63, 81192406092)],[127,255]⟩]) (HAppend.hAppend (List.replicate 75 (default : Site)) [⟨26,4003347070379,0,29254488574372,[(75, 57994575780)],[203,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,4897202208714,0,34617619404382,[(203, -5363130830010),(79, 69593490936)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,337203943384,0,2697631547072,[(207, 31919987857310),(95, 81192406092)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,4559998265330,0,36479986122640,[(207, 2360427603688),(111, 81192406092)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,0,0,0,[(239, 36479986122640),(223, 2697631547072),(127, 92791321248)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,203,207,223,239]⟩
def initial : Sparse.Cells := [(30, 244, 2215276709195572),(29, 60, -1213811722556696),(28, 60, 297948644699972),(27, 23, -519083254629996),(26, 5, -91035692231079),(25, 124, 768976603034824),(24, 22, 79673858981964),(23, 37, -752022421836928),(22, 8, -158103241575690),(21, 37, 79868059586434),(20, 8, -1859851663688),(19, 18, -402484591085715),(18, 5, -91325665109979),(17, 5, -106718384019326),(16, 2, -35671342705606),(15, 28, 89022113941828),(14, 6, 4153685257454),(13, 11, -229174891388779),(12, 3, -59988939868304),(11, 11, -9589586647587),(10, 3, -9315408004952),(9, 8, -182848092983175),(8, 2, -26154196109270),(7, 3, -55886300707493),(6, 1, -13111894800103),(5, 3, -64035387188912),(4, 1, -13111894800103),(3, 2, -35740936196542),(2, 1, -13135092630415),(1, 1, -13135092630415),(0, 1, -13146691545571)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,1,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05614

namespace NOTTKernel.R05614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05614

namespace NOTTKernel.R05614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05614

namespace NOTTKernel.R05614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05614

namespace NOTTKernel.R05614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05614

namespace NOTTKernel.R05614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05614

namespace NOTTKernel.R05614
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,3,75],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05614
