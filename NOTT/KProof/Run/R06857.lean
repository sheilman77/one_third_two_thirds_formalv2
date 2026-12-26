import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06857
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,11,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010116290417,[],[[199078877949700000,0,5,6],[6591883778350000,7,4,5],[61405531237600000,4,5,6],[1802334528263000000000,5,6,7],[3083522641688000,12,3,6],[92505518017100000000,25,7,20,173],[12645363020000000,1,0],[12645363020000000,1,1],[12645363020000000,1,2],[12645363020000000,1,3],[12645363020000000,1,4],[12645363020000000,1,5],[12645363020000000,1,6],[12645363020000000,1,7]]⟩
def wire : List Int := (([8,1,-9314378971667,24,0,0,0,1860226650755,0,0,1,1,1,1858962114453,0,1,0,1264536302,2,1,1,1858962114453,0,1,0,1264536302,3,2,1,1857697578151,0,2,2,2529072604,1,2529072604,5,2,1,2066242076203,0,1,1,-414559923500,7,3,1,2064977539901] ++ [0,2,5,3793608906,3,-621839885250,11,3,1,619948155165,0,1,3,3713248268958,15,4,1,827228116915,0,2,11,-829119847000,7,4950997691944,21,3,1,1241947890756,0,1,5,2472882556341,23,4,1,1240683354454,0,2,21,5058145208,7,3297176741788,31,5,1,2933931468,0,2]) ++ ([23,6188747114930,15,4121470927235,37,3,1,2065407378620,0,1,5,2504092749,39,4,1,2064142842318,0,2,37,5058145208,7,3338790332,47,5,1,826393419332,0,2,39,6188747114930,15,4173487915,53,4,1,1241113193173,0,2,37,3297176741788,21,3338790332,55,5,1,1239848656871,0,3] ++ ([53,6322681510,39,4121470927235,23,4173487915,63,6,1,2099233885,0,3,55,7426496537916,47,4945765112682,31,5008185498,75,4,1,666889289661,0,1,11,1803024241513,79,5,1,874169251411,0,2,75,-1036399808750,15,1756083107017,95,6,1,49875065964,0,2,79,4945765112682,31,1709141972521,111,6] ++ [1,873334553828,0,2,79,5008185498,47,-281646806976,127,7,1,49040368381,0,3,111,5770059298129,95,5842883081,63,-328587941472,223,7,1,834697583,0,1,95,343282578667,255,8,1,0,0,2,223,6677580664,127,392322947048])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,223,255],24,255,-9314378971667,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1860226650755,0,7078136149173,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,223,255]⟩] [⟨1,1858962114453,0,7076871612871,[(0, 1264536302)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,1858962114453,0,7076871612871,[(0, 1264536302)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,1857697578151,0,7074342540267,[(2, 2529072604),(1, 2529072604)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2066242076203,0,8735431007553,[(1, -414559923500)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2064977539901,0,9141211810253,[(5, 3793608906),(3, -621839885250)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,619948155165,0,3361094271309,[(3, 3713248268958)],[11,15,31,47,63,75,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,827228116915,0,4190214118309,[(11, -829119847000),(7, 4950997691944)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,1241947890756,0,6262548451212,[(5, 2472882556341)],[21,23,31,53,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1240683354454,0,6257490306004,[(21, 5058145208),(7, 3297176741788)],[23,31,55,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2933931468,0,68743191074,[(23, 6188747114930),(15, 4121470927235)],[31,63,95,127,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨11,2065407378620,0,10793730966790,[(5, 2504092749)],[37,39,47,53,55,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,2064142842318,0,11198247233188,[(37, 5058145208),(7, 3338790332)],[39,47,55,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,826393419332,0,5009500118258,[(39, 6188747114930),(15, 4173487915)],[47,63,111,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,1241113193173,0,7496554225002,[(37, 3297176741788),(21, 3338790332)],[53,55,63,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,1239848656871,0,7490231543492,[(53, 6322681510),(39, 4121470927235),(23, 4173487915)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2099233885,0,63735005576,[(55, 7426496537916),(47, 4945765112682),(31, 5008185498)],[63,127,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨17,666889289661,0,4259325463263,[(11, 1803024241513)],[75,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,874169251411,0,5295725272013,[(75, -1036399808750),(15, 1756083107017)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,49875065964,0,349960159331,[(79, 4945765112682),(31, 1709141972521)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,873334553828,0,6162382245177,[(79, 5008185498),(47, -281646806976)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨21,49040368381,0,392322947048,[(111, 5770059298129),(95, 5842883081),(63, -328587941472)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨22,834697583,0,6677580664,[(95, 343282578667)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 6677580664),(127, 392322947048)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,75,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(23, 76, 68118192190667),(22, 16, 17852249327592),(21, 60, 26619724749571),(20, 16, -73081048951401),(19, 16, 12359728068920),(18, 7, -28469661838750),(17, 2, -7588625704580),(16, 28, 4127073093908),(15, 10, -63409985186726),(14, 2, -13679446536520),(13, 9, -42111623148353),(12, 4, -39298826995893),(11, 1, -9725170266116),(10, 9, -9173243633793),(9, 4, -26946934677933),(8, 1, -7254791802524),(7, 5, -27588652051755),(6, 2, -11194674187606),(5, 3, -29588731245981),(4, 1, -9727674358865),(3, 2, -18621170725522),(2, 1, -9313114435365),(1, 1, -9313114435365),(0, 1, -9314378971667)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,3,[]⟩,⟨2,3,[]⟩,⟨3,4,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,24,[8,9,10,11]⟩,⟨15,12,[2,3,4]⟩,⟨21,5,[]⟩,⟨23,4,[]⟩,⟨31,31,[1,2,3,4,5,9,10,14,15,19,20,24]⟩]
def batchB010 : List Choice := [⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB010)⟩
end NOTTKernel.R06857

namespace NOTTKernel.R06857
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06857

namespace NOTTKernel.R06857
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06857

namespace NOTTKernel.R06857
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06857

namespace NOTTKernel.R06857
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06857

namespace NOTTKernel.R06857
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06857

namespace NOTTKernel.R06857
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB010)
end NOTTKernel.R06857

namespace NOTTKernel.R06857
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,11,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06857
