import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002816154124,[],[[337797901635400000,0,2,3],[359835064274200000,0,3,4],[279587844171900000,0,4,5],[2281942069170000000,1,6],[4023077320000000,1,0],[4023077320000000,1,1],[4023077320000000,1,2],[4023077320000000,1,3],[4023077320000000,1,4],[4023077320000000,1,5]]⟩
def wire : List Int := (([7,2,-5180420716537,21,0,0,0,230608053309,0,0,1,1,0,230205745577,0,1,0,402307732,2,1,1,230205745577,0,1,0,402307732,3,2,1,229803437845,0,2,2,804615464,1,804615464,5,2,1,229803437845,0,1,1,804615464,7,3,1,229401130113] ++ [0,2,5,1206923196,3,1206923196,9,2,1,229803437845,0,1,1,3378783631818,11,3,1,229401130113,0,2,9,1206923196,3,3379185939550,13,3,1,229401130113,0,2,9,1206923196,5,1206923196,15,4,1,228998822381,0,3,13,1609230928,11,1609230928,7,1609230928,18,2]) ++ ([1,229803437845,0,1,2,3599155258206,19,3,1,229401130113,0,2,18,1206923196,3,3599557565938,23,4,1,228998822381,0,2,19,1609230928,7,3599959873670,27,4,1,228998822381,0,2,19,3379588247282,11,1609230928,31,5,1,228596514649,0,3,27,2011538660,23,2011538660,15,2011538660] ++ ([39,4,1,228998822381,0,1,7,2797487672647,47,5,1,228596514649,0,2,39,2011538660,15,2797889980379,55,5,1,228596514649,0,2,39,3600362181402,23,2011538660,63,6,1,228194206917,0,3,55,2413846392,47,2413846392,31,2413846392,119,6,1,402307732,0,1,55,1369165241502] ++ [127,7,1,0,0,2,119,2816154124,63,1597359448419])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,119,127],21,127,-5180420716537,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,230608053309,0,1605807910791,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,119,127]⟩] [⟨1,230205745577,0,1605405603059,[(0, 402307732)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,119,127]⟩]) (HAppend.hAppend [⟨2,230205745577,0,1605405603059,[(0, 402307732)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,119,127]⟩] [⟨3,229803437845,0,1604600987595,[(2, 804615464),(1, 804615464)],[3,7,11,15,19,23,27,31,39,47,55,63,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,229803437845,0,1604600987595,[(1, 804615464)],[5,7,13,15,23,31,39,47,55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,229401130113,0,1603394064399,[(5, 1206923196),(3, 1206923196)],[7,15,23,31,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,229803437845,0,1604600987595,[(1, 3378783631818)],[9,11,13,15,27,31,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,229401130113,0,1603394064399,[(9, 1206923196),(3, 3379185939550)],[11,15,27,31,47,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,229401130113,0,1603394064399,[(9, 1206923196),(5, 1206923196)],[13,15,31,47,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,228998822381,0,1601784833471,[(13, 1609230928),(11, 1609230928),(7, 1609230928)],[15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,229803437845,0,1376809088410,[(2, 3599155258206)],[18,19,23,27,31,55,63,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,229401130113,0,1375602165214,[(18, 1206923196),(3, 3599557565938)],[19,23,27,31,55,63,119,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,228998822381,0,1373992934286,[(19, 1609230928),(7, 3599959873670)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,228998822381,0,1601784833471,[(19, 3379588247282),(11, 1609230928)],[27,31,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,228596514649,0,1599773294811,[(27, 2011538660),(23, 2011538660),(15, 2011538660)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,228998822381,0,1601784833471,[(7, 2797487672647)],[39,47,55,63,119,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,228596514649,0,1599773294811,[(39, 2011538660),(15, 2797889980379)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,228596514649,0,1371981395626,[(39, 3600362181402),(23, 2011538660)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,228194206917,0,1597359448419,[(55, 2413846392),(47, 2413846392),(31, 2413846392)],[63,127]⟩] (List.replicate 55 (default : Site))) (HAppend.hAppend [⟨19,402307732,0,2816154124,[(55, 1369165241502)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,0,0,0,[(119, 2816154124),(63, 1597359448419)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,119]⟩
def initial : Sparse.Cells := [(20, 49, 14770952517994),(19, 9, 6525803378340),(18, 40, -55674574184222),(17, 9, -5796683795178),(16, 11, -12651668181802),(15, 3, -7141557592494),(14, 20, -37322776062922),(13, 6, 4540191048),(12, 6, -9468281978850),(11, 3, -4738968682209),(10, 1, -1580863150599),(9, 8, -27899265048320),(8, 2, -6978034723936),(7, 3, -5400083561373),(6, 1, -1801234776987),(5, 3, -15534020610435),(4, 1, -5179213793341),(3, 2, -10358427586682),(2, 1, -5180018408805),(1, 1, -5180018408805),(0, 1, -5180420716537)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,38,[]⟩,⟨3,20,[]⟩]
def batchB002 : List Choice := [⟨5,39,[]⟩,⟨7,13,[]⟩,⟨9,11,[]⟩,⟨11,6,[]⟩,⟨13,8,[]⟩,⟨15,4,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,1,[]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩]
def batchB015 : List Choice := [⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB015))⟩
end NOTTKernel.R02147

namespace NOTTKernel.R02147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02147

namespace NOTTKernel.R02147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02147

namespace NOTTKernel.R02147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02147

namespace NOTTKernel.R02147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02147

namespace NOTTKernel.R02147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02147

namespace NOTTKernel.R02147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02147

namespace NOTTKernel.R02147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB015))
end NOTTKernel.R02147

namespace NOTTKernel.R02147
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02147
