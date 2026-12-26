import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,27,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003617997360,[],[[362553219191200000,0,2,3],[556209238239200000,0,3,4],[54315468922600000,0,5,6],[2696729861400000000,1,7],[4522496700000000,1,0],[4522496700000000,1,1],[4522496700000000,1,2],[4522496700000000,1,3],[4522496700000000,1,4],[4522496700000000,1,5],[4522496700000000,1,6]]⟩
def wire : List Int := (([8,2,-5788268608133,23,0,0,0,272838733830,0,0,1,1,0,272386484160,0,1,0,452249670,2,1,1,272386484160,0,1,0,452249670,3,2,1,271934234490,0,2,2,904499340,1,904499340,5,2,1,271934234490,0,1,1,904499340,7,3,1,271481984820] ++ [0,2,5,1356749010,3,1356749010,9,2,1,271934234490,0,1,1,3626436691252,11,3,1,271481984820,0,2,9,1356749010,3,3626888940922,13,3,1,271481984820,0,2,9,1356749010,5,1356749010,15,4,1,271029735150,0,3,13,1808998680,11,1808998680,7,1808998680,19,3]) ++ ([1,271481984820,0,1,3,5563449131402,23,4,1,271029735150,0,2,19,1808998680,7,5563901381072,27,4,1,271029735150,0,2,19,3627341190592,11,1808998680,31,5,1,270577485480,0,3,27,2261248350,23,2261248350,15,2261248350,39,4,1,271029735150,0,1,7,1808998680,47,5] ++ ([1,270577485480,0,2,39,2261248350,15,2261248350,55,5,1,270577485480,0,2,39,5564353630742,23,2261248350,63,6,1,270125235810,0,3,55,2713498020,47,2713498020,31,2713498020,91,5,1,270577485480,0,1,27,545415937576,95,6,1,270125235810,0,2,91,2713498020,31,545868187246] ++ [127,7,1,269672986140,0,2,95,3165747690,63,3165747690,223,7,1,452249670,0,1,95,1887710902980,255,8,1,0,0,2,223,3617997360,127,2157383889120])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,91,95,127,223,255],23,255,-5788268608133,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,272838733830,0,2170046879880,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,91,95,127,223,255]⟩] [⟨1,272386484160,0,2169594630210,[(0, 452249670)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,91,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,272386484160,0,2169594630210,[(0, 452249670)],[2,3,7,11,15,19,23,27,31,39,47,55,63,91,95,127,223,255]⟩] (HAppend.hAppend [⟨3,271934234490,0,2168690130870,[(2, 904499340),(1, 904499340)],[3,7,11,15,19,23,27,31,39,47,55,63,91,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,271934234490,0,2168690130870,[(1, 904499340)],[5,7,13,15,23,31,39,47,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,271481984820,0,2167333381860,[(5, 1356749010),(3, 1356749010)],[7,15,23,31,39,47,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,271934234490,0,2168690130870,[(1, 3626436691252)],[9,11,13,15,27,31,47,63,91,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,271481984820,0,2167333381860,[(9, 1356749010),(3, 3626888940922)],[11,15,27,31,47,63,91,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,271481984820,0,2167333381860,[(9, 1356749010),(5, 1356749010)],[13,15,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,271029735150,0,2165524383180,[(13, 1808998680),(11, 1808998680),(7, 1808998680)],[15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,271481984820,0,2167333381860,[(3, 5563449131402)],[19,23,27,31,55,63,91,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,271029735150,0,2165524383180,[(19, 1808998680),(7, 5563901381072)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,271029735150,0,2165524383180,[(19, 3627341190592),(11, 1808998680)],[27,31,63,91,95,127,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,270577485480,0,2163263134830,[(27, 2261248350),(23, 2261248350),(15, 2261248350)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,271029735150,0,2165524383180,[(7, 1808998680)],[39,47,55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,270577485480,0,2163263134830,[(39, 2261248350),(15, 2261248350)],[47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,270577485480,0,2163263134830,[(39, 5564353630742),(23, 2261248350)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,270125235810,0,2160549636810,[(55, 2713498020),(47, 2713498020),(31, 2713498020)],[63,127,255]⟩] (List.replicate 27 (default : Site))) (HAppend.hAppend [⟨18,270577485480,0,1894042398360,[(27, 545415937576)],[91,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,270125235810,0,1891328900340,[(91, 2713498020),(31, 545868187246)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,269672986140,0,2157383889120,[(95, 3165747690),(63, 3165747690)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨21,452249670,0,3617997360,[(95, 1887710902980)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(223, 3617997360),(127, 2157383889120)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,91,95,127,223]⟩
def initial : Sparse.Cells := [(22, 83, 50676503807915),(21, 23, 23814449352585),(20, 60, -102664192831150),(19, 23, -19602901415955),(18, 5, 3060194855059),(17, 37, -83251236276595),(16, 8, -1755139845528),(15, 11, -49094204726265),(14, 3, -17351238334299),(13, 18, -32502291131542),(12, 5, 333115167179),(11, 5, -1108268645205),(10, 2, -446925455442),(9, 8, -31767840123816),(8, 2, -7945578028314),(7, 3, -6480068754603),(6, 1, -2161379667211),(5, 3, -17356665330339),(4, 1, -5786911859123),(3, 2, -11573823718246),(2, 1, -5787816358463),(1, 1, -5787816358463),(0, 1, -5788268608133)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,73,[]⟩]
def batchB001 : List Choice := [⟨3,44,[]⟩]
def batchB002 : List Choice := [⟨5,81,[]⟩]
def batchB003 : List Choice := [⟨7,28,[]⟩,⟨9,25,[]⟩,⟨11,13,[]⟩,⟨13,16,[]⟩]
def batchB007 : List Choice := [⟨15,10,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,8,[]⟩,⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB007)))⟩
end NOTTKernel.R02970

namespace NOTTKernel.R02970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02970

namespace NOTTKernel.R02970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02970

namespace NOTTKernel.R02970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02970

namespace NOTTKernel.R02970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02970

namespace NOTTKernel.R02970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02970

namespace NOTTKernel.R02970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02970

namespace NOTTKernel.R02970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02970

namespace NOTTKernel.R02970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02970

namespace NOTTKernel.R02970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB007)))
end NOTTKernel.R02970

namespace NOTTKernel.R02970
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,27,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02970
