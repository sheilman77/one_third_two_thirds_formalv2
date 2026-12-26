import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,127,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10065352783474,[],[[52239946508740000,7,7,8],[477600534912600000,6,8],[72614203860000000,1,0],[72614203860000000,1,1],[72614203860000000,1,2],[72614203860000000,1,3],[72614203860000000,1,4],[72614203860000000,1,5],[72614203860000000,1,6],[72614203860000000,1,7],[72614203860000000,1,8]]⟩
def wire : List Int := (([9,7,-46468974355811,22,0,0,0,4841358132598,0,0,1,1,0,4834096712212,0,1,0,7261420386,2,1,0,4834096712212,0,1,0,7261420386,3,2,1,4826835291826,0,2,2,14522840772,1,14522840772,5,2,1,6569427659770,0,1,1,-3470661895116,7,3,1,6562166239384] ++ [0,2,5,21784261158,3,-5205992842674,15,4,1,6554904818998,0,1,7,29045681544,31,5,1,6547643398612,0,1,15,36307101930,47,5,1,6547643398612,0,1,15,36307101930,63,6,1,6540381978226,0,2,47,43568522316,31,43568522316,95,6,1,6540381978226,0,1,31,43568522316]) ++ ([127,7,1,6533120557840,0,2,95,50829942702,63,50829942702,255,8,1,3440616106,0,1,127,52237439533872,261,3,1,6565987043664,0,1,5,10321848318,263,4,1,6558725623278,0,2,261,29045681544,7,13762464424,271,5,1,6551464202892,0,2,263,36307101930,15,17203080530,287,6] ++ ([1,6544202782506,0,2,271,43568522316,31,20643696636,303,6,1,6544202782506,0,2,271,43568522316,47,20643696636,319,7,1,6536941362120,0,3,303,50829942702,287,50829942702,63,24084312742,351,7,1,6536941362120,0,2,287,50829942702,95,24084312742,383,8,1,6529679941734,0,3,351,58091363088] ++ [319,58091363088,127,27524928848,511,9,1,0,0,2,383,58767119475606,255,30965544954])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,255,261,263,271,287,303,319,351,383,511],22,511,-46468974355811,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4841358132598,0,47243947745802,[],[0,1,2,3,5,7,15,31,47,63,95,127,255,261,263,271,287,303,319,351,383,511]⟩] [⟨1,4834096712212,0,47236686325416,[(0, 7261420386)],[1,3,5,7,15,31,47,63,95,127,255,261,263,271,287,303,319,351,383,511]⟩]) (HAppend.hAppend [⟨2,4834096712212,0,47236686325416,[(0, 7261420386)],[2,3,7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511]⟩] (HAppend.hAppend [⟨3,4826835291826,0,47222163484644,[(2, 14522840772),(1, 14522840772)],[3,7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6569427659770,0,52449940588476,[(1, -3470661895116)],[5,7,15,31,47,63,95,127,255,261,263,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6562166239384,0,52428156327318,[(5, 21784261158),(3, -5205992842674)],[7,15,31,47,63,95,127,255,263,271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6554904818998,0,52399110645774,[(7, 29045681544)],[15,31,47,63,95,127,255,271,287,303,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6547643398612,0,52362803543844,[(15, 36307101930)],[31,63,95,127,255,287,319,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,6547643398612,0,52362803543844,[(15, 36307101930)],[47,63,127,255,303,319,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6540381978226,0,52319235021528,[(47, 43568522316),(31, 43568522316)],[63,127,255,319,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨10,6540381978226,0,52319235021528,[(31, 43568522316)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,6533120557840,0,52268405078826,[(95, 50829942702),(63, 50829942702)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨12,3440616106,0,30965544954,[(127, 52237439533872)],[255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨13,6565987043664,0,58984962087186,[(5, 10321848318)],[261,263,271,287,303,319,351,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,6558725623278,0,58955916405642,[(261, 29045681544),(7, 13762464424)],[263,271,287,303,319,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,6551464202892,0,58919609303712,[(263, 36307101930),(15, 17203080530)],[271,287,303,319,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,6544202782506,0,58876040781396,[(271, 43568522316),(31, 20643696636)],[287,319,351,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,6544202782506,0,58876040781396,[(271, 43568522316),(47, 20643696636)],[303,319,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,6536941362120,0,58825210838694,[(303, 50829942702),(287, 50829942702),(63, 24084312742)],[319,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,6536941362120,0,58825210838694,[(287, 50829942702),(95, 24084312742)],[351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨20,6529679941734,0,58767119475606,[(351, 58091363088),(319, 58091363088),(127, 27524928848)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(383, 58767119475606),(255, 30965544954)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,255,261,263,271,287,303,319,351,383]⟩
def initial : Sparse.Cells := [(21, 57, 394428595035855),(20, 48, -2438595677406984),(19, 13, -660965285610455),(18, 26, -1321930571220910),(17, 10, -508655645449034),(16, 10, -508655645449034),(15, 7, -356001658101539),(14, 4, -203068676351444),(13, 1, -49922052982223),(12, 9, 11923847709165),(11, 9, -458213108095683),(10, 3, -152890192526667),(9, 6, -305780385053334),(8, 3, -153020898093615),(7, 3, -153020898093615),(6, 3, -153129819399405),(5, 3, -153216956444037),(4, 1, -49932374830541),(3, 2, -92894380189306),(2, 1, -46461712935425),(1, 1, -46461712935425),(0, 1, -46468974355811)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10669

namespace NOTTKernel.R10669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10669

namespace NOTTKernel.R10669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10669

namespace NOTTKernel.R10669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10669

namespace NOTTKernel.R10669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10669

namespace NOTTKernel.R10669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10669

namespace NOTTKernel.R10669
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,127,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10669
