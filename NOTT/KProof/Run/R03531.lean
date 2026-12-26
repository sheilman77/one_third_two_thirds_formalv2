import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,29,63],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003847651008,[],[[699657458724200000,0,1,2],[238735525822900000,0,6,7],[616070154529000000,27,8688],[4809563760000000,1,0],[4809563760000000,1,1],[4809563760000000,1,2],[4809563760000000,1,3],[4809563760000000,1,4],[4809563760000000,1,5],[4809563760000000,1,6],[4809563760000000,1,7]]⟩
def wire : List Int := (([8,6,-8506382136893,23,0,0,0,619917805537,-3696420927174,0,1,1,0,619436849161,-3696420927174,1,0,480956376,2,1,1,619436849161,0,1,0,480956376,3,2,1,618955892785,0,2,2,961912752,1,961912752,5,2,1,618955892785,-3696420927174,1,1,6997536499994,7,3,1,618474936409] ++ [0,2,5,1442869128,3,1442869128,9,2,1,618955892785,-3696420927174,1,1,961912752,11,3,1,618474936409,0,2,9,1442869128,3,1442869128,13,3,1,618474936409,-3696420927174,2,9,6998017456370,5,1442869128,15,4,1,617993980033,0,3,13,1923825504,11,1923825504,7,1923825504,21,3]) ++ ([1,618474936409,-3696420927174,1,5,1442869128,23,4,1,617993980033,0,2,21,1923825504,7,1923825504,29,4,1,617993980033,-3696420927174,2,21,1923825504,13,1923825504,31,5,1,617513023657,0,3,29,2404781880,23,2404781880,15,2404781880,39,4,1,617993980033,0,1,7,1923825504,47,5] ++ ([1,617513023657,0,2,39,2404781880,15,2404781880,55,5,1,617513023657,0,2,39,2404781880,23,2404781880,63,6,1,617032067281,0,3,55,2885738256,47,2885738256,31,2885738256,93,5,1,617513023657,-3696420927174,1,29,2404781880,95,6,1,617032067281,0,2,93,2885738256,31,2885738256] ++ [127,7,1,616551110905,0,2,95,3366694632,63,3366694632,191,7,1,480956376,0,1,63,6703213034564,255,8,1,0,0,2,191,3847651008,127,4932408887240])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,191,255],23,255,-8506382136893,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,619917805537,-3696420927174,4945875665768,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,191,255]⟩] [⟨1,619436849161,-3696420927174,4945394709392,[(0, 480956376)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,191,255]⟩]) (HAppend.hAppend [⟨2,619436849161,0,4945394709392,[(0, 480956376)],[2,3,7,11,15,23,31,39,47,55,63,95,127,191,255]⟩] (HAppend.hAppend [⟨3,618955892785,0,4944432796640,[(2, 961912752),(1, 961912752)],[3,7,11,15,23,31,39,47,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,618955892785,-3696420927174,4944432796640,[(1, 6997536499994)],[5,7,13,15,21,23,29,31,39,47,55,63,93,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,618474936409,0,4942989927512,[(5, 1442869128),(3, 1442869128)],[7,15,23,31,39,47,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,618955892785,-3696420927174,4944432796640,[(1, 961912752)],[9,11,13,15,29,31,47,63,93,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,618474936409,0,4942989927512,[(9, 1442869128),(3, 1442869128)],[11,15,31,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,618474936409,-3696420927174,4942989927512,[(9, 6998017456370),(5, 1442869128)],[13,15,29,31,47,63,93,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,617993980033,0,4941066102008,[(13, 1923825504),(11, 1923825504),(7, 1923825504)],[15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,618474936409,-3696420927174,4942989927512,[(5, 1442869128)],[21,23,29,31,55,63,93,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,617993980033,0,4941066102008,[(21, 1923825504),(7, 1923825504)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,617993980033,-3696420927174,4941066102008,[(21, 1923825504),(13, 1923825504)],[29,31,63,93,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,617513023657,0,4938661320128,[(29, 2404781880),(23, 2404781880),(15, 2404781880)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,617993980033,0,4941066102008,[(7, 1923825504)],[39,47,55,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,617513023657,0,4938661320128,[(39, 2404781880),(15, 2404781880)],[47,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,617513023657,0,4938661320128,[(39, 2404781880),(23, 2404781880)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,617032067281,0,4935775581872,[(55, 2885738256),(47, 2885738256),(31, 2885738256)],[63,127,191,255]⟩] (List.replicate 29 (default : Site))) (HAppend.hAppend [⟨18,617513023657,-3696420927174,4938661320128,[(29, 2404781880)],[93,95,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,617032067281,0,4935775581872,[(93, 2885738256),(31, 2885738256)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,616551110905,0,4932408887240,[(95, 3366694632),(63, 3366694632)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,480956376,0,3847651008,[(63, 6703213034564)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 3847651008),(127, 4932408887240)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,191]⟩
def initial : Sparse.Cells := [(22, 84, 46229422924522),(21, 33, 45777341200341),(20, 51, -251227744008323),(19, 18, -75970756494284),(18, 3, -15597042393555),(17, 33, -175428688940271),(16, 7, -38504450777045),(15, 11, -65504547354815),(14, 3, -18508143132157),(13, 15, -71514920170859),(12, 3, -15604256739195),(11, 4, -20013141118048),(10, 1, -5203342738569),(9, 8, -47022856823338),(8, 2, -10406685477138),(7, 3, -25510489195911),(6, 1, -12201360194939),(5, 3, -18513914608669),(4, 1, -5204785607697),(3, 2, -17009878535530),(2, 1, -8505901180517),(1, 1, -12202322107691),(0, 1, -12202803064067)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,50,[]⟩,⟨3,30,[]⟩,⟨5,9,[]⟩]
def batchB003 : List Choice := [⟨7,6,[]⟩,⟨9,16,[]⟩,⟨11,7,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,3,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R03531

namespace NOTTKernel.R03531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03531

namespace NOTTKernel.R03531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03531

namespace NOTTKernel.R03531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03531

namespace NOTTKernel.R03531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03531

namespace NOTTKernel.R03531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03531

namespace NOTTKernel.R03531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R03531

namespace NOTTKernel.R03531
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,29,63],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03531
