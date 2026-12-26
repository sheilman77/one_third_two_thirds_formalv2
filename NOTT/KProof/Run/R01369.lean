import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,7,47],5)
def packet : Insertion.Rows.Replay.Packet := ⟨6126120000000000,61284301728736806720,[1,1,1,2,1,3,1,3,2,8,3,11,3,11,6,28,3,11,6,28,6,28,18,102,11,39,39,180],[[801715550652764748000000,0,3,4],[3072262100660340588000000,0,4,5],[20285809094264313600000000,1,7],[2049573029353461612000000,23],[28877160921008400000000,1,0],[28877160921008400000000,1,1],[28877160921008400000000,1,2],[28877160921008400000000,1,3],[28877160921008400000000,1,4],[28877160921008400000000,1,5],[28877160921008400000000,1,6],[1,33,11,0,61487190880603848360000000000],[1,34,11,1,20495730293534616120000000000],[1,33,13,1,81982921174138464480000000000],[1,34,13,0,40991460587069232240000000000],[1,33,15,1,20495730293534616120000000000],[1,34,15,0,2561966286691827015000000000],[1,33,31,1,20495730293534616120000000000],[1,34,31,0,1863248208503146920000000000],[1,33,47,1,20495730293534616120000000000],[1,34,47,0,1863248208503146920000000000],[1,33,63,1,40991460587069232240000000000],[1,34,63,0,1463980735252472580000000000],[1,33,79,1,20495730293534616120000000000],[1,34,79,0,1863248208503146920000000000],[1,33,95,1,40991460587069232240000000000],[1,34,95,0,1463980735252472580000000000],[1,33,111,1,40991460587069232240000000000],[1,34,111,0,1463980735252472580000000000],[1,33,127,1,122974381761207696720000000000],[1,34,127,0,1205631193737330360000000000],[1,33,175,1,20495730293534616120000000000],[1,34,175,0,1863248208503146920000000000],[1,33,191,1,61487190880603848360000000000],[1,34,191,0,1576594637964201240000000000],[1,33,239,1,61487190880603848360000000000],[1,34,239,0,1576594637964201240000000000],[1,33,255,1,245948763522415393440000000000],[1,34,255,0,1366382019568974408000000000]]⟩
def wire : List Int := (([8,5,-5231022769232,28,0,0,0,334435976127,0,0,1,1,0,333964598470,0,1,0,471377657,2,1,0,333964598470,0,1,0,471377657,3,2,0,333493220813,0,2,2,942755314,1,942755314,5,2,1,333493220813,0,1,1,942755314,7,3,1,333021843156] ++ ([0,2,5,1414132971,3,1414132971,9,2,1,333493220813,0,1,1,942755314,11,3,1,333021843156,-3345629908251,2,9,1414132971,3,1414132971,13,3,1,333021843156,6691259816502,2,9,1414132971,5,1414132971,15,4,1,332550465499,418203738531,3,13,1885510628,11,1885510628,7,1885510628,23,4] ++ [1,332550465499,0,1,7,1310569556407,31,5,1,332079087842,304148173477,2,23,2356888285,15,2356888285,39,4,1,332550465499,0,1,7,5016906601727,47,5,1,332079087842,304148173477,2,39,2356888285,15,5017377979384,55,5,1,332079087842,0,2,39,1311040934064,23,2356888285,63,6,1,331607710185])) ++ ([238973564875,3,55,2828265942,47,2828265942,31,2828265942,71,4,1,332550465499,0,1,7,1885510628,79,5,1,332079087842,304148173477,2,71,2356888285,15,2356888285,87,5,1,332079087842,0,2,71,1311040934064,23,2356888285,95,6,1,331607710185,238973564875,3,87,2828265942,79,2828265942,31,2828265942] ++ ([103,5,1,332079087842,0,2,71,5017377979384,39,2356888285,111,6,1,331607710185,238973564875,3,103,2828265942,79,5017849357041,47,2828265942,119,6,1,331607710185,0,3,103,1311512311721,87,2828265942,55,2828265942,127,7,1,331136332528,196801759308,4,119,3299643599,111,3299643599,95,3299643599,63,3299643599] ++ [175,6,1,942755314,304148173477,1,47,1986817995168,191,7,1,471377657,257356146788,2,175,3299643599,63,2317954327696,239,7,1,471377657,257356146788,2,175,3299643599,111,2317954327696,255,8,1,0,223041993883,3,239,3771021256,191,3771021256,127,2649090660224])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255],28,255,-5231022769232,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,334435976127,0,2331624279749,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (HAppend.hAppend [⟨1,333964598470,0,2331152902092,[(0, 471377657)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] [⟨2,333964598470,0,2331152902092,[(0, 471377657)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩])) (HAppend.hAppend [⟨3,333493220813,0,2330210146778,[(2, 942755314),(1, 942755314)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,333493220813,0,2330210146778,[(1, 942755314)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,333021843156,0,2328796013807,[(5, 1414132971),(3, 1414132971)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,333493220813,0,2330210146778,[(1, 942755314)],[9,11,13,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,333021843156,-3345629908251,2328796013807,[(9, 1414132971),(3, 1414132971)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,333021843156,6691259816502,2328796013807,[(9, 1414132971),(5, 1414132971)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,332550465499,418203738531,2326910503179,[(13, 1885510628),(11, 1885510628),(7, 1885510628)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,332550465499,0,2326910503179,[(7, 1310569556407)],[23,31,55,63,87,95,119,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,332079087842,304148173477,2324553614894,[(23, 2356888285),(15, 2356888285)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,332550465499,0,1996245548308,[(7, 5016906601727)],[39,47,55,63,103,111,119,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,332079087842,304148173477,1993888660023,[(39, 2356888285),(15, 5017377979384)],[47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,332079087842,0,2324553614894,[(39, 1311040934064),(23, 2356888285)],[55,63,119,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,331607710185,238973564875,2321725348952,[(55, 2828265942),(47, 2828265942),(31, 2828265942)],[63,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,332550465499,0,2657575458050,[(7, 1885510628)],[71,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,332079087842,304148173477,2655218569765,[(71, 2356888285),(15, 2356888285)],[79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,332079087842,0,2655218569765,[(71, 1311040934064),(23, 2356888285)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,331607710185,238973564875,2652390303823,[(87, 2828265942),(79, 2828265942),(31, 2828265942)],[95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,332079087842,0,2324553614894,[(71, 5017377979384),(39, 2356888285)],[103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,331607710185,238973564875,2321725348952,[(103, 2828265942),(79, 5017849357041),(47, 2828265942)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,331607710185,0,2652390303823,[(103, 1311512311721),(87, 2828265942),(55, 2828265942)],[119,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,331136332528,196801759308,2649090660224,[(119, 3299643599),(111, 3299643599),(95, 3299643599),(63, 3299643599)],[127,255]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,942755314,304148173477,7070664855,[(47, 1986817995168)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,471377657,257356146788,3771021256,[(175, 3299643599),(63, 2317954327696)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨26,471377657,257356146788,3771021256,[(175, 3299643599),(111, 2317954327696)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,223041993883,0,[(239, 3771021256),(191, 3771021256),(127, 2649090660224)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239]⟩
def initial : Sparse.Cells := [(27, 180, 180327234718120),(26, 39, 88761786855191),(25, 39, 30329647991816),(24, 11, 22902386709037),(23, 102, -209265587129763),(22, 18, -25288726447917),(21, 28, 920382891092),(20, 6, -1253586079668),(19, 28, -127722051247669),(18, 6, -23491608351588),(17, 11, -54117843239900),(16, 3, -15678926977986),(15, 28, -57511755972283),(14, 6, -8446545078291),(13, 11, 1047388762189),(12, 3, -633863704689),(11, 11, -50191791102563),(10, 3, -11752874840649),(9, 8, -38464842033048),(8, 2, 2926130626424),(7, 3, -25721473234623),(6, 1, -5229608636261),(5, 3, -15684583509870),(4, 1, -5229608636261),(3, 2, -10459217272522),(2, 1, -5230551391575),(1, 1, -5230551391575),(0, 1, -5231022769232)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,49,[]⟩,⟨7,32,[20]⟩]
def batchB002 : List Choice := [⟨9,66,[58]⟩]
def batchB003 : List Choice := [⟨11,81,[1,2,23,24,43,44,45,66,67,68]⟩,⟨13,9,[]⟩]
def batchB005 : List Choice := [⟨15,12,[6]⟩,⟨23,18,[1,8,9]⟩,⟨31,9,[1,2]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,10,[]⟩,⟨79,4,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 batchB005))⟩
end NOTTKernel.R01369

namespace NOTTKernel.R01369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01369

namespace NOTTKernel.R01369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01369

namespace NOTTKernel.R01369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01369

namespace NOTTKernel.R01369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01369

namespace NOTTKernel.R01369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01369

namespace NOTTKernel.R01369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01369

namespace NOTTKernel.R01369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01369

namespace NOTTKernel.R01369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 passB005))
end NOTTKernel.R01369

namespace NOTTKernel.R01369
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,7,47],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01369
