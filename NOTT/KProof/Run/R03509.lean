import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,21,85],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10014123936793,[],[[160169366993900000,0,1,2],[474980225998900000,0,3,4],[152286920551100000,4,1,2],[11193088660500000,4,3,4],[49083477244600000,4,5,6],[15246346976100000000,1,7],[17654920990000000,1,0],[17654920990000000,1,1],[17654920990000000,1,2],[17654920990000000,1,3],[17654920990000000,1,4],[17654920990000000,1,5],[17654920990000000,1,6]]⟩
def wire : List Int := (([8,6,-15629656836188,30,0,0,0,1647858020459,0,0,1,1,0,1765105975067,0,1,0,-117247954608,2,1,1,12358444688,0,1,0,1635499575771,3,2,1,129606399296,0,2,2,-234495909216,1,3270999151542,5,2,1,3183493378863,0,1,1,-1235081137653,7,3,1,1583726574527] ++ ([0,2,5,4799300413008,3,-4362360525693,9,2,1,1643261027819,0,1,1,243689894496,11,3,1,7761452048,0,2,9,4906498727313,3,365534841744,13,3,1,3061648431615,0,2,9,-2653468541449,5,365534841744,15,4,1,1461881627279,0,3,13,6399067217344,11,-5816480700924,7,487379788992,21,3] ++ [1,3321242976260,0,1,5,4336553467798,23,4,1,1721476171924,0,2,21,6399067217344,7,4198803870401,29,4,1,3199398029012,0,2,21,487379788992,13,-550998389588,31,5,1,1599631224676,0,3,29,7998834021680,23,609224736240,15,-688747986985,39,4,1,1055393538548,0,1,7,2113332143916,47,5])) ++ (([1,933548591300,0,2,39,609224736240,15,2641665179895,55,5,1,1193143135945,0,2,39,4061054273004,23,2641665179895,63,6,1,1071298188697,0,3,55,731069683488,47,-826497584382,31,3169998215874,85,4,1,3774579485173,0,1,21,-1813346035652,87,5,1,2174812680837,0,2,85,7998834021680,23,-2266682544565] ++ [93,5,1,3652734537925,0,2,85,609224736240,29,-2266682544565,95,6,1,2052967733589,0,3,93,9598600826016,87,731069683488,31,-2720019053478,119,6,1,1646479644858,0,2,87,3169998215874,55,-2720019053478,127,7,1,1524634697610,0,3,119,852914630736,95,3698331251853,63,-3173355562391,213,5,1,2249944787563]) ++ ([0,1,85,7623173488050,215,6,1,650177983227,0,2,213,9598600826016,87,9147808185660,221,6,1,2128099840315,0,2,213,731069683488,93,9147808185660,223,7,1,528333035979,0,3,221,11198367630352,215,852914630736,95,10672442883270,247,7,1,121844947248,0,2,215,3698331251853,119,10672442883270,255,8] ++ [1,0,0,3,247,974759577984,223,4226664287832,127,12197077580880])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,213,215,221,223,247,255],30,255,-15629656836188,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1647858020459,0,6788947421377,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,213,215,221,223,247,255]⟩] (HAppend.hAppend [⟨1,1765105975067,0,8658942906364,[(0, -117247954608)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,213,215,221,223,247,255]⟩] [⟨2,12358444688,0,5153447845606,[(0, 1635499575771)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,129606399296,0,5387943754822,[(2, -234495909216),(1, 3270999151542)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3183493378863,0,15719081727271,[(1, -1235081137653)],[5,7,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,213,215,221,223,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,1583726574527,0,10919781314263,[(5, 4799300413008),(3, -4362360525693)],[7,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1643261027819,0,9928907640391,[(1, 243689894496)],[9,11,13,15,29,31,47,63,93,95,127,221,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,7761452048,0,5022408913078,[(9, 4906498727313),(3, 365534841744)],[11,15,31,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3061648431615,0,17237956831346,[(9, -2653468541449),(5, 365534841744)],[13,15,29,31,47,63,93,95,127,221,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1461881627279,0,10838889614002,[(13, 6399067217344),(11, -5816480700924),(7, 487379788992)],[15,31,47,63,95,127,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,3321242976260,0,17953283688276,[(5, 4336553467798)],[21,23,29,31,55,63,85,87,93,95,119,127,213,215,221,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,1721476171924,0,11554216470932,[(21, 6399067217344),(7, 4198803870401)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,3199398029012,0,20177922139304,[(21, 487379788992),(13, -550998389588)],[29,31,63,93,95,127,221,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,1599631224676,0,12179088117624,[(29, 7998834021680),(23, 609224736240),(15, -688747986985)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1055393538548,0,8806449170347,[(7, 2113332143916)],[39,47,55,63,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,933548591300,0,8197224434107,[(39, 609224736240),(15, 2641665179895)],[47,63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1193143135945,0,8927183407776,[(39, 4061054273004),(23, 2641665179895)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1071298188697,0,9023722018489,[(55, 731069683488),(47, -826497584382),(31, 3169998215874)],[63,127,255]⟩] (List.replicate 21 (default : Site))) (HAppend.hAppend [⟨18,3774579485173,0,21819733037177,[(21, -1813346035652)],[85,87,93,95,119,127,213,215,221,223,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2174812680837,0,13820899015497,[(85, 7998834021680),(23, -2266682544565)],[87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨20,3652734537925,0,24497707997118,[(85, 609224736240),(29, -2266682544565)],[93,95,127,221,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,2052967733589,0,14899107171102,[(93, 9598600826016),(87, 731069683488),(31, -2720019053478)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨22,1646479644858,0,11647202461254,[(87, 3169998215874),(55, -2720019053478)],[119,127,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,1524634697610,0,12197077580880,[(119, 852914630736),(95, 3698331251853),(63, -3173355562391)],[127,255]⟩] (List.replicate 85 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,2249944787563,0,14271691655853,[(85, 7623173488050)],[213,215,221,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨25,650177983227,0,4673090829837,[(213, 9598600826016),(87, 9147808185660)],[215,223,247,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,2128099840315,0,15425031918184,[(213, 731069683488),(93, 9147808185660)],[221,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,528333035979,0,4226664287832,[(221, 11198367630352),(215, 852914630736),(95, 10672442883270)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨28,121844947248,0,974759577984,[(215, 3698331251853),(119, 10672442883270)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,0,0,0,[(247, 974759577984),(223, 4226664287832),(127, 12197077580880)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,85,87,93,95,119,127,213,215,221,223,247]⟩
def initial : Sparse.Cells := [(29, 122, 197908094414390),(28, 18, 22209944826851),(27, 35, -43972762206217),(26, 5, -38196087951172),(25, 6, -8286556914638),(24, 1, -6835605008253),(23, 69, -787406363764796),(22, 12, -119762800368869),(21, 24, -314738072475063),(20, 4, -68682785369047),(19, 5, -56788593660701),(18, 1, -14458778496303),(17, 33, -347179682975265),(16, 7, -59784064413192),(15, 11, -140455446791748),(14, 3, -41271968943966),(13, 15, -190516159364649),(12, 3, -48033183975289),(11, 4, -41261919007818),(10, 1, -12645432460651),(9, 8, -122144473495662),(8, 2, -34773134524454),(7, 3, -36570205294386),(6, 1, -15503214896300),(5, 3, -47611965375714),(4, 1, -16981985928449),(3, 2, -26704558808887),(2, 1, -13994157260417),(1, 1, -15746904790796),(0, 1, -15629656836188)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,84,[]⟩]
def batchB001 : List Choice := [⟨3,46,[]⟩,⟨5,6,[]⟩,⟨7,12,[]⟩,⟨9,16,[]⟩]
def batchB005 : List Choice := [⟨11,14,[]⟩,⟨13,6,[]⟩,⟨15,4,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨221,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB005))⟩
end NOTTKernel.R03509

namespace NOTTKernel.R03509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03509

namespace NOTTKernel.R03509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03509

namespace NOTTKernel.R03509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03509

namespace NOTTKernel.R03509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03509

namespace NOTTKernel.R03509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03509

namespace NOTTKernel.R03509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03509

namespace NOTTKernel.R03509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB005))
end NOTTKernel.R03509

namespace NOTTKernel.R03509
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,21,85],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03509
