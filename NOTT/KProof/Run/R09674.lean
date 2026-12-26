import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09674
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,63,63,191],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026820146817,[],[[50000000000000000,7,6,7],[937625000000000000000,5,7,8],[40623750000000000000,32,8,100,953,9530,5],[29800163130000000,1,0],[29800163130000000,1,1],[29800163130000000,1,2],[29800163130000000,1,3],[29800163130000000,1,4],[29800163130000000,1,5],[29800163130000000,1,6],[29800163130000000,1,7],[29800163130000000,1,8]]⟩
def wire : List Int := (([9,7,-37219259893783,18,0,0,0,4089195146817,0,0,1,1,0,4086215130504,0,1,0,2980016313,2,1,0,4086215130504,0,1,0,2980016313,3,2,1,4083235114191,0,2,2,5960032626,1,5960032626,5,2,1,4083235114191,0,1,1,5960032626,7,3,1,4080255097878] ++ [0,2,5,8940048939,3,8940048939,11,3,1,4080255097878,0,1,3,8940048939,15,4,1,4077275081565,0,2,11,11920065252,7,11920065252,21,3,1,4080255097878,0,1,5,8940048939,23,4,1,4077275081565,0,2,21,11920065252,7,11920065252,31,5,1,4074295065252,0,2]) ++ ([23,14900081565,15,14900081565,47,5,1,4074295065252,0,1,15,14900081565,63,6,1,6251690048939,0,2,47,-13064369902122,31,-13064369902122,127,7,1,5960032626,0,1,63,43720110114191,191,7,1,9373460032626,0,1,63,-21852389885809,255,8,1,3127730016313,0,2,191,49965840130504,127,-24974159869496] ++ [447,8,1,6245730016313,0,1,191,25021840130504,511,9,1,0,0,2,447,56211570146817,255,28149570146817]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,127,191,255,447,511],18,511,-37219259893783,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4089195146817,0,33875850734085,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,127,191,255,447,511]⟩] [⟨1,4086215130504,0,33872870717772,[(0, 2980016313)],[1,3,5,7,11,15,21,23,31,47,63,127,191,255,447,511]⟩]) (HAppend.hAppend [⟨2,4086215130504,0,33872870717772,[(0, 2980016313)],[2,3,7,11,15,23,31,47,63,127,191,255,447,511]⟩] [⟨3,4083235114191,0,33866910685146,[(2, 5960032626),(1, 5960032626)],[3,7,11,15,23,31,47,63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4083235114191,0,33866910685146,[(1, 5960032626)],[5,7,15,21,23,31,47,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4080255097878,0,33857970636207,[(5, 8940048939),(3, 8940048939)],[7,15,23,31,47,63,127,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4080255097878,0,33857970636207,[(3, 8940048939)],[11,15,31,47,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4077275081565,0,33846050570955,[(11, 11920065252),(7, 11920065252)],[15,31,47,63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,4080255097878,0,33857970636207,[(5, 8940048939)],[21,23,31,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4077275081565,0,33846050570955,[(21, 11920065252),(7, 11920065252)],[23,31,63,127,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,4074295065252,0,33831150489390,[(23, 14900081565),(15, 14900081565)],[31,63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,4074295065252,0,33831150489390,[(15, 14900081565)],[47,63,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,6251690048939,0,46895520391512,[(47, -13064369902122),(31, -13064369902122)],[63,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,5960032626,0,3175410277321,[(63, 43720110114191)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,9373460032626,0,78115410277321,[(63, -21852389885809)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,3127730016313,0,28149570146817,[(191, 49965840130504),(127, -24974159869496)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨16,6245730016313,0,56211570146817,[(191, 25021840130504)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨17,0,0,0,[(447, 56211570146817),(255, 28149570146817)],[511]⟩])))))).toArray,[3,5,7,11,15,21,23,31,47,63,127,191,255,447]⟩
def initial : Sparse.Cells := [(17, 42, 165518815292684),(16, 14, -658972710291210),(15, 28, -750658420582420),(14, 14, -1009278472118266),(13, 14, -91263472118266),(12, 14, -703345013716940),(11, 5, -185872798245440),(10, 9, -334571036841792),(9, 4, -148757838922612),(8, 1, -37201379795905),(7, 5, -185947298653265),(6, 2, -74402759591810),(5, 3, -111604139387715),(4, 1, -37210319844844),(3, 2, -74420639689688),(2, 1, -37216279877470),(1, 1, -37216279877470),(0, 1, -37219259893783)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,3,[]⟩,⟨63,2,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09674

namespace NOTTKernel.R09674
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09674

namespace NOTTKernel.R09674
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09674

namespace NOTTKernel.R09674
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09674

namespace NOTTKernel.R09674
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09674

namespace NOTTKernel.R09674
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09674

namespace NOTTKernel.R09674
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,63,63,191],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09674
