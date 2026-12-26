import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,31,63,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003442946751,[],[[727272727272700000,0,5,6],[90909090909100000,4,1,2],[9090909090910000,7,2,3],[909090909091000000,27,9418],[3825496390000000,1,0],[3825496390000000,1,1],[3825496390000000,1,2],[3825496390000000,1,3],[3825496390000000,1,4],[3825496390000000,1,5],[3825496390000000,1,6],[3825496390000000,1,7],[3825496390000000,1,8]]⟩
def wire : List Int := (([9,6,-10354215333159,20,0,0,0,978715674022,-5454545454546,0,1,1,0,1270469488020,-5454545454546,1,0,-291753813998,2,1,1,3060397111,0,1,0,975655276911,3,2,1,294814211109,0,2,2,-583507627996,1,1951310553822,5,2,1,977950574745,-5454545454546,1,1,585037826550,7,3,1,2295297834] ++ [0,2,5,2926965830733,3,877556739825,9,2,1,2179177847472,-5454545454546,1,1,-1817416718904,11,3,1,1203522570561,0,2,9,2926965830733,3,-2726125078356,13,3,1,1886658934197,-5454545454546,2,9,877556739825,5,-2726125078356,15,4,1,911003657286,0,3,13,3902621107644,11,1170075653100,7,-3634833437808,23,4]) ++ ([1,1912748195,0,1,7,1530198556,31,5,1,910621107647,0,2,23,-4543541797260,15,1912748195,63,6,1,910238558008,0,1,31,2295297834,95,6,1,910238558008,0,1,31,7275022570561,127,7,1,909856008369,0,2,95,2677847473,63,2677847473,191,7,1,909856008369,0,1] ++ [63,2677847473,255,8,1,909473458730,0,2,191,3060397112,127,3060397112,351,7,1,765099278,0,1,95,6366314211110,383,8,1,382549639,0,2,351,3060397112,127,7275787669840,511,9,1,0,0,2,383,3442946751,255,8185261128570]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,351,383,511],20,511,-10354215333159,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,978715674022,-5454545454546,4011896551934,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,351,383,511]⟩] [⟨1,1270469488020,-5454545454546,5571059456841,[(0, -291753813998)],[1,3,5,7,9,11,13,15,23,31,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend [⟨2,3060397111,0,3036241275023,[(0, 975655276911)],[2,3,7,11,15,23,31,63,95,127,191,255,351,383,511]⟩] [⟨3,294814211109,0,3619748903019,[(2, -583507627996),(1, 1951310553822)],[3,7,11,15,23,31,63,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,977950574745,-5454545454546,5669157993927,[(1, 585037826550)],[5,7,13,15,23,31,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2295297834,0,2742192163194,[(5, 2926965830733),(3, 877556739825)],[7,15,23,31,63,95,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2179177847472,-5454545454546,11383157993926,[(1, -1817416718904)],[9,11,13,15,31,63,95,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1203522570561,0,8456192163193,[(9, 2926965830733),(3, -2726125078356)],[11,15,31,63,95,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,1886658934197,-5454545454546,11188737617737,[(9, 877556739825),(5, -2726125078356)],[13,15,31,63,95,127,191,255,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,911003657286,0,7286116510093,[(13, 3902621107644),(11, 1170075653100),(7, -3634833437808)],[15,31,63,95,127,191,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1912748195,0,2740661964638,[(7, 1530198556)],[23,31,63,95,127,191,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,910621107647,0,7284203761898,[(23, -4543541797260),(15, 1912748195)],[31,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,910238558008,0,7281908464064,[(31, 2295297834)],[63,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,910238558008,0,6372817554973,[(31, 7275022570561)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,909856008369,0,7279230616591,[(95, 2677847473),(63, 2677847473)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,909856008369,0,8188321525682,[(63, 2677847473)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨16,909473458730,0,8185261128570,[(191, 3060397112),(127, 3060397112)],[255,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,765099278,0,6503343863,[(95, 6366314211110)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,382549639,0,3442946751,[(351, 3060397112),(127, 7275787669840)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨19,0,0,0,[(383, 3442946751),(255, 8185261128570)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,63,95,127,191,255,351,383]⟩
def initial : Sparse.Cells := [(19, 66, 25022233166389),(18, 33, 32397499340408),(17, 11, 30765502078569),(16, 33, -277602500659612),(15, 11, -119234497921435),(14, 22, -158468995842873),(13, 11, -39263954243641),(12, 11, -119263954243638),(11, 11, -119289202519812),(10, 3, -24030987692135),(9, 8, -81642891421457),(8, 2, -35281976434291),(7, 3, -33645396469619),(6, 1, -17917931320607),(5, 3, -24035578287803),(4, 1, -15515476775153),(3, 2, -18656726277579),(2, 1, -9378560056248),(1, 1, -16100514601703),(0, 1, -15808760787705)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,149,[]⟩]
def batchB001 : List Choice := [⟨3,73,[]⟩]
def batchB002 : List Choice := [⟨5,88,[]⟩]
def batchB003 : List Choice := [⟨7,33,[]⟩,⟨9,31,[]⟩,⟨11,12,[]⟩]
def batchB006 : List Choice := [⟨13,17,[]⟩,⟨15,9,[]⟩,⟨23,11,[]⟩,⟨31,3,[]⟩,⟨63,3,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB006)))⟩
end NOTTKernel.R06587

namespace NOTTKernel.R06587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06587

namespace NOTTKernel.R06587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06587

namespace NOTTKernel.R06587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06587

namespace NOTTKernel.R06587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 15, 7874213098824915015959758022418081973619697676382697562984626203675488018017048559682600285890790522188961287157037067764557517445713637167943621049637333852874364049200506683728138106960713637657972932051814811556950804011698693046702873443179027389312339466912206153477358941678098457611511460584217746800837389886093632883561134457509157104850248767576283757854511182872451669528316950481548864585180591881567801092766933135067853422518513694542255120160730332066432182929541978444403234075805205389272097105084435)] 9 59121159454931564779913877506)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(18014398509481984, 14, 322145949393574717033323791377407342798179908691306233410996354590970566184745825526548431350713806814737437414638359973262432187443870816426878697389955469536653236955844429169957167336116327116077744263979726790184764186340186040559914637780345625020705666755463532831569157524047520317505488252346363035506656776283883965368995694155827815896581337885346667899640952813709330419386565164312346834609997228498470783799495359799457759018811856441629724267391254818943876422581016142443227151712275)] 3 801241119),(Sparse.frame 127 [(4503599627370496, 15, 7874213098824915015959758022418081973619697676382697562984626203675488018017048559682600285890790522188961287157037067764557517445713637167943621049637333852874364049200506683728138106960713637657972932051814811556950804011698693046702873443179027389312339466912206153477358941678098457611511460584217746800837389886093632883561134457509157104850248767576283757854511182872451669528316950481548864585180591881567801092766933135067853422518513694542255120160730332066432182929541978444403234075805205389272097105084435)] 7 14095582832081690974215)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 149 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 53 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06587

namespace NOTTKernel.R06587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06587

namespace NOTTKernel.R06587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06587

namespace NOTTKernel.R06587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06587

namespace NOTTKernel.R06587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06587

namespace NOTTKernel.R06587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06587

namespace NOTTKernel.R06587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB006)))
end NOTTKernel.R06587

namespace NOTTKernel.R06587
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,31,63,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06587
