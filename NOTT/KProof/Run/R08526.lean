import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,31,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨83160000000000,831758962032472320,[1,1,1,2,1,3,2,5,1,4,9,3,8,7,24,9,33,33],[[33834912388588080000000,0,3,4],[15942326252216364000000,15],[150009588016873200000000,1,7],[198702540590400000000,1,0],[198702540590400000000,1,1],[198702540590400000000,1,2],[198702540590400000000,1,3],[198702540590400000000,1,4],[198702540590400000000,1,5],[198702540590400000000,1,6],[1,33,5,0,478269787566490920000000000],[1,34,5,1,478269787566490920000000000],[1,33,7,0,478269787566490920000000000],[1,34,7,1,159423262522163640000000000],[1,33,15,0,478269787566490920000000000],[1,34,15,1,95653957513298184000000000],[1,33,21,0,478269787566490920000000000],[1,34,21,1,478269787566490920000000000],[1,33,23,0,956539575132981840000000000],[1,34,23,1,239134893783245460000000000],[1,33,31,0,1434809362699472760000000000],[1,34,31,1,159423262522163640000000000],[1,33,39,0,478269787566490920000000000],[1,34,39,1,159423262522163640000000000],[1,33,47,0,956539575132981840000000000],[1,34,47,1,119567446891622730000000000],[1,33,55,0,1434809362699472760000000000],[1,34,55,1,204972766099924680000000000],[1,33,63,0,3826158300531927360000000000],[1,34,63,1,159423262522163640000000000],[1,33,95,0,1434809362699472760000000000],[1,34,95,1,159423262522163640000000000],[1,33,127,0,5260967663231400120000000000],[1,34,127,1,159423262522163640000000000],[1,33,255,0,5260967663231400120000000000],[1,34,255,1,159423262522163640000000000]]⟩
def wire : List Int := (([8,7,-1142244810534,18,0,0,0,182059290285,0,0,1,1,0,181820350241,0,1,0,238940044,2,1,0,181820350241,0,1,0,238940044,3,2,1,181581410197,0,2,2,477880088,1,477880088,5,2,1,181581410197,-5751199946687,1,1,477880088,7,3,1,181342470153] ++ [-1917066648896,2,5,716820132,3,716820132,11,3,1,181342470153,0,1,3,716820132,15,4,1,181103530109,-1150239989338,2,11,955760176,7,955760176,21,3,1,181342470153,-5751199946687,1,5,4069369103512,23,4,1,181103530109,-2875599973344,2,21,955760176,7,4069608043556,31,5,1,180864590065,-1917066648896,2]) ++ ([23,1194700220,15,1194700220,39,4,1,181103530109,-1917066648896,1,7,955760176,47,5,1,180864590065,-1437799986672,2,39,1194700220,15,1194700220,55,5,1,180864590065,-2464799977152,2,39,4069846983600,23,1194700220,63,6,1,180625650021,-1917066648896,3,55,1433640264,47,1433640264,31,1433640264,95,6,1,180625650021] ++ [-1917066648896,1,31,1433640264,127,7,1,180386709977,-1917066648896,2,95,1672580308,63,1672580308,255,8,1,0,-1917066648896,1,127,1443093679816]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,255],18,255,-1142244810534,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,182059290285,0,1449784001048,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,95,127,255]⟩] [⟨1,181820350241,0,1449545061004,[(0, 238940044)],[1,3,5,7,11,15,21,23,31,39,47,55,63,95,127,255]⟩]) (HAppend.hAppend [⟨2,181820350241,0,1449545061004,[(0, 238940044)],[2,3,7,11,15,23,31,39,47,55,63,95,127,255]⟩] [⟨3,181581410197,0,1449067180916,[(2, 477880088),(1, 477880088)],[3,7,11,15,23,31,39,47,55,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,181581410197,-5751199946687,1449067180916,[(1, 477880088)],[5,7,15,21,23,31,39,47,55,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,181342470153,-1917066648896,1448350360784,[(5, 716820132),(3, 716820132)],[7,15,23,31,39,47,55,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,181342470153,0,1448350360784,[(3, 716820132)],[11,15,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,181103530109,-1150239989338,1447394600608,[(11, 955760176),(7, 955760176)],[15,31,47,63,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,181342470153,-5751199946687,1448350360784,[(5, 4069369103512)],[21,23,31,55,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,181103530109,-2875599973344,1447394600608,[(21, 955760176),(7, 4069608043556)],[23,31,55,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,180864590065,-1917066648896,1446199900388,[(23, 1194700220),(15, 1194700220)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,181103530109,-1917066648896,1447394600608,[(7, 955760176)],[39,47,55,63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,180864590065,-1437799986672,1446199900388,[(39, 1194700220),(15, 1194700220)],[47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,180864590065,-2464799977152,1446199900388,[(39, 4069846983600),(23, 1194700220)],[55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,180625650021,-1917066648896,1444766260124,[(55, 1433640264),(47, 1433640264),(31, 1433640264)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,180625650021,-1917066648896,1444766260124,[(31, 1433640264)],[95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,180386709977,-1917066648896,1443093679816,[(95, 1672580308),(63, 1672580308)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,-1917066648896,0,[(127, 1443093679816)],[255]⟩])))))).toArray,[3,5,7,11,15,21,23,31,39,47,55,63,95,127]⟩
def initial : Sparse.Cells := [(17, 33, 7915378124094),(16, 33, -39706713309834),(15, 9, -11214034333034),(14, 24, -28547874126964),(13, 7, 3256341174478),(12, 8, -20611685572368),(11, 3, -9170766176970),(10, 9, -11226937095410),(9, 4, 212787599768),(8, 1, -2823358833577),(7, 5, -11450476997160),(6, 2, -2281622340540),(5, 3, -9173633457498),(4, 1, -6892727937089),(3, 2, -2283055980804),(2, 1, -1142005870490),(1, 1, -1142005870490),(0, 1, -1142244810534)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,18,[]⟩]
def batchB001 : List Choice := [⟨5,91,[]⟩]
def batchB002 : List Choice := [⟨7,16,[]⟩,⟨11,3,[]⟩,⟨15,8,[]⟩,⟨21,3,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,6,[]⟩,⟨47,3,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R08526

namespace NOTTKernel.R08526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08526

namespace NOTTKernel.R08526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08526

namespace NOTTKernel.R08526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08526

namespace NOTTKernel.R08526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08526

namespace NOTTKernel.R08526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08526

namespace NOTTKernel.R08526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08526

namespace NOTTKernel.R08526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R08526

namespace NOTTKernel.R08526
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,31,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08526
