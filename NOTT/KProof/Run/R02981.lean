import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,31,23],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002772956320,[],[[393039188297500000,0,2,3],[536242807134900000,0,3,4],[12793955195300000,0,6,7],[462338842690000000,1,5],[3467428252830000000,1,7],[1869570232510000,7,6,7],[3466195400000000,1,0],[3466195400000000,1,1],[3466195400000000,1,2],[3466195400000000,1,3],[3466195400000000,1,4],[3466195400000000,1,6]]⟩
def wire : List Int := (([8,2,-6677671003147,26,0,0,0,395056426791,0,0,1,1,0,394709807251,0,1,0,346619540,2,1,1,394709807251,0,1,0,346619540,3,2,1,394363187711,0,2,2,693239080,1,693239080,5,2,1,394363187711,0,1,1,693239080,7,3,1,394016568171] ++ ([0,2,5,1039858620,3,1039858620,9,2,1,394363187711,0,1,1,3931085122055,11,3,1,394016568171,0,2,9,1039858620,3,3931431741595,13,3,1,394016568171,0,2,9,1039858620,5,1039858620,15,4,1,393669948631,0,3,13,1386478160,11,1386478160,7,1386478160,19,3] ++ [1,394016568171,0,1,3,5363467929969,23,4,1,440138116761,0,2,19,-184486194360,7,5177941876989,27,4,1,393669948631,0,2,19,3931778361135,11,1386478160,31,5,1,439791497221,0,3,27,-230607742950,23,1733097700,15,-230607742950,39,4,1,347782683902,0,1,7,184935537076,47,5])) ++ ([1,347436064362,0,2,39,1733097700,15,231169421345,55,5,1,393904232492,0,2,39,5131820328399,23,231169421345,63,6,1,393557612952,0,3,55,2079717240,47,-276729291540,31,277403305614,95,6,1,206019686301,0,1,31,1402630865520,127,7,1,159785802032,0,2,95,323637189883,63,1636402676440] ++ ([151,5,1,280352314729,0,1,23,926868562113,159,6,1,280005695189,0,2,151,2079717240,31,1086654364145,183,6,1,234118430460,0,2,151,277403305614,55,1086654364145,191,7,1,233771810920,0,3,183,2426336780,159,323637189883,63,1246440166177,223,7,1,46233884269,0,2,159,1636402676440] ++ [95,1118500614224,255,8,1,0,0,3,223,369871074152,191,1870174487360,127,1278286416256])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,95,127,151,159,183,191,223,255],26,255,-6677671003147,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,395056426791,0,2663861006346,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩] (HAppend.hAppend [⟨1,394709807251,0,2663514386806,[(0, 346619540)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩] [⟨2,394709807251,0,2663514386806,[(0, 346619540)],[2,3,7,11,15,19,23,27,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩])) (HAppend.hAppend [⟨3,394363187711,0,2662821147726,[(2, 693239080),(1, 693239080)],[3,7,11,15,19,23,27,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,394363187711,0,2662821147726,[(1, 693239080)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,394016568171,0,2661781289106,[(5, 1039858620),(3, 1039858620)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,394363187711,0,2662821147726,[(1, 3931085122055)],[9,11,13,15,27,31,47,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,394016568171,0,2661781289106,[(9, 1039858620),(3, 3931431741595)],[11,15,27,31,47,63,95,127,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,394016568171,0,2661781289106,[(9, 1039858620),(5, 1039858620)],[13,15,31,47,63,95,127,159,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,393669948631,0,2660394810946,[(13, 1386478160),(11, 1386478160),(7, 1386478160)],[15,31,47,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,394016568171,0,2708249457236,[(3, 5363467929969)],[19,23,27,31,55,63,95,127,151,159,183,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,440138116761,0,2892735651596,[(19, -184486194360),(7, 5177941876989)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,393669948631,0,2660394810946,[(19, 3931778361135),(11, 1386478160)],[27,31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,439791497221,0,2891002553896,[(27, -230607742950),(23, 1733097700),(15, -230607742950)],[31,63,95,127,159,191,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,347782683902,0,2639692898856,[(7, 184935537076)],[39,47,55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,347436064362,0,2637959801156,[(39, 1733097700),(15, 231169421345)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,393904232492,0,2916768809936,[(39, 5131820328399),(23, 231169421345)],[55,63,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,393557612952,0,2914689092696,[(55, 2079717240),(47, -276729291540),(31, 277403305614)],[63,127,191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨18,206019686301,0,1488371688376,[(31, 1402630865520)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,159785802032,0,1278286416256,[(95, 323637189883),(63, 1636402676440)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,280352314729,0,2008353467832,[(23, 926868562113)],[151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,280005695189,0,2006273750592,[(151, 2079717240),(31, 1086654364145)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,234118430460,0,1872600824140,[(151, 277403305614),(55, 1086654364145)],[183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,233771810920,0,1870174487360,[(183, 2426336780),(159, 323637189883),(63, 1246440166177)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,46233884269,0,369871074152,[(159, 1636402676440),(95, 1118500614224)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(223, 369871074152),(191, 1870174487360),(127, 1278286416256)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,95,127,151,159,183,191,223]⟩
def initial : Sparse.Cells := [(25, 169, 46146428332506),(24, 41, -2553622151059),(23, 73, -98892840122367),(22, 13, -3182558991956),(21, 23, -34427488718893),(20, 5, -2853904234025),(19, 55, -74400313905660),(18, 18, -25896406046318),(17, 37, -114876276305516),(16, 8, -10408906199161),(15, 11, -55289483512709),(14, 3, -19471967246493),(13, 18, -51143761625678),(12, 5, -2994208481162),(11, 5, -7488247044590),(10, 2, -2626326429116),(9, 8, -37672070930076),(8, 2, -9420790688839),(7, 3, -8235598208796),(6, 1, -2746239261552),(5, 3, -20026773857721),(4, 1, -6676631144527),(3, 2, -13353262289054),(2, 1, -6677324383607),(1, 1, -6677324383607),(0, 1, -6677671003147)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,66,[]⟩]
def batchB001 : List Choice := [⟨3,37,[]⟩]
def batchB002 : List Choice := [⟨5,58,[]⟩,⟨7,20,[]⟩,⟨9,8,[]⟩,⟨11,6,[]⟩]
def batchB006 : List Choice := [⟨13,18,[]⟩,⟨15,8,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,8,[]⟩,⟨47,3,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R02981

namespace NOTTKernel.R02981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02981

namespace NOTTKernel.R02981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02981

namespace NOTTKernel.R02981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02981

namespace NOTTKernel.R02981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02981

namespace NOTTKernel.R02981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02981

namespace NOTTKernel.R02981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02981

namespace NOTTKernel.R02981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02981

namespace NOTTKernel.R02981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB006))
end NOTTKernel.R02981

namespace NOTTKernel.R02981
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,31,23],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02981
