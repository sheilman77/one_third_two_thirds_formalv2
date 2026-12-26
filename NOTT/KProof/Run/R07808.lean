import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07808
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,63,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10029321337744,[],[[41355913066420000,7,3,4],[17288173867160000,7,7,8],[411354652238000000,26,6,5000,37427],[103940902272600000000,26,8,20,177],[32579264160000000,1,0],[32579264160000000,1,1],[32579264160000000,1,2],[32579264160000000,1,3],[32579264160000000,1,4],[32579264160000000,1,5],[32579264160000000,1,6],[32579264160000000,1,7],[32579264160000000,1,8]]⟩
def wire : List Int := (([9,1,-32026066233451,22,0,0,0,4164912644384,0,0,1,1,1,4161654717968,0,1,0,3257926416,2,1,1,4161654717968,0,1,0,3257926416,3,2,1,4158396791552,0,2,2,6515852832,1,6515852832,5,2,1,4158396791552,0,1,1,6515852832,7,3,1,5183040084402] ++ [0,2,5,-3073929878550,3,-3073929878550,15,4,1,16289632079,0,1,7,20667001809292,23,4,1,9745071026097,0,1,7,-18248123766780,31,5,1,4578320573774,0,2,23,25833752261615,15,-22810154708475,47,5,1,13031705663,0,1,15,16289632080,63,6,1,4575062647358,0,2,47,-27372185650170]) ++ ([31,19547558496,95,6,1,2518289386168,0,1,31,12360187125636,127,7,1,2515031459752,0,2,95,22805484912,63,14420218313242,191,7,1,2413289772758,0,1,63,15132410122200,255,8,1,353258585152,0,2,191,16480249500848,127,17294182996800,279,5,1,9391812440945,0,1,23,1766292925760,287,6] ++ ([1,4225061988622,0,2,279,31000502713938,31,2119551510912,319,7,1,4221804062206,0,2,287,22805484912,63,2472810096064,351,7,1,2165030801016,0,2,287,14420218313242,95,2472810096064,383,8,1,2161772874600,0,3,351,26063411328,319,16480249500848,127,2826068681216,447,8,1,2060031187606,0,2,319,17294182996800] ++ [191,2826068681216,511,9,1,0,0,3,447,18540280688454,383,19455955871400,255,3179327266368])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511],22,511,-32026066233451,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4164912644384,0,25038936581316,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩] [⟨1,4161654717968,0,25035678654900,[(0, 3257926416)],[1,3,5,7,15,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,4161654717968,0,25035678654900,[(0, 3257926416)],[2,3,7,15,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,4158396791552,0,25029162802068,[(2, 6515852832),(1, 6515852832)],[3,7,15,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4158396791552,0,25029162802068,[(1, 6515852832)],[5,7,15,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5183040084402,0,28103092680618,[(5, -3073929878550),(3, -3073929878550)],[7,15,23,31,47,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,16289632079,0,7436090871326,[(7, 20667001809292)],[15,31,47,63,95,127,191,255,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,9745071026097,0,58690255135331,[(7, -18248123766780)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,4578320573774,0,32856502873716,[(23, 25833752261615),(15, -22810154708475)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,13031705663,0,7419801239246,[(15, 16289632080)],[47,63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,4575062647358,0,34791986889416,[(47, -27372185650170),(31, 19547558496)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,2518289386168,0,20496315748080,[(31, 12360187125636)],[95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,2515031459752,0,20473510263168,[(95, 22805484912),(63, 14420218313242)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨13,2413289772758,0,19659576767216,[(63, 15132410122200)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,353258585152,0,3179327266368,[(191, 16480249500848),(127, 17294182996800)],[255,511]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨15,9391812440945,0,64902740309908,[(23, 1766292925760)],[279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,4225061988622,0,33902237595970,[(279, 31000502713938),(31, 2119551510912)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,4221804062206,0,35834463685254,[(287, 22805484912),(63, 2472810096064)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,2165030801016,0,19482019282728,[(287, 14420218313242),(95, 2472810096064)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2161772874600,0,19455955871400,[(351, 26063411328),(319, 16480249500848),(127, 2826068681216)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,2060031187606,0,18540280688454,[(319, 17294182996800),(191, 2826068681216)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 18540280688454),(383, 19455955871400),(255, 3179327266368)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,191,255,279,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(21, 99, 310033642417263),(20, 27, -386697049088145),(19, 48, -728971375168740),(18, 15, -218645208583779),(17, 18, -540184680778050),(16, 9, -243211249523595),(15, 3, -154716159521319),(14, 24, -85075248134142),(13, 9, -183242280383439),(12, 15, -309567958210335),(11, 6, -120052784455746),(10, 9, -319433971483239),(9, 3, -43220792674143),(8, 6, -194213907209562),(7, 3, -160015038298599),(6, 3, -43269661570383),(5, 3, -105270666998259),(4, 1, -32016292454203),(3, 2, -64032584908406),(2, 1, -32022808307035),(1, 1, -32022808307035),(0, 1, -32026066233451)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,25,[]⟩,⟨2,19,[]⟩,⟨3,13,[]⟩,⟨5,13,[]⟩,⟨7,8,[]⟩,⟨15,4,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,1,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def batchB013 : List Choice := [⟨255,1,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB013)⟩
end NOTTKernel.R07808

namespace NOTTKernel.R07808
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07808

namespace NOTTKernel.R07808
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07808

namespace NOTTKernel.R07808
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07808

namespace NOTTKernel.R07808
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07808

namespace NOTTKernel.R07808
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07808

namespace NOTTKernel.R07808
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB013)
end NOTTKernel.R07808

namespace NOTTKernel.R07808
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,63,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07808
