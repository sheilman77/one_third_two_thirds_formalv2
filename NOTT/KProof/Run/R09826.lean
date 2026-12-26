import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,13,13,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002010057984,[],[[363849887486500000,0,1,2],[323380308933100000,0,3,4],[291042278039800000,0,4,5],[330152538820000000,1,6],[1847625160200000000,1,7],[2512572480000000,1,0],[2512572480000000,1,1],[2512572480000000,1,2],[2512572480000000,1,3],[2512572480000000,1,4],[2512572480000000,1,5]]⟩
def wire : List Int := (([8,7,-5277206591026,24,0,0,0,219285313390,0,0,1,1,0,219034056142,0,1,0,251257248,2,1,0,219034056142,0,1,0,251257248,3,2,1,218782798894,0,2,2,502514496,1,502514496,5,2,1,218782798894,0,1,1,3639001389361,7,3,1,218531541646] ++ [0,2,5,753771744,3,753771744,13,3,1,218531541646,0,1,5,753771744,15,4,1,218280284398,0,2,13,1005028992,7,1005028992,19,3,1,218531541646,0,1,3,3234556861075,23,4,1,218280284398,0,2,19,1005028992,7,3234808118323,31,5,1,218029027150,0,2]) ++ ([23,1256286240,15,1256286240,45,4,1,218280284398,0,1,13,2911427809390,47,5,1,218029027150,0,2,45,1256286240,15,2911679066638,63,6,1,217777769902,0,2,47,1507543488,31,1507543488,77,4,1,185516287764,0,1,13,132061015528,79,5,1,185265030516,0,2,77,1256286240] ++ ([15,165076269410,95,6,1,185013773268,0,2,79,1507543488,31,198091523292,109,5,1,185265030516,0,2,77,2911679066638,45,165076269410,111,6,1,185013773268,0,3,109,1507543488,79,2911930323886,47,198091523292,127,7,1,184762516020,0,3,111,1758800736,95,1758800736,63,231106777174,175,6] ++ [1,33266511130,0,1,47,1108575096120,191,7,1,33015253882,0,2,175,1758800736,63,1293337612140,239,7,1,251257248,0,2,175,231106777174,111,1293337612140,255,8,1,0,0,3,239,2010057984,191,264122031056,127,1478100128160])))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,175,191,239,255],24,255,-5277206591026,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,219285313390,0,1562736045404,[],[0,1,2,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,175,191,239,255]⟩] [⟨1,219034056142,0,1562484788156,[(0, 251257248)],[1,3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,219034056142,0,1562484788156,[(0, 251257248)],[2,3,7,15,19,23,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨3,218782798894,0,1561982273660,[(2, 502514496),(1, 502514496)],[3,7,15,19,23,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,218782798894,0,1561982273660,[(1, 3639001389361)],[5,7,13,15,23,31,45,47,63,77,79,95,109,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,218531541646,0,1561228501916,[(5, 753771744),(3, 753771744)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨6,218531541646,0,1561228501916,[(5, 753771744)],[13,15,31,45,47,63,77,79,95,109,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,218280284398,0,1560223472924,[(13, 1005028992),(7, 1005028992)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨8,218531541646,0,1561228501916,[(3, 3234556861075)],[19,23,31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,218280284398,0,1560223472924,[(19, 1005028992),(7, 3234808118323)],[23,31,63,95,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,218029027150,0,1558967186684,[(23, 1256286240),(15, 1256286240)],[31,63,95,127,191,255]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend [⟨11,218280284398,0,1342948217518,[(13, 2911427809390)],[45,47,63,109,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,218029027150,0,1341691931278,[(45, 1256286240),(15, 2911679066638)],[47,63,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,217777769902,0,1557459643196,[(47, 1507543488),(31, 1507543488)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨14,185516287764,0,1482622758624,[(13, 132061015528)],[77,79,95,109,111,127,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,185265030516,0,1481366472384,[(77, 1256286240),(15, 165076269410)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,185013773268,0,1479858928896,[(79, 1507543488),(31, 198091523292)],[95,127,255]⟩])) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨17,185265030516,0,1296855213612,[(77, 2911679066638),(45, 165076269410)],[109,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,185013773268,0,1295347670124,[(109, 1507543488),(79, 2911930323886),(47, 198091523292)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,184762516020,0,1478100128160,[(111, 1758800736),(95, 1758800736),(63, 231106777174)],[127,255]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨20,33266511130,0,233116835158,[(47, 1108575096120)],[175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,33015253882,0,264122031056,[(175, 1758800736),(63, 1293337612140)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨22,251257248,0,2010057984,[(175, 231106777174),(111, 1293337612140)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(239, 2010057984),(191, 264122031056),(127, 1478100128160)],[255]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,45,47,63,77,79,95,109,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(23, 76, 41442264368519),(22, 17, 24152916463027),(21, 19, 1503917873678),(20, 5, 4643297345655),(19, 40, -48391064670378),(18, 12, 2834033885822),(17, 2, 2845843815620),(16, 14, -33251422210155),(15, 5, -14665356117719),(14, 1, -1505139157145),(13, 14, -21254900045617),(12, 5, -899578134945),(11, 1, 1274227636717),(10, 9, -20376427519504),(9, 5, -6565955771210),(8, 2, -4083791916414),(7, 4, -13821778324454),(6, 1, -1637200172673),(5, 3, -12188598267749),(4, 1, -1637953944417),(3, 2, -10552905638564),(2, 1, -5276955333778),(1, 1, -5276955333778),(0, 1, -5277206591026)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,84,[]⟩]
def batchB001 : List Choice := [⟨5,39,[]⟩,⟨7,31,[]⟩,⟨13,21,[]⟩]
def batchB004 : List Choice := [⟨15,13,[]⟩,⟨19,4,[]⟩,⟨23,3,[]⟩,⟨31,3,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨77,8,[]⟩,⟨79,4,[]⟩,⟨95,1,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R09826

namespace NOTTKernel.R09826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09826

namespace NOTTKernel.R09826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09826

namespace NOTTKernel.R09826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09826

namespace NOTTKernel.R09826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09826

namespace NOTTKernel.R09826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09826

namespace NOTTKernel.R09826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09826

namespace NOTTKernel.R09826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R09826

namespace NOTTKernel.R09826
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,13,13,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09826
