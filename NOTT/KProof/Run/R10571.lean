import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10571
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,15,31,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005755991391,[],[[414390543048400000,0,5,6],[11918718235430000,7,4,5],[10637670041840000,7,5,6],[140726315330500000,4,6,7],[10695875759410000,7,7,8],[112360501254300000,6,8],[6395545990000000,1,0],[6395545990000000,1,1],[6395545990000000,1,2],[6395545990000000,1,3],[6395545990000000,1,4],[6395545990000000,1,5],[6395545990000000,1,6],[6395545990000000,1,7],[6395545990000000,1,8]]⟩
def wire : List Int := (([9,7,-11586724325516,32,0,0,0,1129361003929,0,0,1,1,0,1128721449330,0,1,0,639554599,2,1,0,1128721449330,0,1,0,639554599,3,2,1,1128081894731,0,2,2,1279109198,1,1279109198,5,2,1,1498423152898,0,1,1,-739403407136,7,3,1,1497783598299] ++ ([0,2,5,1918663797,3,-1109105110704,15,4,1,2160231831893,0,1,7,-2649792934376,31,5,1,773929469571,0,1,15,6931511811610,47,5,1,2023297807764,0,1,15,684670120645,63,6,1,636995445442,0,2,47,8317814173932,31,821604144774,79,5,1,1713647370613,0,1,15,6376827736884] ++ [95,6,1,327345008291,0,2,79,8317814173932,31,6823412198164,111,6,1,1576713346484,0,2,79,821604144774,47,2679506767680,127,7,1,190410984162,0,3,111,9704116536254,95,958538168903,63,3126091228960,159,6,1,742670742776,0,1,31,187552360770,191,7,1,605736718647,0,2,159,958538168903])) ++ (([63,218811087565,223,7,1,296086281496,0,2,159,7269996659444,95,218811087565,255,8,1,159152257367,0,3,223,1095472193032,191,3572675690240,127,250069814360,261,3,1,1339270895531,0,1,5,477456772101,263,4,1,1338631340932,0,2,261,2558218396,7,636609029468,271,5,1,2001079574526,0,2] ++ [263,-3312241167970,15,795761286835,287,6,1,614777212204,0,2,271,8317814173932,31,954913544202,303,6,1,1864145550397,0,2,271,821604144774,47,954913544202,319,7,1,477843188075,0,3,303,9704116536254,287,958538168903,63,1114065801569,335,6,1,1554495113246,0,2,271,6823412198164,79,954913544202,351,7]) ++ ([1,168192750924,0,3,335,9704116536254,287,7269996659444,95,1114065801569,367,7,1,1417561089117,0,3,335,958538168903,303,3126091228960,111,1114065801569,383,8,1,31258726795,0,4,367,11090418898576,351,1095472193032,319,3572675690240,127,1273218058936,415,7,1,583518485409,0,2,287,218811087565,159,1114065801569,447,8] ++ [1,446584461280,0,3,415,1095472193032,319,250069814360,191,1273218058936,479,8,1,136934024129,0,3,415,7716581120724,351,250069814360,223,1273218058936,511,9,1,0,0,4,479,1232406217161,447,4019260151520,383,281328541155,255,1432370316303])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,261,263,271,287,303,319,335,351,367,383,415,447,479,511],32,511,-11586724325516,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1129361003929,0,8676774404152,[],[0,1,2,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,261,263,271,287,303,319,335,351,367,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,1128721449330,0,8676134849553,[(0, 639554599)],[1,3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,261,263,271,287,303,319,335,351,367,383,415,447,479,511]⟩] [⟨2,1128721449330,0,8676134849553,[(0, 639554599)],[2,3,7,15,31,47,63,79,95,111,127,159,191,223,255,263,271,287,303,319,335,351,367,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1128081894731,0,8674855740355,[(2, 1279109198),(1, 1279109198)],[3,7,15,31,47,63,79,95,111,127,159,191,223,255,263,271,287,303,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1498423152898,0,9785879514856,[(1, -739403407136)],[5,7,15,31,47,63,79,95,111,127,159,191,223,255,261,263,271,287,303,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,1497783598299,0,9783960851059,[(5, 1918663797),(3, -1109105110704)],[7,15,31,47,63,79,95,111,127,159,191,223,255,263,271,287,303,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,2160231831893,0,12433753785435,[(7, -2649792934376)],[15,31,47,63,79,95,111,127,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,773929469571,0,5502241973825,[(15, 6931511811610)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,2023297807764,0,12998452002983,[(15, 684670120645)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,636995445442,0,4680637829051,[(47, 8317814173932),(31, 821604144774)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,1713647370613,0,10808680709688,[(15, 6376827736884)],[79,95,111,127,223,255,335,351,367,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,327345008291,0,2490866535756,[(79, 8317814173932),(31, 6823412198164)],[95,127,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,1576713346484,0,11258663136345,[(79, 821604144774),(47, 2679506767680)],[111,127,255,367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,190410984162,0,1554546600091,[(111, 9704116536254),(95, 958538168903),(63, 3126091228960)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,742670742776,0,5963584175446,[(31, 187552360770)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,605736718647,0,5005046006543,[(159, 958538168903),(63, 218811087565)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,296086281496,0,2505624276097,[(159, 7269996659444),(95, 218811087565)],[223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,159152257367,0,1432370316303,[(223, 1095472193032),(191, 3572675690240),(127, 250069814360)],[255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,1339270895531,0,9820673624656,[(5, 477456772101)],[261,263,271,287,303,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,1338631340932,0,9818115406260,[(261, 2558218396),(7, 636609029468)],[263,271,287,303,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,2001079574526,0,13130356574230,[(263, -3312241167970),(15, 795761286835)],[271,287,303,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨21,614777212204,0,4812542400298,[(271, 8317814173932),(31, 954913544202)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,1864145550397,0,13558120767649,[(271, 821604144774),(47, 954913544202)],[303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨23,477843188075,0,3854004231395,[(303, 9704116536254),(287, 958538168903),(63, 1114065801569)],[319,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,1554495113246,0,11080917270441,[(271, 6823412198164),(79, 954913544202)],[335,351,367,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,168192750924,0,1376800734187,[(335, 9704116536254),(287, 7269996659444),(95, 1114065801569)],[351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,1417561089117,0,11371747439731,[(335, 958538168903),(303, 3126091228960),(111, 1114065801569)],[367,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,31258726795,0,281328541155,[(367, 11090418898576),(351, 1095472193032),(319, 3572675690240),(127, 1273218058936)],[383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,583518485409,0,5114732344552,[(287, 218811087565),(159, 1114065801569)],[415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨29,446584461280,0,4019260151520,[(415, 1095472193032),(319, 250069814360),(191, 1273218058936)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,136934024129,0,1232406217161,[(415, 7716581120724),(351, 250069814360),(223, 1273218058936)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨31,0,0,0,[(479, 1232406217161),(447, 4019260151520),(383, 281328541155),(255, 1432370316303)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,79,95,111,127,159,191,223,255,261,263,271,287,303,319,335,351,367,383,415,447,479]⟩
def initial : Sparse.Cells := [(31, 228, 146178160578368),(30, 48, 46838471926168),(29, 48, -250537827751082),(28, 13, -86719551473862),(27, 96, 64962288593580),(26, 26, -231334450776280),(25, 26, 22435253930892),(24, 10, -80071148463683),(23, 26, -134850357205852),(22, 10, -139160277686130),(21, 10, -67946282409129),(20, 7, -104169487831859),(19, 4, -47647037158254),(18, 1, -11848031405952),(17, 36, -45737629224774),(16, 9, -7153562804058),(15, 9, -61169835284568),(14, 3, -24303577345090),(13, 18, -23928818744076),(12, 6, -59633713414511),(11, 6, -5972841962690),(10, 3, -26530286651578),(9, 6, -41054738971577),(8, 3, -43606759500295),(7, 3, -24866234427400),(6, 3, -45660769862230),(5, 3, -37711391059102),(4, 1, -12325488178053),(3, 2, -23169611323438),(2, 1, -11586084770917),(1, 1, -11586084770917),(0, 1, -11586724325516)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,15,[]⟩,⟨5,16,[]⟩,⟨7,14,[]⟩,⟨15,12,[]⟩,⟨31,23,[6,14,18,22]⟩,⟨47,6,[]⟩]
def batchB006 : List Choice := [⟨63,16,[1,8,12,15]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,7,[2,6]⟩,⟨191,5,[1,4]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨261,8,[]⟩,⟨263,7,[]⟩,⟨271,6,[]⟩,⟨287,7,[2,6]⟩,⟨303,3,[]⟩,⟨319,5,[1,4]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨415,3,[2]⟩,⟨447,2,[1]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R10571

namespace NOTTKernel.R10571
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10571

namespace NOTTKernel.R10571
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10571

namespace NOTTKernel.R10571
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10571

namespace NOTTKernel.R10571
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10571

namespace NOTTKernel.R10571
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10571

namespace NOTTKernel.R10571
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R10571

namespace NOTTKernel.R10571
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,15,31,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10571
