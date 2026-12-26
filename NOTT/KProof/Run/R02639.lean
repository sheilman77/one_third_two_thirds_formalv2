import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,9,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013759926665,[],[[30718958283930000,7,2,3],[102760451137500000,4,4,5],[106321035901500000,4,5,6],[1926112451795000000000,5,3,6],[22107137264460000000,1,7],[702183113810000000000,5,6,7],[17199908330000000,1,0],[17199908330000000,1,1],[17199908330000000,1,2],[17199908330000000,1,3],[17199908330000000,1,4],[17199908330000000,1,5],[17199908330000000,1,6]]⟩
def wire : List Int := (([8,2,-18920294547279,27,0,0,0,2222753662273,0,0,1,1,0,4910665831383,0,1,0,-2687912169110,2,1,1,2221033671440,0,1,0,1719990833,3,2,1,4983755448979,0,2,2,-5525443555078,1,-146179235192,5,2,1,1073530304010,0,1,1,7674271054746,7,3,1,1298831244171] ++ ([0,2,5,-675902820483,3,11054772614424,9,2,1,4908201593300,0,1,1,4928476166,11,3,1,4981291210896,0,2,9,-219268852788,3,7392714249,13,3,1,1071066065927,0,2,9,11511406582119,5,7392714249,15,4,1,1296367006088,0,3,13,-901203760644,11,14739696819232,7,9856952332,19,3] ++ [1,3879621338343,0,1,3,3312402331908,23,4,1,194697133535,0,2,19,14739696819232,7,4416536442544,27,4,1,3877157100260,0,2,19,9856952332,11,4416536442544,31,5,1,192232895452,0,3,27,18424621024040,23,12321190415,15,5520670553180,39,4,1,1109294083134,0,1,7,758148644148,47,5])) ++ ([1,1106829845051,0,2,39,12321190415,15,947685805185,55,5,1,5159972498,0,2,39,5520670553180,23,947685805185,63,6,1,2695734415,0,3,55,14785428498,47,6624804663816,31,1137222966222,73,3,1,6414036471521,0,1,9,-4517504634663,75,4,1,6487126089117,0,2,73,-292358470384,11,-6023339512884] ++ ([77,4,1,2576900944148,0,2,73,15348542109492,13,-6023339512884,79,5,1,2802201884309,0,3,77,-1126504700805,75,18424621024040,15,-7529174391105,91,5,1,5382991978481,0,2,75,5520670553180,27,-7529174391105,95,6,1,1698067773673,0,3,91,22109545228848,79,6624804663816,31,-9035009269326,111,6,1,2612664723272] ++ [0,2,79,1137222966222,47,-9035009269326,127,7,1,1508530612636,0,3,111,7728938774452,95,1326760127259,63,-10540844147547,255,8,1,0,0,1,127,12068244901088])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,73,75,77,79,91,95,111,127,255],27,255,-18920294547279,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2222753662273,0,11216864494921,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,73,75,77,79,91,95,111,127,255]⟩] (HAppend.hAppend [⟨1,4910665831383,0,13904776664031,[(0, -2687912169110)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,73,75,77,79,91,95,111,127,255]⟩] [⟨2,2221033671440,0,12435737489114,[(0, 1719990833)],[2,3,7,11,15,19,23,27,31,39,47,55,63,75,79,91,95,111,127,255]⟩])) (HAppend.hAppend [⟨3,4983755448979,0,17961181044192,[(2, -5525443555078),(1, -146179235192)],[3,7,11,15,19,23,27,31,39,47,55,63,75,79,91,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1073530304010,0,6230505609285,[(1, 7674271054746)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1298831244171,0,6906408429768,[(5, -675902820483),(3, 11054772614424)],[7,15,23,31,39,47,55,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,4908201593300,0,18795497094418,[(1, 4928476166)],[9,11,13,15,27,31,47,63,73,75,77,79,91,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4981291210896,0,22924991092175,[(9, -219268852788),(3, 7392714249)],[11,15,27,31,47,63,75,79,91,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1071066065927,0,7284090512299,[(9, 11511406582119),(5, 7392714249)],[13,15,31,47,63,77,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1296367006088,0,8185294272943,[(13, -901203760644),(11, 14739696819232),(7, 9856952332)],[15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,3879621338343,0,17229568806456,[(3, 3312402331908)],[19,23,27,31,55,63,91,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,194697133535,0,2489871987224,[(19, 14739696819232),(7, 4416536442544)],[23,31,55,63,95,127,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3877157100260,0,21089244743803,[(19, 9856952332),(11, 4416536442544)],[27,31,63,91,95,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,192232895452,0,2664623719763,[(27, 18424621024040),(23, 12321190415),(15, 5520670553180)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1109294083134,0,7062856735219,[(7, 758148644148)],[39,47,55,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1106829845051,0,8152205417357,[(39, 12321190415),(15, 947685805185)],[47,63,111,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,5159972498,0,1542186182039,[(39, 5520670553180),(23, 947685805185)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,2695734415,0,1527400753541,[(55, 14785428498),(47, 6624804663816),(31, 1137222966222)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 9 (default : Site)) [⟨18,6414036471521,0,34241847100850,[(9, -4517504634663)],[73,75,77,79,91,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,6487126089117,0,38444430716203,[(73, -292358470384),(11, -6023339512884)],[75,79,91,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,2576900944148,0,18893304991358,[(73, 15348542109492),(13, -6023339512884)],[77,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,2802201884309,0,20019809692163,[(77, -1126504700805),(75, 18424621024040),(15, -7529174391105)],[79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨22,5382991978481,0,35504550257195,[(75, 5520670553180),(27, -7529174391105)],[91,95,127,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,1698067773673,0,13395005028347,[(91, 22109545228848),(79, 6624804663816),(31, -9035009269326)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,2612664723272,0,19797183675540,[(79, 1137222966222),(47, -9035009269326)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,1508530612636,0,12068244901088,[(111, 7728938774452),(95, 1326760127259),(63, -10540844147547)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨26,0,0,0,[(127, 12068244901088)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,73,75,77,79,91,95,111,127]⟩
def initial : Sparse.Cells := [(26, 105, 134899717301797),(25, 105, -1132265997312443),(24, 26, -436927691695955),(23, 42, -405933940081909),(22, 9, -222362957248956),(21, 15, -237518108999390),(20, 3, -46837334396660),(19, 4, -112489325611540),(18, 1, -26120782874886),(17, 37, -156069465555970),(16, 8, -50667104448050),(15, 11, -117082825227309),(14, 3, -36424251383939),(13, 18, -81780684002567),(12, 5, -94310441894611),(11, 5, -35543293749576),(10, 2, -39573599399289),(9, 8, -88277023856095),(8, 2, -24018414605498),(7, 3, -68006165727618),(6, 1, -21603278240223),(5, 3, -38698697316383),(4, 1, -13933935661643),(3, 2, -46198404063105),(2, 1, -18918574556446),(1, 1, -21608206716389),(0, 1, -18920294547279)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,54,[]⟩]
def batchB001 : List Choice := [⟨3,53,[]⟩]
def batchB002 : List Choice := [⟨5,162,[]⟩]
def batchB003 : List Choice := [⟨7,72,[]⟩,⟨9,8,[]⟩,⟨11,6,[]⟩]
def batchB006 : List Choice := [⟨13,20,[]⟩,⟨15,10,[]⟩,⟨19,27,[]⟩,⟨23,20,[]⟩,⟨27,3,[]⟩,⟨31,4,[]⟩]
def batchB012 : List Choice := [⟨39,14,[]⟩,⟨47,4,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB006 batchB012)))⟩
end NOTTKernel.R02639

namespace NOTTKernel.R02639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02639

namespace NOTTKernel.R02639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02639

namespace NOTTKernel.R02639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02639

namespace NOTTKernel.R02639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02639

namespace NOTTKernel.R02639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02639

namespace NOTTKernel.R02639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 16, 2069076898176399184914721895380817241430474713150106868854232513824547582491563780316918197350601799440754104370746419569134527991345807347999354160312264521009347681737677214906998802709979252437949306054481733322111460648054977811895644971797673193324445970492334462641409573533948301388855149817574089006361908535224355650235155896455659650262375965039304616160643979817545918416460388418117385720680465692178739308391530038980682622590345622018973783370971171854454147507019263125811459836532193091402716552761991957270465200433020019031899067537693633567927132426266)] 10 39948022688047399734827875842053)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(4503599627370496, 7, 56508896820475024579173247810165674267271604303904399771160636528491421447048333073146696565312219962346125573085921194203916947936770113979668945365771996510942405883255159813612610832677178165069890317246490)] 1 63),(Sparse.frame 125 [(9007199254740992, 7, 604541644664349165843737029168551227894672509640627989013836033981320906334697365348135288669733226892223606283791280745715931350642925330464716577763472944360738131834811041926676494126431062260146149307237027937539697526779241419528217481242)] 3 264353823),(Sparse.frame 126 [(18014398509481984, 13, 2847254189235779696713097671563495088646915134765880999055707707642183379901048934270183474804399261914016606423371306641414351512910676390748640155110055077190434478459634615440566256988939364121368553684451019621990609717195730982809542490729320043877782610025990124877660677494241099679128549150867308102858651344899823589353710048952135197061703289380402121786122265317667079928478643206119351326546594335963404091656944042608343050583356129356732168265363482)] 5 1108780364412959),(Sparse.frame 127 [(18014398509481984, 16, 2069076898176399184914721895380817241430474713150106868854232513824547582491563780316918197350601799440754104370746419569134527991345807347999354160312264521009347681737677214906998802709979252437949306054481733322111460648054977811895644971797673193324445970492334462641409573533948301388855149817574089006361908535224355650235155896455659650262375965039304616160643979817545918416460388418117385720680465692178739308391530038980682622590345622018973783370971171854454147507019263125811459836532193091402716552761991957270465200433020019031899067537693633567927132426266)] 8 9524350807201242383677453)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 162 :=
  FilterStep.segment view sB002P00000_1 96 [] [] 66 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02639

namespace NOTTKernel.R02639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R02639

namespace NOTTKernel.R02639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02639

namespace NOTTKernel.R02639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02639

namespace NOTTKernel.R02639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02639

namespace NOTTKernel.R02639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB006 passB012)))
end NOTTKernel.R02639

namespace NOTTKernel.R02639
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,9,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02639
