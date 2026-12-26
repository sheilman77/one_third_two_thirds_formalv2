import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,15,31,11],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003598339986,[],[[726422043310400000,0,2,3],[186849236993500000,0,6,7],[3689377937600000,4,5,6],[3184172016000000,4,6,7],[4531066253170000000,1,8],[3458448876620000,7,7,8],[3998155540000000,1,0],[3998155540000000,1,1],[3998155540000000,1,2],[3998155540000000,1,3],[3998155540000000,1,4],[3998155540000000,1,5],[3998155540000000,1,6],[3998155540000000,1,7]]⟩
def wire : List Int := ((([9,2,-7618564803740,40,0,0,0,456305149746,0,0,1,1,0,455905334192,0,1,0,399815554,2,1,1,455905334192,0,1,0,399815554,3,2,1,455505518638,0,2,2,799631108,1,799631108,5,2,1,455505518638,0,1,1,799631108,7,3,1,457791570223] ++ [0,2,5,-6858154755,3,-6858154755,9,2,1,455505518638,0,1,1,7265020064212,11,3,1,541065449913,0,2,9,-256679793825,3,7007540639279,13,3,1,455105703084,0,2,9,1199446662,5,1199446662,15,4,1,548355445865,0,3,13,-372998971124,11,-29159983808,7,-362255502568,19,3]) ++ ([1,455105703084,0,1,3,1199446662,23,4,1,457391754669,0,2,19,-9144206340,7,1599262216,27,4,1,540665634359,0,2,19,6921980708004,11,1599262216,31,5,1,550273707539,0,3,27,-48040365900,23,-464409764350,15,-9591308370,39,4,1,417812108155,0,1,7,159917848272,47,5] ++ [1,508375983797,0,2,39,-452819378210,15,199897310340,55,5,1,417412292601,0,2,39,1999077770,23,199897310340,63,6,1,510294245471,0,3,55,-557291717220,47,-11509570044,31,239876772408,79,5,1,548003745161,0,1,15,1758503520,95,6,1,549922006835,0,2,79,-11509570044,31,2110204224])) ++ (([111,6,1,508024283093,0,2,79,239876772408,47,2110204224,127,7,1,509942544767,0,3,111,-13427831718,95,279856234476,63,2461904928,159,6,1,147592900427,0,1,31,4284577212607,191,7,1,107613438359,0,2,159,279856234476,63,4687258019719,223,7,1,147241199723,0,2,159,2461904928] ++ [95,2818765649784,255,8,1,107261737655,0,3,223,319835696544,191,2813605632,127,3221446456896,267,4,1,433803712258,0,1,11,429046950620,271,5,1,441093708210,0,2,267,-36449979760,15,536308688275,283,5,1,433403896704,0,2,267,1999077770,27,536308688275,287,6,1,443011969884,0,3]) ++ ([283,-57648439080,271,-11509570044,31,643570425930,303,6,1,401114246142,0,2,271,239876772408,47,643570425930,319,7,1,403032507816,0,3,303,-13427831718,287,279856234476,63,750832163585,335,6,1,440742007506,0,2,271,2110204224,79,643570425930,351,7,1,442660269180,0,3,335,-13427831718,287,2461904928] ++ ([95,750832163585,367,7,1,400762545438,0,3,335,279856234476,303,2461904928,111,750832163585,383,8,1,402680807112,0,4,367,-15346093392,351,319835696544,319,2813605632,127,858093901240,415,7,1,40331162772,0,2,287,4687258019719,159,750832163585,447,8,1,351700704,0,3,415,319835696544,319,5089938826831] ++ [191,858093901240,479,8,1,39979462068,0,3,415,2813605632,351,3221446456896,223,858093901240,511,9,1,0,0,4,479,359815158612,447,3165306336,383,3624127264008,255,965355638895]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,79,95,111,127,159,191,223,255,267,271,283,287,303,319,335,351,367,383,415,447,479,511],40,511,-7618564803740,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,456305149746,0,3567629836494,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,79,95,111,127,159,191,223,255,267,271,283,287,303,319,335,351,367,383,415,447,479,511]⟩] [⟨1,455905334192,0,3567230020940,[(0, 399815554)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,79,95,111,127,159,191,223,255,267,271,283,287,303,319,335,351,367,383,415,447,479,511]⟩]) (HAppend.hAppend [⟨2,455905334192,0,3567230020940,[(0, 399815554)],[2,3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,159,191,223,255,267,271,283,287,303,319,335,351,367,383,415,447,479,511]⟩] [⟨3,455505518638,0,3566430389832,[(2, 799631108),(1, 799631108)],[3,7,11,15,19,23,27,31,39,47,55,63,79,95,111,127,159,191,223,255,267,271,283,287,303,319,335,351,367,383,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,455505518638,0,3569116256971,[(1, 799631108)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,457791570223,0,3575974411726,[(5, -6858154755),(3, -6858154755)],[7,15,23,31,39,47,55,63,79,95,111,127,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,455505518638,0,3655124118650,[(1, 7265020064212)],[9,11,13,15,27,31,47,63,79,95,111,127,159,191,223,255,267,271,283,287,303,319,335,351,367,383,415,447,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,541065449913,0,3957121109746,[(9, -256679793825),(3, 7007540639279)],[11,15,27,31,47,63,79,95,111,127,159,191,223,255,267,271,283,287,303,319,335,351,367,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,455105703084,0,3653924671988,[(9, 1199446662),(5, 1199446662)],[13,15,31,47,63,79,95,111,127,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,548355445865,0,4026923643112,[(13, -372998971124),(11, -29159983808),(7, -362255502568)],[15,31,47,63,79,95,111,127,159,191,223,255,271,287,303,319,335,351,367,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,455105703084,0,3565230943170,[(3, 1199446662)],[19,23,27,31,55,63,95,127,159,191,223,255,283,287,319,351,383,415,447,479,511]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,457391754669,0,3574375149510,[(19, -9144206340),(7, 1599262216)],[23,31,55,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,540665634359,0,3990744547960,[(19, 6921980708004),(11, 1599262216)],[27,31,63,95,127,159,191,223,255,283,287,319,351,383,415,447,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,550273707539,0,4038784913860,[(27, -48040365900),(23, -464409764350),(15, -9591308370)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,417812108155,0,3633971361269,[(7, 159917848272)],[39,47,55,63,111,127,191,255,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,508375983797,0,4175484468297,[(39, -452819378210),(15, 199897310340)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,417412292601,0,3631972283499,[(39, 1999077770),(23, 199897310340)],[55,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,510294245471,0,4189264000719,[(55, -557291717220),(47, -11509570044),(31, 239876772408)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,548003745161,0,4025165139592,[(15, 1758503520)],[79,95,111,127,223,255,335,351,367,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,549922006835,0,4036674709636,[(79, -11509570044),(31, 2110204224)],[95,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,508024283093,0,4173374264073,[(79, 239876772408),(47, 2110204224)],[111,127,255,367,383,511]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,509942544767,0,4186802095791,[(111, -13427831718),(95, 279856234476),(63, 2461904928)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,147592900427,0,1073833166465,[(31, 4284577212607)],[159,191,223,255,415,447,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,107613438359,0,861259207576,[(159, 279856234476),(63, 4687258019719)],[191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨24,147241199723,0,1217909059852,[(159, 2461904928),(95, 2818765649784)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨25,107261737655,0,965355638895,[(223, 319835696544),(191, 2813605632),(127, 3221446456896)],[255,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨26,433803712258,0,3528074159126,[(11, 429046950620)],[267,271,283,287,303,319,335,351,367,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,441093708210,0,3569943988014,[(267, -36449979760),(15, 536308688275)],[271,287,303,319,335,351,367,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨28,433403896704,0,3526075081356,[(267, 1999077770),(27, 536308688275)],[283,287,319,351,383,415,447,479,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨29,443011969884,0,3583723520436,[(283, -57648439080),(271, -11509570044),(31, 643570425930)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨30,401114246142,0,3611243075544,[(271, 239876772408),(47, 643570425930)],[303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨31,403032507816,0,3626940869640,[(303, -13427831718),(287, 279856234476),(63, 750832163585)],[319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨32,440742007506,0,3567833783790,[(271, 2110204224),(79, 643570425930)],[335,351,367,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨33,442660269180,0,3581261615508,[(335, -13427831718),(287, 2461904928),(95, 750832163585)],[351,383,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨34,400762545438,0,3608781170616,[(335, 279856234476),(303, 2461904928),(111, 750832163585)],[367,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨35,402680807112,0,3624127264008,[(367, -15346093392),(351, 319835696544),(319, 2813605632),(127, 858093901240)],[383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨36,40331162772,0,323001002880,[(287, 4687258019719),(159, 750832163585)],[415,447,479,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨37,351700704,0,3165306336,[(415, 319835696544),(319, 5089938826831),(191, 858093901240)],[447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨38,39979462068,0,359815158612,[(415, 2813605632),(351, 3221446456896),(223, 858093901240)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨39,0,0,0,[(479, 359815158612),(447, 3165306336),(383, 3624127264008),(255, 965355638895)],[511]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,79,95,111,127,159,191,223,255,267,271,283,287,303,319,335,351,367,383,415,447,479]⟩
def initial : Sparse.Cells := [(39, 888, 516908766757180),(38, 181, 92917906641168),(37, 206, 286494239428235),(36, 55, 85920794073341),(35, 320, -1091237740494156),(34, 60, -208072524833175),(33, 82, -253774419837527),(32, 19, -60356371008553),(31, 96, -334797335562278),(30, 22, -77976492151492),(29, 37, -99584100077572),(28, 8, -1067839398425),(27, 11, -30951714212617),(26, 3, -542333301537),(25, 181, -171494330754610),(24, 44, -41297957024438),(23, 55, -18049474336724),(22, 18, -1438631523220),(21, 82, -390533027816616),(20, 19, -89376903144705),(19, 26, -113191546684306),(18, 8, -34576432449840),(17, 37, -195076801763675),(16, 8, -59505926188036),(15, 11, -56742697120593),(14, 3, -22392916990683),(13, 18, -78561021350146),(12, 5, -3213046771573),(11, 5, -38118492982363),(10, 2, -15232331820832),(9, 8, -34590500478000),(8, 2, -7968111387728),(7, 3, -1829474153397),(6, 1, -353144923974),(5, 3, -22872670535499),(4, 1, -7617365357078),(3, 2, -15234730714156),(2, 1, -7618164988186),(1, 1, -7618164988186),(0, 1, -7618564803740)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,88,[]⟩]
def batchB001 : List Choice := [⟨3,58,[]⟩]
def batchB002 : List Choice := [⟨5,95,[]⟩]
def batchB003 : List Choice := [⟨7,44,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨19,17,[]⟩,⟨23,12,[]⟩,⟨27,0,[]⟩,⟨31,2,[]⟩]
def batchB012 : List Choice := [⟨39,20,[]⟩,⟨47,4,[]⟩,⟨55,5,[]⟩,⟨63,2,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,2,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨283,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB012)))⟩
end NOTTKernel.R02850

namespace NOTTKernel.R02850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02850

namespace NOTTKernel.R02850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02850

namespace NOTTKernel.R02850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02850

namespace NOTTKernel.R02850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02850

namespace NOTTKernel.R02850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02850

namespace NOTTKernel.R02850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02850

namespace NOTTKernel.R02850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02850

namespace NOTTKernel.R02850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02850

namespace NOTTKernel.R02850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB012)))
end NOTTKernel.R02850

namespace NOTTKernel.R02850
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,15,31,11],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02850
