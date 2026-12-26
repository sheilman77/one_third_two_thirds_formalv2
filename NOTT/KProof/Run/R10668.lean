import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10668
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,127,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10071106971841,[],[[52239946508740000,7,7,8],[477600534912600000,6,8],[79007746490000000,1,0],[79007746490000000,1,1],[79007746490000000,1,2],[79007746490000000,1,3],[79007746490000000,1,4],[79007746490000000,1,5],[79007746490000000,1,6],[79007746490000000,1,7],[79007746490000000,1,8]]⟩
def wire : List Int := (([9,7,-46505570993831,22,0,0,0,4847112320965,0,0,1,1,0,4839211546316,0,1,0,7900774649,2,1,0,4839211546316,0,1,0,7900774649,3,2,1,6573903139611,0,2,2,-3469383186590,1,-3469383186590,5,2,1,4831310771667,0,1,1,15801549298,7,3,1,6566002364962] ++ [0,2,5,-5204074779885,3,23702323947,15,4,1,6558101590313,0,1,7,31603098596,31,5,1,6550200815664,0,1,15,39503873245,47,5,1,6550200815664,0,1,15,39503873245,63,6,1,6542300041015,0,2,47,47404647894,31,47404647894,95,6,1,6542300041015,0,1,31,47404647894]) ++ ([127,7,1,6534399266366,0,2,95,55305422543,63,55305422543,255,8,1,4079970369,0,1,127,52242554367976,259,3,1,6569823169242,0,1,3,12239911107,263,4,1,6561922394593,0,2,259,31603098596,7,16319881476,271,5,1,6554021619944,0,2,263,39503873245,15,20399851845,287,6] ++ ([1,6546120845295,0,2,271,47404647894,31,24479822214,303,6,1,6546120845295,0,2,271,47404647894,47,24479822214,319,7,1,6538220070646,0,3,303,55305422543,287,55305422543,63,28559792583,351,7,1,6538220070646,0,2,287,55305422543,95,28559792583,383,8,1,6530319295997,0,3,351,63206197192] ++ [319,63206197192,127,32639762952,511,9,1,0,0,2,383,58772873663973,255,36719733321])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,255,259,263,271,287,303,319,351,383,511],22,511,-46505570993831,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4847112320965,0,47272718687637,[],[0,1,2,3,5,7,15,31,47,63,95,127,255,259,263,271,287,303,319,351,383,511]⟩] [⟨1,4839211546316,0,47264817912988,[(0, 7900774649)],[1,3,5,7,15,31,47,63,95,127,255,259,263,271,287,303,319,351,383,511]⟩]) (HAppend.hAppend [⟨2,4839211546316,0,49007410280932,[(0, 7900774649)],[2,3,7,15,31,47,63,95,127,255,259,263,271,287,303,319,351,383,511]⟩] (HAppend.hAppend [⟨3,6573903139611,0,52476793467522,[(2, -3469383186590),(1, -3469383186590)],[3,7,15,31,47,63,95,127,255,259,263,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4831310771667,0,47249016363690,[(1, 15801549298)],[5,7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6566002364962,0,52453091143575,[(5, -5204074779885),(3, 23702323947)],[7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6558101590313,0,52421488044979,[(7, 31603098596)],[15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6550200815664,0,52381984171734,[(15, 39503873245)],[31,63,95,127,255,287,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,6550200815664,0,52381984171734,[(15, 39503873245)],[47,63,127,255,303,319,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6542300041015,0,52334579523840,[(47, 47404647894),(31, 47404647894)],[63,127,255,319,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨10,6542300041015,0,52334579523840,[(31, 47404647894)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,6534399266366,0,52279274101297,[(95, 55305422543),(63, 55305422543)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨12,4079970369,0,36719733321,[(127, 52242554367976)],[255,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,6569823169242,0,59009896903443,[(3, 12239911107)],[259,263,271,287,303,319,351,383,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,6561922394593,0,58978293804847,[(259, 31603098596),(7, 16319881476)],[263,271,287,303,319,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,6554021619944,0,58938789931602,[(263, 39503873245),(15, 20399851845)],[271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,6546120845295,0,58891385283708,[(271, 47404647894),(31, 24479822214)],[287,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,6546120845295,0,58891385283708,[(271, 47404647894),(47, 24479822214)],[303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,6538220070646,0,58836079861165,[(303, 55305422543),(287, 55305422543),(63, 28559792583)],[319,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,6538220070646,0,58836079861165,[(287, 55305422543),(95, 28559792583)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,6530319295997,0,58772873663973,[(351, 63206197192),(319, 63206197192),(127, 32639762952)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(383, 58772873663973),(255, 36719733321)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,255,259,263,271,287,303,319,351,383]⟩
def initial : Sparse.Cells := [(21, 60, 452514443202636),(20, 51, -2562261997111905),(19, 14, -704018943933594),(18, 28, -1408037887867188),(17, 11, -553495872205102),(16, 11, -553495872205102),(15, 8, -402589224157000),(14, 5, -251370106761129),(13, 2, -99909626989330),(12, 9, 17029405852029),(11, 9, -453153583459755),(10, 3, -151217110754214),(9, 6, -302434221508428),(8, 3, -151359324697896),(7, 3, -151359324697896),(6, 3, -151477836317631),(5, 3, -151572645613419),(4, 1, -46481868669884),(3, 2, -99934106811544),(2, 1, -46497670219182),(1, 1, -46497670219182),(0, 1, -46505570993831)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10668

namespace NOTTKernel.R10668
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10668

namespace NOTTKernel.R10668
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10668

namespace NOTTKernel.R10668
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10668

namespace NOTTKernel.R10668
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10668

namespace NOTTKernel.R10668
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10668

namespace NOTTKernel.R10668
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,127,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10668
