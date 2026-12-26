import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004097850193,[],[[260005051802500000,0,3,4],[278963641212400000,0,4,5],[412566011452000000,0,5,6],[2423264776660000,7,4,5],[2428387089400000000,1,7],[5122312740000000,1,0],[5122312740000000,1,1],[5122312740000000,1,2],[5122312740000000,1,3],[5122312740000000,1,4],[5122312740000000,1,5],[5122312740000000,1,6]]⟩
def wire : List Int := (([8,7,-5386729485855,24,0,0,0,246424327857,0,0,1,1,0,245912096583,0,1,0,512231274,2,1,0,245912096583,0,1,0,512231274,3,2,1,245399865309,0,2,2,1024462548,1,1024462548,5,2,1,305630111333,0,1,1,-119436029500,7,3,1,305117880059] ++ [0,2,5,1536693822,3,-179154044250,11,3,1,244887634035,0,1,3,1536693822,15,4,1,304605648785,0,2,11,-238872059000,7,2048925096,21,3,1,2561156370,0,1,5,3509257382914,23,4,1,2048925096,0,2,21,2048925096,7,3812326337877,31,5,1,1536693822,0,2]) ++ ([23,2561156370,15,1515344774815,37,3,1,547444357725,0,1,5,2064193672948,39,4,1,546932126451,0,2,37,2048925096,7,1822379426556,47,5,1,546419895177,0,2,39,2561156370,15,1580565180164,53,4,1,244375402762,0,2,37,3812326337877,21,-967256985568,55,5,1,243863171488,0,3] ++ ([53,2561156370,39,4115395292840,23,-1209071231960,63,6,1,243350940214,0,3,55,3073387644,47,1818413729778,31,-1450885478352,75,4,1,244375402761,0,1,11,4127709039616,79,5,1,304093417511,0,2,75,-298590073750,15,4128221270890,95,6,1,1024462548,0,2,79,1818413729778,31,4128733502164,111,6] ++ [1,545907663903,0,2,79,1338750933772,47,3073387644,127,7,1,242838708940,0,3,111,2121482684741,95,-1692699724744,63,3585618918,239,7,1,303068954963,0,1,111,1699870962580,255,8,1,0,0,2,239,2424551639704,127,1942709671520])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,239,255],24,255,-5386729485855,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,246424327857,0,1774955915545,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,239,255]⟩] [⟨1,245912096583,0,1774443684271,[(0, 512231274)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,239,255]⟩]) (HAppend.hAppend [⟨2,245912096583,0,1774443684271,[(0, 512231274)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] (HAppend.hAppend [⟨3,245399865309,0,1773419221723,[(2, 1024462548),(1, 1024462548)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,305630111333,0,2014340205819,[(1, -119436029500)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,305117880059,0,2012803511997,[(5, 1536693822),(3, -179154044250)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,244887634035,0,1771882527901,[(3, 1536693822)],[11,15,31,47,63,75,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,304605648785,0,2010754586901,[(11, -238872059000),(7, 2048925096)],[15,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,2561156370,0,500019893552,[(5, 3509257382914)],[21,23,31,53,55,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2048925096,0,497970968456,[(21, 2048925096),(7, 3812326337877)],[23,31,55,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1536693822,0,495409812086,[(23, 2561156370),(15, 1515344774815)],[31,63,95,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨11,547444357725,0,3769319101682,[(5, 2064193672948)],[37,39,47,53,55,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,546932126451,0,3767270176586,[(37, 2048925096),(7, 1822379426556)],[39,47,55,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,546419895177,0,3764709020216,[(39, 2561156370),(15, 1580565180164)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,244375402762,0,1951929834452,[(37, 3812326337877),(21, -967256985568)],[53,55,63,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,243863171488,0,1949368678082,[(53, 2561156370),(39, 4115395292840),(23, -1209071231960)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,243350940214,0,1946295290438,[(55, 3073387644),(47, 1818413729778),(31, -1450885478352)],[63,127,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨17,244375402761,0,1769833602804,[(11, 4127709039616)],[75,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,304093417511,0,2068423676554,[(75, -298590073750),(15, 4128221270890)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,1024462548,0,250009946776,[(79, 1818413729778),(31, 4128733502164)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,545907663903,0,4064192356261,[(79, 1338750933772),(47, 3073387644)],[111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,242838708940,0,1942709671520,[(111, 2121482684741),(95, -1692699724744),(63, 3585618918)],[127,255]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨22,303068954963,0,2424551639704,[(111, 1699870962580)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(239, 2424551639704),(127, 1942709671520)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,239]⟩
def initial : Sparse.Cells := [(23, 76, 59120339910312),(22, 16, -8306567230572),(21, 60, -87928499385580),(20, 16, -35504502631852),(19, 16, 12072880388054),(18, 7, -10339687712199),(17, 2, -2511894117190),(16, 28, -71457801831438),(15, 10, -12757628498190),(14, 2, -2592786159991),(13, 9, -34563731944853),(12, 4, -14605082669194),(11, 1, -3441459611133),(10, 9, -27474929527669),(9, 4, -7190178225265),(8, 1, -1996395901167),(7, 5, -27871719801959),(6, 2, -10767312196422),(5, 3, -16632810262825),(4, 1, -5505653284081),(3, 2, -10770385584066),(2, 1, -5386217254581),(1, 1, -5386217254581),(0, 1, -5386729485855)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,96,[]⟩]
def batchB001 : List Choice := [⟨5,79,[]⟩]
def batchB002 : List Choice := [⟨7,34,[]⟩,⟨11,25,[]⟩,⟨15,12,[]⟩]
def batchB005 : List Choice := [⟨21,23,[]⟩,⟨23,10,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,2,[]⟩,⟨53,0,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R08173

namespace NOTTKernel.R08173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08173

namespace NOTTKernel.R08173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08173

namespace NOTTKernel.R08173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08173

namespace NOTTKernel.R08173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08173

namespace NOTTKernel.R08173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08173

namespace NOTTKernel.R08173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08173

namespace NOTTKernel.R08173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08173

namespace NOTTKernel.R08173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R08173

namespace NOTTKernel.R08173
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08173
