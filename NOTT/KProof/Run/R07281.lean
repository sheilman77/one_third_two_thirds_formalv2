import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10000509757000,[],[[781358313817300000,0,0,1],[191943793911000000,0,5,6],[13348946135850000000,25,7,20,173],[637196250000000,1,0],[637196250000000,1,1],[637196250000000,1,2],[637196250000000,1,3],[637196250000000,1,4],[637196250000000,1,5],[637196250000000,1,6],[637196250000000,1,7]]⟩
def wire : List Int := ([8,1,-5560264001012,16,0,0,0,267488679717,0,0,1,1,1,267424960092,0,1,0,63719625,2,1,1,267424960092,0,1,0,7813646857798,3,2,1,267361240467,0,2,2,127439250,1,127439250,5,2,1,267361240467,0,1,1,127439250,7,3,1,267297520842] ++ ([0,2,5,191158875,3,191158875,11,3,1,267297520842,0,1,3,191158875,15,4,1,267233801217,0,2,11,254878500,7,254878500,21,3,1,267297520842,0,1,5,191158875,23,4,1,267233801217,0,2,21,254878500,7,254878500,31,5,1,267170081592,0,2] ++ [23,318598125,15,318598125,47,5,1,267170081592,0,1,15,318598125,63,6,1,267106361967,0,2,47,382317750,31,382317750,95,6,1,267106361967,0,1,31,1919820256860,127,7,1,267042642342,0,2,95,446037375,63,446037375,255,8,1,0,0,1,127,2136341138736]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,255],16,255,-5560264001012,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,267488679717,0,2138125288236,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,255]⟩] (HAppend.hAppend [⟨1,267424960092,0,2138061568611,[(0, 63719625)],[1,3,5,7,11,15,21,23,31,47,63,95,127,255]⟩] [⟨2,267424960092,0,2138061568611,[(0, 7813646857798)],[2,3,7,11,15,23,31,47,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,267361240467,0,2137934129361,[(2, 127439250),(1, 127439250)],[3,7,11,15,23,31,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,267361240467,0,2137934129361,[(1, 127439250)],[5,7,15,21,23,31,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,267297520842,0,2137742970486,[(5, 191158875),(3, 191158875)],[7,15,23,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,267297520842,0,2137742970486,[(3, 191158875)],[11,15,31,47,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,267233801217,0,2137488091986,[(11, 254878500),(7, 254878500)],[15,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,267297520842,0,2137742970486,[(5, 191158875)],[21,23,31,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,267233801217,0,2137488091986,[(21, 254878500),(7, 254878500)],[23,31,63,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,267170081592,0,2137169493861,[(23, 318598125),(15, 318598125)],[31,63,95,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,267170081592,0,2137169493861,[(15, 318598125)],[47,63,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,267106361967,0,2136787176111,[(47, 382317750),(31, 382317750)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,267106361967,0,2136787176111,[(31, 1919820256860)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,267042642342,0,2136341138736,[(95, 446037375),(63, 446037375)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,0,0,0,[(127, 2136341138736)],[255]⟩])))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127]⟩
def initial : Sparse.Cells := [(15, 23, 1074416163526),(14, 23, -48061430027402),(13, 9, -9314642133474),(12, 14, -38757046753553),(11, 5, -12169374756839),(10, 9, -26593024445214),(9, 4, -14424924080875),(8, 1, -5559881683262),(7, 5, -12170967747464),(6, 2, -3306180228351),(5, 3, -8866061911613),(4, 1, -5560072842137),(3, 2, -3306562546101),(2, 1, 2253382856786),(1, 1, -5560200281387),(0, 1, -5560264001012)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,147,[]⟩]
def batchB001 : List Choice := [⟨2,4,[]⟩,⟨3,8,[]⟩,⟨5,63,[]⟩,⟨7,6,[]⟩,⟨11,5,[]⟩,⟨15,4,[]⟩]
def batchB007 : List Choice := [⟨21,16,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨47,2,[]⟩,⟨63,1,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB007))⟩
end NOTTKernel.R07281

namespace NOTTKernel.R07281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07281

namespace NOTTKernel.R07281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07281

namespace NOTTKernel.R07281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07281

namespace NOTTKernel.R07281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 14, 5940553792667153435946363817512571219016383474397856171184906484378709850635640800676998541227369859726246865674809423559183593056391999689958131707924054354821398932170330887120953652831370405349456395296224962684726175402710873384923893702075429516856288681065191763721054812527763960628388853629363334959488194088952071778420736550457607402569095862711718634290377981423787798033979880035444151032335615909300360883926212428788092745501425312657939075879729299471)] 11 81808474908541414800507400139839489)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(2251799813685248, 7, 30911364500499048066420713730180021664966882223683237206418150187743301561151362575387722639493876142425685156867418779808268469131157099360836792716785794312978924511117360778847915470822818157627677509878311237643140899183550788689935)] 4 541363075087),(Sparse.frame 126 [(2251799813685248, 11, 71930531662732032964209469421971583344355169511288778077316132066790834237350126956339591471887736258823021973024380080490517829471511049095584658225550306309796056288934864126740974640302822481516592663097785632647089209857454663828799547373975085746507479025261230627999988844713430655085811470144725686771809315587044703779994376894588246649236703100090355710297202703)] 5 1108711577794581),(Sparse.frame 127 [(1125899906842624, 14, 5940553792667153435946363817512571219016383474397856171184906484378709850635640800676998541227369859726246865674809423559183593056391999689958131707924054354821398932170330887120953652831370405349456395296224962684726175402710873384923893702075429516856288681065191763721054812527763960628388853629363334959488194088952071778420736550457607402569095862711718634290377981423787798033979880035444151032335615909300360883926212428788092745501425312657939075879729299471)] 8 9523759934648570464983047)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 147 :=
  Sparse.segment view sB000P00000_1 96 [] [] 51 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07281

namespace NOTTKernel.R07281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07281

namespace NOTTKernel.R07281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07281

namespace NOTTKernel.R07281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07281

namespace NOTTKernel.R07281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB007))
end NOTTKernel.R07281

namespace NOTTKernel.R07281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07281
