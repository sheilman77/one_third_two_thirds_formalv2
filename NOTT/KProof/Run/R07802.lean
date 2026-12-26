import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,63,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10050397770052,[],[[21228987044000000,4,6,7],[49943432771490000,7,7,8],[479336685241100000,6,8],[55997522280000000,1,0],[55997522280000000,1,1],[55997522280000000,1,2],[55997522280000000,1,3],[55997522280000000,1,4],[55997522280000000,1,5],[55997522280000000,1,6],[55997522280000000,1,7],[55997522280000000,1,8]]⟩
def wire : List Int := (([9,3,-46748714657029,28,0,0,0,4843764622460,0,0,1,1,1,6525292009042,0,1,0,-1681527386582,2,1,1,4838164870232,0,1,0,5599752228,3,2,1,6519692256814,0,2,2,-3363054773164,1,11199504456,5,2,1,6519692256814,0,1,1,11199504456,7,3,1,6514092504586] ++ ([0,2,5,16799256684,3,16799256684,15,4,1,6508492752358,0,1,7,22399008912,23,4,1,6508492752358,0,1,7,22399008912,31,5,1,6518347702699,0,2,23,-49274751705,15,-49274751705,47,5,1,6502893000130,0,1,15,27998761140,63,6,1,6528202653040,0,2,47,-151857917460] ++ [31,-59129702046,95,6,1,6285003377463,0,1,31,1400065951416,127,7,1,6294858327804,0,2,95,-68984652387,63,1633410276652,191,7,1,483750770000,0,1,63,42311163181280,255,8,1,250406444764,0,2,191,1866754601888,127,48355615064320,257,2,1,6274885564278,0,1,1,500812889528,259,3])) ++ ([1,6269285812050,0,2,257,16799256684,3,751219334292,261,3,1,6269285812050,0,2,257,16799256684,5,751219334292,263,4,1,6263686059822,0,3,261,22399008912,259,22399008912,7,1001625779056,271,5,1,6258086307594,0,2,263,27998761140,15,1252032223820,279,5,1,6258086307594,0,2,263,27998761140] ++ ([23,1252032223820,287,6,1,6267941257935,0,3,279,-59129702046,271,-59129702046,31,1502438668584,303,6,1,6252486555366,0,2,271,33598513368,47,1502438668584,319,7,1,6277796208276,0,3,303,-177167570370,287,-68984652387,63,1752845113348,351,7,1,6034596932699,0,2,287,1633410276652,95,1752845113348,383,8] ++ [1,6044451883040,0,3,351,-78839602728,319,1866754601888,127,2003251558112,447,8,1,233344325236,0,2,319,48355615064320,191,2003251558112,511,9,1,0,0,3,447,2100098927124,383,54400066947360,255,2253658002876])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,257,259,261,263,271,279,287,303,319,351,383,447,511],28,511,-46748714657029,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4843764622460,0,42972397754856,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,257,259,261,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,6525292009042,0,46341052280248,[(0, -1681527386582)],[1,3,5,7,15,23,31,47,63,95,127,191,255,257,259,261,263,271,279,287,303,319,351,383,447,511]⟩] [⟨2,4838164870232,0,42966798002628,[(0, 5599752228)],[2,3,7,15,23,31,47,63,95,127,191,255,259,263,271,279,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,6519692256814,0,46329852775792,[(2, -3363054773164),(1, 11199504456)],[3,7,15,23,31,47,63,95,127,191,255,259,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6519692256814,0,46329852775792,[(1, 11199504456)],[5,7,15,23,31,47,63,95,127,191,255,261,263,271,279,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6514092504586,0,46313053519108,[(5, 16799256684),(3, 16799256684)],[7,15,23,31,47,63,95,127,191,255,263,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,6508492752358,0,46290654510196,[(7, 22399008912)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,6508492752358,0,46306109212765,[(7, 22399008912)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,6518347702699,0,46355383964470,[(23, -49274751705),(15, -49274751705)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,6502893000130,0,46262655749056,[(15, 27998761140)],[47,63,127,191,255,303,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,6528202653040,0,46414513666516,[(47, -151857917460),(31, -59129702046)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,6285003377463,0,50540288414809,[(31, 1400065951416)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,6294858327804,0,50609273067196,[(95, -68984652387),(63, 1633410276652)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,483750770000,0,4103350485236,[(63, 42311163181280)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,250406444764,0,2253658002876,[(191, 1866754601888),(127, 48355615064320)],[255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨15,6274885564278,0,50379341961178,[(1, 500812889528)],[257,259,261,263,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨16,6269285812050,0,50362542704494,[(257, 16799256684),(3, 751219334292)],[259,263,271,279,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,6269285812050,0,50362542704494,[(257, 16799256684),(5, 751219334292)],[261,263,271,279,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨18,6263686059822,0,50340143695582,[(261, 22399008912),(259, 22399008912),(7, 1001625779056)],[263,271,279,287,303,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,6258086307594,0,50312144934442,[(263, 27998761140),(15, 1252032223820)],[271,287,303,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,6258086307594,0,50327599637011,[(263, 27998761140),(23, 1252032223820)],[279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,6267941257935,0,50386729339057,[(279, -59129702046),(271, -59129702046),(31, 1502438668584)],[287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,6252486555366,0,50278546421074,[(271, 33598513368),(47, 1502438668584)],[303,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,6277796208276,0,50455713991444,[(303, -177167570370),(287, -68984652387),(63, 1752845113348)],[319,383,447,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,6034596932699,0,54321227344632,[(287, 1633410276652),(95, 1752845113348)],[351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,6044451883040,0,54400066947360,[(351, -78839602728),(319, 1866754601888),(127, 2003251558112)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,233344325236,0,2100098927124,[(319, 48355615064320),(191, 2003251558112)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨27,0,0,0,[(447, 2100098927124),(383, 54400066947360),(255, 2253658002876)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,191,255,257,259,261,263,271,279,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(27, 184, 972918193040360),(26, 60, -16193374377666),(25, 100, -4599658584742734),(24, 34, -1569810032860274),(23, 51, -2439657491242587),(22, 14, -669005178374866),(21, 28, -1340514018565910),(20, 11, -527139414351599),(19, 11, -527139414351599),(18, 8, -384292841152692),(17, 2, -95580453102262),(16, 3, -144935403445935),(15, 1, -47929429154083),(14, 24, -31330270271704),(13, 9, -60701515438407),(12, 15, -712763772215089),(11, 6, -285548572720708),(10, 9, -441501984069927),(9, 3, -146742663676067),(8, 6, -293948968429204),(7, 3, -146826659959487),(6, 3, -146826659959487),(5, 3, -146893856986223),(4, 1, -48419042539155),(3, 2, -98525212217120),(2, 1, -46743114904801),(1, 1, -48430242043611),(0, 1, -46748714657029)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,4,[1]⟩,⟨255,0,[]⟩,⟨257,0,[]⟩,⟨259,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07802

namespace NOTTKernel.R07802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07802

namespace NOTTKernel.R07802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07802

namespace NOTTKernel.R07802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07802

namespace NOTTKernel.R07802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07802

namespace NOTTKernel.R07802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07802

namespace NOTTKernel.R07802
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,63,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07802
