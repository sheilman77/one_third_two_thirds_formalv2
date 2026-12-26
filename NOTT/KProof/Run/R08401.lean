import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,31,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10017567414263,[],[[432454589375400000,0,7,8],[119979382060300000,4,3,4],[50100522512300000,3,5,6,5],[13498099028390000,7,6,7],[12901945754950000,7,7,8],[133465058218700000,6,8],[19519349180000000,1,0],[19519349180000000,1,1],[19519349180000000,1,2],[19519349180000000,1,3],[19519349180000000,1,4],[19519349180000000,1,5],[19519349180000000,1,6],[19519349180000000,1,7],[19519349180000000,1,8]]⟩
def wire : List Int := ((([9,7,-14290969899741,39,0,0,0,1352217996444,0,0,1,1,0,1350266061526,0,1,0,1951934918,2,1,0,1350266061526,0,1,0,1951934918,3,2,1,1880459482631,0,2,2,-1060386842210,1,-1060386842210,5,2,1,1482252602685,0,1,1,-263973082318,7,3,1,2012446023790] ++ [0,2,5,-1590580263315,3,-395959623477,11,3,1,591368736971,0,1,3,3867272236980,15,4,1,723355278130,0,2,11,-527946164636,7,5156362982640,21,3,1,2592749498231,0,1,5,-3331490686638,23,4,1,3122942919336,0,2,21,-2120773684420,7,-4441987582184,31,5,1,2169347425027,0,2]) ++ ([23,4767977471545,15,-7229960734485,37,3,1,932701956708,0,1,5,1648651937931,39,4,1,1462895377813,0,2,37,-2120773684420,7,2198202583908,47,5,1,173804632153,0,2,39,6445453728300,15,2747753229885,53,4,1,2043198852254,0,2,37,-4441987582184,21,2198202583908,55,5,1,2573392273359,0,3] ++ [53,-2650967105525,39,-5552484477730,23,2747753229885,63,6,1,1619796779050,0,3,55,5721572965854,47,-8675952881382,31,3297303875862,95,6,1,983095561043,0,1,31,7117511183904,127,7,1,433544915066,0,2,95,3846854521839,63,8303763047888,159,6,1,1906332955714,0,1,31,1578086815878,191,7,1,1356782309737])) ++ (([0,2,159,3846854521839,63,1841101285191,223,7,1,720081091730,0,2,159,8303763047888,95,1841101285191,255,8,1,170530445753,0,3,223,4396405167816,191,9490014911872,127,2104115754504,259,3,1,1709929036878,0,1,3,4836137231013,263,4,1,1841915578037,0,2,259,-527946164636,7,5006667676766,267,4] ++ [1,420838291218,0,2,259,5156362982640,11,5006667676766,271,5,1,552824832377,0,3,267,-659932705795,263,6445453728300,15,5177198122519,279,5,1,2952412473583,0,2,263,-5552484477730,23,5177198122519,287,6,1,1998816979274,0,3,279,5721572965854,271,-8675952881382,31,5347728568272,295,5,1,1292364932060,0,2]) ++ ([263,2747753229885,39,5177198122519,303,6,1,3274186400,0,3,295,7734544473960,271,3297303875862,47,5347728568272,311,6,1,2402861827606,0,3,295,-6662981373276,279,3297303875862,55,5347728568272,319,7,1,1449266333297,0,4,311,6675168460163,303,-10121945028279,287,3846854521839,63,5518259014025,351,7,1,812565115290,0,2] ++ ([287,8303763047888,95,5518259014025,383,8,1,263014469313,0,3,351,4396405167816,319,9490014911872,127,5688789459778,415,7,1,1735802509961,0,2,287,1841101285191,159,1193713120271,447,8,1,1186251863984,0,3,415,4396405167816,319,2104115754504,191,1364243566024,479,8,1,549550645977,0,3,415,9490014911872,351,2104115754504] ++ [223,1364243566024,511,9,1,0,0,4,479,4945955813793,447,10676266775856,383,2367130223817,255,1534774011777]))))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255,259,263,267,271,279,287,295,303,311,319,351,383,415,447,479,511],39,511,-14290969899741,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1352217996444,0,8295344327724,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255,259,263,267,271,279,287,295,303,311,319,351,383,415,447,479,511]⟩] [⟨1,1350266061526,0,8293392392806,[(0, 1951934918)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255,259,263,267,271,279,287,295,303,311,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,1350266061526,0,8293392392806,[(0, 1951934918)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,259,263,267,271,279,287,295,303,311,319,351,383,415,447,479,511]⟩] [⟨3,1880459482631,0,9353779235016,[(2, -1060386842210),(1, -1060386842210)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,259,263,267,271,279,287,295,303,311,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1482252602685,0,9240031914598,[(1, -263973082318)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255,263,271,279,287,295,303,311,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2012446023790,0,11170816145312,[(5, -1590580263315),(3, -395959623477)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,263,271,279,287,295,303,311,319,351,383,415,447,479,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,591368736971,0,5486506998036,[(3, 3867272236980)],[11,15,31,47,63,95,127,159,191,223,255,267,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,723355278130,0,6014453162672,[(11, -527946164636),(7, 5156362982640)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,2592749498231,0,17211461258406,[(5, -3331490686638)],[21,23,31,53,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,3122942919336,0,19371232943569,[(21, -2120773684420),(7, -4441987582184)],[23,31,55,63,95,127,159,191,223,255,279,287,311,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2169347425027,0,14603255472024,[(23, 4767977471545),(15, -7229960734485)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,932701956708,0,7591379976667,[(5, 1648651937931)],[37,39,47,53,55,63,127,191,255,295,303,311,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,1462895377813,0,9712153661087,[(37, -2120773684420),(7, 2198202583908)],[39,47,55,63,127,191,255,295,303,311,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,173804632153,0,3266699932787,[(39, 6445453728300),(15, 2747753229885)],[47,63,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,2043198852254,0,15013258674498,[(37, -4441987582184),(21, 2198202583908)],[53,55,63,127,191,255,311,319,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,2573392273359,0,17664225780023,[(53, -2650967105525),(39, -5552484477730),(23, 2747753229885)],[55,63,127,191,255,311,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,1619796779050,0,11942652814169,[(55, 5721572965854),(47, -8675952881382),(31, 3297303875862)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,983095561043,0,7485744288120,[(31, 7117511183904)],[95,127,223,255,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,433544915066,0,3638889766281,[(95, 3846854521839),(63, 8303763047888)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,1906332955714,0,14234942227481,[(31, 1578086815878)],[159,191,223,255,415,447,479,511]⟩] (List.replicate 31 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1356782309737,0,11024788923649,[(159, 3846854521839),(63, 1841101285191)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨21,720081091730,0,5931179179593,[(159, 8303763047888),(95, 1841101285191)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,170530445753,0,1534774011777,[(223, 4396405167816),(191, 9490014911872),(127, 2104115754504)],[255,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨23,1709929036878,0,9528934260117,[(3, 4836137231013)],[259,263,267,271,279,287,295,303,311,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,1841915578037,0,11477957711572,[(259, -527946164636),(7, 5006667676766)],[263,271,279,287,295,303,311,319,351,383,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,420838291218,0,4372571277477,[(259, 5156362982640),(11, 5006667676766)],[267,271,287,303,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,552824832377,0,5032503983272,[(267, -659932705795),(263, 6445453728300),(15, 5177198122519)],[271,287,303,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,2952412473583,0,20788871405375,[(263, -5552484477730),(23, 5177198122519)],[279,287,311,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨28,1998816979274,0,15067298439521,[(279, 5721572965854),(271, -8675952881382),(31, 5347728568272)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨29,1292364932060,0,9469744581370,[(263, 2747753229885),(39, 5177198122519)],[295,303,311,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨30,3274186400,0,1735200107410,[(295, 7734544473960),(271, 3297303875862),(47, 5347728568272)],[303,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨31,2402861827606,0,18532313595852,[(295, -6662981373276),(279, 3297303875862),(55, 5347728568272)],[311,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨32,1449266333297,0,11857145135689,[(311, 6675168460163),(303, -10121945028279),(287, 3846854521839),(63, 5518259014025)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨33,812565115290,0,6763535391633,[(287, 8303763047888),(95, 5518259014025)],[351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨34,263014469313,0,2367130223817,[(351, 4396405167816),(319, 9490014911872),(127, 5688789459778)],[383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨35,1735802509961,0,14435970725665,[(287, 1841101285191),(159, 1193713120271)],[415,447,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨36,1186251863984,0,10676266775856,[(415, 4396405167816),(319, 2104115754504),(191, 1364243566024)],[447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨37,549550645977,0,4945955813793,[(415, 9490014911872),(351, 2104115754504),(223, 1364243566024)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨38,0,0,0,[(479, 4945955813793),(447, 10676266775856),(383, 2367130223817),(255, 1534774011777)],[511]⟩])))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255,259,263,267,271,279,287,295,303,311,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(38, 588, 1089686651148138),(37, 100, -279846599016305),(36, 198, -1552209541728861),(35, 41, -468224924326707),(34, 198, 20496812654271),(33, 41, -172644015564383),(32, 120, -1108620385331832),(31, 28, -382427444440972),(30, 32, -64214156255749),(29, 9, -76313971196371),(28, 32, -397857584062754),(27, 9, -142715872857291),(26, 14, -79073303857843),(25, 4, -23664738973334),(24, 5, -54696724622490),(23, 2, -21026535152040),(22, 92, -317141417159005),(21, 18, -138893400635063),(20, 37, -458587746434146),(19, 9, -140025999472504),(18, 37, -227778397766396),(17, 9, -90171180160270),(16, 28, -404734273643541),(15, 10, -186583788593304),(14, 2, -33032605841265),(13, 9, -72729592843691),(12, 4, -56064805213382),(11, 1, -12904339109210),(10, 9, -154228780815406),(9, 4, -80965518336227),(8, 1, -17884481733779),(7, 5, -56185368692934),(6, 2, -22964265140106),(5, 3, -47634300171476),(4, 1, -14552991047141),(3, 2, -30698809614066),(2, 1, -14289017964823),(1, 1, -14289017964823),(0, 1, -14290969899741)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,47,[34,36,37,42,43,44]⟩,⟨5,39,[37,38]⟩]
def batchB002 : List Choice := [⟨7,27,[24,25,26]⟩]
def hB003P00000_1 : List Nat := [35,40,42,43,44,47,48,49,50,54,60,61,62,63,64,66,67,69,70,71,72,73,75,76,77,78,79,80,85,86,87,88,89,90,91]
def batchB003 : List Choice := [⟨11,98,(HAppend.hAppend hB003P00000_1 [])⟩]
def batchB004 : List Choice := [⟨15,56,[17,23,24,25,26,27,29,30,32,33,34,35,36,38,39,40,41,42,43,48,49,50,51,52,53]⟩,⟨21,13,[12]⟩,⟨23,11,[10]⟩]
def batchB007 : List Choice := [⟨31,17,[4,6,7,8,13,14,15,16]⟩,⟨37,29,[14,16,17,18,19,20,23,24,25,26,27,28]⟩,⟨39,24,[9,11,12,13,14,15,18,19,20,21,22,23]⟩]
def batchB010 : List Choice := [⟨47,49,[1,6,8,9,10,11,14,15,16,17,21,22,24,25,26,27,28,29,31,32,33,34,35,36,37,40,41,42,43,44,45,46,47]⟩,⟨53,13,[8,9,10,11,12]⟩,⟨55,12,[7,8,9,10,11]⟩,⟨63,18,[2,4,5,6,7,8,9,12,13,14,15,16,17]⟩]
def batchB014 : List Choice := [⟨95,47,[1,7,8,9,10,11,12,13,15,16,18,19,20,21,22,23,24,26,27,28,29,30,31,32,33,34,37,38,39,40,41,42,43,44,45,46]⟩,⟨127,33,[1,2,4,5,6,7,8,9,10,11,13,14,15,16,17,18,19,20,21,23,24,25,26,27,28,29,30,31,32]⟩,⟨159,9,[4,5,6,7,8]⟩]
def batchB017 : List Choice := [⟨191,9,[2,3,4,5,6,7,8]⟩,⟨223,11,[2,3,4,5,6,7,8,9,10]⟩,⟨255,11,[1,2,3,4,5,6,7,8,9,10]⟩,⟨259,2,[]⟩,⟨263,0,[]⟩,⟨267,3,[]⟩,⟨271,2,[]⟩,⟨279,0,[]⟩,⟨287,0,[]⟩,⟨295,0,[]⟩,⟨303,1,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 batchB004)) (HAppend.hAppend (HAppend.hAppend batchB007 batchB010) (HAppend.hAppend batchB014 batchB017)))⟩
end NOTTKernel.R08401

namespace NOTTKernel.R08401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08401

namespace NOTTKernel.R08401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08401

namespace NOTTKernel.R08401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08401

namespace NOTTKernel.R08401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08401

namespace NOTTKernel.R08401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08401

namespace NOTTKernel.R08401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB003P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 22, 302014096571448950203330962459834922054668520934900503141541740355939446012788667241277915926845870360575956697166146982039480145660183355726412486301632005503127106863719051648186326761299540329405674474549735514444817928635600372474966326471823254148419130482452034878800958292787631565140684413300625787269718563311412229040888098256959607508924759906603347645701988016851146182374611130057728908800169148233989082466676786765961509511476037619728502408308460918866762152265677604776074518011866116302935890790938516125563456901604965771024454506380013908935498179342675301240314215471290780128079857202138979092505140523357705720542644723019577673067917120155475513345762779227710328931559162796641858591813117039362043197755211404690986173767448547752071206353286674569475280142374)] 14 3380039072059258671174509001045689882332133387)]
theorem rootB003 : Sparse.beginGate view 11 = some sB003P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB003P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 22, 302014096571448950203330962459834922054668520934900503141541740355939446012788667241277915926845870360575956697166146982039480145660183355726412486301632005503127106863719051648186326761299540329405674474549735514444817928635600372474966326471823254148419130482452034878800958292787631565140684413300625787269718563311412229040888098256959607508924759906603347645701988016851146182374611130057728908800169148233989082466676786765961509511476037619728502408308460918866762152265677604776074518011866116302935890790938516125563456901604965771024454506380013908935498179342675301240314215471290780128079857202138979092505140523357705720542644723019577673067917120155475513345762779227710328931559162796641858591813117039362043197755211404690986173767448547752071206353286674569475280142374)] 2 620815)]
theorem passB003P00000_1 : Sparse.Segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 :=
  FilterStep.segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB003P00000_2 : Sparse.Segment view sB003P00000_1 96 [] [] 98 :=
  FilterStep.segment view sB003P00000_1 96 [] [] 2 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R08401

namespace NOTTKernel.R08401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 11 rootB003 (Sparse.join passB003P00000_1 passB003P00000_2)
end NOTTKernel.R08401

namespace NOTTKernel.R08401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08401

namespace NOTTKernel.R08401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08401

namespace NOTTKernel.R08401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08401

namespace NOTTKernel.R08401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08401

namespace NOTTKernel.R08401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08401

namespace NOTTKernel.R08401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 passB004)) (Sparse.both (Sparse.both passB007 passB010) (Sparse.both passB014 passB017)))
end NOTTKernel.R08401

namespace NOTTKernel.R08401
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,31,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08401
