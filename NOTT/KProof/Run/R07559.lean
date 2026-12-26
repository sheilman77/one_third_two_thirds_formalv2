import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,3,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005320652567,[],[[360242849261000000,0,0,1],[241960471087700000,0,3,4],[325266274782200000,0,4,5],[3626520243450000,7,0,1],[3635387997730000000,1,5],[8867754280000000,1,0],[8867754280000000,1,1],[8867754280000000,1,2],[8867754280000000,1,3],[8867754280000000,1,4]]⟩
def wire : List Int := (([6,1,-5669125797707,17,0,0,0,458109837563,0,0,1,1,1,4433877140,0,1,0,453675960423,2,1,1,819875086480,0,1,0,3240663243693,3,2,1,366199126057,0,2,2,907351920846,1,-723530497834,5,2,1,3547101712,0,1,1,1773550856,7,3,1,365312350629] ++ [0,2,5,-1085295746751,3,2660326284,15,4,1,364425575201,0,1,7,3547101712,19,3,1,365312350629,0,1,3,2422265037161,23,4,1,364425575201,0,2,19,3547101712,7,2423151812589,31,5,1,363538799773,0,2,23,4433877140,15,4433877140,34,2,1,456336286707,0,1]) ++ ([2,3979740347368,35,3,1,2660326284,0,2,34,1361027881269,3,4343279147141,39,4,1,1773550856,0,2,35,3547101712,7,4706817946914,47,5,1,886775428,0,2,39,4433877140,15,5070356746687,51,4,1,1773550856,0,2,35,2423151812589,19,1454155199092,55,5,1,886775428,0,3] ++ [51,4433877140,39,2424038588017,23,1817693998865,63,6,1,0,0,3,55,5320652568,47,5320652568,31,2181232798638]))
def view : Image := ⟨[0,1,2,3,5,7,15,19,23,31,34,35,39,47,51,55,63],17,63,-5669125797707,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,458109837563,0,1559367542018,[],[0,1,2,3,5,7,15,19,23,31,34,35,39,47,51,55,63]⟩] (HAppend.hAppend [⟨1,4433877140,0,1105691581595,[(0, 453675960423)],[1,3,5,7,15,19,23,31,35,39,47,51,55,63]⟩] [⟨2,819875086480,0,3099226024620,[(0, 3240663243693)],[2,3,7,15,19,23,31,34,35,39,47,51,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,366199126057,0,2191874103774,[(2, 907351920846),(1, -723530497834)],[3,7,15,19,23,31,35,39,47,51,55,63]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3547101712,0,1103918030739,[(1, 1773550856)],[5,7,15,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,365312350629,0,2189213777490,[(5, -1085295746751),(3, 2660326284)],[7,15,23,31,39,47,55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,364425575201,0,2185666675778,[(7, 3547101712)],[15,31,47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,365312350629,0,1463909728800,[(3, 2422265037161)],[19,23,31,51,55,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,364425575201,0,1823014651433,[(19, 3547101712),(7, 2423151812589)],[23,31,55,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,363538799773,0,2181232798638,[(23, 4433877140),(15, 4433877140)],[31,63]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,456336286707,0,1374329512689,[(2, 3979740347368)],[34,35,39,47,51,55,63]⟩] [⟨11,2660326284,0,13301631420,[(34, 1361027881269),(3, 4343279147141)],[35,39,47,51,55,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1773550856,0,9754529708,[(35, 3547101712),(7, 4706817946914)],[39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,886775428,0,5320652568,[(39, 4433877140),(15, 5070356746687)],[47,63]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,1773550856,0,9754529708,[(35, 2423151812589),(19, 1454155199092)],[51,55,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,886775428,0,5320652568,[(51, 4433877140),(39, 2424038588017),(23, 1817693998865)],[55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,0,0,0,[(55, 5320652568),(47, 5320652568),(31, 2181232798638)],[63]⟩])))))).toArray,[1,2,3,5,7,15,19,23,31,34,35,39,47,51,55]⟩
def initial : Sparse.Cells := [(16, 33, 31572414378396),(15, 16, 30779221046663),(14, 5, 11700977942606),(13, 9, 6010698256740),(12, 6, 4516125797600),(11, 3, 4138773000619),(10, 1, 1551277793354),(9, 8, -22800383628311),(8, 5, -9092753601670),(7, 2, -2615560893964),(6, 3, -13743101043761),(5, 3, -13753742348897),(4, 1, -5213676286428),(3, 2, -7460090968286),(2, 1, -2428462554014),(1, 1, -5215449837284),(0, 1, -5669125797707)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,43,63,65,69,78,90,92,95]
def hB000P00000_2 : List Nat := [102,106,110]
def batchB000 : List Choice := [⟨1,111,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨2,9,[]⟩,⟨3,13,[]⟩,⟨5,30,[1,17,24,26,29]⟩,⟨7,9,[8]⟩,⟨15,6,[4,5]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R07559

namespace NOTTKernel.R07559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07559

namespace NOTTKernel.R07559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07559

namespace NOTTKernel.R07559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07559

namespace NOTTKernel.R07559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 14, 43576866162803714860437645344718210072401337637340457871079903128066858861198468896503595974517167836766732470681240252559498993854470401280283827378252530325160271272502076945302940747624518305451470930404692915721900362314342653638813390770241611889916861173313453483765493929106795300963374410827130690550172121688899075236945364241316337250866736211564519508831018665692928838349477415391768457377085160327201787620915158684657087041328982037403525660688)] 8 4686285336272555632236545)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 14, 43576866162803714860437645344718210072401337637340457871079903128066858861198468896503595974517167836766732470681240252559498993854470401280283827378252530325160271272502076945302940747624518305451470930404692915721900362314342653638813390770241611889916861173313453483765493929106795300963374410827130690550172121688899075236945364241316337250866736211564519508831018665692928838349477415391768457377085160327201787620915158684657087041328982037403525660688)] 5 545555415595015)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 111 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 15 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07559

namespace NOTTKernel.R07559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07559

namespace NOTTKernel.R07559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07559

namespace NOTTKernel.R07559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R07559

namespace NOTTKernel.R07559
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,3,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07559
