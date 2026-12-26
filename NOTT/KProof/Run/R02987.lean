import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,31,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000599661736,[],[[157727012984100000,0,1,2],[372577443263700000,0,2,3],[448715912507900000,0,3,4],[1671217127980000000,1,6],[428245150790000000,1,7],[749577170000000,1,0],[749577170000000,1,1],[749577170000000,1,2],[749577170000000,1,3],[749577170000000,1,4],[749577170000000,1,5]]⟩
def wire : List Int := (([8,2,-5067151727697,22,0,0,0,210395974179,0,0,1,1,0,210321016462,0,1,0,74957717,2,1,1,210321016462,0,1,0,74957717,3,2,1,210246058745,0,2,2,149915434,1,149915434,5,2,1,210246058745,0,1,1,1577420045275,7,3,1,210171101028] ++ [0,2,5,224873151,3,224873151,9,2,1,210246058745,0,1,1,3725924348071,11,3,1,210171101028,0,2,9,224873151,3,3725999305788,13,3,1,210171101028,0,2,9,1577495002992,5,224873151,15,4,1,210096143311,0,3,13,299830868,11,299830868,7,299830868,19,3]) ++ ([1,210171101028,0,1,3,4487383998230,23,4,1,210096143311,0,2,19,299830868,7,4487458955947,27,4,1,210096143311,0,2,19,3726074263505,11,299830868,31,5,1,210021185594,0,3,27,374788585,23,374788585,15,374788585,39,4,1,210096143311,0,1,7,299830868,47,5] ++ ([1,210021185594,0,2,39,374788585,15,374788585,55,5,1,210021185594,0,2,39,4487533913664,23,374788585,63,6,1,209946227877,0,3,55,449746302,47,449746302,31,449746302,95,6,1,42899472796,0,1,31,1002730276788,127,7,1,42824515079,0,2,95,524704019,63,1169851989586] ++ [191,7,1,167121712798,0,1,63,299771605553,255,8,1,0,0,2,191,1336973702384,127,342596120632])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,95,127,191,255],22,255,-5067151727697,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,210395974179,0,1346975467194,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,95,127,191,255]⟩] [⟨1,210321016462,0,1346900509477,[(0, 74957717)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,95,127,191,255]⟩]) (HAppend.hAppend [⟨2,210321016462,0,1346900509477,[(0, 74957717)],[2,3,7,11,15,19,23,27,31,39,47,55,63,95,127,191,255]⟩] (HAppend.hAppend [⟨3,210246058745,0,1346750594043,[(2, 149915434),(1, 149915434)],[3,7,11,15,19,23,27,31,39,47,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,210246058745,0,1346750594043,[(1, 1577420045275)],[5,7,13,15,23,31,39,47,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,210171101028,0,1346525720892,[(5, 224873151),(3, 224873151)],[7,15,23,31,39,47,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,210246058745,0,1346750594043,[(1, 3725924348071)],[9,11,13,15,27,31,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,210171101028,0,1346525720892,[(9, 224873151),(3, 3725999305788)],[11,15,27,31,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,210171101028,0,1346525720892,[(9, 1577495002992),(5, 224873151)],[13,15,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,210096143311,0,1346225890024,[(13, 299830868),(11, 299830868),(7, 299830868)],[15,31,47,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨10,210171101028,0,1346525720892,[(3, 4487383998230)],[19,23,27,31,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,210096143311,0,1346225890024,[(19, 299830868),(7, 4487458955947)],[23,31,55,63,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,210096143311,0,1346225890024,[(19, 3726074263505),(11, 299830868)],[27,31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,210021185594,0,1345851101439,[(27, 374788585),(23, 374788585),(15, 374788585)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,210096143311,0,1513272645105,[(7, 299830868)],[39,47,55,63,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,210021185594,0,1512897856520,[(39, 374788585),(15, 374788585)],[47,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,210021185594,0,1512897856520,[(39, 4487533913664),(23, 374788585)],[55,63,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,209946227877,0,1512448110218,[(55, 449746302),(47, 449746302),(31, 449746302)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,42899472796,0,343120824651,[(31, 1002730276788)],[95,127,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,42824515079,0,342596120632,[(95, 524704019),(63, 1169851989586)],[127,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,167121712798,0,1336973702384,[(63, 299771605553)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(191, 1336973702384),(127, 342596120632)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,95,127,191]⟩
def initial : Sparse.Cells := [(21, 92, 8985716111723),(20, 37, -44819666574343),(19, 55, -14505430936902),(18, 18, -1888183244122),(17, 37, -55911215979804),(16, 8, -1476405635222),(15, 11, -34514122731450),(14, 3, -13621936321740),(13, 18, -19937328226306),(12, 5, 2271179660708),(11, 5, -1318944997399),(10, 2, -1159085712632),(9, 8, -20896309084145),(8, 2, -3253089270471),(7, 3, -4022782646274),(6, 1, -1341152421909),(5, 3, -13622835814344),(4, 1, -3489656724705),(3, 2, -10133853709092),(2, 1, -5067076769980),(1, 1, -5067076769980),(0, 1, -5067151727697)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [95]
def batchB000 : List Choice := [⟨2,98,(HAppend.hAppend hB000P00000_1 [])⟩]
def batchB001 : List Choice := [⟨3,49,[]⟩]
def hB002P00000_1 : List Nat := [42,43,58,76,77]
def hB002P00000_2 : List Nat := [98]
def batchB002 : List Choice := [⟨5,103,(HAppend.hAppend hB002P00000_1 hB002P00000_2)⟩]
def batchB003 : List Choice := [⟨7,39,[17,34]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,14,[]⟩,⟨15,13,[9]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,9,[4]⟩]
def batchB013 : List Choice := [⟨47,10,[1,7]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB013)))⟩
end NOTTKernel.R02987

namespace NOTTKernel.R02987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02987

namespace NOTTKernel.R02987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02987

namespace NOTTKernel.R02987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02987

namespace NOTTKernel.R02987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 17, 11104229696939466296695421755739952572928444701586604680532753546879925328860330689313312605107455888529846533906446310304657709258386839248726356036369991926421609590265219420583047817621678420933384471899558928395787811141109632981193588279586797875873194335988883232694044661418169814305710330163111233528063163966865484666538024738312374907337471113806588720955668224647767097573349617709192838442049078070573993271436725937537114805536724490768066996676909107620465237934194523211843787452010002104181146265228671408235369179011696032053712197123538965)] 7 3469393272918444611586)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(1125899906842624, 5, 1759952323539486959510001501556802472964269477455782019452259830118167719802038655554766066458941066040720012731100597567510841505438997191888093773885466911214256149)] 2 129071)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 98 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 2 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02987

namespace NOTTKernel.R02987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R02987

namespace NOTTKernel.R02987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02987

namespace NOTTKernel.R02987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 14, 27423911340208752809275297080489671908921804080052312633233991112779087529233013560320668361502444987389314353488933943643123559298109514540118353997182278428667309857537783474927506565345237154520719948853784720516621557775651972238254791013283930796257836982009716456835285276164969695979165088331327378488171626880393342907503588841531523368683499741938946954120843141341872697256426998353383394634783577455297171207688436532710375863263050056427636801557)] 6 1694039684050597893)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(562949953421312, 7, 253491277445506756451821517096933734842449221276236163415080685958093252172555222233103536386815177441318465766598332386096157085697850289813975859852498347409107127797531159919981885505243115714390829342651476077555864124547093)] 1 47),(Sparse.frame 127 [(562949953421312, 14, 27423911340208752809275297080489671908921804080052312633233991112779087529233013560320668361502444987389314353488933943643123559298109514540118353997182278428667309857537783474927506565345237154520719948853784720516621557775651972238254791013283930796257836982009716456835285276164969695979165088331327378488171626880393342907503588841531523368683499741938946954120843141341872697256426998353383394634783577455297171207688436532710375863263050056427636801557)] 1 47)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 hB002P00000_1 sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 hB002P00000_2 [] 103 :=
  FilterStep.segment view sB002P00000_1 96 hB002P00000_2 [] 7 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02987

namespace NOTTKernel.R02987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R02987

namespace NOTTKernel.R02987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02987

namespace NOTTKernel.R02987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02987

namespace NOTTKernel.R02987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB013)))
end NOTTKernel.R02987

namespace NOTTKernel.R02987
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,31,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02987
