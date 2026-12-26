import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05205
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,23,127,95,735],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014743690687,[],[[100752256782600000,3,7,8,7],[44962387160870000,7,8,9],[36084616352940000000,1,10],[889117416310000000000,5,9,10],[13403355170000000,1,0],[13403355170000000,1,1],[13403355170000000,1,2],[13403355170000000,1,3],[13403355170000000,1,4],[13403355170000000,1,5],[13403355170000000,1,6],[13403355170000000,1,7],[13403355170000000,1,8],[13403355170000000,1,9]]⟩
def wire : List Int := ((([11,2,-42749688944499,37,0,0,0,3621864990462,0,0,1,1,0,3620524654945,0,1,0,1340335517,2,1,1,3620524654945,0,1,0,1340335517,3,2,1,3619184319428,0,2,2,2680671034,1,2680671034,5,2,1,3619184319428,0,1,1,2680671034,7,3,1,3617843983911] ++ [0,2,5,4021006551,3,4021006551,9,2,1,3619184319428,0,1,1,2680671034,11,3,1,3617843983911,0,2,9,4021006551,3,4021006551,13,3,1,3617843983911,0,2,9,4021006551,5,4021006551,15,4,1,3616503648394,0,3,13,5361342068,11,5361342068,7,5361342068,23,4]) ++ ([1,3710203247202,0,1,7,-369437053164,31,5,1,3708862911685,0,2,23,6701677585,15,-461796316455,35,3,1,3617843983911,0,1,3,4021006551,39,4,1,3616503648394,0,2,35,5361342068,7,5361342068,43,4,1,3616503648394,0,2,35,5361342068,11,5361342068,47,5,1,3615163312877] ++ [0,3,43,6701677585,39,6701677585,15,6701677585,55,5,1,3708862911685,0,2,39,-461796316455,23,6701677585,63,6,1,3707522576168,0,3,55,8042013102,47,-554155579746,31,8042013102,95,6,1,5714180125362,0,1,31,-12031903282062,127,7,1,5712839789845,0,2,95,9382348619,63,-14037220495739])) ++ (([151,5,1,2607640745052,0,1,23,5512812510750,159,6,1,2606300409535,0,2,151,8042013102,31,6615375012900,183,6,1,2606300409535,0,2,151,8042013102,55,6615375012900,191,7,1,2604960074018,0,3,183,9382348619,159,9382348619,63,7717937515050,223,7,1,4611617623212,0,2,159,-14037220495739] ++ [95,7717937515050,255,8,1,4610277287695,0,3,223,10722684136,191,-16042537709416,127,8820500017200,383,8,1,1105243173184,0,1,127,36860772933288,511,9,1,2680671034,0,2,383,9923062519350,255,41468369549949,607,7,1,8430843673312,0,1,95,-19016644835650,639,8,1,8429503337795,0,2,607,10722684136]) ++ ([127,-21733308383600,735,8,1,7328281171162,0,2,607,8820500017200,223,-21733308383600,767,9,1,7326940835645,0,3,735,12063019653,639,9923062519350,255,-24449971931550,895,9,1,3821906721134,0,2,639,41468369549949,383,-24449971931550,1023,10,1,2719344218984,0,3,895,11025625021500,767,46075966166610,511,-27166635479500,1759,9] ++ [1,4608936952178,0,1,735,24474097970856,1791,10,1,4607596616661,0,2,1759,13403355170,767,27193442189840,2047,11,1,0,0,2,1791,50683562783271,1023,29912786408824])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047],37,2047,-42749688944499,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3621864990462,0,33340824602266,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047]⟩] [⟨1,3620524654945,0,33339484266749,[(0, 1340335517)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047]⟩]) (HAppend.hAppend [⟨2,3620524654945,0,33339484266749,[(0, 1340335517)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047]⟩] [⟨3,3619184319428,0,33336803595715,[(2, 2680671034),(1, 2680671034)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3619184319428,0,33336803595715,[(1, 2680671034)],[5,7,13,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3617843983911,0,33332782589164,[(5, 4021006551),(3, 4021006551)],[7,15,23,31,39,47,55,63,95,127,151,159,183,191,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3619184319428,0,34344326163540,[(1, 2680671034)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3617843983911,0,34340305156989,[(9, 4021006551),(3, 4021006551)],[11,15,31,43,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3617843983911,0,34340305156989,[(9, 4021006551),(5, 4021006551)],[13,15,31,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3616503648394,0,34334943814921,[(13, 5361342068),(11, 5361342068),(7, 5361342068)],[15,31,47,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,3710203247202,0,33702219642328,[(7, -369437053164)],[23,31,55,63,95,127,151,159,183,191,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,3708862911685,0,34796740131376,[(23, 6701677585),(15, -461796316455)],[31,63,95,127,159,191,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3617843983911,0,34340305156989,[(3, 4021006551)],[35,39,43,47,55,63,127,183,191,255,383,511,639,767,895,1023,1791,2047]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,3616503648394,0,34334943814921,[(35, 5361342068),(7, 5361342068)],[39,47,55,63,127,183,191,255,383,511,639,767,895,1023,1791,2047]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,3616503648394,0,34945311984062,[(35, 5361342068),(11, 5361342068)],[43,47,63,127,191,255,383,511,639,767,895,1023,1791,2047]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,3615163312877,0,34938610306477,[(43, 6701677585),(39, 6701677585),(15, 6701677585)],[47,63,127,191,255,383,511,639,767,895,1023,1791,2047]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3708862911685,0,34796740131376,[(39, -461796316455),(23, 6701677585)],[55,63,127,183,191,255,383,511,639,767,895,1023,1791,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,3707522576168,0,35492765886223,[(55, 8042013102),(47, -554155579746),(31, 8042013102)],[63,127,191,255,383,511,639,767,895,1023,1791,2047]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,5714180125362,0,49539368730581,[(31, -12031903282062)],[95,127,223,255,383,511,607,639,735,767,895,1023,1759,1791,2047]⟩] (List.replicate 31 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨19,5712839789845,0,49529986381962,[(95, 9382348619),(63, -14037220495739)],[127,255,383,511,639,767,895,1023,1791,2047]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨20,2607640745052,0,28189407131578,[(23, 5512812510750)],[151,159,183,191,223,255,511,735,767,1023,1759,1791,2047]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,2606300409535,0,28181365118476,[(151, 8042013102),(31, 6615375012900)],[159,191,223,255,511,735,767,1023,1759,1791,2047]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨22,2606300409535,0,28181365118476,[(151, 8042013102),(55, 6615375012900)],[183,191,255,511,767,1023,1791,2047]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,2604960074018,0,28171982769857,[(183, 9382348619),(159, 9382348619),(63, 7717937515050)],[191,255,511,767,1023,1791,2047]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,4611617623212,0,44225243163409,[(159, -14037220495739),(95, 7717937515050)],[223,255,511,735,767,1023,1759,1791,2047]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨25,4610277287695,0,44214520479273,[(223, 10722684136),(191, -16042537709416),(127, 8820500017200)],[255,511,767,1023,1791,2047]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨26,1105243173184,0,12669213448674,[(127, 36860772933288)],[383,511,895,1023,2047]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨27,2680671034,0,2746150929324,[(383, 9923062519350),(255, 41468369549949)],[511,1023,2047]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨28,8430843673312,0,82417503664409,[(95, -19016644835650)],[607,639,735,767,895,1023,1759,1791,2047]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,8429503337795,0,82406780980273,[(607, 10722684136),(127, -21733308383600)],[639,767,895,1023,1791,2047]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨30,7328281171162,0,75171064109297,[(607, 8820500017200),(223, -21733308383600)],[735,767,1023,1759,1791,2047]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨31,7326940835645,0,75988752575434,[(735, 12063019653),(639, 9923062519350),(255, -24449971931550)],[767,1023,1791,2047]⟩] (List.replicate 127 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨32,3821906721134,0,40938411430324,[(639, 41468369549949),(383, -24449971931550)],[895,1023,2047]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨33,2719344218984,0,29912786408824,[(895, 11025625021500),(767, 46075966166610),(511, -27166635479500)],[1023,2047]⟩] (List.replicate 735 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨34,4608936952178,0,50696966138441,[(735, 24474097970856)],[1759,1791,2047]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨35,4607596616661,0,50683562783271,[(1759, 13403355170),(767, 27193442189840)],[1791,2047]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨36,0,0,0,[(1791, 50683562783271),(1023, 29912786408824)],[2047]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,151,159,183,191,223,255,383,511,607,639,735,767,895,1023,1759,1791]⟩
def initial : Sparse.Cells := [(36, 786, 1446746469702273),(35, 266, -11920866530559562),(34, 36, -1615443391864121),(33, 520, -15668863632676731),(32, 107, -4268517556803613),(31, 230, -16560397363144761),(30, 36, -2496510918814937),(29, 59, -4585191246341682),(28, 11, -816431831462032),(27, 183, -1645668515600657),(26, 48, -956361461194522),(25, 135, -6763843944578050),(24, 25, -1233771877952105),(23, 62, -2233408234578807),(22, 11, -405151244728775),(21, 14, -514899365407427),(20, 3, -112794814421433),(19, 48, -2725678561992346),(18, 11, -607248738269882),(17, 37, -1599155871214930),(16, 8, -345303556449848),(15, 18, -769132510411392),(14, 5, -213681427946645),(13, 5, -213681427946645),(12, 2, -85483293862794),(11, 11, -474897802167200),(10, 3, -129333251953683),(9, 8, -341890284714632),(8, 2, -85483293862794),(7, 3, -128224940794191),(6, 1, -42745667937948),(5, 3, -128224940794191),(4, 1, -42745667937948),(3, 2, -85491335875896),(2, 1, -42748348608982),(1, 1, -42748348608982),(0, 1, -42749688944499)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,56,[]⟩,⟨3,32,[]⟩]
def batchB002 : List Choice := [⟨5,22,[]⟩,⟨7,20,[]⟩,⟨9,18,[]⟩,⟨11,16,[]⟩,⟨13,15,[]⟩]
def batchB007 : List Choice := [⟨15,14,[]⟩,⟨23,16,[]⟩,⟨31,12,[]⟩,⟨35,14,[]⟩,⟨39,12,[]⟩,⟨43,10,[]⟩,⟨47,9,[]⟩]
def batchB014 : List Choice := [⟨55,10,[]⟩,⟨63,8,[]⟩,⟨95,8,[]⟩,⟨127,6,[]⟩,⟨151,7,[]⟩,⟨159,5,[]⟩,⟨183,4,[]⟩,⟨191,3,[]⟩,⟨223,3,[]⟩,⟨255,2,[]⟩,⟨383,4,[]⟩,⟨511,1,[]⟩,⟨607,0,[]⟩,⟨639,0,[]⟩,⟨735,0,[]⟩,⟨767,0,[]⟩,⟨895,0,[]⟩,⟨1023,0,[]⟩,⟨1759,0,[]⟩,⟨1791,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB007 batchB014))⟩
end NOTTKernel.R05205

namespace NOTTKernel.R05205
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05205

namespace NOTTKernel.R05205
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05205

namespace NOTTKernel.R05205
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05205

namespace NOTTKernel.R05205
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05205

namespace NOTTKernel.R05205
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05205

namespace NOTTKernel.R05205
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05205

namespace NOTTKernel.R05205
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05205

namespace NOTTKernel.R05205
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB007 passB014))
end NOTTKernel.R05205

namespace NOTTKernel.R05205
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,23,127,95,735],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05205
