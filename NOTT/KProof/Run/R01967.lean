import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,5,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005534574640,[],[[91811952719700000,0,2,3],[385355169135000000,0,3,4],[473417499082900000,0,4,5],[2470768953120000,7,2,3],[2478675488320000000,1,6],[7906535200000000,1,0],[7906535200000000,1,1],[7906535200000000,1,2],[7906535200000000,1,3],[7906535200000000,1,4],[7906535200000000,1,5]]⟩
def wire : List Int := (([7,2,-5185015387280,23,0,0,0,252611469951,0,0,1,1,0,313231778761,0,1,0,-60620308810,2,1,1,251820816431,0,1,0,790653520,3,2,1,312441125241,0,2,2,-121240617620,1,1581307040,5,2,1,3953267600,0,1,1,618557022322,7,3,1,3162614080] ++ [0,2,5,2371960560,3,927835533483,9,2,1,559518020553,0,1,1,425547043613,11,3,1,558727367033,0,2,9,2371960560,3,179260801821,13,3,1,250239509392,0,2,9,927835533483,5,-738858725376,15,4,1,249448855872,0,3,13,3162614080,11,1237114044644,7,-985144967168,18,2]) ++ ([1,251030162911,0,1,2,3855132998390,19,3,1,311650471721,0,2,18,-181860926430,3,3855923651910,23,4,1,2371960560,0,2,19,1237114044644,7,3856714305430,27,4,1,557936713513,0,2,19,-67025439971,11,3162614080,31,5,1,248658202352,0,3,27,1546392555805,23,-1231431208960,15,3953267600] ++ ([37,3,1,3162614080,0,1,5,4736546951389,39,4,1,2371960560,0,2,37,3162614080,7,4737337604909,45,4,1,249448855872,0,2,37,-985144967168,13,4737337604909,47,5,1,248658202352,0,3,45,3953267600,39,-1231431208960,15,4738128258429,55,5,1,1581307040,0,2,39,3857504958950] ++ [23,3953267600,63,6,1,247867548832,0,3,55,-1477717450752,47,4743921120,31,4743921120,111,6,1,790653520,0,1,47,1487205292992,127,7,1,0,0,2,111,5534574640,63,1735072841824])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,111,127],23,127,-5185015387280,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,252611469951,0,1318933737448,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,111,127]⟩] [⟨1,313231778761,0,1379554046258,[(0, -60620308810)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,111,127]⟩]) (HAppend.hAppend [⟨2,251820816431,0,1565219979239,[(0, 790653520)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,111,127]⟩] (HAppend.hAppend [⟨3,312441125241,0,1686460596859,[(2, -121240617620),(1, 1581307040)],[3,7,11,15,19,23,27,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3953267600,0,760997023936,[(1, 618557022322)],[5,7,13,15,23,31,37,39,45,47,55,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3162614080,0,758625063376,[(5, 2371960560),(3, 927835533483)],[7,15,23,31,39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,559518020553,0,2674768178107,[(1, 425547043613)],[9,11,13,15,27,31,45,47,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,558727367033,0,2980884075188,[(9, 2371960560),(3, 179260801821)],[11,15,27,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,250239509392,0,1746932644624,[(9, 927835533483),(5, -738858725376)],[13,15,31,45,47,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,249448855872,0,1743770030544,[(13, 3162614080),(11, 1237114044644),(7, -985144967168)],[15,31,47,63,111,127]⟩] (List.replicate 2 (default : Site))) (HAppend.hAppend [⟨10,251030162911,0,1316561776886,[(2, 3855132998390)],[18,19,23,27,31,55,63,127]⟩] (HAppend.hAppend [⟨11,311650471721,0,1498422703316,[(18, -181860926430),(3, 3855923651910)],[19,23,27,31,55,63,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,2371960560,0,261308658672,[(19, 1237114044644),(7, 3856714305430)],[23,31,55,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,557936713513,0,3286209318749,[(19, -67025439971),(11, 3162614080)],[27,31,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,248658202352,0,1739816762944,[(27, 1546392555805),(23, -1231431208960),(15, 3953267600)],[31,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨15,3162614080,0,264471272752,[(5, 4736546951389)],[37,39,45,47,55,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,2371960560,0,261308658672,[(37, 3162614080),(7, 4737337604909)],[39,47,55,63,111,127]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,249448855872,0,1496693135232,[(37, -985144967168),(13, 4737337604909)],[45,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,248658202352,0,1492739867632,[(45, 3953267600),(39, -1231431208960),(15, 4738128258429)],[47,63,111,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,1581307040,0,257355391072,[(39, 3857504958950),(23, 3953267600)],[55,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,247867548832,0,1735072841824,[(55, -1477717450752),(47, 4743921120),(31, 4743921120)],[63,127]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨21,790653520,0,5534574640,[(47, 1487205292992)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(111, 5534574640),(63, 1735072841824)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,111]⟩
def initial : Sparse.Cells := [(22, 60, 36125571230539),(21, 15, 18822908478234),(20, 45, -60858633749375),(19, 10, 14074132326296),(18, 15, -3485170916646),(17, 3, -659191997867),(16, 4, 1006088319756),(15, 1, 109468277621),(14, 20, -56836457890705),(13, 6, -19548928404788),(12, 6, -2385695434860),(11, 3, -4348625098410),(10, 1, -1329091735370),(9, 8, -36823228272927),(8, 2, -9258190518138),(7, 3, -15008714828705),(6, 1, -4820088652477),(5, 3, -13318555386672),(4, 1, -4627078673768),(3, 2, -10549519740430),(2, 1, -5184224733760),(1, 1, -5245635696090),(0, 1, -5185015387280)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,67,[]⟩]
def batchB001 : List Choice := [⟨3,42,[]⟩]
def batchB002 : List Choice := [⟨5,54,[]⟩,⟨7,22,[]⟩]
def batchB004 : List Choice := [⟨9,26,[]⟩,⟨11,12,[]⟩,⟨13,9,[8]⟩,⟨15,5,[4]⟩,⟨18,5,[]⟩,⟨19,4,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R01967

namespace NOTTKernel.R01967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01967

namespace NOTTKernel.R01967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01967

namespace NOTTKernel.R01967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01967

namespace NOTTKernel.R01967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01967

namespace NOTTKernel.R01967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01967

namespace NOTTKernel.R01967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01967

namespace NOTTKernel.R01967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01967

namespace NOTTKernel.R01967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R01967

namespace NOTTKernel.R01967
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,5,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01967
