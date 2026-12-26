import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08339
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,23,23],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003744158392,[],[[629765491208700000,0,3,4],[216368601927100000,0,5,6],[8558445140560000000,1,7],[6832825743850000,7,6,7],[4680197990000000,1,0],[4680197990000000,1,1],[4680197990000000,1,2],[4680197990000000,1,3],[4680197990000000,1,4],[4680197990000000,1,5],[4680197990000000,1,6]]⟩
def wire : List Int := (([8,7,-10624178643565,29,0,0,0,859120652648,0,0,1,1,0,858652632849,0,1,0,468019799,2,1,0,858652632849,0,1,0,468019799,3,2,1,858184613050,0,2,2,936039598,1,936039598,5,2,1,858184613050,0,1,1,936039598,7,3,1,857716593251] ++ ([0,2,5,1404059397,3,1404059397,11,3,1,857716593251,0,1,3,1404059397,15,4,1,857248573452,0,2,11,1872079196,7,1872079196,21,3,1,857716593251,0,1,5,6299058971484,23,4,1,1027078457316,0,2,21,-677447456260,7,5620207455827,31,5,1,1026610437517,0,2] ++ [23,2340098995,15,-846809320325,37,3,1,857716593251,0,1,5,1404059397,39,4,1,857248573452,0,2,37,1872079196,7,1872079196,47,5,1,856780553653,0,2,39,2340098995,15,2340098995,53,4,1,857248573452,0,2,37,6299526991283,21,1872079196,55,5,1,1026610437517,0,3])) ++ (([53,-846809320325,39,5450845591762,23,2340098995,63,6,1,1026142417718,0,3,55,2808118794,47,-1016171184390,31,2808118794,87,5,1,173497979269,0,1,23,6431588409506,95,6,1,173029959470,0,2,87,2808118794,31,7285168887553,119,6,1,173029959470,0,2,87,2808118794,55,5121482868282,127,7] ++ [1,172561939671,0,3,119,3276138593,95,3276138593,63,5975063346329,151,5,1,854516517645,0,1,23,862809698355,159,6,1,854048497846,0,2,151,2808118794,31,1035371638026,183,6,1,854048497846,0,2,151,2808118794,55,1035371638026,191,7,1,853580478047,0,3,183,3276138593,159,3276138593]) ++ ([63,1207933577697,215,6,1,936039598,0,2,151,7285168887553,87,1035371638026,223,7,1,468019799,0,3,215,3276138593,159,8138749365600,95,1207933577697,247,7,1,468019799,0,3,215,3276138593,183,5975063346329,119,1207933577697,255,8,1,0,0,4,247,3744158392,223,3744158392,191,6828643824376] ++ [127,1380495517368])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,151,159,183,191,215,223,247,255],29,255,-10624178643565,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,859120652648,0,6346407976292,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩] (HAppend.hAppend [⟨1,858652632849,0,6345939956493,[(0, 468019799)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩] [⟨2,858652632849,0,6345939956493,[(0, 468019799)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩])) (HAppend.hAppend [⟨3,858184613050,0,6345003916895,[(2, 936039598),(1, 936039598)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,858184613050,0,6345003916895,[(1, 936039598)],[5,7,15,21,23,31,37,39,47,53,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,857716593251,0,6343599857498,[(5, 1404059397),(3, 1404059397)],[7,15,23,31,39,47,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,857716593251,0,6343599857498,[(3, 1404059397)],[11,15,31,47,63,95,127,159,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,857248573452,0,6341727778302,[(11, 1872079196),(7, 1872079196)],[15,31,47,63,95,127,159,191,223,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,857716593251,0,5488223363242,[(5, 6299058971484)],[21,23,31,53,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1027078457316,0,6335500703366,[(21, -677447456260),(7, 5620207455827)],[23,31,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1026610437517,0,7358366982491,[(23, 2340098995),(15, -846809320325)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨11,857716593251,0,6343599857498,[(5, 1404059397)],[37,39,47,53,55,63,119,127,183,191,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨12,857248573452,0,6341727778302,[(37, 1872079196),(7, 1872079196)],[39,47,55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,856780553653,0,6339387679307,[(39, 2340098995),(15, 2340098995)],[47,63,127,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,857248573452,0,5486351284046,[(37, 6299526991283),(21, 1872079196)],[53,55,63,119,127,183,191,247,255]⟩] (List.replicate 1 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1026610437517,0,6333160604371,[(53, -846809320325),(39, 5450845591762),(23, 2340098995)],[55,63,119,127,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1026142417718,0,7355558863697,[(55, 2808118794),(47, -1016171184390),(31, 2808118794)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨17,173497979269,0,1042391935011,[(23, 6431588409506)],[87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,173029959470,0,1211677736089,[(87, 2808118794),(31, 7285168887553)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨19,173029959470,0,1211677736089,[(87, 2808118794),(55, 5121482868282)],[119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,172561939671,0,1380495517368,[(119, 3276138593),(95, 3276138593),(63, 5975063346329)],[127,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,854516517645,0,5981615623515,[(23, 862809698355)],[151,159,183,191,215,223,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,854048497846,0,6831919962969,[(151, 2808118794),(31, 1035371638026)],[159,191,223,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,854048497846,0,5978807504721,[(151, 2808118794),(55, 1035371638026)],[183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,853580478047,0,6828643824376,[(183, 3276138593),(159, 3276138593),(63, 1207933577697)],[191,255]⟩] (List.replicate 23 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,936039598,0,7020296985,[(151, 7285168887553),(87, 1035371638026)],[215,223,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,468019799,0,3744158392,[(215, 3276138593),(159, 8138749365600),(95, 1207933577697)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨27,468019799,0,3744158392,[(215, 3276138593),(183, 5975063346329),(119, 1207933577697)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,0,0,0,[(247, 3744158392),(223, 3744158392),(191, 6828643824376),(127, 1380495517368)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,151,159,183,191,215,223,247]⟩
def initial : Sparse.Cells := [(28, 180, 170460103213689),(27, 36, 71783495915292),(26, 34, 53405493495676),(25, 8, 22450449982208),(24, 55, -340816395919923),(23, 14, -57195673629594),(22, 13, -84550666974242),(21, 4, -16553413482356),(20, 55, -65677245160716),(19, 14, 5940553517570),(18, 13, -6027376883895),(17, 4, 5721701362248),(16, 28, -232980651233614),(15, 10, -51007209002674),(14, 2, -8643687066976),(13, 9, -95554425119220),(12, 4, -42477993782300),(11, 1, -10621370524771),(10, 9, -77326830709296),(9, 4, -20004652275776),(8, 1, -4323715612684),(7, 5, -53097492227875),(6, 2, -21242741049542),(5, 3, -31864111574313),(4, 1, -10622774584168),(3, 2, -21245549168336),(2, 1, -10623710623766),(1, 1, -10623710623766),(0, 1, -10624178643565)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,29,[]⟩,⟨5,21,[]⟩,⟨7,12,[]⟩,⟨11,30,[1,8,9,11,17,20,23,24,28]⟩]
def batchB004 : List Choice := [⟨15,17,[9,12,16]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,2,[]⟩,⟨37,8,[]⟩,⟨39,2,[]⟩,⟨47,3,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R08339

namespace NOTTKernel.R08339
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08339

namespace NOTTKernel.R08339
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08339

namespace NOTTKernel.R08339
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08339

namespace NOTTKernel.R08339
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08339

namespace NOTTKernel.R08339
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08339

namespace NOTTKernel.R08339
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R08339

namespace NOTTKernel.R08339
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,23,23],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08339
