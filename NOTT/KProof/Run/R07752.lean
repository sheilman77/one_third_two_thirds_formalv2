import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07752
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,47,111],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030232506545,[],[[84041092215300000,4,4,5],[2761108670088000,12,4,6],[181868586883500000,26,7,20000,163707],[138055433504400000000,26,8,20,177],[33591673940000000,1,0],[33591673940000000,1,1],[33591673940000000,1,2],[33591673940000000,1,3],[33591673940000000,1,4],[33591673940000000,1,5],[33591673940000000,1,6],[33591673940000000,1,7],[33591673940000000,1,8]]⟩
def wire : List Int := (([9,1,-50306606536052,23,0,0,0,6428712914302,0,0,1,1,1,6425353746908,0,1,0,3359167394,2,1,1,6425353746908,0,1,0,3359167394,3,2,1,6421994579514,0,2,2,6718334788,1,6718334788,5,2,1,6421994579514,0,1,1,6718334788,7,3,1,6479817327253] ++ [0,2,5,-173468243217,3,-173468243217,15,4,1,6537640074992,0,1,7,-231290990956,23,4,1,2813756652486,0,1,7,14664242699068,31,5,1,2871579400225,0,2,23,-289113738695,15,18330303373835,47,5,1,7313509914619,0,1,15,-3879349198135,63,6,1,3647449239852,0,2,47,21996364048602]) ++ ([31,-4655219037762,79,5,1,9295389577686,0,1,15,-13788747513470,95,6,1,5629328902919,0,2,79,21996364048602,31,-16546497016164,111,6,1,10071259417313,0,2,79,-4655219037762,47,-16546497016164,127,7,1,6405198742546,0,3,111,25662424723369,95,-5431088877389,63,-19304246518858,175,6,1,3672779009555,0,1] ++ ([47,21844385430384,191,7,1,6718334788,0,2,175,25662424723369,63,25485116335448,239,7,1,6430528512249,0,2,175,-19304246518858,111,25485116335448,255,8,1,2764467837482,0,3,239,29328485398136,191,-22061996021552,127,29125847240512,367,7,1,7306791579831,0,1,111,19351274862374,383,8,1,3640730905064,0,2] ++ [367,29328485398136,127,22115742699856,495,8,1,3666060674767,0,2,367,29125847240512,239,22115742699856,511,9,1,0,0,3,495,32994546072903,383,32766578145576,255,24880210537338])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,367,383,495,511],23,511,-50306606536052,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,6428712914302,0,37859850032810,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,367,383,495,511]⟩] [⟨1,6425353746908,0,37856490865416,[(0, 3359167394)],[1,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,367,383,495,511]⟩]) (HAppend.hAppend [⟨2,6425353746908,0,37856490865416,[(0, 3359167394)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,367,383,495,511]⟩] (HAppend.hAppend [⟨3,6421994579514,0,37849772530628,[(2, 6718334788),(1, 6718334788)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,367,383,495,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6421994579514,0,37849772530628,[(1, 6718334788)],[5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,367,383,495,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6479817327253,0,38023240773845,[(5, -173468243217),(3, -173468243217)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,367,383,495,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6537640074992,0,41978415187307,[(7, -231290990956)],[15,31,47,63,79,95,111,127,175,191,239,255,367,383,495,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,2813756652486,0,23358998074777,[(7, 14664242699068)],[23,31,63,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,2871579400225,0,23648111813472,[(23, -289113738695),(15, 18330303373835)],[31,63,95,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,7313509914619,0,50299694899836,[(15, -3879349198135)],[47,63,111,127,175,191,239,255,367,383,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,3647449239852,0,28303330851234,[(47, 21996364048602),(31, -4655219037762)],[63,127,191,255,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,9295389577686,0,70571332949063,[(15, -13788747513470)],[79,95,111,127,239,255,367,383,495,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5629328902919,0,48574968900461,[(79, 21996364048602),(31, -16546497016164)],[95,127,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,10071259417313,0,79668482501219,[(79, -4655219037762),(47, -16546497016164)],[111,127,239,255,367,383,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,6405198742546,0,54006057777850,[(111, 25662424723369),(95, -5431088877389),(63, -19304246518858)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,3672779009555,0,28480639239155,[(47, 21844385430384)],[175,191,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,6718334788,0,2818214515786,[(175, 25662424723369),(63, 25485116335448)],[191,255,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,6430528512249,0,54208695935474,[(175, -19304246518858),(111, 25485116335448)],[239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,2764467837482,0,24880210537338,[(239, 29328485398136),(191, -22061996021552),(127, 29125847240512)],[255,511]⟩] (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨19,7306791579831,0,62095063543712,[(111, 19351274862374)],[367,383,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,3640730905064,0,32766578145576,[(367, 29328485398136),(127, 22115742699856)],[383,511]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨21,3666060674767,0,32994546072903,[(367, 29125847240512),(239, 22115742699856)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(495, 32994546072903),(383, 32766578145576),(255, 24880210537338)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,367,383,495]⟩
def initial : Sparse.Cells := [(22, 90, 290491388718480),(21, 15, -354940716544950),(20, 30, -850660670716656),(19, 6, -304709518730607),(18, 45, -1101432233660949),(17, 9, -424027965556119),(16, 12, -122937129030309),(15, 3, -98208756107382),(14, 24, -1252699889171409),(13, 6, -420817167904851),(12, 9, -432157556928483),(11, 3, -193470107344539),(10, 9, -331081694112066),(9, 3, -163741912398534),(8, 6, -205397559632766),(7, 3, -107417263734057),(6, 3, -152103864804129),(5, 3, -151409991831261),(4, 1, -50296529033870),(3, 2, -100593058067740),(2, 1, -50303247368658),(1, 1, -50303247368658),(0, 1, -50306606536052)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,18,[]⟩,⟨2,17,[]⟩,⟨3,16,[]⟩,⟨5,16,[]⟩,⟨7,15,[]⟩]
def batchB005 : List Choice := [⟨15,9,[]⟩,⟨23,13,[]⟩,⟨31,8,[]⟩,⟨47,4,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,2,[]⟩,⟨191,1,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R07752

namespace NOTTKernel.R07752
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07752

namespace NOTTKernel.R07752
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07752

namespace NOTTKernel.R07752
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07752

namespace NOTTKernel.R07752
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07752

namespace NOTTKernel.R07752
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07752

namespace NOTTKernel.R07752
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R07752

namespace NOTTKernel.R07752
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,47,111],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07752
