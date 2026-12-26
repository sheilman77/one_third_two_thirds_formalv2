import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003585700425,[],[[234473408105500000,0,3,4],[301733116364800000,0,4,5],[420053384546000000,0,5,6],[10935022745950000,2,1,2],[2191486674720000000,1,7],[4482125530000000,1,0],[4482125530000000,1,1],[4482125530000000,1,2],[4482125530000000,1,3],[4482125530000000,1,4],[4482125530000000,1,5],[4482125530000000,1,6]]⟩
def wire : List Int := (([8,7,-5113728531556,23,0,0,0,222286155343,0,0,1,1,0,221837942790,0,1,0,448212553,2,1,0,3137487871,0,1,0,219148667472,3,2,1,2689275318,0,2,2,896425106,1,438297334944,5,2,1,440090185156,0,1,1,-436504484732,7,3,1,220941517684] ++ [0,2,5,657446002416,3,-654756727098,11,3,1,2241062765,0,1,3,1344637659,15,4,1,220493305131,0,2,11,-873008969464,7,1792850212,21,3,1,439641972603,0,1,5,2346078718714,23,4,1,220493305131,0,2,21,876594669888,7,2346526931267,31,5,1,220045092578,0,2]) ++ ([23,2241062765,15,2241062765,37,3,1,439641972603,0,1,5,3018675801307,39,4,1,220493305131,0,2,37,876594669888,7,3019124013860,47,5,1,220045092578,0,2,39,2241062765,15,3019572226413,53,4,1,439193760050,0,2,37,2346526931267,21,1792850212,55,5,1,220045092578,0,3] ++ ([53,1095743337360,39,2346975143820,23,2241062765,63,6,1,219596880025,0,3,55,2689275318,47,2689275318,31,2689275318,79,5,1,220045092578,0,1,15,4202774908225,95,6,1,219596880025,0,2,79,2689275318,31,4203223120778,111,6,1,219596880025,0,2,79,3020020438966,47,2689275318,127,7] ++ [1,219148667472,0,3,111,3137487871,95,3137487871,63,3137487871,223,7,1,448212553,0,1,95,1534040672304,255,8,1,0,0,2,223,3585700424,127,1753189339776])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,223,255],23,255,-5113728531556,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,222286155343,0,1109637926503,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,223,255]⟩] [⟨1,221837942790,0,1327890168869,[(0, 448212553)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,3137487871,0,890489259031,[(0, 219148667472)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,2689275318,0,889592833925,[(2, 896425106),(1, 438297334944)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,440090185156,0,2420496018358,[(1, -436504484732)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,220941517684,0,1763050015942,[(5, 657446002416),(3, -654756727098)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2241062765,0,888248196266,[(3, 1344637659)],[11,15,31,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,220493305131,0,1761257165730,[(11, -873008969464),(7, 1792850212)],[15,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,439641972603,0,2637851835618,[(5, 2346078718714)],[21,23,31,53,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,220493305131,0,1761257165730,[(21, 876594669888),(7, 2346526931267)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,220045092578,0,1759016102965,[(23, 2241062765),(15, 2241062765)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,439641972603,0,2637851835618,[(5, 3018675801307)],[37,39,47,53,55,63,111,127,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,220493305131,0,1761257165730,[(37, 876594669888),(7, 3019124013860)],[39,47,55,63,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,220045092578,0,1759016102965,[(39, 2241062765),(15, 3019572226413)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,439193760050,0,2854759440325,[(37, 2346526931267),(21, 1792850212)],[53,55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,220045092578,0,1759016102965,[(53, 1095743337360),(39, 2346975143820),(23, 2241062765)],[55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,219596880025,0,1756326827647,[(55, 2689275318),(47, 2689275318),(31, 2689275318)],[63,127,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,220045092578,0,1540315648046,[(15, 4202774908225)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,219596880025,0,1537626372728,[(79, 2689275318),(31, 4203223120778)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,219596880025,0,1756326827647,[(79, 3020020438966),(47, 2689275318)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,219148667472,0,1753189339776,[(111, 3137487871),(95, 3137487871),(63, 3137487871)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨21,448212553,0,3585700424,[(95, 1534040672304)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(223, 3585700424),(127, 1753189339776)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(22, 70, 26330963329998),(21, 14, 15140748252848),(20, 56, -87038587756242),(19, 14, -11276925801696),(18, 14, -6335821159408),(17, 5, -6063260673438),(16, 28, -69601540115914),(15, 10, -11223854074306),(14, 2, -3386495305970),(13, 9, -20337970800950),(12, 4, -8367660969512),(11, 1, -2531109002428),(10, 9, -38115014949562),(9, 4, -11058049299884),(8, 1, -3203706085021),(7, 5, -27077135214563),(6, 2, -9565977147719),(5, 3, -15770518678552),(4, 1, -5549784803735),(3, 2, -9568666423037),(2, 1, -4894579864084),(1, 1, -5113280319003),(0, 1, -5113728531556)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,133,[]⟩]
def batchB001 : List Choice := [⟨5,42,[]⟩,⟨7,36,[]⟩]
def batchB003 : List Choice := [⟨11,35,[]⟩,⟨15,14,[]⟩,⟨21,8,[]⟩,⟨23,10,[]⟩,⟨31,6,[]⟩,⟨37,3,[]⟩,⟨39,2,[]⟩,⟨47,2,[]⟩,⟨53,3,[]⟩,⟨55,2,[]⟩]
def batchB013 : List Choice := [⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB013))⟩
end NOTTKernel.R08310

namespace NOTTKernel.R08310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08310

namespace NOTTKernel.R08310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08310

namespace NOTTKernel.R08310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08310

namespace NOTTKernel.R08310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 16, 72345203186314056942813785745309320541483723847701774180837515748506832832018396617532014618689561310795266871416273081226666542734185535472055505691081188088537481077490862395046045987520963824044939505577583761250169992869902425584973325916973058174096405521342342395238203343751878489887652180453386192879243141413599585205387419235491559479473786414800343094375215177855030483926071149320539582589568459615733341524453451809599317897103969346443754245659571188351328238571597665533927534319546815568560476381556467614655667007510)] 10 39948022688047399734827867453443)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 11, 87519257383195762128910849093208300306453957287077504494656981989025043488581712090360712943271519041995916804162434309581057873502150722543909417613448227752626736280011381770843691394373441552999296583641354076564301777684166314498769502779505394029761644292810548212139569146672898542313261261290965399803366310600029169687930978427457558)] 4 541363075087),(Sparse.frame 126 [(2251799813685248, 11, 1205865411863235849585204263081980827890312654984732088734649230719718309842622019348537972039524896923049628743263397419052311357622546808151738154687503094484215842353984729342384671960791702998998844981948979256157669881523422393488122580504199124518190566612978640164395390059377854107548035335588834778797783599239559625346479421280467258589213727435734247977144342)] 4 541363075087),(Sparse.frame 127 [(1125899906842624, 16, 72345203186314056942813785745309320541483723847701774180837515748506832832018396617532014618689561310795266871416273081226666542734185535472055505691081188088537481077490862395046045987520963824044939505577583761250169992869902425584973325916973058174096405521342342395238203343751878489887652180453386192879243141413599585205387419235491559479473786414800343094375215177855030483926071149320539582589568459615733341524453451809599317897103969346443754245659571188351328238571597665533927534319546815568560476381556467614655667007510)] 7 4650561917578731632655)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 133 :=
  Sparse.segment view sB000P00000_1 96 [] [] 37 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08310

namespace NOTTKernel.R08310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R08310

namespace NOTTKernel.R08310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08310

namespace NOTTKernel.R08310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08310

namespace NOTTKernel.R08310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08310

namespace NOTTKernel.R08310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB013))
end NOTTKernel.R08310

namespace NOTTKernel.R08310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08310
