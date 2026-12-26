import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,63,127,5],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090908,[],[[56021719254100000,0,7,8],[47198914037290000,8,7,8],[235994570186450000000,25,8,20,189],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,1,-32822392724981,22,0,0,0,4810800494638,0,0,1,1,1,4800699484537,0,1,0,10101010101,2,1,1,4800699484537,0,1,0,10101010101,3,2,1,4790598474436,0,2,2,20202020202,1,20202020202,5,2,1,4790598474436,0,1,1,20202020202,7,3,1,4780497464335] ++ [0,2,5,30303030303,3,30303030303,15,4,1,4770396454234,0,1,7,40404040404,23,4,1,4770396454234,0,1,7,40404040404,31,5,1,4760295444133,0,2,23,50505050505,15,50505050505,47,5,1,4760295444133,0,1,15,50505050505,63,6,1,4750194434032,0,2,47,60606060606]) ++ ([31,60606060606,127,7,1,4740093423931,0,1,63,70707070707,255,8,1,10101010101,0,1,127,37839939310640,261,3,1,4780497464335,0,1,5,590520222844,263,4,1,4770396454234,0,2,261,40404040404,7,600621232945,271,5,1,4760295444133,0,2,263,50505050505,15,610722243046,279,5] ++ ([1,4760295444133,0,2,263,50505050505,23,610722243046,287,6,1,4750194434032,0,3,279,60606060606,271,60606060606,31,620823253147,303,6,1,4750194434032,0,2,271,60606060606,47,620823253147,319,7,1,4740093423931,0,3,303,70707070707,287,70707070707,63,630924263248,383,8,1,4729992413830,0,2] ++ [319,80808080808,127,641025273349,511,9,1,0,0,2,383,42569931724470,255,90909090909])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,127,255,261,263,271,279,287,303,319,383,511],22,511,-32822392724981,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4810800494638,0,38213676684377,[],[0,1,2,3,5,7,15,23,31,47,63,127,255,261,263,271,279,287,303,319,383,511]⟩] [⟨1,4800699484537,0,38203575674276,[(0, 10101010101)],[1,3,5,7,15,23,31,47,63,127,255,261,263,271,279,287,303,319,383,511]⟩]) (HAppend.hAppend [⟨2,4800699484537,0,38203575674276,[(0, 10101010101)],[2,3,7,15,23,31,47,63,127,255,263,271,279,287,303,319,383,511]⟩] (HAppend.hAppend [⟨3,4790598474436,0,38183373654074,[(2, 20202020202),(1, 20202020202)],[3,7,15,23,31,47,63,127,255,263,271,279,287,303,319,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4790598474436,0,38183373654074,[(1, 20202020202)],[5,7,15,23,31,47,63,127,255,261,263,271,279,287,303,319,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4780497464335,0,38153070623771,[(5, 30303030303),(3, 30303030303)],[7,15,23,31,47,63,127,255,263,271,279,287,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4770396454234,0,38112666583367,[(7, 40404040404)],[15,31,47,63,127,255,271,287,303,319,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4770396454234,0,38112666583367,[(7, 40404040404)],[23,31,63,127,255,279,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,4760295444133,0,38062161532862,[(23, 50505050505),(15, 50505050505)],[31,63,127,255,287,319,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4760295444133,0,38062161532862,[(15, 50505050505)],[47,63,127,255,303,319,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,4750194434032,0,38001555472256,[(47, 60606060606),(31, 60606060606)],[63,127,255,319,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨11,4740093423931,0,37930848401549,[(63, 70707070707)],[127,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨12,10101010101,0,90909090909,[(127, 37839939310640)],[255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨13,4780497464335,0,42872962027500,[(5, 590520222844)],[261,263,271,279,287,303,319,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,4770396454234,0,42832557987096,[(261, 40404040404),(7, 600621232945)],[263,271,279,287,303,319,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,4760295444133,0,42782052936591,[(263, 50505050505),(15, 610722243046)],[271,287,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,4760295444133,0,42782052936591,[(263, 50505050505),(23, 610722243046)],[279,287,319,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,4750194434032,0,42721446875985,[(279, 60606060606),(271, 60606060606),(31, 620823253147)],[287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,4750194434032,0,42721446875985,[(271, 60606060606),(47, 620823253147)],[303,319,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4740093423931,0,42650739805278,[(303, 70707070707),(287, 70707070707),(63, 630924263248)],[319,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,4729992413830,0,42569931724470,[(319, 80808080808),(127, 641025273349)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(383, 42569931724470),(255, 90909090909)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,127,255,261,263,271,279,287,303,319,383]⟩
def initial : Sparse.Cells := [(21, 57, 560748398306532),(20, 48, -1531129880102592),(19, 39, -1247194542734868),(18, 10, -320500543203190),(17, 20, -641001086406380),(16, 7, -224774622666475),(15, 7, -224774622666475),(14, 4, -128644661725720),(13, 1, -32201569471834),(12, 9, 47703373816383),(11, 9, -292856079979377),(10, 9, -293492443615740),(9, 3, -98012632720398),(8, 6, -196025265440796),(7, 3, -98164147871913),(6, 3, -98164147871913),(5, 3, -98285359993125),(4, 1, -32792089694678),(3, 2, -65584179389356),(2, 1, -32812291714880),(1, 1, -32812291714880),(0, 1, -32822392724981)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07855

namespace NOTTKernel.R07855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07855

namespace NOTTKernel.R07855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07855

namespace NOTTKernel.R07855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07855

namespace NOTTKernel.R07855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07855

namespace NOTTKernel.R07855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07855

namespace NOTTKernel.R07855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,63,127,5],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07855
