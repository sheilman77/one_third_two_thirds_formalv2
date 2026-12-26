import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00700
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,13,11],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010741181654,[],[[672234808787100000,0,2,3],[51888360710300000,0,4,5],[56018838996400000,4,1,2],[7625253918910000,7,2,3],[67352913128000000,4,5,6],[38126269594550000000,25,6,20,157],[15344545220000000,1,0],[15344545220000000,1,1],[15344545220000000,1,2],[15344545220000000,1,3],[15344545220000000,1,4],[15344545220000000,1,5],[15344545220000000,1,6]]⟩
def wire : List Int := (([7,4,-7725968008314,23,0,0,0,814048288330,0,0,1,1,1,1042821234753,0,1,0,-228772946423,2,1,1,211543729055,0,1,0,602504559275,3,2,1,440316675478,0,2,2,-457545892846,1,1205009118550,5,2,1,608642377361,0,1,1,868357714784,7,3,1,6137818086] ++ [0,2,5,1807513677825,3,1302536572176,9,2,1,1803812172122,0,1,1,5200366213133,11,3,1,1250340533605,0,2,9,1660414915551,3,4292276513490,13,3,1,1418666235488,0,2,9,1155437809902,5,-2430071574381,15,4,1,865194596971,0,3,13,2213886554068,11,1540583746536,7,-3436227115540,19,3]) ++ ([1,438782220956,0,1,3,4603363566,23,4,1,4603363564,0,2,19,1736715429568,7,6137818088,27,4,1,1248806079083,0,2,19,3482252655363,11,6137818088,31,5,1,863660142449,0,3,27,1925729683170,23,-4295283894425,15,7672272610,45,4,1,694569728929,0,1,13,3415269633339,47,5] ++ ([1,141098090412,0,2,45,2767358192585,15,4139366139898,63,6,1,139563635890,0,2,47,9206727132,31,4344579039354,75,4,1,1110776897715,0,1,11,558254543560,79,5,1,725630961081,0,2,75,1925729683170,15,697818179450,91,5,1,1109242443193,0,2,75,7672272610,27,697818179450,95,6] ++ [1,724096506559,0,3,91,2310875619804,79,9206727132,31,837381815340,111,6,1,1534454522,0,2,79,4863462646457,47,837381815340,127,7,1,0,0,3,111,10741181654,95,5068675545913,63,976945451230])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,75,79,91,95,111,127],23,127,-7725968008314,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,814048288330,0,2479873652852,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,75,79,91,95,111,127]⟩] [⟨1,1042821234753,0,3539924104973,[(0, -228772946423)],[1,3,5,7,9,11,13,15,19,23,27,31,45,47,63,75,79,91,95,111,127]⟩]) (HAppend.hAppend [⟨2,211543729055,0,1877369093577,[(0, 602504559275)],[2,3,7,11,15,19,23,27,31,47,63,75,79,91,95,111,127]⟩] (HAppend.hAppend [⟨3,440316675478,0,2334914986423,[(2, -457545892846),(1, 1205009118550)],[3,7,11,15,19,23,27,31,47,63,75,79,91,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,608642377361,0,2839892092072,[(1, 868357714784)],[5,7,13,15,23,31,45,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6137818086,0,1032378414247,[(5, 1807513677825),(3, 1302536572176)],[7,15,23,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1803812172122,0,8186188632820,[(1, 5200366213133)],[9,11,13,15,27,31,45,47,63,75,79,91,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1250340533605,0,6528072883428,[(9, 1660414915551),(3, 4292276513490)],[11,15,27,31,47,63,75,79,91,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1418666235488,0,7030750822918,[(9, 1155437809902),(5, -2430071574381)],[13,15,31,45,47,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,865194596971,0,4987489136892,[(13, 2213886554068),(11, 1540583746536),(7, -3436227115540)],[15,31,47,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,438782220956,0,2762956025727,[(3, 4603363566)],[19,23,27,31,63,91,95,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,4603363564,0,1026240596159,[(19, 1736715429568),(7, 6137818088)],[23,31,63,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,1248806079083,0,7247254173754,[(19, 3482252655363),(11, 6137818088)],[27,31,63,91,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,863660142449,0,5321524490584,[(27, 1925729683170),(23, -4295283894425),(15, 7672272610)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨14,694569728929,0,3615481189579,[(13, 3415269633339)],[45,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,141098090412,0,848122996994,[(45, 2767358192585),(15, 4139366139898)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,139563635890,0,976945451230,[(47, 9206727132),(31, 4344579039354)],[63,127]⟩] (List.replicate 11 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,1110776897715,0,6799933511281,[(11, 558254543560)],[75,79,91,95,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,725630961081,0,4874203828111,[(75, 1925729683170),(15, 697818179450)],[79,95,111,127]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨19,1109242443193,0,7379551165717,[(75, 7672272610),(27, 697818179450)],[91,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨20,724096506559,0,5068675545913,[(91, 2310875619804),(79, 9206727132),(31, 837381815340)],[95,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,1534454522,0,10741181654,[(79, 4863462646457),(47, 837381815340)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(111, 10741181654),(95, 5068675545913),(63, 976945451230)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,45,47,63,75,79,91,95,111]⟩
def initial : Sparse.Cells := [(22, 86, 129320653106694),(21, 21, 29992581792258),(20, 37, -102214391430519),(19, 8, -15832040294480),(18, 11, -30024884179260),(17, 3, -5165384346465),(16, 28, -13578569903000),(15, 10, -1854441292909),(14, 2, -4284852479358),(13, 18, -90018618589783),(12, 5, -14178763663095),(11, 5, -27834227733388),(10, 2, -14321534450940),(9, 8, -36219234317905),(8, 2, -11115391746036),(7, 3, -6840147977145),(6, 1, -2754374741604),(5, 3, -17004537595848),(4, 1, -7086383239953),(3, 2, -14330741178072),(2, 1, -7123463449039),(1, 1, -7954740954737),(0, 1, -7725968008314)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,60,[]⟩]
def batchB001 : List Choice := [⟨2,64,[]⟩,⟨3,24,[]⟩]
def batchB003 : List Choice := [⟨5,24,[]⟩,⟨7,13,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨19,6,[]⟩,⟨23,4,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R00700

namespace NOTTKernel.R00700
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00700

namespace NOTTKernel.R00700
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00700

namespace NOTTKernel.R00700
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00700

namespace NOTTKernel.R00700
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00700

namespace NOTTKernel.R00700
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00700

namespace NOTTKernel.R00700
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00700

namespace NOTTKernel.R00700
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R00700

namespace NOTTKernel.R00700
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,13,11],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00700
