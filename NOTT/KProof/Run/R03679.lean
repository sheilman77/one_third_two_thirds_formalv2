import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03679
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,11,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10100000000000,[],[[50000000000000000,7,4,5],[29428580563940000000,1,7],[2069641943606000000000,5,5,7],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6]]⟩
def wire : List Int := (([8,2,-26348401417948,29,0,0,0,3030358056394,0,0,1,1,0,3017858056394,0,1,0,12500000000,2,1,1,6330250000000,0,1,0,-3299891943606,3,2,1,6317750000000,0,2,2,25000000000,1,-6599783887212,5,2,1,3005358056394,0,1,1,25000000000,7,3,1,6305250000000] ++ ([0,2,5,-9899675830818,3,37500000000,9,2,1,3005358056394,0,1,1,25000000000,11,3,1,6305250000000,0,2,9,-9899675830818,3,37500000000,13,3,1,2992858056394,0,2,9,37500000000,5,37500000000,15,4,1,6292750000000,0,3,13,-13199567774424,11,50000000000,7,50000000000,23,4] ++ [1,50000000000,0,1,7,25021000000000,31,5,1,37500000000,0,2,23,62500000000,15,31276250000000,34,2,1,7178466112788,0,1,2,-1696432225576,35,3,1,7165966112788,0,2,34,37500000000,3,-2544648338364,39,4,1,7153466112788,0,2,35,50000000000,7,-3392864451152,43,4,1,7153466112788])) ++ ([0,2,35,50000000000,11,-3392864451152,47,5,1,7140966112788,0,3,43,62500000000,39,62500000000,15,-4241080563940,55,5,1,898216112788,0,2,39,31276250000000,23,-4241080563940,63,6,1,885716112788,0,3,55,75000000000,47,37531500000000,31,-5089296676728,75,4,1,6292750000000,0,1,11,50000000000] ++ ([79,5,1,6280250000000,0,2,75,62500000000,15,62500000000,95,6,1,25000000000,0,2,79,37531500000000,31,75000000000,107,5,1,7140966112788,0,2,75,-4241080563940,43,62500000000,111,6,1,7128466112788,0,3,107,75000000000,79,-5089296676728,47,75000000000,127,7,1,873216112788,0,3] ++ [111,43786750000000,95,-5937512789516,63,87500000000,175,6,1,6267750000000,0,1,47,5239296676728,191,7,1,12500000000,0,2,175,43786750000000,63,6112512789516,239,7,1,6255250000000,0,2,175,87500000000,111,6112512789516,255,8,1,0,0,3,239,50042000000000,191,100000000000,127,6985728902304])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,175,191,239,255],29,255,-26348401417948,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3030358056394,0,16344540281970,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨1,3017858056394,0,16332040281970,[(0, 12500000000)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,175,191,239,255]⟩] [⟨2,6330250000000,0,26269216112788,[(0, -3299891943606)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,175,191,239,255]⟩])) (HAppend.hAppend [⟨3,6317750000000,0,26244216112788,[(2, 25000000000),(1, -6599783887212)],[3,7,11,15,23,31,35,39,43,47,55,63,75,79,95,107,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3005358056394,0,16307040281970,[(1, 25000000000)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6305250000000,0,26206716112788,[(5, -9899675830818),(3, 37500000000)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3005358056394,0,19237398338364,[(1, 25000000000)],[9,11,13,15,31,43,47,63,75,79,95,107,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,6305250000000,0,32449466112788,[(9, -9899675830818),(3, 37500000000)],[11,15,31,43,47,63,75,79,95,107,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,2992858056394,0,19199898338364,[(9, 37500000000),(5, 37500000000)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6292750000000,0,32399466112788,[(13, -13199567774424),(11, 50000000000),(7, 50000000000)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,50000000000,0,1185716112788,[(7, 25021000000000)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,37500000000,0,1123216112788,[(23, 62500000000),(15, 31276250000000)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,7178466112788,0,37651262789516,[(2, -1696432225576)],[34,35,39,43,47,55,63,107,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,7165966112788,0,37613762789516,[(34, 37500000000),(3, -2544648338364)],[35,39,43,47,55,63,107,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,7153466112788,0,37563762789516,[(35, 50000000000),(7, -3392864451152)],[39,47,55,63,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,7153466112788,0,43806512789516,[(35, 50000000000),(11, -3392864451152)],[43,47,63,107,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,7140966112788,0,43744012789516,[(43, 62500000000),(39, 62500000000),(15, -4241080563940)],[47,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,898216112788,0,6287512789516,[(39, 31276250000000),(23, -4241080563940)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,885716112788,0,6212512789516,[(55, 75000000000),(47, 37531500000000),(31, -5089296676728)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨19,6292750000000,0,38642216112788,[(11, 50000000000)],[75,79,95,107,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,6280250000000,0,38579716112788,[(75, 62500000000),(15, 62500000000)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,25000000000,0,1048216112788,[(79, 37531500000000),(31, 75000000000)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨22,7140966112788,0,50847478902304,[(75, -4241080563940),(43, 62500000000)],[107,111,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,7128466112788,0,50772478902304,[(107, 75000000000),(79, -5089296676728),(47, 75000000000)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨24,873216112788,0,6985728902304,[(111, 43786750000000),(95, -5937512789516),(63, 87500000000)],[127,255]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,6267750000000,0,43886750000000,[(47, 5239296676728)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,12500000000,0,100000000000,[(175, 43786750000000),(63, 6112512789516)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨27,6255250000000,0,50042000000000,[(175, 87500000000),(111, 6112512789516)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,0,0,0,[(239, 50042000000000),(191, 100000000000),(127, 6985728902304)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,75,79,95,107,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(28, 222, 2251365004348248),(27, 60, -1844376362519280),(26, 60, 365557137480720),(25, 20, -619785061591680),(24, 102, 9119881351800),(23, 40, -1470841812508240),(22, 9, -318571447806808),(21, 22, -9489712262368),(20, 11, -373892106131184),(19, 3, -98544555915480),(18, 40, -134893312508240),(17, 9, -56375947806808),(16, 20, -724570995126240),(15, 6, -207678650199508),(14, 6, -207678650199508),(13, 3, -98955500930572),(12, 1, -31344725587130),(11, 11, -49269106131184),(10, 3, -23631555915480),(9, 8, -276035050215704),(8, 2, -52546802835896),(7, 3, -98694555915480),(6, 1, -26310901417948),(5, 3, -98694555915480),(4, 1, -26310901417948),(3, 2, -62558978666714),(2, 1, -29648293361554),(1, 1, -26335901417948),(0, 1, -26348401417948)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,16,[]⟩,⟨7,14,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩]
def batchB008 : List Choice := [⟨23,28,[1,2]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R03679

namespace NOTTKernel.R03679
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03679

namespace NOTTKernel.R03679
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03679

namespace NOTTKernel.R03679
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03679

namespace NOTTKernel.R03679
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03679

namespace NOTTKernel.R03679
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03679

namespace NOTTKernel.R03679
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R03679

namespace NOTTKernel.R03679
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,11,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03679
