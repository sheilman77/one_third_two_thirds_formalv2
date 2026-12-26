import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,47,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001556100648,[],[[945945945945900000,0,3,4],[27027027027050000000,26,8,20,177],[1729000720000000,1,0],[1729000720000000,1,1],[1729000720000000,1,2],[1729000720000000,1,3],[1729000720000000,1,4],[1729000720000000,1,5],[1729000720000000,1,6],[1729000720000000,1,7],[1729000720000000,1,8]]⟩
def wire : List Int := (([9,1,-7950302215533,19,0,0,0,542096641189,0,0,1,1,1,541923741117,0,1,0,172900072,2,1,1,541923741117,0,1,0,172900072,3,2,1,541750841045,0,2,2,345800144,1,345800144,5,2,1,541750841045,0,1,1,345800144,7,3,1,541577940973] ++ [0,2,5,518700216,3,518700216,15,4,1,541405040901,0,1,7,691600288,23,4,1,541405040901,0,1,7,9460151059747,31,5,1,541232140829,0,2,23,864500360,15,864500360,47,5,1,541232140829,0,1,15,864500360,63,6,1,541059240757,0,2,47,1037400432]) ++ ([31,1037400432,95,6,1,541059240757,0,1,31,1037400432,127,7,1,540886340685,0,2,95,1210300504,63,1210300504,175,6,1,541059240757,0,1,47,1037400432,191,7,1,540886340685,0,2,175,1210300504,63,1210300504,255,8,1,540713440613,0,2,191,1383200576,127,1383200576] ++ [351,7,1,345800144,0,1,95,3784994084291,383,8,1,172900072,0,2,351,1383200576,127,4325707524904,511,9,1,0,0,2,383,1556100648,255,4866420965517]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,351,383,511],19,511,-7950302215533,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,542096641189,0,3791564287027,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,351,383,511]⟩] [⟨1,541923741117,0,3791391386955,[(0, 172900072)],[1,3,5,7,15,23,31,47,63,95,127,175,191,255,351,383,511]⟩]) (HAppend.hAppend [⟨2,541923741117,0,3791391386955,[(0, 172900072)],[2,3,7,15,23,31,47,63,95,127,175,191,255,351,383,511]⟩] [⟨3,541750841045,0,3791045586811,[(2, 345800144),(1, 345800144)],[3,7,15,23,31,47,63,95,127,175,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,541750841045,0,3791045586811,[(1, 345800144)],[5,7,15,23,31,47,63,95,127,175,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,541577940973,0,3790526886595,[(5, 518700216),(3, 518700216)],[7,15,23,31,47,63,95,127,175,191,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,541405040901,0,3789835286307,[(7, 691600288)],[15,31,47,63,95,127,175,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,541405040901,0,3789835286307,[(7, 9460151059747)],[23,31,63,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,541232140829,0,3788970785947,[(23, 864500360),(15, 864500360)],[31,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,541232140829,0,4329511326488,[(15, 864500360)],[47,63,127,175,191,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,541059240757,0,4328473926056,[(47, 1037400432),(31, 1037400432)],[63,127,191,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,541059240757,0,3787933385515,[(31, 1037400432)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,540886340685,0,4327263625552,[(95, 1210300504),(63, 1210300504)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨13,541059240757,0,4869014466597,[(47, 1037400432)],[175,191,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,540886340685,0,4867804166093,[(175, 1210300504),(63, 1210300504)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,540713440613,0,4866420965517,[(191, 1383200576),(127, 1383200576)],[255,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,345800144,0,2939301224,[(95, 3784994084291)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,172900072,0,1556100648,[(351, 1383200576),(127, 4325707524904)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,0,0,[(383, 1556100648),(255, 4866420965517)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,175,191,255,351,383]⟩
def initial : Sparse.Cells := [(18, 48, 7948146999303),(17, 21, 5877068631012),(16, 6, 3408314999997),(15, 27, -129354965814276),(14, 12, -66967153783827),(13, 3, -23840013942063),(12, 15, -62425158446001),(11, 6, -19301649505749),(10, 9, -43141663447812),(9, 3, -23843126143359),(8, 6, -19307873908341),(7, 3, 4532658733938),(6, 3, -23845719644439),(5, 3, -23847794445303),(4, 1, -7949783515317),(3, 2, -15899567030634),(2, 1, -7950129315461),(1, 1, -7950129315461),(0, 1, -7950302215533)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,104,[]⟩]
def batchB001 : List Choice := [⟨2,75,[]⟩]
def batchB002 : List Choice := [⟨3,46,[]⟩,⟨5,42,[]⟩]
def batchB004 : List Choice := [⟨7,19,[]⟩,⟨15,17,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,8,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,2,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R07797

namespace NOTTKernel.R07797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07797

namespace NOTTKernel.R07797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07797

namespace NOTTKernel.R07797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07797

namespace NOTTKernel.R07797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 17, 1249783862409451173377798320337888666010293750192476225601225809928309310838659821449913341369390455237276615686437916131478348763201379398946740936282541523504578392827874241680113660832651469755088134682378522374598037732721340480313784717732168225214805134757752702196756236884314908015491954804454720679560221691276426689981489083287480509316898956024323897720474352814238673587323017020372246777016961733433783769620691377116175599145834455340807235525046930711414125250922452571826436695215766009652350529479665037688487320669108284582884797341632577981143980622577532946)] 11 248043113927218335495128851675092993)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 17, 1249783862409451173377798320337888666010293750192476225601225809928309310838659821449913341369390455237276615686437916131478348763201379398946740936282541523504578392827874241680113660832651469755088134682378522374598037732721340480313784717732168225214805134757752702196756236884314908015491954804454720679560221691276426689981489083287480509316898956024323897720474352814238673587323017020372246777016961733433783769620691377116175599145834455340807235525046930711414125250922452571826436695215766009652350529479665037688487320669108284582884797341632577981143980622577532946)] 5 3361611037374495)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 104 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 8 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07797

namespace NOTTKernel.R07797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07797

namespace NOTTKernel.R07797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07797

namespace NOTTKernel.R07797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07797

namespace NOTTKernel.R07797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07797

namespace NOTTKernel.R07797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB004))
end NOTTKernel.R07797

namespace NOTTKernel.R07797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,47,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07797
