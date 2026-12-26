import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,31,15,511],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10036672630579,[],[[182089058281800000,4,6,7],[39125695361630000,7,7,8],[21785281907310000000,1,9],[1737708608490000000000,5,8,9],[353970344855000,13,5,7,8],[36672630580000000,1,0],[36672630580000000,1,1],[36672630580000000,1,2],[36672630580000000,1,3],[36672630580000000,1,4],[36672630580000000,1,5],[36672630580000000,1,6],[36672630580000000,1,7],[36672630580000000,1,8]]⟩
def wire : List Int := ((([10,2,-22463349572961,37,0,0,0,2211533558250,0,0,1,1,0,2207866295192,0,1,0,3667263058,2,1,1,2207866295192,0,1,0,3667263058,3,2,1,2204199032134,0,2,2,7334526116,1,7334526116,5,2,1,2204199032134,0,1,1,7334526116,7,3,1,2200531769076] ++ [0,2,5,11001789174,3,11001789174,9,2,1,2204199032134,0,1,1,7334526116,11,3,1,2200531769076,0,2,9,11001789174,3,11001789174,13,3,1,2200531769076,0,2,9,11001789174,5,11001789174,15,4,1,4907042272722,0,3,13,-10826042014584,11,-10826042014584,7,-10826042014584,23,4]) ++ ([1,2329425340448,0,1,7,-515574285488,31,5,1,5168496678524,0,2,23,-14195356690380,15,-1307272029010,35,3,1,1846561424221,0,1,3,1072912823739,39,4,1,1842894161163,0,2,35,14669052232,7,1430550431652,43,4,1,1842894161163,0,2,35,14669052232,11,1430550431652,47,5,1,4549404664809] ++ [0,3,43,-13532552518230,39,-13532552518230,15,1788188039565,55,5,1,1971787732535,0,2,39,-644467856860,23,1788188039565,63,6,1,4810859070611,0,3,55,-17034428028456,47,-1568726434812,31,2145825647478,87,5,1,372306660143,0,1,23,9785593401525,95,6,1,3211377998219,0,2,87,-17034428028456,31,11742712081830])) ++ (([119,6,1,14669052230,0,2,87,2145825647478,55,11742712081830,127,7,1,2853740390306,0,3,119,-19873499366532,95,2503463255391,63,13699830762135,159,6,1,2322090814334,0,1,31,17078435185140,191,7,1,1964453206421,0,2,159,2503463255391,63,19924841049330,223,7,1,364972134029,0,2,159,13699830762135] ++ [95,19924841049330,255,8,1,7334526116,0,3,223,2861100863304,191,15656949442440,127,22771246913520,271,5,1,5340527328847,0,1,15,-2167425280625,287,6,1,5601981734649,0,2,271,-1568726434812,31,-2600910336750,303,6,1,4982889720934,0,2,271,2145825647478,47,-2600910336750,319,7,1,5244344126736,0,3]) ++ ([303,-1830180840614,287,2503463255391,63,-3034395392875,351,7,1,3644863054344,0,2,287,13699830762135,95,-3034395392875,383,8,1,3287225446431,0,3,351,2861100863304,319,15656949442440,127,-3467880449000,415,7,1,2755575870459,0,2,287,19924841049330,159,-3034395392875,447,8,1,2397938262546,0,3,415,2861100863304,319,22771246913520] ++ [191,-3467880449000,479,8,1,798457190154,0,3,415,15656949442440,351,22771246913520,223,-3467880449000,511,9,1,440819582241,0,4,479,3218738471217,447,17614068122745,383,25617652777710,255,-3901365505125,1023,10,1,0,0,1,511,4408195822410])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,1023],37,1023,-22463349572961,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2211533558250,0,14842426206136,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,1023]⟩] [⟨1,2207866295192,0,14838758943078,[(0, 3667263058)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend [⟨2,2207866295192,0,14838758943078,[(0, 3667263058)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,1023]⟩] [⟨3,2204199032134,0,14831424416962,[(2, 7334526116),(1, 7334526116)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2204199032134,0,14831424416962,[(1, 7334526116)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,2200531769076,0,14820422627788,[(5, 11001789174),(3, 11001789174)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,1023]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2204199032134,0,22023884873444,[(1, 7334526116)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,2200531769076,0,22012883084270,[(9, 11001789174),(3, 11001789174)],[11,15,31,43,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2200531769076,0,22012883084270,[(9, 11001789174),(5, 11001789174)],[13,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4907042272722,0,32838925098854,[(13, -10826042014584),(11, -10826042014584),(7, -10826042014584)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511,1023]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2329425340448,0,15335996913276,[(7, -515574285488)],[23,31,55,63,87,95,119,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,5168496678524,0,34146197127864,[(23, -14195356690380),(15, -1307272029010)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511,1023]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1846561424221,0,14517491141475,[(3, 1072912823739)],[35,39,43,47,55,63,119,127,191,255,303,319,383,447,511,1023]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,1842894161163,0,14502822089243,[(35, 14669052232),(7, 1430550431652)],[39,47,55,63,119,127,191,255,303,319,383,447,511,1023]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,1842894161163,0,20987341856013,[(35, 14669052232),(11, 1430550431652)],[43,47,63,127,191,255,303,319,383,447,511,1023]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,4549404664809,0,34519894374243,[(43, -13532552518230),(39, -13532552518230),(15, 1788188039565)],[47,63,127,191,255,303,319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1971787732535,0,15147289946103,[(39, -644467856860),(23, 1788188039565)],[55,63,119,127,191,255,319,383,447,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,4810859070611,0,36088620809055,[(55, -17034428028456),(47, -1568726434812),(31, 2145825647478)],[63,127,191,255,319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,372306660143,0,5550403511751,[(23, 9785593401525)],[87,95,119,127,223,255,351,383,479,511,1023]⟩] (List.replicate 7 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨19,3211377998219,0,23292772229919,[(87, -17034428028456),(31, 11742712081830)],[95,127,223,255,351,383,479,511,1023]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨20,14669052230,0,3404577864273,[(87, 2145825647478),(55, 11742712081830)],[119,127,255,383,511,1023]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,2853740390306,0,23278077230805,[(119, -19873499366532),(95, 2503463255391),(63, 13699830762135)],[127,255,383,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨22,2322090814334,0,17067761942724,[(31, 17078435185140)],[159,191,223,255,415,447,479,511,1023]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,1964453206421,0,16163779759725,[(159, 2503463255391),(63, 19924841049330)],[191,255,447,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨24,364972134029,0,3367931180589,[(159, 13699830762135),(95, 19924841049330)],[223,255,479,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨25,7334526116,0,506830317285,[(223, 2861100863304),(191, 15656949442440),(127, 22771246913520)],[255,511,1023]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨26,5340527328847,0,41639998350585,[(15, -2167425280625)],[271,287,303,319,351,383,415,447,479,511,1023]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,5601981734649,0,43208724785397,[(271, -1568726434812),(31, -2600910336750)],[287,319,351,383,415,447,479,511,1023]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,4982889720934,0,42963330018061,[(271, 2145825647478),(47, -2600910336750)],[303,319,383,447,511,1023]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,5244344126736,0,44793510858675,[(303, -1830180840614),(287, 2503463255391),(63, -3034395392875)],[319,383,447,511,1023]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,3644863054344,0,30398181207147,[(287, 13699830762135),(95, -3034395392875)],[351,383,479,511,1023]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨31,3287225446431,0,30025848600120,[(351, 2861100863304),(319, 15656949442440),(127, -3467880449000)],[383,511,1023]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨32,2755575870459,0,23283883736067,[(287, 19924841049330),(159, -3034395392875)],[415,447,479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨33,2397938262546,0,22022263945155,[(415, 2861100863304),(319, 22771246913520),(191, -3467880449000)],[447,511,1023]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨34,798457190154,0,7626934293627,[(415, 15656949442440),(351, 22771246913520),(223, -3467880449000)],[479,511,1023]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨35,440819582241,0,4408195822410,[(479, 3218738471217),(447, 17614068122745),(383, 25617652777710),(255, -3901365505125)],[511,1023]⟩] (HAppend.hAppend (List.replicate 511 (default : Site)) [⟨36,0,0,0,[(511, 4408195822410)],[1023]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩
def initial : Sparse.Cells := [(36, 560, 2411873236307265),(35, 560, -56716424242335),(34, 88, -397653207009665),(33, 160, -2553574347196420),(32, 30, -567690136283335),(31, 177, -4155961328312381),(30, 33, -844378736776171),(29, 82, -3036931167014883),(28, 26, -911811249148638),(27, 19, -712692442718421),(26, 8, -283478506318576),(25, 135, -58667625292960),(24, 25, -120046954144519),(23, 48, -735570055153962),(22, 11, -200191324180559),(21, 62, -1437929019452439),(20, 11, -111625261549077),(19, 14, -349501543038065),(18, 3, -39513980635728),(17, 37, -1300135945607914),(16, 8, -172490454510423),(15, 18, -598682961948386),(14, 5, -105761918504515),(13, 5, -105761918504515),(12, 2, -42758869920096),(11, 11, -388054111217099),(10, 3, -68870760840303),(9, 8, -266139104073576),(8, 2, -44882691989226),(7, 3, -67324037983839),(6, 1, -22452347783787),(5, 3, -67324037983839),(4, 1, -22452347783787),(3, 2, -44904695567574),(2, 1, -22459682309903),(1, 1, -22459682309903),(0, 1, -22463349572961)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,55,[]⟩]
def batchB001 : List Choice := [⟨3,43,[]⟩,⟨5,37,[]⟩]
def batchB003 : List Choice := [⟨7,27,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,14,[]⟩,⟨31,0,[]⟩,⟨35,13,[]⟩,⟨39,8,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,4,[]⟩,⟨63,0,[]⟩,⟨87,8,[]⟩,⟨95,2,[]⟩,⟨119,1,[]⟩,⟨127,0,[]⟩]
def batchB020 : List Choice := [⟨159,2,[]⟩,⟨191,0,[]⟩,⟨223,4,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩,⟨511,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB020))⟩
end NOTTKernel.R04761

namespace NOTTKernel.R04761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04761

namespace NOTTKernel.R04761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04761

namespace NOTTKernel.R04761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04761

namespace NOTTKernel.R04761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04761

namespace NOTTKernel.R04761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04761

namespace NOTTKernel.R04761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04761

namespace NOTTKernel.R04761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04761

namespace NOTTKernel.R04761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB020))
end NOTTKernel.R04761

namespace NOTTKernel.R04761
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,31,15,511],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04761
