import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004576093344,[],[[650194003097500000,0,4,5],[10879831188410000,7,5,6],[11977705727310000,7,6,7],[121230627745300000,6,7],[5720116680000000,1,0],[5720116680000000,1,1],[5720116680000000,1,2],[5720116680000000,1,3],[5720116680000000,1,4],[5720116680000000,1,5],[5720116680000000,1,6],[5720116680000000,1,7]]⟩
def wire : List Int := (([8,3,-12960161824680,32,0,0,0,1216882370795,0,0,1,1,1,1626760718783,0,1,0,-409878347988,2,1,1,1216310359127,0,1,0,572011668,3,2,1,1626188707115,0,2,2,-819756695976,1,1144023336,5,2,1,1626188707115,0,1,1,1144023336,7,3,1,1625616695447] ++ ([0,2,5,1716035004,3,1716035004,11,3,1,1625616695447,0,1,3,1716035004,15,4,1,1895462887967,0,2,11,-1079384770080,7,-1079384770080,21,3,1,1625616695447,0,1,5,1716035004,23,4,1,1625044683779,0,2,21,2288046672,7,2288046672,31,5,1,1894890876299,0,2] ++ [23,-1349230962600,15,2860058340,47,5,1,536489553271,0,1,15,13296806704455,63,6,1,535917541603,0,2,47,3432070008,31,8153840008176,79,5,1,1487397546557,0,1,15,2040326707050,95,6,1,1486825534889,0,2,79,3432070008,31,2448392048460,111,6,1,128424211861,0,2,79,14655780039151])) ++ (([47,2448392048460,127,7,1,127852200193,0,3,111,4004081676,95,9512813342872,63,2856457389870,129,2,1,1498908518590,0,1,1,255704400386,131,3,1,1498336506922,0,2,129,1716035004,3,383556600579,133,3,1,1498336506922,0,2,129,1716035004,5,383556600579,135,4,1,1497764495254,0,3] ++ [133,2288046672,131,2288046672,7,511408800772,139,4,1,1497764495254,0,2,131,2288046672,11,511408800772,143,5,1,1767610687774,0,3,139,-1349230962600,135,-1349230962600,15,639261000965,149,4,1,1497764495254,0,2,133,2288046672,21,511408800772,151,5,1,1497192483586,0,3,149,2860058340,135,2860058340]) ++ ([23,639261000965,159,6,1,1767038676106,0,3,151,-1619077155120,143,3432070008,31,767113201158,175,6,1,408637353078,0,2,143,14655780039151,47,767113201158,191,7,1,408065341410,0,3,175,4004081676,159,9512813342872,63,894965401351,207,6,1,1359545346364,0,2,143,2448392048460,79,767113201158,223,7] ++ [1,1358973334696,0,3,207,4004081676,159,2856457389870,95,894965401351,239,7,1,572011668,0,3,207,16014753373847,175,2856457389870,111,894965401351,255,8,1,0,0,4,239,4576093344,223,10871786677568,191,3264522731280,127,1022817601544])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,129,131,133,135,139,143,149,151,159,175,191,207,223,239,255],32,255,-12960161824680,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1216882370795,0,9868703434358,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,129,131,133,135,139,143,149,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend [⟨1,1626760718783,0,10689032142002,[(0, -409878347988)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,129,131,133,135,139,143,149,151,159,175,191,207,223,239,255]⟩] [⟨2,1216310359127,0,9868131422690,[(0, 572011668)],[2,3,7,11,15,23,31,47,63,79,95,111,127,131,135,139,143,151,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,1626188707115,0,10687888118666,[(2, -819756695976),(1, 1144023336)],[3,7,11,15,23,31,47,63,79,95,111,127,131,135,139,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,1626188707115,0,10687888118666,[(1, 1144023336)],[5,7,15,21,23,31,47,63,79,95,111,127,133,135,143,149,151,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,1625616695447,0,10686172083662,[(5, 1716035004),(3, 1716035004)],[7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,1625616695447,0,10956590287850,[(3, 1716035004)],[11,15,31,47,63,79,95,111,127,139,143,159,175,191,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,1895462887967,0,12035975057930,[(11, -1079384770080),(7, -1079384770080)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,1625616695447,0,10686172083662,[(5, 1716035004)],[21,23,31,63,95,127,149,151,159,191,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,1625044683779,0,10683884036990,[(21, 2288046672),(7, 2288046672)],[23,31,63,95,127,151,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1894890876299,0,12033114999590,[(23, -1349230962600),(15, 2860058340)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,536489553271,0,3347933543155,[(15, 13296806704455)],[47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,535917541603,0,3879274991414,[(47, 3432070008),(31, 8153840008176)],[63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1487397546557,0,10539063014424,[(15, 2040326707050)],[79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1486825534889,0,10535630944416,[(79, 3432070008),(31, 2448392048460)],[95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,128424211861,0,899541494695,[(79, 14655780039151),(47, 2448392048460)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,127852200193,0,1022817601544,[(111, 4004081676),(95, 9512813342872),(63, 2856457389870)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,1498908518590,0,11165123059048,[(1, 255704400386)],[129,131,133,135,139,143,149,151,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,1498336506922,0,11163407024044,[(129, 1716035004),(3, 383556600579)],[131,135,139,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨19,1498336506922,0,11163407024044,[(129, 1716035004),(5, 383556600579)],[133,135,143,149,151,159,175,191,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1497764495254,0,11161118977372,[(133, 2288046672),(131, 2288046672),(7, 511408800772)],[135,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨21,1497764495254,0,11431537181560,[(131, 2288046672),(11, 511408800772)],[139,143,159,175,191,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨22,1767610687774,0,12780768144160,[(139, -1349230962600),(135, -1349230962600),(15, 639261000965)],[143,159,175,191,207,223,239,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨23,1497764495254,0,11161118977372,[(133, 2288046672),(21, 511408800772)],[149,151,159,191,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,1497192483586,0,11158258919032,[(149, 2860058340),(135, 2860058340),(23, 639261000965)],[151,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1767038676106,0,12777336074152,[(151, -1619077155120),(143, 3432070008),(31, 767113201158)],[159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,408637353078,0,2861033483214,[(143, 14655780039151),(47, 767113201158)],[175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,408065341410,0,3264522731280,[(175, 4004081676),(159, 9512813342872),(63, 894965401351)],[191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,1359545346364,0,10875790759244,[(143, 2448392048460),(79, 767113201158)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,1358973334696,0,10871786677568,[(207, 4004081676),(159, 2856457389870),(95, 894965401351)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,572011668,0,4576093344,[(207, 16014753373847),(175, 2856457389870),(111, 894965401351)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,0,0,0,[(239, 4576093344),(223, 10871786677568),(191, 3264522731280),(127, 1022817601544)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,129,131,133,135,139,143,149,151,159,175,191,207,223,239]⟩
def initial : Sparse.Cells := [(31, 252, 129911666926065),(30, 56, 190082358677368),(29, 79, -915002515109116),(28, 23, -272509801966986),(27, 79, -251788749639100),(26, 23, 3505581852477),(25, 42, -601979762863878),(24, 15, -194788701038358),(23, 3, -38949154506243),(22, 18, -257564333238954),(21, 5, -65608878041192),(20, 8, -104558032547435),(19, 2, -26097959286031),(18, 3, -39493749194440),(17, 1, -13114335772282),(16, 38, -49271200388015),(15, 10, 16099077212876),(14, 14, -173105770150254),(13, 5, -62852091606102),(12, 14, -65474338525785),(11, 5, -6569691619077),(10, 9, -132306367330332),(9, 4, -53870018630280),(8, 1, -13367180114328),(7, 5, -73053725141352),(6, 2, -27144810588312),(5, 3, -40511990702640),(4, 1, -13368896149332),(3, 2, -27148242658320),(2, 1, -12959589813012),(1, 1, -13370040172668),(0, 1, -12960161824680)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,18,[]⟩,⟨2,13,[]⟩,⟨3,12,[]⟩,⟨5,12,[]⟩,⟨7,8,[]⟩,⟨11,6,[]⟩,⟨15,4,[]⟩,⟨21,10,[6,7]⟩]
def batchB008 : List Choice := [⟨23,8,[5,6]⟩,⟨31,5,[4]⟩,⟨47,0,[]⟩,⟨63,3,[2]⟩,⟨79,2,[]⟩,⟨95,3,[2]⟩,⟨111,0,[]⟩,⟨127,2,[1]⟩,⟨129,9,[]⟩,⟨131,6,[]⟩,⟨133,4,[]⟩,⟨135,2,[]⟩,⟨139,1,[]⟩,⟨143,0,[]⟩,⟨149,2,[]⟩,⟨151,1,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R07138

namespace NOTTKernel.R07138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07138

namespace NOTTKernel.R07138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07138

namespace NOTTKernel.R07138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07138

namespace NOTTKernel.R07138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07138

namespace NOTTKernel.R07138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07138

namespace NOTTKernel.R07138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R07138

namespace NOTTKernel.R07138
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07138
