import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,15,19],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000978676299,[],[[180939792828300000,0,1,2],[405651618349700000,0,2,3],[381761435770400000,0,3,4],[10976494684800000,0,5,6],[41248100070000000,1,5],[2028613954600000000,1,6],[1398109000000000,1,0],[1398109000000000,1,1],[1398109000000000,1,2],[1398109000000000,1,3],[1398109000000000,1,4]]⟩
def wire : List Int := (([7,2,-4997349768349,21,0,0,0,207685259967,0,0,1,1,0,207545449067,0,1,0,139810900,2,1,1,207545449067,0,1,0,139810900,3,2,1,207405638167,0,2,2,279621800,1,279621800,5,2,1,207405638167,0,1,1,1809677550083,7,3,1,207265827267] ++ [0,2,5,419432700,3,419432700,9,2,1,207405638167,0,1,1,4056795805297,11,3,1,207265827267,0,2,9,419432700,3,4056935616197,13,3,1,207265827267,0,2,9,1809817360983,5,419432700,15,4,1,207126016367,0,3,13,559243600,11,559243600,7,559243600,19,3]) ++ ([1,207265827267,0,1,3,3818033790404,23,4,1,207126016367,0,2,19,559243600,7,3818173601304,27,4,1,207126016367,0,2,19,4057075427097,11,559243600,31,5,1,206986205467,0,3,27,699054500,23,699054500,15,699054500,47,5,1,203001206360,0,1,15,20624050035,63,6] ++ ([1,202861395460,0,2,47,838865400,31,24748860042,83,4,1,4404431807,0,1,19,921210528688,87,5,1,4264620907,0,2,83,699054500,23,1124071924148,91,5,1,4264620907,0,2,83,4057215237997,27,1124071924148,95,6,1,4124810007,0,3,91,838865400,87,838865400,31,1326933319608] ++ [127,7,1,0,0,2,95,28873670049,63,1420029768220])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,83,87,91,95,127],21,127,-4997349768349,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,207685259967,0,1357904153157,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,47,63,83,87,91,95,127]⟩] [⟨1,207545449067,0,1357764342257,[(0, 139810900)],[1,3,5,7,9,11,13,15,19,23,27,31,47,63,83,87,91,95,127]⟩]) (HAppend.hAppend [⟨2,207545449067,0,1357764342257,[(0, 139810900)],[2,3,7,11,15,19,23,27,31,47,63,83,87,91,95,127]⟩] [⟨3,207405638167,0,1357484720457,[(2, 279621800),(1, 279621800)],[3,7,11,15,19,23,27,31,47,63,83,87,91,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,207405638167,0,1357484720457,[(1, 1809677550083)],[5,7,13,15,23,31,47,63,87,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,207265827267,0,1357065287757,[(5, 419432700),(3, 419432700)],[7,15,23,31,47,63,87,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,207405638167,0,1154763135897,[(1, 4056795805297)],[9,11,13,15,27,31,47,63,91,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,207265827267,0,1154343703197,[(9, 419432700),(3, 4056935616197)],[11,15,27,31,47,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,207265827267,0,1357065287757,[(9, 1809817360983),(5, 419432700)],[13,15,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,207126016367,0,1356506044157,[(13, 559243600),(11, 559243600),(7, 559243600)],[15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,207265827267,0,951622118637,[(3, 3818033790404)],[19,23,27,31,63,83,87,91,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,207126016367,0,1153784459597,[(19, 559243600),(7, 3818173601304)],[23,31,63,87,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,207126016367,0,1153784459597,[(19, 4057075427097),(11, 559243600)],[27,31,63,91,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,206986205467,0,1355806989657,[(27, 699054500),(23, 699054500),(15, 699054500)],[31,63,95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,203001206360,0,1420868633620,[(15, 20624050035)],[47,63,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,202861395460,0,1420029768220,[(47, 838865400),(31, 24748860042)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 19 (default : Site)) [⟨16,4404431807,0,30411589949,[(19, 921210528688)],[83,87,91,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,4264620907,0,29712535449,[(83, 699054500),(23, 1124071924148)],[87,95,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,4264620907,0,29712535449,[(83, 4057215237997),(27, 1124071924148)],[91,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨19,4124810007,0,28873670049,[(91, 838865400),(87, 838865400),(31, 1326933319608)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,0,0,0,[(95, 28873670049),(63, 1420029768220)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,47,63,83,87,91,95]⟩
def initial : Sparse.Cells := [(20, 58, 22336651811067),(19, 32, 21633101366247),(18, 7, 16157469399768),(17, 7, 1024097116684),(16, 2, -515372033114),(15, 26, -37141180970468),(14, 8, -18148362355675),(13, 18, -19445009018749),(12, 5, 2938051336148),(11, 5, -4082288579942),(10, 2, -2357793090490),(9, 8, -18313354755955),(8, 2, -2317709765835),(7, 3, -2819984158356),(6, 1, -940414152152),(5, 3, -13180134780564),(4, 1, -3187532407366),(3, 2, -9993860671298),(2, 1, -4997209957449),(1, 1, -4997209957449),(0, 1, -4997349768349)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,70,[42,67]⟩]
def batchB001 : List Choice := [⟨3,40,[37]⟩]
def batchB002 : List Choice := [⟨5,74,[1,12,18,25,41,42,48,54,58,59,65,71]⟩]
def batchB003 : List Choice := [⟨7,39,[1,8,9,19,23,24,30,36]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,3,[]⟩,⟨15,6,[]⟩,⟨19,7,[2,3,4]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨47,2,[]⟩,⟨63,0,[]⟩]
def batchB014 : List Choice := [⟨83,29,[1,2,3,4,5,6,7,8,9,13,14,16,17,19,20,22,26]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB014)))⟩
end NOTTKernel.R03019

namespace NOTTKernel.R03019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03019

namespace NOTTKernel.R03019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03019

namespace NOTTKernel.R03019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03019

namespace NOTTKernel.R03019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03019

namespace NOTTKernel.R03019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03019

namespace NOTTKernel.R03019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03019

namespace NOTTKernel.R03019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03019

namespace NOTTKernel.R03019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03019

namespace NOTTKernel.R03019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB014)))
end NOTTKernel.R03019

namespace NOTTKernel.R03019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,15,19],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03019
