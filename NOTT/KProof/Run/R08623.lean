import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,11,63,11],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10007329339981,[],[[530543510508700000,0,4,5],[74351785122350000,2,2,3],[41885955870800000,3,6,7,6],[13016339313110000,7,7,8],[2974071404894000000,32,8,500,5119,10238,5],[8143711090000000,1,0],[8143711090000000,1,1],[8143711090000000,1,2],[8143711090000000,1,3],[8143711090000000,1,4],[8143711090000000,1,5],[8143711090000000,1,6],[8143711090000000,1,7],[8143711090000000,1,8]]⟩
def wire : List Int := ((([9,7,-15163213475642,36,0,0,0,1494365042426,0,0,1,1,0,1493550671317,0,1,0,814371109,2,1,0,1493550671317,0,1,0,814371109,3,2,1,1492736300208,0,2,2,1628742218,1,1628742218,5,2,1,5700597761,0,1,1,2975700147112,7,3,1,4886226652] ++ [0,2,5,2443113327,3,4463550220668,11,3,1,3341432684134,0,1,3,-5546089151778,15,4,1,1853582610578,0,2,11,5951400294224,7,-7394785535704,21,3,1,4886226652,0,1,5,2443113327,23,4,1,4071855543,0,2,21,3257484436,7,3257484436,31,5,1,1852768239469,0,2]) ++ ([23,-9243481919630,15,4071855545,43,4,1,3340618313025,0,1,11,5308692589523,47,5,1,1852768239469,0,2,43,7439250367780,15,5309506960632,63,6,1,1851953868360,0,2,47,4886226654,31,4886226654,75,4,1,2882804815358,0,1,11,1834511475104,79,5,1,1394954741802,0,2,75,7439250367780] ++ [15,2293139343880,95,6,1,1394140370693,0,2,79,4886226654,31,2751767212656,107,5,1,2881990444249,0,2,75,5309506960632,43,2293139343880,111,6,1,1394140370693,0,3,107,8927100441336,79,5310321331741,47,2751767212656,127,7,1,1393325999584,0,3,111,5700597763,95,5700597763,63,3210395081432,191,7])) ++ (([1,644844011021,0,1,63,8449769001373,255,8,1,186216142245,0,2,191,3669022950208,127,9656878858712,267,4,1,3155216541889,0,1,11,744864568980,271,5,1,1667366468333,0,2,267,7439250367780,15,931080711225,287,6,1,1666552097224,0,2,271,4886226654,31,1117296853470,299,5,1,3154402170780] ++ [0,2,267,5309506960632,43,931080711225,303,6,1,1666552097224,0,3,299,8927100441336,271,5310321331741,47,1117296853470,319,7,1,1665737726115,0,3,303,5700597763,287,5700597763,63,1303512995715,331,5,1,2696588673113,0,2,267,2293139343880,75,931080711225,335,6,1,1208738599557,0,3,331,8927100441336]) ++ ([271,2751767212656,79,1117296853470,351,7,1,1207924228448,0,3,335,5700597763,287,3210395081432,95,1303512995715,363,6,1,2695774302004,0,3,331,5310321331741,299,2751767212656,107,1117296853470,367,7,1,1207924228448,0,4,363,10414950514892,335,5311135702850,303,3210395081432,111,1303512995715,383,8,1,1207109857339,0,4] ++ [367,6514968872,351,6514968872,319,3669022950208,127,1489729137960,447,8,1,458627868776,0,2,319,9656878858712,191,1489729137960,511,9,1,0,0,3,447,4127650818984,383,10863988716051,255,1675945280205])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,191,255,267,271,287,299,303,319,331,335,351,363,367,383,447,511],36,511,-15163213475642,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1494365042426,0,7538356654794,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,191,255,267,271,287,299,303,319,331,335,351,363,367,383,447,511]⟩] [⟨1,1493550671317,0,7537542283685,[(0, 814371109)],[1,3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,191,255,267,271,287,299,303,319,331,335,351,363,367,383,447,511]⟩]) (HAppend.hAppend [⟨2,1493550671317,0,9024577986132,[(0, 814371109)],[2,3,7,11,15,23,31,43,47,63,75,79,95,107,111,127,191,255,267,271,287,299,303,319,331,335,351,363,367,383,447,511]⟩] [⟨3,1492736300208,0,9022949243914,[(2, 1628742218),(1, 1628742218)],[3,7,11,15,23,31,43,47,63,75,79,95,107,111,127,191,255,267,271,287,299,303,319,331,335,351,363,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5700597761,0,4561842136573,[(1, 2975700147112)],[5,7,15,21,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4886226652,0,4559399023246,[(5, 2443113327),(3, 4463550220668)],[7,15,23,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,3341432684134,0,19587950601438,[(3, -5546089151778)],[11,15,31,43,47,63,75,79,95,107,111,127,191,255,267,271,287,299,303,319,331,335,351,363,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1853582610578,0,13636550307214,[(11, 5951400294224),(7, -7394785535704)],[15,31,47,63,79,95,111,127,191,255,271,287,303,319,335,351,367,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,4886226652,0,4559399023246,[(5, 2443113327)],[21,23,31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4071855543,0,4556141538810,[(21, 3257484436),(7, 3257484436)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,1852768239469,0,13799623458440,[(23, -9243481919630),(15, 4071855545)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨11,3340618313025,0,21238873826220,[(11, 5308692589523)],[43,47,63,107,111,127,191,255,299,303,319,363,367,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1852768239469,0,13799623458440,[(43, 7439250367780),(15, 5309506960632)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,1851953868360,0,13794737231786,[(47, 4886226654),(31, 4886226654)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,2882804815358,0,18782661331114,[(11, 1834511475104)],[75,79,95,107,111,127,255,331,335,351,363,367,383,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,1394954741802,0,11343410963334,[(75, 7439250367780),(15, 2293139343880)],[79,95,111,127,255,335,351,367,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1394140370693,0,11338524736680,[(79, 4886226654),(31, 2751767212656)],[95,127,255,351,383,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨17,2881990444249,0,20265625178016,[(75, 5309506960632),(43, 2293139343880)],[107,111,127,255,363,367,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,1394140370693,0,11338524736680,[(107, 8927100441336),(79, 5310321331741),(47, 2751767212656)],[111,127,255,367,383,511]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1393325999584,0,11332824138917,[(111, 5700597763),(95, 5700597763),(63, 3210395081432)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,644844011021,0,5344968230413,[(63, 8449769001373)],[191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,186216142245,0,1675945280205,[(191, 3669022950208),(127, 9656878858712)],[255,511]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨22,3155216541889,0,21067221863122,[(11, 744864568980)],[267,271,287,299,303,319,331,335,351,363,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,1667366468333,0,13627971495342,[(267, 7439250367780),(15, 931080711225)],[271,287,303,319,335,351,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,1666552097224,0,13790230275459,[(271, 4886226654),(31, 1117296853470)],[287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨25,3154402170780,0,22717330716795,[(267, 5309506960632),(43, 931080711225)],[299,303,319,363,367,383,447,511]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨26,1666552097224,0,13790230275459,[(299, 8927100441336),(271, 5310321331741),(47, 1117296853470)],[303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,1665737726115,0,13784529677696,[(303, 5700597763),(287, 5700597763),(63, 1303512995715)],[319,383,447,511]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨28,2696588673113,0,19803304724022,[(267, 2293139343880),(75, 931080711225)],[331,335,351,363,367,383,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,1208738599557,0,10876204282686,[(331, 8927100441336),(271, 2751767212656),(79, 1117296853470)],[335,351,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨30,1207924228448,0,10870503684923,[(335, 5700597763),(287, 3210395081432),(95, 1303512995715)],[351,383,511]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,2695774302004,0,21285454199815,[(331, 5310321331741),(299, 2751767212656),(107, 1117296853470)],[363,367,383,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨32,1207924228448,0,10870503684923,[(363, 10414950514892),(335, 5311135702850),(303, 3210395081432),(111, 1303512995715)],[367,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,1207109857339,0,10863988716051,[(367, 6514968872),(351, 6514968872),(319, 3669022950208),(127, 1489729137960)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨34,458627868776,0,4127650818984,[(319, 9656878858712),(191, 1489729137960)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨35,0,0,0,[(447, 4127650818984),(383, 10863988716051),(255, 1675945280205)],[511]⟩])))))))).toArray,[3,5,7,11,15,21,23,31,43,47,63,75,79,95,107,111,127,191,255,267,271,287,299,303,319,331,335,351,363,367,383,447]⟩
def initial : Sparse.Cells := [(35, 348, 422193704229086),(34, 66, -243558550218630),(33, 216, -1934761025690164),(32, 66, -345371518576578),(31, 12, -146077589980272),(30, 50, -641845248225004),(29, 18, -210766922199803),(28, 4, -71220245857994),(27, 50, -642890911916593),(26, 18, -157845745591268),(25, 4, -58239148395652),(24, 16, -263551643113742),(23, 7, -105664056772779),(22, 2, -39923989890226),(21, 66, -129145625075610),(20, 16, -107347247444997),(19, 50, -563346687769541),(18, 18, -132511455023885),(17, 4, -53335737318094),(16, 16, -239851822905545),(15, 7, -96674469797256),(14, 2, -37744696077978),(13, 16, -242543551466965),(12, 7, -74644269484658),(11, 2, -30796333849140),(10, 9, -167977461608771),(9, 4, -45749922033738),(8, 1, -12184255844094),(7, 5, -85273971174238),(6, 2, -41413719028186),(5, 3, -33578696127388),(4, 1, -12186698957421),(3, 2, -30321540724630),(2, 1, -15162399104533),(1, 1, -15162399104533),(0, 1, -15163213475642)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,32,[]⟩]
def batchB001 : List Choice := [⟨5,74,[]⟩]
def batchB002 : List Choice := [⟨7,22,[]⟩,⟨11,9,[]⟩,⟨15,8,[]⟩,⟨21,53,[1,20,21,25,32,33,48,49,50]⟩]
def batchB006 : List Choice := [⟨23,18,[14,15]⟩,⟨31,8,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,2,[]⟩,⟨75,6,[]⟩,⟨79,4,[]⟩,⟨95,2,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,3,[2]⟩,⟨255,1,[]⟩,⟨267,3,[]⟩,⟨271,4,[]⟩,⟨287,2,[]⟩,⟨299,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨331,3,[]⟩,⟨335,2,[]⟩,⟨351,1,[]⟩,⟨363,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R08623

namespace NOTTKernel.R08623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08623

namespace NOTTKernel.R08623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08623

namespace NOTTKernel.R08623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08623

namespace NOTTKernel.R08623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08623

namespace NOTTKernel.R08623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08623

namespace NOTTKernel.R08623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08623

namespace NOTTKernel.R08623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08623

namespace NOTTKernel.R08623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB006))
end NOTTKernel.R08623

namespace NOTTKernel.R08623
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,11,63,11],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08623
