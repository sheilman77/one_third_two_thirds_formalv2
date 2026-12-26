import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07264
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,63,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10050745440971,[],[[21438502717800000,4,6,7],[50016223702850000,7,7,8],[478399260253800000,6,8],[56383823300000000,1,0],[56383823300000000,1,1],[56383823300000000,1,2],[56383823300000000,1,3],[56383823300000000,1,4],[56383823300000000,1,5],[56383823300000000,1,6],[56383823300000000,1,7],[56383823300000000,1,8]]⟩
def wire : List Int := (([9,3,-46639269257520,32,0,0,0,4834738043505,0,0,1,1,1,6517164213346,0,1,0,-1682426169841,2,1,1,4829099661175,0,1,0,5638382330,3,2,1,6511525831016,0,2,2,-3364852339682,1,11276764660,5,2,1,6511525831016,0,1,1,11276764660,7,3,1,6505887448686] ++ ([0,2,5,16915146990,3,16915146990,11,3,1,6505887448686,0,1,3,16915146990,15,4,1,6500249066356,0,2,11,22553529320,7,22553529320,21,3,1,6505887448686,0,1,5,16915146990,23,4,1,6500249066356,0,2,21,22553529320,7,22553529320,31,5,1,6510217914005,0,2] ++ [23,-49844238245,15,-49844238245,47,5,1,6494610684026,0,1,15,28191911650,63,6,1,6520186761654,0,2,47,-153456465768,31,-59813085894,95,6,1,6274587274519,0,1,31,1413783836916,127,7,1,6284556122168,0,2,95,-69781933543,63,1649414476402,191,7,1,468550566105,0,1,63,42361453368843])) ++ (([255,8,1,232919926619,0,2,191,1885045115888,127,48413089564392,257,2,1,6284244286727,0,1,1,465839853238,259,3,1,6278605904397,0,2,257,16915146990,3,698759779857,261,3,1,6278605904397,0,2,257,16915146990,5,698759779857,263,4,1,6272967522067,0,3,261,22553529320,259,22553529320] ++ [7,931679706476,267,4,1,6272967522067,0,2,259,22553529320,11,931679706476,271,5,1,6267329139737,0,3,267,28191911650,263,28191911650,15,1164599633095,277,4,1,6272967522067,0,2,261,22553529320,21,931679706476,279,5,1,6267329139737,0,3,277,28191911650,263,28191911650,23,1164599633095,287,6]) ++ ([1,6277297987386,0,3,279,-59813085894,271,-59813085894,31,1397519559714,303,6,1,6261690757407,0,2,271,33830293980,47,1397519559714,319,7,1,6287266835035,0,3,303,-179032543396,287,-69781933543,63,1630439486333,351,7,1,6041667347900,0,2,287,1649414476402,95,1630439486333,383,8,1,6051636195549,0,3] ++ [351,-79750781192,319,1885045115888,127,1863359412952,447,8,1,235630639486,0,2,319,48413089564392,191,1863359412952,511,9,1,0,0,3,447,2120675755374,383,54464725759941,255,2096279339571])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,257,259,261,263,267,271,277,279,287,303,319,351,383,447,511],32,511,-46639269257520,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4834738043505,0,42897767989142,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,257,259,261,263,267,271,277,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,6517164213346,0,46268258711154,[(0, -1682426169841)],[1,3,5,7,11,15,21,23,31,47,63,95,127,191,255,257,259,261,263,267,271,277,279,287,303,319,351,383,447,511]⟩] [⟨2,4829099661175,0,42892129606812,[(0, 5638382330)],[2,3,7,11,15,23,31,47,63,95,127,191,255,259,263,267,271,279,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6511525831016,0,46256981946494,[(2, -3364852339682),(1, 11276764660)],[3,7,11,15,23,31,47,63,95,127,191,255,259,263,267,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6511525831016,0,46256981946494,[(1, 11276764660)],[5,7,15,21,23,31,47,63,95,127,191,255,261,263,271,277,279,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,6505887448686,0,46240066799504,[(5, 16915146990),(3, 16915146990)],[7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,6505887448686,0,46240066799504,[(3, 16915146990)],[11,15,31,47,63,95,127,191,255,267,271,287,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6500249066356,0,46217513270184,[(11, 22553529320),(7, 22553529320)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,6505887448686,0,46255674029483,[(5, 16915146990)],[21,23,31,63,95,127,191,255,277,279,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,6500249066356,0,46233120500163,[(21, 22553529320),(7, 22553529320)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6510217914005,0,46282964738408,[(23, -49844238245),(15, -49844238245)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,6494610684026,0,46189321358534,[(15, 28191911650)],[47,63,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,6520186761654,0,46342777824302,[(47, -153456465768),(31, -59813085894)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,6274587274519,0,50439586970420,[(31, 1413783836916)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,6284556122168,0,50509368903963,[(95, -69781933543),(63, 1649414476402)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,468550566105,0,3981324455459,[(63, 42361453368843)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,232919926619,0,2096279339571,[(191, 1885045115888),(127, 48413089564392)],[255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,6284244286727,0,50456223658310,[(1, 465839853238)],[257,259,261,263,267,271,277,279,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,6278605904397,0,50439308511320,[(257, 16915146990),(3, 698759779857)],[259,263,267,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,6278605904397,0,50439308511320,[(257, 16915146990),(5, 698759779857)],[261,263,271,277,279,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6272967522067,0,50416754982000,[(261, 22553529320),(259, 22553529320),(7, 931679706476)],[263,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨21,6272967522067,0,50416754982000,[(259, 22553529320),(11, 931679706476)],[267,271,287,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,6267329139737,0,50388563070350,[(267, 28191911650),(263, 28191911650),(15, 1164599633095)],[271,287,303,319,351,383,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨23,6272967522067,0,50432362211979,[(261, 22553529320),(21, 931679706476)],[277,279,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,6267329139737,0,50404170300329,[(277, 28191911650),(263, 28191911650),(23, 1164599633095)],[279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,6277297987386,0,50463983386223,[(279, -59813085894),(271, -59813085894),(31, 1397519559714)],[287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,6261690757407,0,50354732776370,[(271, 33830293980),(47, 1397519559714)],[303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,6287266835035,0,50533765319766,[(303, -179032543396),(287, -69781933543),(63, 1630439486333)],[319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,6041667347900,0,54384974978749,[(287, 1649414476402),(95, 1630439486333)],[351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,6051636195549,0,54464725759941,[(351, -79750781192),(319, 1885045115888),(127, 1863359412952)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨30,235630639486,0,2120675755374,[(319, 48413089564392),(191, 1863359412952)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨31,0,0,0,[(447, 2120675755374),(383, 54464725759941),(255, 2096279339571)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,257,259,261,263,267,271,277,279,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(31, 283, 1507185664298217),(30, 93, -21902841602246),(29, 153, -7035294510557077),(28, 51, -2352555233356737),(27, 79, -3779837434876174),(26, 23, -1100490827123127),(25, 42, -2009277309596625),(24, 15, -716432361386022),(23, 3, -142767316060572),(22, 18, -863497450735290),(21, 5, -241094374327673),(20, 8, -383861690388245),(19, 2, -95450599309977),(18, 3, -144750322744992),(17, 1, -47855855574123),(16, 37, -43505205627342),(15, 14, -92786514094368),(14, 23, -1090610383136422),(13, 9, -427227287145993),(12, 14, -685846861258170),(11, 5, -244589919478047),(10, 9, -439951341678237),(9, 4, -194771864497735),(8, 1, -48293503515711),(7, 5, -244730879036297),(6, 2, -98275071583593),(5, 3, -146568575099304),(4, 1, -48310418662701),(3, 2, -98308901877573),(2, 1, -46633630875190),(1, 1, -48321695427361),(0, 1, -46639269257520)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,4,[1]⟩,⟨255,0,[]⟩,⟨257,0,[]⟩,⟨259,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨277,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07264

namespace NOTTKernel.R07264
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07264

namespace NOTTKernel.R07264
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07264

namespace NOTTKernel.R07264
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07264

namespace NOTTKernel.R07264
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07264

namespace NOTTKernel.R07264
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07264

namespace NOTTKernel.R07264
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,63,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07264
