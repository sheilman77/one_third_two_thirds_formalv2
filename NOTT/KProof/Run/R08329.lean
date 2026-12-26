import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08329
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,21,95],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011817768977,[],[[621693501163500000,0,3,4],[124403794568500000,4,3,4],[69321294300200000,4,5,6],[601776153994000000000,5,4,6],[12455151668070000000,1,7],[14772211220000000,1,0],[14772211220000000,1,1],[14772211220000000,1,2],[14772211220000000,1,3],[14772211220000000,1,4],[14772211220000000,1,5],[14772211220000000,1,6]]⟩
def wire : List Int := (([8,7,-13034641650596,25,0,0,0,1255855714657,0,0,1,1,0,1254378493535,0,1,0,1477221122,2,1,0,1254378493535,0,1,0,1477221122,3,2,1,1343467234859,0,2,2,-178177482648,1,-178177482648,5,2,1,1995709291104,0,1,1,-1482661595138,7,3,1,2084798032428] ++ ([0,2,5,-267266223972,3,-2223992392707,11,3,1,7386105607,0,1,3,4008243387756,15,4,1,748716903176,0,2,11,-2965323190276,7,5344324517008,21,3,1,1994617647485,0,1,5,6220209942492,23,4,1,2083706388809,0,2,21,-356354965296,7,6221301586111,31,5,1,747625259557,0,2] ++ [23,6680405646260,15,5458218095,37,3,1,1250553224730,0,1,5,2235468199122,39,4,1,1339641966054,0,2,37,-356354965296,7,2980624265496,47,5,1,3560836802,0,2,39,6680405646260,15,3725780331870,53,4,1,1249461581111,0,2,37,6221301586111,21,2980624265496,55,5,1,1338550322435,0,3])) ++ ([53,-445443706620,39,6222393229730,23,3725780331870,63,6,1,2469193183,0,3,55,8016486775512,47,6549861714,31,4470936398244,85,4,1,3237663621109,0,1,21,-4972183894496,87,5,1,3326752362433,0,2,85,-445443706620,23,-6215229868120,95,6,1,1990671233181,0,2,87,8016486775512,31,-7458275841744,117,5] ++ ([1,2492507554735,0,2,85,3725780331870,53,-6215229868120,119,6,1,2581596296059,0,3,117,-534532447944,87,4470936398244,55,-7458275841744,127,7,1,1245515166807,0,3,119,9352567904764,95,5216092464618,63,-8701321815368,223,7,1,745156066374,0,1,95,8718606167649,255,8,1,0,0,2,223,5961248530992] ++ [127,9964121334456])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,223,255],25,255,-13034641650596,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1255855714657,0,5861349648626,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,223,255]⟩] [⟨1,1254378493535,0,5859872427504,[(0, 1477221122)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,223,255]⟩]) (HAppend.hAppend [⟨2,1254378493535,0,5859872427504,[(0, 1477221122)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend [⟨3,1343467234859,0,6038049910152,[(2, -178177482648),(1, -178177482648)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1995709291104,0,9828868260888,[(1, -1482661595138)],[5,7,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2084798032428,0,10339454229680,[(5, -267266223972),(3, -2223992392707)],[7,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,7386105607,0,2029806522396,[(3, 4008243387756)],[11,15,31,47,63,95,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,748716903176,0,4995129712672,[(11, -2965323190276),(7, 5344324517008)],[15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1994617647485,0,11814466853476,[(5, 6220209942492)],[21,23,31,53,55,63,85,87,95,117,119,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2083706388809,0,12414141563592,[(21, -356354965296),(7, 6221301586111)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,747625259557,0,5733735917332,[(23, 6680405646260),(15, 5458218095)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,1250553224730,0,7593400061766,[(5, 2235468199122)],[37,39,47,53,55,63,117,119,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,1339641966054,0,7949755027062,[(37, -356354965296),(7, 2980624265496)],[39,47,55,63,119,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3560836802,0,1269349380802,[(39, 6680405646260),(15, 3725780331870)],[47,63,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,1249461581111,0,8833842587980,[(37, 6221301586111),(21, 2980624265496)],[53,55,63,117,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,1338550322435,0,9279286294600,[(53, -445443706620),(39, 6222393229730),(23, 3725780331870)],[55,63,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,2469193183,0,1262799519088,[(55, 8016486775512),(47, 6549861714),(31, 4470936398244)],[63,127,255]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend [⟨17,3237663621109,0,22250897767533,[(21, -4972183894496)],[85,87,95,117,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,3326752362433,0,22696341474153,[(85, -445443706620),(23, -6215229868120)],[87,95,119,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,1990671233181,0,14679854698641,[(87, 8016486775512),(31, -7458275841744)],[95,127,223,255]⟩] (List.replicate 21 (default : Site)))) (HAppend.hAppend [⟨20,2492507554735,0,18782156791276,[(85, 3725780331870),(53, -6215229868120)],[117,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,2581596296059,0,19316689239220,[(117, -534532447944),(87, 4470936398244),(55, -7458275841744)],[119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,1245515166807,0,9964121334456,[(119, 9352567904764),(95, 5216092464618),(63, -8701321815368)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨23,745156066374,0,5961248530992,[(95, 8718606167649)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(223, 5961248530992),(127, 9964121334456)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,223]⟩
def initial : Sparse.Cells := [(24, 74, 196219047975736),(23, 14, -42048096862403),(22, 60, -443037614663109),(21, 18, -218856860732790),(20, 3, -33346527436989),(19, 14, -164108583209489),(18, 5, -74215990303041),(17, 1, -13267799976616),(16, 28, -57806676680930),(15, 10, -57462669222708),(14, 2, -11374048056003),(13, 9, -57955707344652),(12, 4, -49348600852540),(11, 1, -12280357825490),(10, 9, -62850544208312),(9, 4, -35641827147325),(8, 1, -8295616082120),(7, 5, -53957630736502),(6, 2, -18406197048732),(5, 3, -45653760858242),(4, 1, -14515826024612),(3, 2, -26422683824244),(2, 1, -13033164429474),(1, 1, -13033164429474),(0, 1, -13034641650596)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,86,[]⟩]
def batchB001 : List Choice := [⟨5,41,[]⟩,⟨7,26,[]⟩]
def hB003P00000_1 : List Nat := [1,2,42,43,70,71,72,82]
def hB003P00000_2 : List Nat := [99,109,110]
def batchB003 : List Choice := [⟨11,117,(HAppend.hAppend hB003P00000_1 hB003P00000_2)⟩]
def batchB004 : List Choice := [⟨15,21,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨37,17,[]⟩,⟨39,10,[]⟩,⟨47,4,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R08329

namespace NOTTKernel.R08329
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08329

namespace NOTTKernel.R08329
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08329

namespace NOTTKernel.R08329
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08329

namespace NOTTKernel.R08329
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08329

namespace NOTTKernel.R08329
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08329

namespace NOTTKernel.R08329
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB003P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 9, 3006983949557388182988160428219919833056574559384733060301215078524992180191468832166388955539122702545637168500739912811504208171677423589258714494918150687607574855631517906341088843281658436879835119994106158952063086542089678905545850045183625547108699124879681091824083467044093120137952601316108696338456)] 5 1108711577778187)]
theorem rootB003 : Sparse.beginGate view 11 = some sB003P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB003P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 6, 39226452286076720517758398295421216134945078644535613392192002437710726666172060342612271784261670113598646499417692679059802242799720125428289079040305699413750692155607967778965695554339447193448462610456)] 2 129055),(Sparse.frame 126 [(9007199254740992, 8, 8937554174250347320712593026223073321674112118442165688948130096899176776568426173638661336592097099180837829930239803549887442195302863631872790880801939958180019001197480488365698874881723845171600785904836223715048203259418757711303686274060661086656907803536597157893886320664)] 2 129071),(Sparse.frame 127 [(4503599627370496, 9, 3006983949557388182988160428219919833056574559384733060301215078524992180191468832166388955539122702545637168500739912811504208171677423589258714494918150687607574855631517906341088843281658436879835119994106158952063086542089678905545850045183625547108699124879681091824083467044093120137952601316108696338456)] 3 264337439)]
theorem passB003P00000_1 : Sparse.Segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 :=
  FilterStep.segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB003P00000_2 : Sparse.Segment view sB003P00000_1 96 hB003P00000_2 [] 117 :=
  FilterStep.segment view sB003P00000_1 96 hB003P00000_2 [] 21 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08329

namespace NOTTKernel.R08329
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 11 rootB003 (Sparse.join passB003P00000_1 passB003P00000_2)
end NOTTKernel.R08329

namespace NOTTKernel.R08329
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08329

namespace NOTTKernel.R08329
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB004))
end NOTTKernel.R08329

namespace NOTTKernel.R08329
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,21,95],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08329
