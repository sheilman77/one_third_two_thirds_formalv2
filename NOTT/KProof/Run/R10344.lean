import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,23,47,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007675925959,[],[[420419902301100000,0,3,4],[215669386377800000,0,6,7],[186395315524000000,0,7,8],[5412471818200000,7,3,4],[34632979716600000,4,6,7],[34632979716600000,4,7,8],[2706235909100000000,32,8,200,1849,9245,3],[8528806620000000,1,0],[8528806620000000,1,1],[8528806620000000,1,2],[8528806620000000,1,3],[8528806620000000,1,4],[8528806620000000,1,5],[8528806620000000,1,6],[8528806620000000,1,7],[8528806620000000,1,8]]⟩
def wire : List Int := (([9,7,-7347588404393,25,0,0,0,548923107774,0,0,1,1,0,548070227112,0,1,0,852880662,2,1,0,548070227112,0,1,0,852880662,3,2,1,547217346450,0,2,2,1705761324,1,1705761324,5,2,1,547217346450,0,1,1,1705761324,7,3,1,680891452830] ++ [0,2,5,-401022319140,3,-401022319140,15,4,1,4264403307,0,1,7,2706508198092,23,4,1,1271711372456,0,1,7,1840919344507,31,5,1,595084322933,0,2,23,3383135247615,15,-2954099598130,47,5,1,53837141113,0,1,15,-247863689030,63,6,1,644657060739,0,2,47,-3544919517756]) ++ ([31,-297436426836,87,5,1,899315885395,0,1,23,1861977435305,95,6,1,222688835872,0,2,87,4059762297138,31,2234372922366,127,7,1,272261573678,0,2,95,-347009164642,63,2606768409427,175,6,1,2558641984,0,1,47,2464364858552,191,7,1,593378561610,0,2,175,-4135739437382,63,2515643357681] ++ ([255,8,1,220983074549,0,2,191,2979163896488,127,410227993032,279,5,1,1050728297907,0,1,23,2968868527985,287,6,1,374101248384,0,2,279,4059762297138,31,3189851602534,319,7,1,423673986190,0,2,287,-347009164642,63,3410834677083,343,6,1,678332810846,0,2,279,2234372922366,87,3189851602534] ++ [351,7,1,1705761323,0,3,343,4736389346661,287,2606768409427,95,3410834677083,383,8,1,51278499129,0,3,351,-396581902448,319,2979163896488,127,3631817751632,447,8,1,372395487061,0,2,319,2566921856810,191,1767864596392,511,9,1,0,0,3,447,3351559383549,383,461506492161,255,1988847670941])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,87,95,127,175,191,255,279,287,319,343,351,383,447,511],25,511,-7347588404393,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,548923107774,0,3521105387552,[],[0,1,2,3,5,7,15,23,31,47,63,87,95,127,175,191,255,279,287,319,343,351,383,447,511]⟩] [⟨1,548070227112,0,3520252506890,[(0, 852880662)],[1,3,5,7,15,23,31,47,63,87,95,127,175,191,255,279,287,319,343,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,548070227112,0,3520252506890,[(0, 852880662)],[2,3,7,15,23,31,47,63,87,95,127,175,191,255,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend [⟨3,547217346450,0,3518546745566,[(2, 1705761324),(1, 1705761324)],[3,7,15,23,31,47,63,87,95,127,175,191,255,279,287,319,343,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,547217346450,0,3518546745566,[(1, 1705761324)],[5,7,15,23,31,47,63,87,95,127,175,191,255,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,680891452830,0,3919569064706,[(5, -401022319140),(3, -401022319140)],[7,15,23,31,47,63,87,95,127,175,191,255,279,287,319,343,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,4264403307,0,1213060866614,[(7, 2706508198092)],[15,31,47,63,95,127,175,191,255,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,1271711372456,0,7669574669312,[(7, 1840919344507)],[23,31,63,87,95,127,191,255,279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,595084322933,0,4286439421697,[(23, 3383135247615),(15, -2954099598130)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,53837141113,0,1460924555644,[(15, -247863689030)],[47,63,127,175,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,644657060739,0,5005844073400,[(47, -3544919517756),(31, -297436426836)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨11,899315885395,0,6111828796469,[(23, 1861977435305)],[87,95,127,255,343,351,383,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,222688835872,0,2052066499331,[(87, 4059762297138),(31, 2234372922366)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,272261573678,0,2399075663973,[(95, -347009164642),(63, 2606768409427)],[127,255,383,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨14,2558641984,0,832272130047,[(47, 2464364858552)],[175,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,593378561610,0,4968011567429,[(175, -4135739437382),(63, 2515643357681)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,220983074549,0,1988847670941,[(191, 2979163896488),(127, 410227993032)],[255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨17,1050728297907,0,6731455296278,[(23, 2968868527985)],[279,287,319,343,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,374101248384,0,2671692999140,[(279, 4059762297138),(31, 3189851602534)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,423673986190,0,3440670388649,[(287, -347009164642),(63, 3410834677083)],[319,383,447,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨20,678332810846,0,4801313936374,[(279, 2234372922366),(87, 3189851602534)],[343,351,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,1705761323,0,64924589713,[(343, 4736389346661),(287, 2606768409427),(95, 3410834677083)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,51278499129,0,461506492161,[(351, -396581902448),(319, 2979163896488),(127, 3631817751632)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,372395487061,0,3351559383549,[(319, 2566921856810),(191, 1767864596392)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 3351559383549),(383, 461506492161),(255, 1988847670941)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,87,95,127,175,191,255,279,287,319,343,351,383,447]⟩
def initial : Sparse.Cells := [(24, 120, 144844249697586),(23, 30, -31936522566678),(22, 60, 61389733381386),(21, 24, 50782995474684),(20, 6, -4665584957670),(19, 18, -41291412166377),(18, 9, -9037319033577),(17, 3, -8808792627165),(16, 30, -72511562281482),(15, 12, -58064078979585),(14, 3, -8469128141799),(13, 18, -57581553934329),(12, 9, -18090864392625),(11, 3, -12129465905205),(10, 9, -59828522744769),(9, 3, -15862222717455),(8, 6, -31546922913030),(7, 3, -17715398211120),(6, 3, -15118631650365),(5, 3, -23238156244641),(4, 1, -7345029762407),(3, 2, -14690059524814),(2, 1, -7346735523731),(1, 1, -7346735523731),(0, 1, -7347588404393)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,85,[]⟩]
def batchB001 : List Choice := [⟨5,81,[]⟩]
def batchB002 : List Choice := [⟨7,53,[]⟩]
def batchB003 : List Choice := [⟨15,73,[1,34,37,44,61,64,66,68,72]⟩,⟨23,0,[]⟩,⟨31,4,[]⟩]
def batchB006 : List Choice := [⟨47,17,[16]⟩,⟨63,4,[]⟩,⟨87,4,[]⟩,⟨95,4,[3]⟩,⟨127,3,[2]⟩,⟨175,3,[]⟩,⟨191,0,[]⟩,⟨255,1,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨343,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB006)))⟩
end NOTTKernel.R10344

namespace NOTTKernel.R10344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10344

namespace NOTTKernel.R10344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10344

namespace NOTTKernel.R10344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10344

namespace NOTTKernel.R10344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10344

namespace NOTTKernel.R10344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10344

namespace NOTTKernel.R10344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10344

namespace NOTTKernel.R10344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10344

namespace NOTTKernel.R10344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10344

namespace NOTTKernel.R10344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB006)))
end NOTTKernel.R10344

namespace NOTTKernel.R10344
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,23,47,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10344
