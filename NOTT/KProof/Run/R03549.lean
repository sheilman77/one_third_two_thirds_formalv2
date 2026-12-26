import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,31,55],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003913775487,[],[[594900914491900000,0,1,2],[185497036916000000,0,3,4],[164283576391500000,0,6,7],[1941178222500000,4,6,7],[533772939780000000,27,8688],[4892219360000000,1,0],[4892219360000000,1,1],[4892219360000000,1,2],[4892219360000000,1,3],[4892219360000000,1,4],[4892219360000000,1,5],[4892219360000000,1,6],[4892219360000000,1,7]]⟩
def wire : List Int := (([8,6,-7805207051332,23,0,0,0,537686715266,-3202637638680,0,1,1,0,537197493330,-3202637638680,1,0,489221936,2,1,1,537197493330,0,1,0,489221936,3,2,1,536708271394,0,2,2,978443872,1,978443872,5,2,1,536708271394,-3202637638680,1,1,5949987588791,7,3,1,536219049458] ++ [0,2,5,1467665808,3,1467665808,9,2,1,536708271394,-3202637638680,1,1,978443872,11,3,1,536219049458,0,2,9,1467665808,3,1467665808,13,3,1,536219049458,-3202637638680,2,9,5950476810727,5,1467665808,15,4,1,535729827522,0,3,13,1956887744,11,1956887744,7,1956887744,21,3]) ++ ([1,536219049458,-3202637638680,1,5,1856438034968,23,4,1,535729827522,0,2,21,1956887744,7,1856927256904,29,4,1,535729827522,-3202637638680,2,21,1956887744,13,1956887744,31,5,1,536653783332,0,3,29,-4619779050,23,-4619779050,15,-4619779050,39,4,1,535729827522,0,1,7,1956887744,47,5] ++ ([1,535240605586,0,2,39,2446109680,15,2446109680,55,5,1,536653783332,0,2,39,1850350590110,23,-4619779050,63,6,1,537577739142,0,3,55,-5543734860,47,-14022801336,31,-5543734860,95,6,1,515339601426,0,1,31,127885091436,127,7,1,516263557236,0,2,95,-6467690670,63,149199273342] ++ [183,6,1,20390226096,0,1,55,4740417107331,191,7,1,21314181906,0,2,183,-6467690670,63,5256680664567,255,8,1,0,0,2,191,170513455248,127,4130108457888])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,183,191,255],23,255,-7805207051332,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,537686715266,-3202637638680,4251798298964,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,183,191,255]⟩] [⟨1,537197493330,-3202637638680,4251309077028,[(0, 489221936)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,537197493330,0,4251309077028,[(0, 489221936)],[2,3,7,11,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (HAppend.hAppend [⟨3,536708271394,0,4250330633156,[(2, 978443872),(1, 978443872)],[3,7,11,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,536708271394,-3202637638680,4250330633156,[(1, 5949987588791)],[5,7,13,15,21,23,29,31,39,47,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,536219049458,0,4248862967348,[(5, 1467665808),(3, 1467665808)],[7,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,536708271394,-3202637638680,4250330633156,[(1, 978443872)],[9,11,13,15,29,31,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,536219049458,0,4248862967348,[(9, 1467665808),(3, 1467665808)],[11,15,31,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,536219049458,-3202637638680,4248862967348,[(9, 5950476810727),(5, 1467665808)],[13,15,29,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,535729827522,0,4246906079604,[(13, 1956887744),(11, 1956887744),(7, 1956887744)],[15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,536219049458,-3202637638680,4248862967348,[(5, 1856438034968)],[21,23,29,31,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,535729827522,0,4246906079604,[(21, 1956887744),(7, 1856927256904)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,535729827522,-3202637638680,4246906079604,[(21, 1956887744),(13, 1956887744)],[29,31,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,536653783332,0,4251525858654,[(29, -4619779050),(23, -4619779050),(15, -4619779050)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,535729827522,0,4267731039574,[(7, 1956887744)],[39,47,55,63,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,535240605586,0,4265284929894,[(39, 2446109680),(15, 2446109680)],[47,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,536653783332,0,4273763996370,[(39, 1850350590110),(23, -4619779050)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,537577739142,0,4279307731230,[(55, -5543734860),(47, -14022801336),(31, -5543734860)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,515339601426,0,4123640767218,[(31, 127885091436)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,516263557236,0,4130108457888,[(95, -6467690670),(63, 149199273342)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) (HAppend.hAppend [⟨20,20390226096,0,164045764578,[(55, 4740417107331)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,21314181906,0,170513455248,[(183, -6467690670),(63, 5256680664567)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 170513455248),(127, 4130108457888)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,183,191]⟩
def initial : Sparse.Cells := [(22, 88, 41875775117989),(21, 40, 36538836823454),(20, 7, 9380197493040),(19, 48, -199728805894009),(18, 15, -58288817788638),(17, 33, -146266548765607),(16, 7, -23802722258277),(15, 11, -61980519365536),(14, 3, -17451935350997),(13, 15, -60207094160178),(12, 3, -13306859608039),(11, 4, -11883359561410),(10, 1, -3200929844317),(9, 8, -44555491221019),(8, 2, -10111800426954),(7, 3, -23406815159148),(6, 1, -11006377024204),(5, 3, -17457806014229),(4, 1, -5057367879285),(3, 2, -15607478771048),(2, 1, -7804717829396),(1, 1, -11007355468076),(0, 1, -11007844690012)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,68,[]⟩]
def batchB001 : List Choice := [⟨3,31,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨9,25,[]⟩,⟨11,9,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,1,[]⟩]
def batchB014 : List Choice := [⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB014))⟩
end NOTTKernel.R03549

namespace NOTTKernel.R03549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03549

namespace NOTTKernel.R03549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03549

namespace NOTTKernel.R03549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03549

namespace NOTTKernel.R03549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03549

namespace NOTTKernel.R03549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03549

namespace NOTTKernel.R03549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB014 : batchB014.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03549

namespace NOTTKernel.R03549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB014))
end NOTTKernel.R03549

namespace NOTTKernel.R03549
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,31,55],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03549
