import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,31,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020095839645,[],[[186707745083150000,2,3,4],[29875629263650000,7,5,6],[163914108598600000000,25,6,20,157],[28708342350000000,1,0],[28708342350000000,1,1],[28708342350000000,1,2],[28708342350000000,1,3],[28708342350000000,1,4],[28708342350000000,1,5],[28708342350000000,1,6]]⟩
def wire : List Int := (([7,1,-21742706758627,20,0,0,0,3298378011616,0,0,1,1,1,3295507177381,0,1,0,2870834235,2,1,1,4038065942730,0,1,0,-739687931114,3,2,1,4035195108495,0,2,2,5741668470,1,-1479375862228,5,2,1,3292636343146,0,1,1,5741668470,7,3,1,4032324274260] ++ [0,2,5,-2219063793342,3,8612502705,11,3,1,298169372597,0,1,3,11211077207694,15,4,1,295298538362,0,2,11,11483336940,7,14948102943592,21,3,1,7023920410574,0,1,5,-11193852202284,23,4,1,7763608341688,0,2,21,-2958751724456,7,-14925136269712,31,5,1,4026582605790,0,2]) ++ ([23,18685128679490,15,-18656420337140,63,6,1,293590079842,0,1,31,22397955155688,66,2,1,3744475862888,0,1,2,587180159684,67,3,1,3741605028653,0,2,66,8612502705,3,880770239526,71,4,1,3738734194418,0,2,67,11483336940,7,1174360319368,75,4,1,4579292755,0,2,67,14948102943592] ++ [11,1174360319368,79,5,1,1708458520,0,3,75,14354171175,71,18685128679490,15,1467950399210,87,5,1,7470018261846,0,2,71,-18656420337140,23,1467950399210,95,6,1,3732992525948,0,3,87,22422154415388,79,-22387704404568,31,1761540479052,127,7,1,0,0,2,95,26130947681636,63,2055130558894]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,63,66,67,71,75,79,87,95,127],20,127,-21742706758627,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3298378011616,0,14666529947312,[],[0,1,2,3,5,7,11,15,21,23,31,63,66,67,71,75,79,87,95,127]⟩] [⟨1,3295507177381,0,14663659113077,[(0, 2870834235)],[1,3,5,7,11,15,21,23,31,63,67,71,75,79,87,95,127]⟩]) (HAppend.hAppend [⟨2,4038065942730,0,16148776643775,[(0, -739687931114)],[2,3,7,11,15,23,31,63,66,67,71,75,79,87,95,127]⟩] [⟨3,4035195108495,0,16143034975305,[(2, 5741668470),(1, -1479375862228)],[3,7,11,15,23,31,63,67,71,75,79,87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3292636343146,0,17940232826528,[(1, 5741668470)],[5,7,15,21,23,31,63,71,79,87,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4032324274260,0,20159296619870,[(5, -2219063793342),(3, 8612502705)],[7,15,23,31,63,71,79,87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,298169372597,0,4931957767611,[(3, 11211077207694)],[11,15,31,63,75,79,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,295298538362,0,5211193676278,[(11, 11483336940),(7, 14948102943592)],[15,31,63,79,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,7023920410574,0,40179462669616,[(5, -11193852202284)],[21,23,31,63,87,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,7763608341688,0,43138214394072,[(21, -2958751724456),(7, -14925136269712)],[23,31,63,87,95,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,4026582605790,0,24453085714582,[(23, 18685128679490),(15, -18656420337140)],[31,63,95,127]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,293590079842,0,2055130558894,[(31, 22397955155688)],[63,127]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3744475862888,0,18714312894540,[(2, 587180159684)],[66,67,71,75,79,87,95,127]⟩] [⟨13,3741605028653,0,18705700391835,[(66, 8612502705),(3, 880770239526)],[67,71,75,79,87,95,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,3738734194418,0,22428371956558,[(67, 11483336940),(7, 1174360319368)],[71,79,87,95,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,4579292755,0,3757597448243,[(67, 14948102943592),(11, 1174360319368)],[75,79,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨16,1708458520,0,3743243277068,[(75, 14354171175),(71, 18685128679490),(15, 1467950399210)],[79,95,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,7470018261846,0,48553102097024,[(71, -18656420337140),(23, 1467950399210)],[87,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,3732992525948,0,26130947681636,[(87, 22422154415388),(79, -22387704404568),(31, 1761540479052)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,0,0,0,[(95, 26130947681636),(63, 2055130558894)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,63,66,67,71,75,79,87,95]⟩
def initial : Sparse.Cells := [(19, 44, 92217072341532),(18, 35, -825570143396091),(17, 10, -388255818508555),(16, 16, -102312738328921),(15, 5, -41901607279182),(14, 6, -131895193239012),(13, 3, -65820926356191),(12, 1, -21895214530057),(11, 9, -15292128149683),(10, 9, -216873724550875),(9, 4, -150293904843543),(8, 1, -32927946458206),(7, 5, -48038232739592),(6, 2, -23273710392503),(5, 3, -69631797851745),(4, 1, -21734094255922),(3, 2, -45695864807891),(2, 1, -22482394689741),(1, 1, -21739835924392),(0, 1, -21742706758627)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,26,[]⟩,⟨2,26,[]⟩,⟨3,24,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩]
def batchB005 : List Choice := [⟨11,20,[]⟩,⟨15,4,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨66,7,[]⟩,⟨67,6,[]⟩,⟨71,2,[]⟩,⟨75,4,[]⟩,⟨79,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R07312

namespace NOTTKernel.R07312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07312

namespace NOTTKernel.R07312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07312

namespace NOTTKernel.R07312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07312

namespace NOTTKernel.R07312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07312

namespace NOTTKernel.R07312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07312

namespace NOTTKernel.R07312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R07312

namespace NOTTKernel.R07312
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,31,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07312
