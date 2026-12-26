import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,15,23,183],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005629703382,[],[[343046110537700000,0,5,6],[418436601712100000,0,6,7],[11925864387510000,7,4,5],[7226294406690000000,1,8],[470582520680000000000,5,5,8],[6255225980000000,1,0],[6255225980000000,1,1],[6255225980000000,1,2],[6255225980000000,1,3],[6255225980000000,1,4],[6255225980000000,1,5],[6255225980000000,1,6],[6255225980000000,1,7]]⟩
def wire : List Int := (([9,2,-9659523153439,32,0,0,0,727633621452,0,0,1,1,0,727008098854,0,1,0,625522598,2,1,1,1494007978886,0,1,0,-766374357434,3,2,1,1493382456288,0,2,2,1251045196,1,-1532748714868,5,2,1,726382576256,0,1,1,1251045196,7,3,1,1492756933690] ++ ([0,2,5,-2299123072302,3,1876567794,9,2,1,726382576256,0,1,1,1251045196,11,3,1,1492756933690,0,2,9,-2299123072302,3,1876567794,13,3,1,725757053658,0,2,9,1876567794,5,1876567794,15,4,1,1492131411092,0,3,13,-3065497429736,11,2502090392,7,2502090392,23,4] ++ [1,3127612990,0,1,7,5958517282800,31,5,1,2502090392,0,2,23,3127612990,15,7448146603500,34,2,1,1744803853679,0,1,2,-501591749586,35,3,1,1744178331081,0,2,34,1876567794,3,-752387624379,39,4,1,1743552808483,0,2,35,2502090392,7,-1003183499172,43,4,1,1743552808483])) ++ (([0,2,35,2502090392,11,-1003183499172,47,5,1,1742927285885,0,3,43,3127612990,39,3127612990,15,-1253979373965,55,5,1,253923487783,0,2,39,7448146603500,23,-1253979373965,63,6,1,253297965185,0,3,55,3753135588,47,8937775924200,31,-1504775248758,79,5,1,1491505888494,0,1,15,3433588718367] ++ [95,6,1,1876567794,0,2,79,8937775924200,31,3434214240965,111,6,1,1742301763287,0,2,79,-1504775248758,47,3753135588,127,7,1,252672442587,0,3,111,10427405244900,95,-1755571123551,63,4378658186,151,5,1,2502090392,0,1,23,4187493630111,159,6,1,1876567794,0,2,151,3753135588]) ++ ([31,4188119152709,183,6,1,253297965185,0,2,151,-1504775248758,55,4188119152709,191,7,1,252672442587,0,3,183,4378658186,159,-1755571123551,63,4188744675307,223,7,1,1251045196,0,2,159,3434839763563,95,4378658186,255,8,1,252046919989,0,3,223,-2006366998344,191,5004180784,127,5004180784,439,7] ++ [1,1251045196,0,1,183,1764328439923,447,8,1,625522598,0,2,439,5004180784,191,2016375359912,511,9,1,0,0,2,447,5629703382,255,2268422279901])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,151,159,183,191,223,255,439,447,511],32,511,-9659523153439,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,727633621452,0,4437428261395,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,151,159,183,191,223,255,439,447,511]⟩] (HAppend.hAppend [⟨1,727008098854,0,4436802738797,[(0, 625522598)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,151,159,183,191,223,255,439,447,511]⟩] [⟨2,1494007978886,0,6737802378893,[(0, -766374357434)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,151,159,183,191,223,255,439,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1493382456288,0,6736551333697,[(2, 1251045196),(1, -1532748714868)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,151,159,183,191,223,255,439,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,726382576256,0,4435551693601,[(1, 1251045196)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,439,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,1492756933690,0,6734674765903,[(5, -2299123072302),(3, 1876567794)],[7,15,23,31,39,47,55,63,79,95,111,127,151,159,183,191,223,255,439,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,726382576256,0,5157555611671,[(1, 1251045196)],[9,11,13,15,31,43,47,63,79,95,111,127,159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1492756933690,0,8223678564005,[(9, -2299123072302),(3, 1876567794)],[11,15,31,43,47,63,79,95,111,127,159,191,223,255,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,725757053658,0,5155679043877,[(9, 1876567794),(5, 1876567794)],[13,15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1492131411092,0,8221176473613,[(13, -3065497429736),(11, 2502090392),(7, 2502090392)],[15,31,47,63,79,95,111,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,3127612990,0,776157483103,[(7, 5958517282800)],[23,31,55,63,95,127,151,159,183,191,223,255,439,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,2502090392,0,773029870113,[(23, 3127612990),(15, 7448146603500)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,1744803853679,0,9734083516145,[(2, -501591749586)],[34,35,39,43,47,55,63,111,127,183,191,255,439,447,511]⟩] [⟨13,1744178331081,0,9732206948351,[(34, 1876567794),(3, -752387624379)],[35,39,43,47,55,63,111,127,183,191,255,439,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,1743552808483,0,9729704857959,[(35, 2502090392),(7, -1003183499172)],[39,47,55,63,111,127,183,191,255,439,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,1743552808483,0,11218708656061,[(35, 2502090392),(11, -1003183499172)],[43,47,63,111,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,1742927285885,0,11215581043071,[(43, 3127612990),(39, 3127612990),(15, -1253979373965)],[47,63,111,127,191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,253923487783,0,2281558254459,[(39, 7448146603500),(23, -1253979373965)],[55,63,127,183,191,255,439,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,253297965185,0,2277805118871,[(55, 3753135588),(47, 8937775924200),(31, -1504775248758)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,1491505888494,0,9204209863943,[(15, 3433588718367)],[79,95,111,127,223,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1876567794,0,266433939743,[(79, 8937775924200),(31, 3434214240965)],[95,127,223,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨21,1742301763287,0,12700831705585,[(79, -1504775248758),(47, 3753135588)],[111,127,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,252672442587,0,2273426460685,[(111, 10427405244900),(95, -1755571123551),(63, 4378658186)],[127,255,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨23,2502090392,0,270187075331,[(23, 4187493630111)],[151,159,183,191,223,255,439,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,1876567794,0,266433939743,[(151, 3753135588),(31, 4188119152709)],[159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨25,253297965185,0,1774962324089,[(151, -1504775248758),(55, 4188119152709)],[183,191,255,439,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,252672442587,0,2022005063294,[(183, 4378658186),(159, -1755571123551),(63, 4188744675307)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨27,1251045196,0,262055281557,[(159, 3434839763563),(95, 4378658186)],[223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,252046919989,0,2268422279901,[(223, -2006366998344),(191, 5004180784),(127, 5004180784)],[255,511]⟩]) (HAppend.hAppend (List.replicate 183 (default : Site)) [⟨29,1251045196,0,10633884166,[(183, 1764328439923)],[439,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,625522598,0,5629703382,[(439, 5004180784),(191, 2016375359912)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨31,0,0,0,[(447, 5629703382),(255, 2268422279901)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,151,159,183,191,223,255,439,447]⟩
def initial : Sparse.Cells := [(31, 264, 184424613072579),(30, 78, 85336353052453),(29, 12, 5834561013037),(28, 186, -323277400905256),(27, 33, 37970691780432),(26, 66, -53639031884184),(25, 12, -15337380266039),(24, 14, -5716049347136),(23, 3, -3131276595012),(22, 87, -242164589516104),(21, 28, -320857083833620),(20, 19, -4484210067848),(19, 8, -65097431273376),(18, 40, -175609937451807),(17, 9, -45384850299134),(16, 20, -243796513281940),(15, 6, -70618034312894),(14, 6, -70618034312894),(13, 3, -34046680752809),(12, 1, -10927489260459),(11, 11, -48665342838687),(10, 3, -15693757485345),(9, 8, -92566141020312),(8, 2, -19311540035702),(7, 3, -33569309333745),(6, 1, -9657646585645),(5, 3, -33569309333745),(4, 1, -9657646585645),(3, 2, -21616292811386),(2, 1, -10425897510873),(1, 1, -9658897630841),(0, 1, -9659523153439)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,67,[]⟩]
def batchB001 : List Choice := [⟨3,66,[]⟩]
def batchB002 : List Choice := [⟨5,90,[]⟩]
def batchB003 : List Choice := [⟨7,62,[]⟩,⟨9,27,[]⟩]
def batchB005 : List Choice := [⟨11,13,[]⟩,⟨13,18,[]⟩,⟨15,12,[]⟩]
def batchB008 : List Choice := [⟨23,74,[]⟩,⟨31,19,[]⟩]
def batchB010 : List Choice := [⟨34,7,[]⟩,⟨35,6,[]⟩,⟨39,7,[]⟩,⟨43,3,[]⟩,⟨47,2,[]⟩,⟨55,8,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,1,[]⟩,⟨151,4,[]⟩,⟨159,1,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨439,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB005) (HAppend.hAppend batchB008 batchB010)))⟩
end NOTTKernel.R03766

namespace NOTTKernel.R03766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03766

namespace NOTTKernel.R03766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03766

namespace NOTTKernel.R03766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03766

namespace NOTTKernel.R03766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03766

namespace NOTTKernel.R03766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03766

namespace NOTTKernel.R03766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03766

namespace NOTTKernel.R03766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03766

namespace NOTTKernel.R03766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03766

namespace NOTTKernel.R03766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03766

namespace NOTTKernel.R03766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03766

namespace NOTTKernel.R03766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB005) (Sparse.both passB008 passB010)))
end NOTTKernel.R03766

namespace NOTTKernel.R03766
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,15,23,183],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03766
