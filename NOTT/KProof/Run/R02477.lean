import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,27,95],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002309619856,[],[[214383104568000000,0,1,2],[342682503690500000,0,2,3],[417054998026400000,0,3,4],[10241826148200000,0,5,6],[1566643781510000000,1,7],[2887024820000000,1,0],[2887024820000000,1,1],[2887024820000000,1,2],[2887024820000000,1,3],[2887024820000000,1,4],[2887024820000000,1,5],[2887024820000000,1,6]]⟩
def wire : List Int := (([8,2,-4762028143650,25,0,0,0,158685295525,0,0,1,1,0,158396593043,0,1,0,288702482,2,1,1,158396593043,0,1,0,288702482,3,2,1,158107890561,0,2,2,577404964,1,577404964,5,2,1,158107890561,0,1,1,2144408450644,7,3,1,157819188079] ++ ([0,2,5,866107446,3,866107446,9,2,1,158107890561,0,1,1,3427402441869,11,3,1,157819188079,0,2,9,866107446,3,3427691144351,13,3,1,157819188079,0,2,9,2144697153126,5,866107446,15,4,1,157530485597,0,3,13,1154809928,11,1154809928,7,1154809928,19,3] ++ [1,157819188079,0,1,3,4171416087710,23,4,1,157530485597,0,2,19,1154809928,7,4171704790192,27,4,1,157530485597,0,2,19,3427979846833,11,1154809928,31,5,1,157241783115,0,3,27,1443512410,23,1443512410,15,1443512410,37,3,1,157819188079,0,1,5,866107446,39,4])) ++ ([1,157530485597,0,2,37,1154809928,7,1154809928,45,4,1,157530485597,0,2,37,1154809928,13,1154809928,47,5,1,157241783115,0,3,45,1443512410,39,1443512410,15,1443512410,55,5,1,157241783115,0,2,39,4171993492674,23,1443512410,63,6,1,156953080633,0,3,55,1732214892] ++ ([47,1732214892,31,1732214892,91,5,1,157241783115,0,1,27,103861773892,95,6,1,156953080633,0,2,91,1732214892,31,104150476374,127,7,1,156664378151,0,2,95,2020917374,63,2020917374,223,7,1,288702482,0,1,95,1096650647057,255,8,1,0,0,2,223,2309619856] ++ [127,1253315025208])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,91,95,127,223,255],25,255,-4762028143650,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,158685295525,0,1207441280517,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,91,95,127,223,255]⟩] [⟨1,158396593043,0,1207152578035,[(0, 288702482)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,91,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,158396593043,0,1207152578035,[(0, 288702482)],[2,3,7,11,15,19,23,27,31,39,47,55,63,91,95,127,223,255]⟩] (HAppend.hAppend [⟨3,158107890561,0,1206575173071,[(2, 577404964),(1, 577404964)],[3,7,11,15,19,23,27,31,39,47,55,63,91,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,158107890561,0,1206575173071,[(1, 2144408450644)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,157819188079,0,1205709065625,[(5, 866107446),(3, 866107446)],[7,15,23,31,39,47,55,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,158107890561,0,1206575173071,[(1, 3427402441869)],[9,11,13,15,27,31,45,47,63,91,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,157819188079,0,1205709065625,[(9, 866107446),(3, 3427691144351)],[11,15,27,31,47,63,91,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,157819188079,0,1205709065625,[(9, 2144697153126),(5, 866107446)],[13,15,31,45,47,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,157530485597,0,1204554255697,[(13, 1154809928),(11, 1154809928),(7, 1154809928)],[15,31,47,63,95,127,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,157819188079,0,1205709065625,[(3, 4171416087710)],[19,23,27,31,55,63,91,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,157530485597,0,1204554255697,[(19, 1154809928),(7, 4171704790192)],[23,31,55,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨12,157530485597,0,1204554255697,[(19, 3427979846833),(11, 1154809928)],[27,31,63,91,95,127,223,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,157241783115,0,1203110743287,[(27, 1443512410),(23, 1443512410),(15, 1443512410)],[31,63,95,127,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,157819188079,0,1259666479812,[(5, 866107446)],[37,39,45,47,55,63,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,157530485597,0,1258511669884,[(37, 1154809928),(7, 1154809928)],[39,47,55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,157530485597,0,1258511669884,[(37, 1154809928),(13, 1154809928)],[45,47,63,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨17,157241783115,0,1257068157474,[(45, 1443512410),(39, 1443512410),(15, 1443512410)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,157241783115,0,1257068157474,[(39, 4171993492674),(23, 1443512410)],[55,63,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,156953080633,0,1255335942582,[(55, 1732214892),(47, 1732214892),(31, 1732214892)],[63,127,255]⟩] (List.replicate 27 (default : Site)))) (HAppend.hAppend [⟨20,157241783115,0,1100692481805,[(27, 103861773892)],[91,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,156953080633,0,1098960266913,[(91, 1732214892),(31, 104150476374)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,156664378151,0,1253315025208,[(95, 2020917374),(63, 2020917374)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨23,288702482,0,2309619856,[(95, 1096650647057)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(223, 2309619856),(127, 1253315025208)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,91,95,127,223]⟩
def initial : Sparse.Cells := [(24, 88, 28092672910163),(23, 23, 12277205413019),(22, 65, -65703130398064),(21, 23, -12945759469292),(20, 5, 2198828420363),(19, 42, -52888730558082),(18, 9, 1147164501636),(17, 15, -37080690546335),(16, 3, -4419105182545),(15, 4, -14748902383960),(14, 1, -2616464883078),(13, 18, -17027957538847),(12, 5, 1679519550903),(11, 5, -799124647150),(10, 2, -1179491896988),(9, 8, -17934335665980),(8, 2, -1806104729251),(7, 3, -4000412675559),(6, 1, -1334336999299),(5, 3, -12137056740594),(4, 1, -2617330990524),(3, 2, -9522324072408),(2, 1, -4761739441168),(1, 1, -4761739441168),(0, 1, -4762028143650)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,146,[]⟩]
def batchB001 : List Choice := [⟨3,63,[]⟩]
def batchB002 : List Choice := [⟨5,86,[]⟩]
def batchB003 : List Choice := [⟨7,28,[]⟩,⟨9,6,[]⟩,⟨11,10,[]⟩,⟨13,12,[]⟩,⟨15,10,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,15,[]⟩]
def batchB013 : List Choice := [⟨39,6,[]⟩,⟨45,8,[]⟩,⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB013)))⟩
end NOTTKernel.R02477

namespace NOTTKernel.R02477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02477

namespace NOTTKernel.R02477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02477

namespace NOTTKernel.R02477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02477

namespace NOTTKernel.R02477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 18, 234711771121129918880954261193559427296909933243365846838235841159248216580290874249210234696994308817298824425380044561640034929825630402332949932149969825277897730316415509039424998699331637613240182758207903397207249311783390797071840042858234968401288051526551673312363162711115740798475442940834442069994751185956963952785263662516508454281872134480360660942557793845840727750133464107604191353911320570746067409238444033945498517217153780759250609576554249537221957736500463396740516568755164255454092941475180686619451672524901842195415626868008729831058508027158191784724788534095295757500440)] 7 3469393272918444611586)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 17, 80019657186787107837594754769960849050660058168378623059057048204324533617025488540535136327379560582806313870655449535319286267810923499009526106563026266902908069037954846439902061063074450541316645514600849367026279445358906946203259437669409993045403899080836838422447046854639240368816942932405769132448714940002081683477389799736080452314175576670762481329101628275208359214827343874658304841634988225607323101853522424287760288517068315830007841865869515658316546431114969420617462551054326269231657538287647009326676745728851727941584041917990824550780604180998205464)] 4 403890534411),(Sparse.frame 127 [(1125899906842624, 18, 234711771121129918880954261193559427296909933243365846838235841159248216580290874249210234696994308817298824425380044561640034929825630402332949932149969825277897730316415509039424998699331637613240182758207903397207249311783390797071840042858234968401288051526551673312363162711115740798475442940834442069994751185956963952785263662516508454281872134480360660942557793845840727750133464107604191353911320570746067409238444033945498517217153780759250609576554249537221957736500463396740516568755164255454092941475180686619451672524901842195415626868008729831058508027158191784724788534095295757500440)] 5 827167814473735)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 146 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 50 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02477

namespace NOTTKernel.R02477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R02477

namespace NOTTKernel.R02477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02477

namespace NOTTKernel.R02477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02477

namespace NOTTKernel.R02477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02477

namespace NOTTKernel.R02477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02477

namespace NOTTKernel.R02477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB013)))
end NOTTKernel.R02477

namespace NOTTKernel.R02477
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,27,95],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02477
