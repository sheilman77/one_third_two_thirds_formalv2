import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,31,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002337026809,[],[[178449474837100000,0,1,2],[445349582288700000,0,4,5],[353184602446300000,0,5,6],[230163404280000000,27,8688],[2921283510000000,1,0],[2921283510000000,1,1],[2921283510000000,1,2],[2921283510000000,1,3],[2921283510000000,1,4],[2921283510000000,1,5],[2921283510000000,1,6],[2921283510000000,1,7]]⟩
def wire : List Int := (([8,6,-5273549115474,22,0,0,0,232500431088,-1380980425680,0,1,1,0,232208302737,-1380980425680,1,0,292128351,2,1,1,232208302737,0,1,0,292128351,3,2,1,231916174386,0,2,2,584256702,1,584256702,5,2,1,231916174386,-1380980425680,1,1,1785079005073,7,3,1,231624046035] ++ [0,2,5,876385053,3,876385053,9,2,1,231916174386,-1380980425680,1,1,584256702,11,3,1,231624046035,0,2,9,876385053,3,876385053,13,3,1,231624046035,-1380980425680,2,9,1785371133424,5,876385053,15,4,1,231331917684,0,3,13,1168513404,11,1168513404,7,1168513404,23,4]) ++ ([1,231331917684,0,1,7,1168513404,31,5,1,231039789333,0,2,23,1460641755,15,1460641755,37,3,1,231624046035,-1380980425680,1,5,4454372207940,39,4,1,231331917684,0,2,37,1168513404,7,4454664336291,45,4,1,231331917684,-1380980425680,2,37,1168513404,13,4454664336291,47,5,1,231039789333] ++ ([0,3,45,1460641755,39,1460641755,15,4454956464642,55,5,1,231039789333,0,2,39,1460641755,23,1460641755,63,6,1,230747660982,0,3,55,1752770106,47,1752770106,31,1752770106,95,6,1,230747660982,0,1,31,3533598794569,127,7,1,230455532631,0,2,95,2044898457,63,2044898457] ++ [223,7,1,292128351,0,1,95,1613188728417,255,8,1,0,0,2,223,2337026808,127,1843644261048])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,223,255],22,255,-5273549115474,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,232500431088,-1380980425680,1851823854876,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,223,255]⟩] [⟨1,232208302737,-1380980425680,1851531726525,[(0, 292128351)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,232208302737,0,1851531726525,[(0, 292128351)],[2,3,7,11,15,23,31,39,47,55,63,95,127,223,255]⟩] (HAppend.hAppend [⟨3,231916174386,0,1850947469823,[(2, 584256702),(1, 584256702)],[3,7,11,15,23,31,39,47,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,231916174386,-1380980425680,1850947469823,[(1, 1785079005073)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,231624046035,0,1850071084770,[(5, 876385053),(3, 876385053)],[7,15,23,31,39,47,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,231916174386,-1380980425680,1850947469823,[(1, 584256702)],[9,11,13,15,31,45,47,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,231624046035,0,1850071084770,[(9, 876385053),(3, 876385053)],[11,15,31,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,231624046035,-1380980425680,1850071084770,[(9, 1785371133424),(5, 876385053)],[13,15,31,45,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,231331917684,0,1848902571366,[(13, 1168513404),(11, 1168513404),(7, 1168513404)],[15,31,47,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,231331917684,0,1848902571366,[(7, 1168513404)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,231039789333,0,1847441929611,[(23, 1460641755),(15, 1460641755)],[31,63,95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,231624046035,-1380980425680,1850071084770,[(5, 4454372207940)],[37,39,45,47,55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,231331917684,0,1848902571366,[(37, 1168513404),(7, 4454664336291)],[39,47,55,63,127,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,231331917684,-1380980425680,1848902571366,[(37, 1168513404),(13, 4454664336291)],[45,47,63,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,231039789333,0,1847441929611,[(45, 1460641755),(39, 1460641755),(15, 4454956464642)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,231039789333,0,1847441929611,[(39, 1460641755),(23, 1460641755)],[55,63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,230747660982,0,1845689159505,[(55, 1752770106),(47, 1752770106),(31, 1752770106)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,230747660982,0,1615525755225,[(31, 3533598794569)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,230455532631,0,1843644261048,[(95, 2044898457),(63, 2044898457)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨20,292128351,0,2337026808,[(95, 1613188728417)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 2337026808),(127, 1843644261048)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,223]⟩
def initial : Sparse.Cells := [(21, 55, 12633725605602),(20, 11, 5791802654031),(19, 44, -74304131829429),(18, 11, -11953273358556),(17, 33, -62440834002981),(16, 7, -13716702794802),(15, 15, 2040887477138),(14, 3, -1240853059158),(13, 4, 300461460434),(12, 1, -414786199790),(11, 11, -50822860098815),(10, 3, -14027388747521),(9, 8, -36811538410599),(8, 2, -9736564045354),(7, 3, -15815389036104),(6, 1, -6653653156101),(5, 3, -14030894287733),(4, 1, -4869158407730),(3, 2, -10545345460842),(2, 1, -5273256987123),(1, 1, -6654237412803),(0, 1, -6654529541154)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_2 : List Nat := [169]
def batchB000 : List Choice := [⟨2,186,(HAppend.hAppend [] hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨3,81,[64]⟩]
def batchB002 : List Choice := [⟨5,60,[]⟩,⟨7,31,[]⟩]
def batchB004 : List Choice := [⟨9,46,[]⟩,⟨11,19,[]⟩,⟨13,12,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨23,19,[1]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB008)))⟩
end NOTTKernel.R05565

namespace NOTTKernel.R05565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05565

namespace NOTTKernel.R05565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05565

namespace NOTTKernel.R05565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05565

namespace NOTTKernel.R05565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 15, 14689055938081922175984782202855462094194437235973721397886737853634553062905511886608267481934189349212454160772503277863640629330321393817019626630464754423053557495055195248175531886189697666539300026041123494230162742359570338096498240477519861433529706375780037451710691645149347358666889145197656442964842677353275090831919423827505211911735356961489057644932527898441713726319405187398167489375112432720425329339136574031430738104770565548202100862119220490955561004683009654298049981892149269)] 11 81813550465121074656927472544651266)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 14, 104810706961230201537062871550526116812526136594237979649822887915012170330251573307090486822779304990015565547307381790512326631257084108867472151915334343784477571040247708509675854352105502332926091236584389500414432547049812639863216069883210350455361309159613323724283997270786134053360267454661628406219961449944040891758468227530515007012728231102255765932345525261434232520475423246855501519140045807801987793021113201747128612732854353847694216587409649750299803669)] 10 39948022688047399734827867453443),(Sparse.frame 127 [(1125899906842624, 15, 14689055938081922175984782202855462094194437235973721397886737853634553062905511886608267481934189349212454160772503277863640629330321393817019626630464754423053557495055195248175531886189697666539300026041123494230162742359570338096498240477519861433529706375780037451710691645149347358666889145197656442964842677353275090831919423827505211911735356961489057644932527898441713726319405187398167489375112432720425329339136574031430738104770565548202100862119220490955561004683009654298049981892149269)] 9 19505870453148144401771419655)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 186 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 [] 90 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05565

namespace NOTTKernel.R05565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R05565

namespace NOTTKernel.R05565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05565

namespace NOTTKernel.R05565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05565

namespace NOTTKernel.R05565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05565

namespace NOTTKernel.R05565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05565

namespace NOTTKernel.R05565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB008)))
end NOTTKernel.R05565

namespace NOTTKernel.R05565
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,31,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05565
