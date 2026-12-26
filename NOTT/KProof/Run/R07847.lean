import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07847
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,63,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024705327906,[],[[17011985109210000,7,7,8],[1151642195091800000,26,6,5000,37427],[127029525681000000000,26,8,20,177],[27450364340000000,1,0],[27450364340000000,1,1],[27450364340000000,1,2],[27450364340000000,1,3],[27450364340000000,1,4],[27450364340000000,1,5],[27450364340000000,1,6],[27450364340000000,1,7],[27450364340000000,1,8]]⟩
def wire : List Int := (([9,1,-65177110092832,19,0,0,0,8323506816984,0,0,1,1,1,8320761780550,0,1,0,2745036434,2,1,1,8320761780550,0,1,0,2745036434,3,2,1,8318016744116,0,2,2,5490072868,1,5490072868,5,2,1,8318016744116,0,1,1,5490072868,7,3,1,8315271707682] ++ [0,2,5,8235109302,3,8235109302,15,4,1,8312526671248,0,1,7,10980145736,23,4,1,8312526671248,0,1,7,10980145736,31,5,1,8309781634814,0,2,23,13725182170,15,13725182170,47,5,1,8732614524704,0,1,15,-2100439267280,63,6,1,8729869488270,0,2,47,16470218604]) ++ ([31,-2520527120736,127,7,1,2968913476377,0,1,63,40326692083251,191,7,1,6603093051026,0,1,63,14887435060708,255,8,1,842137039133,0,2,191,46087648095144,127,17014211497952,303,6,1,7890477485571,0,1,47,5052822234798,319,7,1,7887732449137,0,2,303,19215255038,63,5894959273931,383,8] ++ [1,2126776437244,0,2,319,46087648095144,127,6737096313064,447,8,1,5760956011893,0,2,319,17014211497952,191,6737096313064,511,9,1,0,0,3,447,51848604107037,383,19140987935196,255,7579233352197]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,191,255,303,319,383,447,511],19,511,-65177110092832,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,8323506816984,0,62440785359174,[],[0,1,2,3,5,7,15,23,31,47,63,127,191,255,303,319,383,447,511]⟩] [⟨1,8320761780550,0,62438040322740,[(0, 2745036434)],[1,3,5,7,15,23,31,47,63,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,8320761780550,0,62438040322740,[(0, 2745036434)],[2,3,7,15,23,31,47,63,127,191,255,303,319,383,447,511]⟩] [⟨3,8318016744116,0,62432550249872,[(2, 5490072868),(1, 5490072868)],[3,7,15,23,31,47,63,127,191,255,303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,8318016744116,0,62432550249872,[(1, 5490072868)],[5,7,15,23,31,47,63,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,8315271707682,0,62424315140570,[(5, 8235109302),(3, 8235109302)],[7,15,23,31,47,63,127,191,255,303,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,8312526671248,0,62413334994834,[(7, 10980145736)],[15,31,47,63,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,8312526671248,0,62413334994834,[(7, 10980145736)],[23,31,63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,8309781634814,0,62399609812664,[(23, 13725182170),(15, 13725182170)],[31,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,8732614524704,0,64936607152004,[(15, -2100439267280)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,8729869488270,0,64920136933400,[(47, 16470218604),(31, -2520527120736)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,2968913476377,0,24593444850149,[(63, 40326692083251)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,6603093051026,0,53666881447341,[(63, 14887435060708)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,842137039133,0,7579233352197,[(191, 46087648095144),(127, 17014211497952)],[255,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,7890477485571,0,65247851285378,[(47, 5052822234798)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,7887732449137,0,65228636030340,[(303, 19215255038),(63, 5894959273931)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,2126776437244,0,19140987935196,[(319, 46087648095144),(127, 6737096313064)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,5760956011893,0,51848604107037,[(319, 17014211497952),(191, 6737096313064)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 51848604107037),(383, 19140987935196),(255, 7579233352197)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,127,191,255,303,319,383,447]⟩
def initial : Sparse.Cells := [(18, 60, 154671666799899),(17, 21, -949967543380761),(16, 21, -372132991011570),(15, 12, -741119207386281),(14, 3, -186591830282922),(13, 18, -150435432034209),(12, 9, -473652740787480),(11, 9, -244699427584593),(10, 9, -607639656333852),(9, 3, -201750296987316),(8, 6, -390815607277932),(7, 3, -195448979185476),(6, 3, -195448979185476),(5, 3, -195481919622684),(4, 1, -65168874983530),(3, 2, -130337749967060),(2, 1, -65174365056398),(1, 1, -65174365056398),(0, 1, -65177110092832)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07847

namespace NOTTKernel.R07847
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07847

namespace NOTTKernel.R07847
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07847

namespace NOTTKernel.R07847
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07847

namespace NOTTKernel.R07847
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07847

namespace NOTTKernel.R07847
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07847

namespace NOTTKernel.R07847
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,63,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07847
