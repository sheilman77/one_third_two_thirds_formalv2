import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,23,127],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004427330856,[],[[294521607885100000,0,2,3],[627387145949700000,0,3,4],[3904562308260000,7,2,3],[3910096471830000000,1,7],[5534163570000000,1,0],[5534163570000000,1,1],[5534163570000000,1,2],[5534163570000000,1,3],[5534163570000000,1,4],[5534163570000000,1,5],[5534163570000000,1,6]]⟩
def wire : List Int := (([8,2,-6626943507599,23,0,0,0,394883561681,0,0,1,1,0,491378041496,0,1,0,-96494479815,2,1,1,394330145324,0,1,0,553416357,3,2,1,490824625139,0,2,2,-192988959630,1,1106832714,5,2,1,3320498142,0,1,1,976115086708,7,3,1,2767081785] ++ [0,2,5,1660249071,3,1464172630062,9,2,1,881280855965,0,1,1,2165410449913,11,3,1,880727439608,0,2,9,1660249071,3,1775507635444,13,3,1,393223312611,0,2,9,1464172630062,5,-1169708443407,15,4,1,392669896254,0,3,13,2213665428,11,1952230173416,7,-1559611257876,19,3]) ++ ([1,490271208782,0,1,3,6275531708568,23,4,1,2213665428,0,2,19,1952230173416,7,6276085124925,27,4,1,880174023251,0,2,19,1385604820975,11,2213665428,31,5,1,392116479897,0,3,27,2440287716770,23,-1949514072345,15,2767081785,39,4,1,2213665428,0,1,7,2213665428,47,5] ++ ([1,392116479897,0,2,39,-1949514072345,15,2767081785,55,5,1,1660249071,0,2,39,6276638541282,23,2767081785,63,6,1,391563063540,0,3,55,-2339416886814,47,3320498142,31,3320498142,87,5,1,1660249071,0,1,23,2767081785,95,6,1,391563063540,0,2,87,-2339416886814,31,3320498142] ++ [119,6,1,1106832714,0,2,87,3320498142,55,3320498142,127,7,1,391009647183,0,3,119,-2729319701283,95,3873914499,63,3873914499,255,8,1,0,0,1,127,3128077177464])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,255],23,255,-6626943507599,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,394883561681,0,2069252039152,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,255]⟩] [⟨1,491378041496,0,2165746518967,[(0, -96494479815)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127,255]⟩]) (HAppend.hAppend [⟨2,394330145324,0,2459154853620,[(0, 553416357)],[2,3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,255]⟩] (HAppend.hAppend [⟨3,490824625139,0,2652143813250,[(2, -192988959630),(1, 1106832714)],[3,7,11,15,19,23,27,31,39,47,55,63,87,95,119,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3320498142,0,1189631432259,[(1, 976115086708)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2767081785,0,1187971183188,[(5, 1660249071),(3, 1464172630062)],[7,15,23,31,39,47,55,63,87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,881280855965,0,4604424967380,[(1, 2165410449913)],[9,11,13,15,27,31,47,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,880727439608,0,5090268845306,[(9, 1660249071),(3, 1775507635444)],[11,15,27,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,393223312611,0,3140252337318,[(9, 1464172630062),(5, -1169708443407)],[13,15,31,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,392669896254,0,3138038671890,[(13, 2213665428),(11, 1952230173416),(7, -1559611257876)],[15,31,47,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,490271208782,0,2357075229524,[(3, 6275531708568)],[19,23,27,31,55,63,87,95,119,127,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,2213665428,0,404845056108,[(19, 1952230173416),(7, 6276085124925)],[23,31,55,63,87,95,119,127,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,880174023251,0,5575559306875,[(19, 1385604820975),(11, 2213665428)],[27,31,63,95,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,392116479897,0,3135271590105,[(27, 2440287716770),(23, -1949514072345),(15, 2767081785)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2213665428,0,1185757517760,[(7, 2213665428)],[39,47,55,63,119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,392116479897,0,3135271590105,[(39, -1949514072345),(15, 2767081785)],[47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1660249071,0,402077974323,[(39, 6276638541282),(23, 2767081785)],[55,63,119,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,391563063540,0,3131951091963,[(55, -2339416886814),(47, 3320498142),(31, 3320498142)],[63,127,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,1660249071,0,402077974323,[(23, 2767081785)],[87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,391563063540,0,3131951091963,[(87, -2339416886814),(31, 3320498142)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,1106832714,0,398757476181,[(87, 3320498142),(55, 3320498142)],[119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,391009647183,0,3128077177464,[(119, -2729319701283),(95, 3873914499),(63, 3873914499)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨22,0,0,0,[(127, 3128077177464)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,87,95,119,127]⟩
def initial : Sparse.Cells := [(22, 73, 38245795626198),(21, 73, -190103838328674),(20, 13, 13314448988919),(19, 23, -50875942877597),(18, 5, 5396876745013),(17, 37, -117293623193257),(16, 8, 7874405768060),(15, 11, -61913484157827),(14, 3, -16352386600799),(13, 18, -44635504155096),(12, 5, -12759858373316),(11, 5, 5383041336088),(10, 2, -990646788436),(9, 8, -39734691994273),(8, 2, -10010886251552),(7, 3, -14547062223114),(6, 1, -4558027537501),(5, 3, -16359027597083),(4, 1, -5747322900706),(3, 2, -13541710205572),(2, 1, -6626390091242),(1, 1, -6723437987414),(0, 1, -6626943507599)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,81,[]⟩]
def batchB001 : List Choice := [⟨3,40,[]⟩]
def batchB002 : List Choice := [⟨5,78,[]⟩]
def batchB003 : List Choice := [⟨7,26,[]⟩,⟨9,5,[]⟩,⟨11,3,[]⟩,⟨13,14,[]⟩,⟨15,6,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨39,8,[]⟩,⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB003))⟩
end NOTTKernel.R02952

namespace NOTTKernel.R02952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02952

namespace NOTTKernel.R02952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02952

namespace NOTTKernel.R02952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02952

namespace NOTTKernel.R02952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02952

namespace NOTTKernel.R02952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02952

namespace NOTTKernel.R02952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02952

namespace NOTTKernel.R02952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02952

namespace NOTTKernel.R02952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB003))
end NOTTKernel.R02952

namespace NOTTKernel.R02952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,23,127],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02952
