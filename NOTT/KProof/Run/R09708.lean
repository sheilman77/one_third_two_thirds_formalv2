import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,7,5,15,79],7)
def packet : Insertion.Rows.Replay.Packet := ⟨349188840000000000,3493213851203147471400,[1,1,1,2,1,3,2,5,3,8,1,4,9,7,24,5,13,14,51,5,18,19,88],[[80823989774495455488000000,0,3,4],[109459442368457901720000000,0,4,5],[140403792032452860912000000,0,5,6],[3889600473588681852000000,15],[684938254389763374000000000,1,7],[1656814003497853200000000,1,0],[1656814003497853200000000,1,1],[1656814003497853200000000,1,2],[1656814003497853200000000,1,3],[1656814003497853200000000,1,4],[1656814003497853200000000,1,5],[1656814003497853200000000,1,6],[1,33,5,0,116688014207660455560000000000],[1,34,5,1,116688014207660455560000000000],[1,33,7,0,116688014207660455560000000000],[1,34,7,1,38896004735886818520000000000],[1,33,15,0,116688014207660455560000000000],[1,34,15,1,23337602841532091112000000000],[1,33,23,0,116688014207660455560000000000],[1,34,23,1,38896004735886818520000000000],[1,33,31,0,233376028415320911120000000000],[1,34,31,1,29172003551915113890000000000],[1,33,37,0,116688014207660455560000000000],[1,34,37,1,116688014207660455560000000000],[1,33,39,0,233376028415320911120000000000],[1,34,39,1,58344007103830227780000000000],[1,33,47,0,350064042622981366680000000000],[1,34,47,1,38896004735886818520000000000],[1,33,55,0,350064042622981366680000000000],[1,34,55,1,50009148946140195240000000000],[1,33,63,0,933504113661283644480000000000],[1,34,63,1,38896004735886818520000000000],[1,33,79,0,116688014207660455560000000000],[1,34,79,1,23337602841532091112000000000],[1,33,95,0,350064042622981366680000000000],[1,34,95,1,26928003278690874360000000000],[1,33,111,0,466752056830641822240000000000],[1,34,111,1,33339432630760130160000000000],[1,33,127,0,1750320213114906833400000000000],[1,34,127,1,34320004178723663400000000000],[1,33,207,0,116688014207660455560000000000],[1,34,207,1,23337602841532091112000000000],[1,33,223,0,466752056830641822240000000000],[1,34,223,1,25930669823924545680000000000],[1,33,239,0,583440071038302277800000000000],[1,34,239,1,30707372159910646200000000000],[1,33,255,0,2800512340983850933440000000000],[1,34,255,1,31824003874816487880000000000]]⟩
def wire : List Int := (([8,7,-4902823954200,23,0,0,0,199472569746,0,0,1,1,0,198998094673,0,1,0,474475073,2,1,0,198998094673,0,1,0,474475073,3,2,1,198523619600,0,2,2,948950146,1,948950146,5,2,1,198523619600,-334168795909,1,1,948950146,7,3,1,198049144527] ++ [-111389598637,2,5,1423425219,3,1423425219,11,3,1,198049144527,0,1,3,1423425219,15,4,1,197574669454,-66833759182,2,11,1897900292,7,1897900292,23,4,1,197574669454,-111389598637,1,7,2316519117124,31,5,1,197100194381,-83542198978,2,23,2372375365,15,2372375365,37,3,1,198049144527,-334168795909,1]) ++ ([5,3136100993049,39,4,1,197574669454,-167084397955,2,37,1897900292,7,3136575468122,47,5,1,197100194381,-111389598637,2,39,2372375365,15,3137049943195,55,5,1,197100194381,-143215198247,2,39,2316993592197,23,2372375365,63,6,1,196625719308,-111389598637,3,55,2846850438,47,2846850438,31,2846850438,79,5,1,197100194381] ++ ([-66833759182,1,15,4023228025633,95,6,1,196625719308,-77115875979,2,79,2846850438,31,4023702500706,111,6,1,196625719308,-95476798832,2,79,3137524418268,47,2846850438,127,7,1,196151244235,-98284939974,3,111,3321325511,95,3321325511,63,3321325511,207,6,1,948950146,-66833759182,1,79,1176907465410,223,7,1,474475073] ++ [-74259732425,2,207,3321325511,95,1373058709645,239,7,1,474475073,-87939156819,2,207,3137998893341,111,1373058709645,255,8,1,0,-91136944339,3,239,3795800584,223,3795800584,127,1569209953880])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,37,39,47,55,63,79,95,111,127,207,223,239,255],23,255,-4902823954200,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,199472569746,0,1582495255924,[],[0,1,2,3,5,7,11,15,23,31,37,39,47,55,63,79,95,111,127,207,223,239,255]⟩] [⟨1,198998094673,0,1582020780851,[(0, 474475073)],[1,3,5,7,11,15,23,31,37,39,47,55,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,198998094673,0,1582020780851,[(0, 474475073)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,198523619600,0,1581071830705,[(2, 948950146),(1, 948950146)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,198523619600,-334168795909,1581071830705,[(1, 948950146)],[5,7,15,23,31,37,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,198049144527,-111389598637,1579648405486,[(5, 1423425219),(3, 1423425219)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,198049144527,0,1579648405486,[(3, 1423425219)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,197574669454,-66833759182,1577750505194,[(11, 1897900292),(7, 1897900292)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,197574669454,-111389598637,1577750505194,[(7, 2316519117124)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,197100194381,-83542198978,1575378129829,[(23, 2372375365),(15, 2372375365)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,198049144527,-334168795909,1383971636324,[(5, 3136100993049)],[37,39,47,55,63,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,197574669454,-167084397955,1382073736032,[(37, 1897900292),(7, 3136575468122)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,197100194381,-111389598637,1379701360667,[(39, 2372375365),(15, 3137049943195)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,197100194381,-143215198247,1575378129829,[(39, 2316993592197),(23, 2372375365)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,196625719308,-111389598637,1572531279391,[(55, 2846850438),(47, 2846850438),(31, 2846850438)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,197100194381,-66833759182,1184024591505,[(15, 4023228025633)],[79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,196625719308,-77115875979,1376854510229,[(79, 2846850438),(31, 4023702500706)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,196625719308,-95476798832,1376854510229,[(79, 3137524418268),(47, 2846850438)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,196151244235,-98284939974,1569209953880,[(111, 3321325511),(95, 3321325511),(63, 3321325511)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨19,948950146,-66833759182,7117126095,[(79, 1176907465410)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,474475073,-74259732425,3795800584,[(207, 3321325511),(95, 1373058709645)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,474475073,-87939156819,3795800584,[(207, 3137998893341),(111, 1373058709645)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,-91136944339,0,[(239, 3795800584),(223, 3795800584),(127, 1569209953880)],[255]⟩]))))))).toArray,[3,5,7,11,15,23,31,37,39,47,55,63,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(22, 88, 56782682801086),(21, 19, 30241978373661),(20, 18, 13647783501464),(19, 5, 1176112641955),(18, 51, -67277231343580),(17, 14, -5846950670026),(16, 13, -5394698993418),(15, 5, -4708424685095),(14, 24, -56204969281186),(13, 7, -6531395395320),(12, 9, -16851769730208),(11, 4, -7721944134380),(10, 1, -2099468331841),(9, 8, -32890128566168),(8, 3, -8084542755825),(7, 5, -24824564813260),(6, 2, -9799954207524),(5, 3, -15034100107197),(4, 1, -5235569324890),(3, 2, -9802801057962),(2, 1, -4902349479127),(1, 1, -4902349479127),(0, 1, -4902823954200)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,91,[]⟩]
def batchB001 : List Choice := [⟨5,65,[]⟩]
def batchB002 : List Choice := [⟨7,38,[]⟩,⟨11,31,[]⟩,⟨15,14,[]⟩]
def batchB005 : List Choice := [⟨23,10,[]⟩,⟨31,6,[]⟩,⟨37,3,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R09708

namespace NOTTKernel.R09708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09708

namespace NOTTKernel.R09708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09708

namespace NOTTKernel.R09708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09708

namespace NOTTKernel.R09708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09708

namespace NOTTKernel.R09708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09708

namespace NOTTKernel.R09708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09708

namespace NOTTKernel.R09708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09708

namespace NOTTKernel.R09708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R09708

namespace NOTTKernel.R09708
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,7,5,15,79],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09708
