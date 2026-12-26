import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,87],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002604871296,[],[[95254853596700000,0,3,4],[477400133621900000,0,4,5],[402143527691700000,0,5,6],[2523404598090000000,1,7],[3256089120000000,1,0],[3256089120000000,1,1],[3256089120000000,1,2],[3256089120000000,1,3],[3256089120000000,1,4],[3256089120000000,1,5],[3256089120000000,1,6]]⟩
def wire : List Int := (([8,2,-5627026204449,26,0,0,0,254619722193,0,0,1,1,0,254294113281,0,1,0,325608912,2,1,1,254294113281,0,1,0,325608912,3,2,1,253968504369,0,2,2,651217824,1,651217824,5,2,1,253968504369,0,1,1,651217824,7,3,1,253642895457] ++ ([0,2,5,976826736,3,976826736,9,2,1,253968504369,0,1,1,651217824,11,3,1,253642895457,0,2,9,976826736,3,976826736,13,3,1,253642895457,0,2,9,976826736,5,976826736,15,4,1,253317286545,0,3,13,1302435648,11,1302435648,7,1302435648,23,4] ++ [1,253317286545,0,1,7,953850971615,31,5,1,252991677633,0,2,23,1628044560,15,1628044560,35,3,1,253642895457,0,1,3,4774978162955,39,4,1,253317286545,0,2,35,1302435648,7,4775303771867,43,4,1,253317286545,0,2,35,1302435648,11,4775303771867,47,5,1,252991677633])) ++ ([0,3,43,1628044560,39,1628044560,15,4775629380779,55,5,1,252991677633,0,2,39,954176580527,23,1628044560,63,6,1,252666068721,0,3,55,1953653472,47,1953653472,31,1953653472,87,5,1,252991677633,0,1,23,4023063321477,95,6,1,252666068721,0,2,87,1953653472,31,4023388930389] ++ ([119,6,1,252666068721,0,2,87,1953653472,55,1953653472,127,7,1,252340459809,0,3,119,2279262384,95,2279262384,63,2279262384,215,6,1,651217824,0,1,87,1514042758854,223,7,1,325608912,0,2,215,2279262384,95,1766383218663,247,7,1,325608912,0,2,215,2279262384] ++ [119,1766383218663,255,8,1,0,0,3,247,2604871296,223,2604871296,127,2018723678472])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,215,223,247,255],26,255,-5627026204449,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,254619722193,0,2027840728008,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend [⟨1,254294113281,0,2027515119096,[(0, 325608912)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,215,223,247,255]⟩] [⟨2,254294113281,0,2027515119096,[(0, 325608912)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend [⟨3,253968504369,0,2026863901272,[(2, 651217824),(1, 651217824)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,253968504369,0,2026863901272,[(1, 651217824)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,253642895457,0,2025887074536,[(5, 976826736),(3, 976826736)],[7,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,253968504369,0,2026863901272,[(1, 651217824)],[9,11,13,15,31,43,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,253642895457,0,2025887074536,[(9, 976826736),(3, 976826736)],[11,15,31,43,47,63,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,253642895457,0,2025887074536,[(9, 976826736),(5, 976826736)],[13,15,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,253317286545,0,2024584638888,[(13, 1302435648),(11, 1302435648),(7, 1302435648)],[15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,253317286545,0,1772569787991,[(7, 953850971615)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,252991677633,0,2022956594328,[(23, 1628044560),(15, 1628044560)],[31,63,95,127,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,253642895457,0,2025887074536,[(3, 4774978162955)],[35,39,43,47,55,63,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,253317286545,0,2024584638888,[(35, 1302435648),(7, 4775303771867)],[39,47,55,63,119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,253317286545,0,2024584638888,[(35, 1302435648),(11, 4775303771867)],[43,47,63,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,252991677633,0,2022956594328,[(43, 1628044560),(39, 1628044560),(15, 4775629380779)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,252991677633,0,1770941743431,[(39, 954176580527),(23, 1628044560)],[55,63,119,127,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,252666068721,0,2021002940856,[(55, 1953653472),(47, 1953653472),(31, 1953653472)],[63,127,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨18,252991677633,0,1518926892534,[(23, 4023063321477)],[87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,252666068721,0,1768988089959,[(87, 1953653472),(31, 4023388930389)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,252666068721,0,1768988089959,[(87, 1953653472),(55, 1953653472)],[119,127,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,252340459809,0,2018723678472,[(119, 2279262384),(95, 2279262384),(63, 2279262384)],[127,255]⟩] (HAppend.hAppend (List.replicate 87 (default : Site)) [⟨22,651217824,0,4884133680,[(87, 1514042758854)],[215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,325608912,0,2604871296,[(215, 2279262384),(95, 1766383218663)],[223,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨24,325608912,0,2604871296,[(215, 2279262384),(119, 1766383218663)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(247, 2604871296),(223, 2604871296),(127, 2018723678472)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(25, 93, 22930631714022),(24, 14, 6624980512568),(23, 17, 10666603601823),(22, 3, 2597653502907),(21, 62, -119602571475809),(20, 11, -15409726182784),(19, 14, -16667252749518),(18, 3, -1944474773655),(17, 37, -87666906811315),(16, 8, -13486741597321),(15, 18, -15266533221900),(14, 5, -4248843895550),(13, 5, -4248843895550),(12, 2, -1702142429516),(11, 11, -58985917170558),(10, 3, -14013664738086),(9, 8, -44990160922632),(8, 2, -11250145101954),(7, 3, -16875217652931),(6, 1, -5626049377713),(5, 3, -16875217652931),(4, 1, -5626049377713),(3, 2, -11252098755426),(2, 1, -5626700595537),(1, 1, -5626700595537),(0, 1, -5627026204449)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,146,[]⟩]
def batchB001 : List Choice := [⟨3,71,[]⟩]
def batchB002 : List Choice := [⟨5,72,[]⟩]
def batchB003 : List Choice := [⟨7,30,[]⟩,⟨9,55,[]⟩]
def batchB005 : List Choice := [⟨11,22,[]⟩,⟨13,22,[]⟩,⟨15,12,[]⟩,⟨23,10,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB005)))⟩
end NOTTKernel.R04928

namespace NOTTKernel.R04928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04928

namespace NOTTKernel.R04928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04928

namespace NOTTKernel.R04928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04928

namespace NOTTKernel.R04928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 21, 10540198548472205118100309638572651305966372962433646013163771043366557942926612809613492247188655287761920543394880926406136292366733600555121008035186448646214291149172018384008486490236837489252988139442387698745694375468955752674625508905304845775045931667039354566886038687593472044165717022724364988088735666234254068641825459783906376225190376594482181781201675959497247800121588629357032016385912399150738065908809456560974112744656481964009979546588833766769689950931077829346220034344589759654050167793587308136504576275234427818000127725258192817847059515792239838161486158678170444630326381767897306004977406182816289694686511076968215718940931873285940477809021080145730046689284941939175869632741401)] 13 343150901972596962812954308896495817988098)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 12, 224110123279506204887105732337399407595027730540446106981883213749809595204746913935030776674147094121230595175248088838280524420096817896861666864781589440363698501912722881249892945167287530458890671133266759666897421145291283864741249733075199821955780164429519923022070992036781394523999094182882304339060648943022978664657055918081986208630763477810333490781075974818170239028331970555652490343453197889663511932953)] 2 129079),(Sparse.frame 126 [(4503599627370496, 20, 79133680357304324900998003508733746643118594900686894224291993216181712594951462290708811196086540945169369860412982352627177748673824862528188159559509025954236475962521389611851585707374553078171387234637108942822117058493860924778274070184489545953835450972983617573114899087035729615337923476273394578406714188656272848706742523263489606192137723725505134519448296010421309055613469976585318456951218060862293668687856415139466168344651068852277924995937580976820973276824765257027453602564861778657202593360979109760173556171898295215741618602183921635424763657442632577020111615513351094885038965737459511592443615899564009923521318931625259375594351658806274179992868918705316589593)] 1 31),(Sparse.frame 127 [(2251799813685248, 21, 10540198548472205118100309638572651305966372962433646013163771043366557942926612809613492247188655287761920543394880926406136292366733600555121008035186448646214291149172018384008486490236837489252988139442387698745694375468955752674625508905304845775045931667039354566886038687593472044165717022724364988088735666234254068641825459783906376225190376594482181781201675959497247800121588629357032016385912399150738065908809456560974112744656481964009979546588833766769689950931077829346220034344589759654050167793587308136504576275234427818000127725258192817847059515792239838161486158678170444630326381767897306004977406182816289694686511076968215718940931873285940477809021080145730046689284941939175869632741401)] 11 81813550465726128295172288154720263)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 146 :=
  Sparse.segment view sB000P00000_1 96 [] [] 50 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R04928

namespace NOTTKernel.R04928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R04928

namespace NOTTKernel.R04928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04928

namespace NOTTKernel.R04928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04928

namespace NOTTKernel.R04928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04928

namespace NOTTKernel.R04928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04928

namespace NOTTKernel.R04928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB005)))
end NOTTKernel.R04928

namespace NOTTKernel.R04928
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,87],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04928
