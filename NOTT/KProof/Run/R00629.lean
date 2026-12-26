import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,39],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005298367929,[],[[193683949625300000,0,2,3],[398344302185000000,0,3,4],[378522106200500000,0,4,5],[1481563837600000,4,4,5],[13984039075850000000,25,6,20,157],[7569097040000000,1,0],[7569097040000000,1,1],[7569097040000000,1,2],[7569097040000000,1,3],[7569097040000000,1,4],[7569097040000000,1,5],[7569097040000000,1,6]]⟩
def wire : List Int := (([7,4,-5456858139926,24,0,0,0,284979149443,0,0,1,1,1,284222239739,0,1,0,756909704,2,1,1,284222239739,0,1,0,756909704,3,2,1,284543908509,0,2,2,-643337540,1,-643337540,5,2,1,284543908509,0,1,1,-643337540,7,3,1,284865577279] ++ [0,2,5,-965006310,3,-965006310,9,2,1,283465330035,0,1,1,1938353315661,11,3,1,283786998805,0,2,9,-965006310,3,1939110225365,13,3,1,283786998805,0,2,9,-965006310,5,2270729112,15,4,1,284108667575,0,3,13,-1286675080,11,-1286675080,7,3027638816,19,3]) ++ ([1,267892781956,0,1,3,4033396401509,23,4,1,268214450726,0,2,19,-1286675080,7,4050047528062,27,4,1,267135872252,0,2,19,1939867135069,11,66604506212,31,5,1,267457541022,0,3,27,-1608343850,23,3784548520,15,83255632765,37,3,1,297524058708,0,1,5,3746280611408,39,4] ++ ([1,297845727478,0,2,37,-1286675080,7,3733300461209,45,4,1,296767149004,0,2,37,3027638816,13,3733300461209,47,5,1,297088817774,0,3,45,-1608343850,39,3784548520,15,3720320311010,55,5,1,281194600925,0,2,39,4066698654615,23,-64900750995,63,6,1,280437691221,0,3,55,4541458224] ++ [47,99906759318,31,-77880901194,103,5,1,17408036257,0,1,39,1402188456105,111,6,1,16651126553,0,2,103,4541458224,47,1682626147326,119,6,1,756909704,0,2,103,4083349781168,55,1682626147326,127,7,1,0,0,3,119,5298367928,111,116557885871,63,1963063838547])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,103,111,119,127],24,127,-5456858139926,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,284979149443,0,1969536196314,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,103,111,119,127]⟩] [⟨1,284222239739,0,1968779286610,[(0, 756909704)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,284222239739,0,1969857865084,[(0, 756909704)],[2,3,7,11,15,19,23,27,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend [⟨3,284543908509,0,1970501202624,[(2, -643337540),(1, -643337540)],[3,7,11,15,19,23,27,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,284543908509,0,1969422624150,[(1, -643337540)],[5,7,13,15,23,31,37,39,45,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,284865577279,0,1971466208934,[(5, -965006310),(3, -965006310)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,283465330035,0,1949214093405,[(1, 1938353315661)],[9,11,13,15,27,31,45,47,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,283786998805,0,1950179099715,[(9, -965006310),(3, 1939110225365)],[11,15,27,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,283786998805,0,1967151895038,[(9, -965006310),(5, 2270729112)],[13,15,31,45,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,284108667575,0,1968438570118,[(13, -1286675080),(11, -1286675080),(7, 3027638816)],[15,31,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,267892781956,0,1621737089179,[(3, 4033396401509)],[19,23,27,31,55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨11,268214450726,0,1623023764259,[(19, -1286675080),(7, 4050047528062)],[23,31,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,267135872252,0,1883574593503,[(19, 1939867135069),(11, 66604506212)],[27,31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,267457541022,0,1885182937353,[(27, -1608343850),(23, 3784548520),(15, 83255632765)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,297524058708,0,1522001125120,[(5, 3746280611408)],[37,39,45,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,297845727478,0,1523287800200,[(37, -1286675080),(7, 3733300461209)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,296767149004,0,1797575689347,[(37, 3027638816),(13, 3733300461209)],[45,47,63,111,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,297088817774,0,1799184033197,[(45, -1608343850),(39, 3784548520),(15, 3720320311010)],[47,63,111,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,281194600925,0,1687924515254,[(39, 4066698654615),(23, -64900750995)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,280437691221,0,1963063838547,[(55, 4541458224),(47, 99906759318),(31, -77880901194)],[63,127]⟩] (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨20,17408036257,0,121099344095,[(39, 1402188456105)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,16651126553,0,116557885871,[(103, 4541458224),(47, 1682626147326)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨22,756909704,0,5298367928,[(103, 4083349781168),(55, 1682626147326)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,0,0,0,[(119, 5298367928),(111, 116557885871),(63, 1963063838547)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,103,111,119]⟩
def initial : Sparse.Cells := [(23, 74, 58960385001806),(22, 13, 32185867377769),(21, 19, 7757561876775),(20, 4, -1276224145603),(19, 42, -65715204086325),(18, 9, 1985057072766),(17, 15, -16223772020408),(16, 3, -3214022154641),(15, 4, -6884977970023),(14, 1, -1710463956354),(13, 18, -51614107430977),(12, 5, -9321130149397),(11, 5, -7072255820696),(10, 2, -2846696332506),(9, 8, -35897647546354),(8, 2, -8973186759521),(7, 3, -10553981605665),(6, 1, -3517747914561),(5, 3, -16373128722216),(4, 1, -5456744567762),(3, 2, -10913489135524),(2, 1, -5456101230222),(1, 1, -5456101230222),(0, 1, -5456858139926)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,99,[]⟩]
def batchB001 : List Choice := [⟨2,41,[]⟩,⟨3,22,[]⟩,⟨5,30,[]⟩]
def batchB004 : List Choice := [⟨7,12,[]⟩,⟨9,26,[]⟩,⟨11,10,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨19,4,[]⟩,⟨23,2,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨37,3,[]⟩,⟨39,2,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,3,[1,2]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R00629

namespace NOTTKernel.R00629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00629

namespace NOTTKernel.R00629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00629

namespace NOTTKernel.R00629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00629

namespace NOTTKernel.R00629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 22, 11979204496186302040664085283025136365786836415737961623419591271483487581421746796959799294043399281113506389544723238241457519385157532477226585692118529778005384405929597100148755489696752058872013808436980769127121768681493592125393194745226943607502710442226003923800633100990906723829197623891580385462306891030746715002450700990898820442817960124942467548174014647116272293944155808697158731405272753166753803509780002171664243451290202963265684276045578560385530953295342784499933593766020169712049526951075712070589323071527871766411858693996461239260952790134624247715867590080250043237289803988995663500855822197340707548433001947015924182961487320704594576908868886380134369488363670451095693422017087326507654168486813719)] 12 82447198326324279713311236525094082561)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 22, 11979204496186302040664085283025136365786836415737961623419591271483487581421746796959799294043399281113506389544723238241457519385157532477226585692118529778005384405929597100148755489696752058872013808436980769127121768681493592125393194745226943607502710442226003923800633100990906723829197623891580385462306891030746715002450700990898820442817960124942467548174014647116272293944155808697158731405272753166753803509780002171664243451290202963265684276045578560385530953295342784499933593766020169712049526951075712070589323071527871766411858693996461239260952790134624247715867590080250043237289803988995663500855822197340707548433001947015924182961487320704594576908868886380134369488363670451095693422017087326507654168486813719)] 3 130078743)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 99 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 3 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00629

namespace NOTTKernel.R00629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00629

namespace NOTTKernel.R00629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00629

namespace NOTTKernel.R00629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00629

namespace NOTTKernel.R00629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R00629

namespace NOTTKernel.R00629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,39],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00629
