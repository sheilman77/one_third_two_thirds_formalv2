import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,127,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10090909090909,[],[[144528428203600000,0,7,8],[44689789150390000,7,7,8],[408573680292500000,6,8],[101010101010000000,1,0],[101010101010000000,1,1],[101010101010000000,1,2],[101010101010000000,1,3],[101010101010000000,1,4],[101010101010000000,1,5],[101010101010000000,1,6],[101010101010000000,1,7],[101010101010000000,1,8]]⟩
def wire : List Int := (([9,3,-39526900036686,20,0,0,0,4176645893833,0,0,1,1,1,5657283115737,0,1,0,-1480637221904,2,1,1,4166544883732,0,1,0,10101010101,3,2,1,5647182105636,0,2,2,-2961274443808,1,20202020202,5,2,1,5647182105636,0,1,1,20202020202,7,3,1,5637081095535] ++ [0,2,5,30303030303,3,30303030303,15,4,1,5626980085434,0,1,7,40404040404,31,5,1,5616879075333,0,1,15,50505050505,63,6,1,5606778065232,0,1,31,60606060606,127,7,1,5596677055131,0,1,63,70707070707,255,8,1,6832420659,0,1,127,44718757075776,257,2]) ++ ([1,5650450695078,0,1,1,1458949123354,259,3,1,5640349684977,0,2,257,30303030303,3,1465781544013,261,3,1,5640349684977,0,2,257,30303030303,5,1465781544013,263,4,1,5630248674876,0,3,261,40404040404,259,40404040404,7,1472613964672,271,5,1,5620147664775,0,2,263,50505050505,15,1479446385331] ++ [287,6,1,5610046654674,0,2,271,60606060606,31,1486278805990,319,7,1,5599945644573,0,2,287,70707070707,63,1493111226649,383,8,1,5589844634472,0,2,319,80808080808,127,1499943647308,511,9,1,0,0,2,383,50308601710248,255,61491785931]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,255,257,259,261,263,271,287,319,383,511],20,511,-39526900036686,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4176645893833,0,42081600680525,[],[0,1,2,3,5,7,15,31,63,127,255,257,259,261,263,271,287,319,383,511]⟩] [⟨1,5657283115737,0,45052976134434,[(0, -1480637221904)],[1,3,5,7,15,31,63,127,255,257,259,261,263,271,287,319,383,511]⟩]) (HAppend.hAppend [⟨2,4166544883732,0,42071499670424,[(0, 10101010101)],[2,3,7,15,31,63,127,255,259,263,271,287,319,383,511]⟩] [⟨3,5647182105636,0,45032774114232,[(2, -2961274443808),(1, 20202020202)],[3,7,15,31,63,127,255,259,263,271,287,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5647182105636,0,45032774114232,[(1, 20202020202)],[5,7,15,31,63,127,255,261,263,271,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5637081095535,0,45002471083929,[(5, 30303030303),(3, 30303030303)],[7,15,31,63,127,255,263,271,287,319,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5626980085434,0,44962067043525,[(7, 40404040404)],[15,31,63,127,255,271,287,319,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5616879075333,0,44911561993020,[(15, 50505050505)],[31,63,127,255,287,319,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,5606778065232,0,44850955932414,[(31, 60606060606)],[63,127,255,319,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨9,5596677055131,0,44780248861707,[(63, 70707070707)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨10,6832420659,0,61491785931,[(127, 44718757075776)],[255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,5650450695078,0,50641935043581,[(1, 1458949123354)],[257,259,261,263,271,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,5640349684977,0,50611632013278,[(257, 30303030303),(3, 1465781544013)],[259,263,271,287,319,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,5640349684977,0,50611632013278,[(257, 30303030303),(5, 1465781544013)],[261,263,271,287,319,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,5630248674876,0,50571227972874,[(261, 40404040404),(259, 40404040404),(7, 1472613964672)],[263,271,287,319,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,5620147664775,0,50520722922369,[(263, 50505050505),(15, 1479446385331)],[271,287,319,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨16,5610046654674,0,50460116861763,[(271, 60606060606),(31, 1486278805990)],[287,319,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5599945644573,0,50389409791056,[(287, 70707070707),(63, 1493111226649)],[319,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,5589844634472,0,50308601710248,[(319, 80808080808),(127, 1499943647308)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨19,0,0,0,[(383, 50308601710248),(255, 61491785931)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,63,127,255,257,259,261,263,271,287,319,383]⟩
def initial : Sparse.Cells := [(19, 23, 223362166035551),(18, 20, -793455446564936),(17, 17, -675633846691002),(16, 14, -557195789959132),(15, 11, -438232185460235),(14, 8, -318833942285220),(13, 2, -79039838799308),(12, 3, -120052130725688),(11, 1, -39548588135236),(10, 3, 10461103037734),(9, 3, -123695168189594),(8, 3, -123907289401715),(7, 3, -124089107583533),(6, 3, -124240622735048),(5, 3, -124361834856260),(4, 1, -40987335238388),(3, 2, -83465408708781),(2, 1, -39516799026585),(1, 1, -41007537258590),(0, 1, -39526900036686)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨255,0,[]⟩,⟨257,0,[]⟩,⟨259,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08023

namespace NOTTKernel.R08023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08023

namespace NOTTKernel.R08023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08023

namespace NOTTKernel.R08023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08023

namespace NOTTKernel.R08023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08023

namespace NOTTKernel.R08023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08023

namespace NOTTKernel.R08023
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,127,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08023
