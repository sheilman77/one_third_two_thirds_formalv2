import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08343
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,23,47],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004877660647,[],[[336761401880200000,0,3,4],[619975038264400000,0,4,5],[421719646600000000,1,6],[3916830490550000000,1,7],[6097075810000000,1,0],[6097075810000000,1,1],[6097075810000000,1,2],[6097075810000000,1,3],[6097075810000000,1,4],[6097075810000000,1,5]]⟩
def wire : List Int := (([8,7,-7229119547542,24,0,0,0,437513259201,0,0,1,1,0,436903551620,0,1,0,609707581,2,1,0,436903551620,0,1,0,609707581,3,2,1,436293844039,0,2,2,1219415162,1,1219415162,5,2,1,436293844039,0,1,1,1219415162,7,3,1,435684136458] ++ [0,2,5,1829122743,3,1829122743,11,3,1,435684136458,0,1,3,1829122743,15,4,1,435074428877,0,2,11,2438830324,7,2438830324,21,3,1,435684136458,0,1,5,3369443141545,23,4,1,435074428877,0,2,21,2438830324,7,3370052849126,31,5,1,434464721296,0,2]) ++ ([23,3048537905,15,3048537905,37,3,1,435684136458,0,1,5,6201579505387,39,4,1,435074428877,0,2,37,2438830324,7,6202189212968,47,5,1,434464721296,0,2,39,3048537905,15,6202798920549,53,4,1,435074428877,0,2,37,3370052849126,21,2438830324,55,5,1,434464721296,0,3] ++ ([53,3048537905,39,3370662556707,23,3048537905,63,6,1,433855013715,0,3,55,3658245486,47,3658245486,31,3658245486,87,5,1,392902464217,0,1,23,210859823300,95,6,1,392292756636,0,2,87,3658245486,31,253031787960,119,6,1,392292756636,0,2,87,3658245486,55,253031787960,127,7] ++ [1,391683049055,0,3,119,4267953067,95,4267953067,63,295203752620,175,6,1,42781672241,0,1,47,2350098294330,191,7,1,42171964660,0,2,175,4267953067,63,2741781343385,255,8,1,0,0,2,191,337375717280,127,3133464392440])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,175,191,255],24,255,-7229119547542,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,437513259201,0,3091960919866,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,175,191,255]⟩] [⟨1,436903551620,0,3091351212285,[(0, 609707581)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,175,191,255]⟩]) (HAppend.hAppend [⟨2,436903551620,0,3091351212285,[(0, 609707581)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩] (HAppend.hAppend [⟨3,436293844039,0,3090131797123,[(2, 1219415162),(1, 1219415162)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,436293844039,0,3090131797123,[(1, 1219415162)],[5,7,15,21,23,31,37,39,47,53,55,63,87,95,119,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,435684136458,0,3088302674380,[(5, 1829122743),(3, 1829122743)],[7,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,435684136458,0,3088302674380,[(3, 1829122743)],[11,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,435074428877,0,3085863844056,[(11, 2438830324),(7, 2438830324)],[15,31,47,63,95,127,175,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,435684136458,0,3088302674380,[(5, 3369443141545)],[21,23,31,53,55,63,87,95,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,435074428877,0,3085863844056,[(21, 2438830324),(7, 3370052849126)],[23,31,55,63,87,95,119,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,434464721296,0,3082815306151,[(23, 3048537905),(15, 3048537905)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨11,435684136458,0,2697229332906,[(5, 6201579505387)],[37,39,47,53,55,63,119,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,435074428877,0,2694790502582,[(37, 2438830324),(7, 6202189212968)],[39,47,55,63,119,127,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,434464721296,0,2691741964677,[(39, 3048537905),(15, 6202798920549)],[47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,435074428877,0,3085863844056,[(37, 3370052849126),(21, 2438830324)],[53,55,63,119,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,434464721296,0,3082815306151,[(53, 3048537905),(39, 3370662556707),(23, 3048537905)],[55,63,119,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,433855013715,0,3079157060665,[(55, 3658245486),(47, 3658245486),(31, 3658245486)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨17,392902464217,0,3141390590993,[(23, 210859823300)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,392292756636,0,3137732345507,[(87, 3658245486),(31, 253031787960)],[95,127,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨19,392292756636,0,3137732345507,[(87, 3658245486),(55, 253031787960)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,391683049055,0,3133464392440,[(119, 4267953067),(95, 4267953067),(63, 295203752620)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨21,42781672241,0,341643670347,[(47, 2350098294330)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,42171964660,0,337375717280,[(175, 4267953067),(63, 2741781343385)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(191, 337375717280),(127, 3133464392440)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,87,95,119,127,175,191]⟩
def initial : Sparse.Cells := [(23, 92, 62400393835650),(22, 37, 20663424227402),(21, 9, 11968872688323),(20, 55, -143086473515312),(19, 14, -19558090894006),(18, 13, -63795584774171),(17, 4, -14578194518520),(16, 28, -68113737653304),(15, 10, -7524847237030),(14, 2, -1511066523216),(13, 9, -9182011960647),(12, 4, -4093088356352),(11, 1, -1025710919412),(10, 9, -51509309329235),(9, 4, -15421633811720),(8, 1, -3857847283254),(7, 5, -36115112358660),(6, 2, -14450922604112),(5, 3, -21676383906168),(4, 1, -7227290424799),(3, 2, -14454580849598),(2, 1, -7228509839961),(1, 1, -7228509839961),(0, 1, -7229119547542)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,64,[]⟩]
def batchB001 : List Choice := [⟨5,36,[]⟩,⟨7,21,[]⟩,⟨11,26,[21]⟩,⟨15,9,[]⟩]
def batchB005 : List Choice := [⟨21,5,[]⟩,⟨23,4,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB005))⟩
end NOTTKernel.R08343

namespace NOTTKernel.R08343
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08343

namespace NOTTKernel.R08343
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08343

namespace NOTTKernel.R08343
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08343

namespace NOTTKernel.R08343
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08343

namespace NOTTKernel.R08343
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08343

namespace NOTTKernel.R08343
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08343

namespace NOTTKernel.R08343
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB005))
end NOTTKernel.R08343

namespace NOTTKernel.R08343
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,23,47],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08343
