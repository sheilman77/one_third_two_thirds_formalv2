import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,21,53],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005435047849,[],[[792986858890500000,0,3,4],[9207887754600000,7,4,5],[2292332411570000000,1,6],[7283482451880000000,1,7],[193119911253000000000,5,5,7],[6793809810000000,1,0],[6793809810000000,1,1],[6793809810000000,1,2],[6793809810000000,1,3],[6793809810000000,1,4],[6793809810000000,1,5]]⟩
def wire : List Int := (([8,7,-11092976598017,29,0,0,0,961657772230,0,0,1,1,0,960978391249,0,1,0,679380981,2,1,0,960978391249,0,1,0,679380981,3,2,1,960299010268,0,2,2,1358761962,1,1358761962,5,2,1,1382280971662,0,1,1,-842605160826,7,3,1,1381601590681] ++ ([0,2,5,2038142943,3,-1263907741239,11,3,1,959619629287,0,1,3,2038142943,15,4,1,1380922209700,0,2,11,-1685210321652,7,2717523924,21,3,1,231950765081,0,1,5,11380859208648,23,4,1,231271384100,0,2,21,2717523924,7,12531189415229,31,5,1,230592003119,0,2] ++ [23,3396904905,15,5751651032905,37,3,1,1916150543635,0,1,5,-1601608715919,39,4,1,1915471162654,0,2,37,2717523924,7,-2135478287892,47,5,1,1914791781673,0,2,39,3396904905,15,-2669347859865,53,4,1,765820337054,0,2,37,12531189415229,21,-2135478287892,55,5,1,765140956073,0,3])) ++ ([53,3396904905,39,13681519621810,23,-2669347859865,63,6,1,764461575092,0,3,55,4076285886,47,6901981239486,31,-3203217431838,85,4,1,2717523924,0,1,21,916932964628,87,5,1,2038142943,0,2,85,3396904905,23,1146166205785,95,6,1,1358761962,0,2,87,4076285886,31,1375399446942,117,5] ++ ([1,536587095897,0,2,85,-2669347859865,53,1146166205785,119,6,1,535907714916,0,3,117,4076285886,87,-3203217431838,55,1375399446942,127,7,1,535228333935,0,3,119,4755666867,95,-3737087003811,63,1604632688099,181,5,1,230592003119,0,1,53,2676141669675,183,6,1,229912622138,0,2,181,4076285886] ++ [55,3211370003610,191,7,1,229233241157,0,2,183,4755666867,63,3746598337545,245,6,1,1358761962,0,2,181,1375399446942,117,3211370003610,247,7,1,679380981,0,3,245,4755666867,183,1604632688099,119,3746598337545,255,8,1,0,0,3,247,5435047848,191,1833865929256,127,4281826671480])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,181,183,191,245,247,255],29,255,-11092976598017,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,961657772230,0,5990656111750,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,181,183,191,245,247,255]⟩] (HAppend.hAppend [⟨1,960978391249,0,5989976730769,[(0, 679380981)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,181,183,191,245,247,255]⟩] [⟨2,960978391249,0,5989976730769,[(0, 679380981)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩])) (HAppend.hAppend [⟨3,960299010268,0,5988617968807,[(2, 1358761962),(1, 1358761962)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1382280971662,0,7676545814383,[(1, -842605160826)],[5,7,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,181,183,191,245,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1381601590681,0,7674507671440,[(5, 2038142943),(3, -1263907741239)],[7,15,23,31,39,47,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,959619629287,0,5986579825864,[(3, 2038142943)],[11,15,31,47,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,1380922209700,0,7671790147516,[(11, -1685210321652),(7, 2717523924)],[15,31,47,63,95,127,191,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,231950765081,0,1469145823088,[(5, 11380859208648)],[21,23,31,53,55,63,85,87,95,117,119,127,181,183,191,245,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,231271384100,0,1694982159340,[(21, 2717523924),(7, 12531189415229)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,230592003119,0,1920139114611,[(23, 3396904905),(15, 5751651032905)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,1916150543635,0,12488559935116,[(5, -1601608715919)],[37,39,47,53,55,63,117,119,127,181,183,191,245,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,1915471162654,0,12485842411192,[(37, 2717523924),(7, -2135478287892)],[39,47,55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,1914791781673,0,12482445506287,[(39, 3396904905),(15, -2669347859865)],[47,63,127,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,765820337054,0,4061731831332,[(37, 12531189415229),(21, -2135478287892)],[53,55,63,117,119,127,181,183,191,245,247,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,765140956073,0,4821437739557,[(53, 3396904905),(39, 13681519621810),(23, -2669347859865)],[55,63,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,764461575092,0,5580464266801,[(55, 4076285886),(47, 6901981239486),(31, -3203217431838)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨17,2717523924,0,552212858460,[(21, 916932964628)],[85,87,95,117,119,127,245,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,2038142943,0,548815953555,[(85, 3396904905),(23, 1146166205785)],[87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,1358761962,0,544739667669,[(87, 4076285886),(31, 1375399446942)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨20,536587095897,0,3221560718325,[(85, -2669347859865),(53, 1146166205785)],[117,119,127,245,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,535907714916,0,3752033385393,[(117, 4076285886),(87, -3203217431838),(55, 1375399446942)],[119,127,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,535228333935,0,4281826671480,[(119, 4755666867),(95, -3737087003811),(63, 1604632688099)],[127,255]⟩] (List.replicate 53 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,230592003119,0,1385590161657,[(53, 2676141669675)],[181,183,191,245,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨24,229912622138,0,1610067735947,[(181, 4076285886),(55, 3211370003610)],[183,191,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,229233241157,0,1833865929256,[(183, 4755666867),(63, 3746598337545)],[191,255]⟩] (HAppend.hAppend (List.replicate 53 (default : Site)) [⟨26,1358761962,0,10190714715,[(181, 1375399446942),(117, 3211370003610)],[245,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨27,679380981,0,5435047848,[(245, 4755666867),(183, 1604632688099),(119, 3746598337545)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,0,0,0,[(247, 5435047848),(191, 1833865929256),(127, 4281826671480)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,85,87,95,117,119,127,181,183,191,245,247]⟩
def initial : Sparse.Cells := [(28, 135, 217749807344625),(27, 35, 98577695941836),(26, 5, 10333380319867),(25, 40, -24683829970132),(24, 12, 17956831445270),(23, 2, 1657440203692),(22, 60, -186598522760799),(21, 18, -16430656490634),(20, 3, -3708968788539),(19, 14, -15261482618123),(18, 5, 5350637496311),(17, 1, 362889795414),(16, 28, -147602482869066),(15, 10, -15822461366294),(14, 2, -3694843135658),(13, 9, -132098562064122),(12, 4, -56582785061078),(11, 1, -13536511093781),(10, 9, -33011096566342),(9, 4, 399685972852),(8, 1, -554043169214),(7, 5, -62182625323339),(6, 2, -22177800624262),(5, 3, -36642556627545),(4, 1, -11934902377862),(3, 2, -22181876910148),(2, 1, -11092297217036),(1, 1, -11092297217036),(0, 1, -11092976598017)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,37,[]⟩,⟨5,16,[]⟩,⟨7,15,[]⟩]
def batchB003 : List Choice := [⟨11,29,[]⟩,⟨15,12,[]⟩,⟨21,3,[]⟩,⟨23,4,[]⟩,⟨31,4,[]⟩,⟨37,3,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,1,[]⟩,⟨117,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨181,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨245,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R08324

namespace NOTTKernel.R08324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08324

namespace NOTTKernel.R08324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08324

namespace NOTTKernel.R08324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08324

namespace NOTTKernel.R08324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08324

namespace NOTTKernel.R08324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08324

namespace NOTTKernel.R08324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R08324

namespace NOTTKernel.R08324
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,21,53],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08324
