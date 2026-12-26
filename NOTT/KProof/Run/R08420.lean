import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,31,31,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010358688556,[],[[638022002459200000,0,3,4],[105595543131600000,4,3,4],[12819122720460000,7,6,7],[10571063967110000000,1,8],[225956840731000000000,5,7,8],[11509653950000000,1,0],[11509653950000000,1,1],[11509653950000000,1,2],[11509653950000000,1,3],[11509653950000000,1,4],[11509653950000000,1,5],[11509653950000000,1,6],[11509653950000000,1,7]]⟩
def wire : List Int := (([9,7,-12296928819190,24,0,0,0,1066314119868,0,0,1,1,0,1065163154473,0,1,0,1150965395,2,1,0,1065163154473,0,1,0,1150965395,3,2,1,1140885744478,0,2,2,-151445180010,1,-151445180010,5,2,1,1140885744478,0,1,1,-151445180010,7,3,1,1216608334483] ++ [0,2,5,-227167770015,3,-227167770015,11,3,1,6905792368,0,1,3,3401939856330,15,4,1,82628382373,0,2,11,-302890360020,7,4535919808440,21,3,1,2118816655000,0,1,5,3446427293026,23,4,1,2194539245005,0,2,21,-302890360020,7,2468496382504,31,5,1,1605135428844,0,2]) ++ ([23,2947019080805,15,-7612535232355,37,3,1,1139734779083,0,1,5,3452896185,39,4,1,1215457369088,0,2,37,-302890360020,7,4603861580,47,5,1,81477416978,0,2,39,5669899760550,15,5754826975,53,4,1,2117665689605,0,2,37,2468496382504,21,4603861580,55,5,1,2193388279610,0,3] ++ ([53,-378612950025,39,1490565471982,23,5754826975,63,6,1,1603984463449,0,3,55,3536422896966,47,-9135042278826,31,6905792370,95,6,1,3452896186,0,1,31,9610095195948,127,7,1,2301930791,0,2,95,8056757765,63,11211777728606,159,6,1,2433983054033,0,1,31,-4973085751134,191,7,1,2432832088638] ++ [0,2,159,8056757765,63,-5801933376323,223,7,1,832300521375,0,2,159,11211777728606,95,-5801933376323,255,8,1,831149555980,0,3,223,9207723160,191,12813460261264,127,-6630781001512,511,9,1,0,0,1,255,7480346003820])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255,511],24,511,-12296928819190,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1066314119868,0,5803937005361,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255,511]⟩] [⟨1,1065163154473,0,5802786039966,[(0, 1150965395)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255,511]⟩]) (HAppend.hAppend [⟨2,1065163154473,0,5802786039966,[(0, 1150965395)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend [⟨3,1140885744478,0,5954231219976,[(2, -151445180010),(1, -151445180010)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1140885744478,0,7163933762091,[(1, -151445180010)],[5,7,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1216608334483,0,7391101532106,[(5, -227167770015),(3, -227167770015)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,6905792368,0,2552291363646,[(3, 3401939856330)],[11,15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,82628382373,0,2855181723666,[(11, -302890360020),(7, 4535919808440)],[15,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,2118816655000,0,13111845676806,[(5, 3446427293026)],[21,23,31,53,55,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2194539245005,0,13414736036826,[(21, -302890360020),(7, 2468496382504)],[23,31,55,63,95,127,159,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1605135428844,0,10467716956021,[(23, 2947019080805),(15, -7612535232355)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨11,1139734779083,0,8293309852618,[(5, 3452896185)],[37,39,47,53,55,63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,1215457369088,0,8596200212638,[(37, -302890360020),(7, 4603861580)],[39,47,55,63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,81477416978,0,2926300452088,[(39, 5669899760550),(15, 5754826975)],[47,63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,2117665689605,0,15219152677855,[(37, 2468496382504),(21, 4603861580)],[53,55,63,127,191,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,2193388279610,0,15597765627880,[(53, -378612950025),(39, 1490565471982),(23, 5754826975)],[55,63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1603984463449,0,12061342730914,[(55, 3536422896966),(47, -9135042278826),(31, 6905792370)],[63,127,191,255,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,3452896186,0,857621760073,[(31, 9610095195948)],[95,127,223,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,2301930791,0,849565002308,[(95, 8056757765),(63, 11211777728606)],[127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,2433983054033,0,18701331455586,[(31, -4973085751134)],[159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,2432832088638,0,20293806265084,[(159, 8056757765),(63, -5801933376323)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,832300521375,0,7489553726980,[(159, 11211777728606),(95, -5801933376323)],[223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,831149555980,0,7480346003820,[(223, 9207723160),(191, 12813460261264),(127, -6630781001512)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨23,0,0,0,[(255, 7480346003820)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,95,127,159,191,223,255]⟩
def initial : Sparse.Cells := [(23, 92, 100307343784439),(22, 92, -587884488567001),(21, 18, -128193774354991),(20, 37, -648124062650732),(19, 9, -154065501024638),(18, 37, -40491523188982),(17, 9, -22816872500900),(16, 28, -331676937908935),(15, 10, -104420801027644),(14, 2, -18971465634315),(13, 9, -71159408208415),(12, 4, -50756021324360),(11, 1, -12443770137620),(10, 9, -109307729264432),(9, 4, -39921369364747),(8, 1, -9000795740779),(7, 5, -43111760061130),(6, 2, -18090566354950),(5, 3, -38023172411460),(4, 1, -12447223033805),(3, 2, -24894446067610),(2, 1, -12295777853795),(1, 1, -12295777853795),(0, 1, -12296928819190)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,81,[]⟩]
def batchB001 : List Choice := [⟨5,33,[]⟩,⟨7,23,[]⟩]
def batchB003 : List Choice := [⟨11,78,[]⟩]
def batchB004 : List Choice := [⟨15,23,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,4,[]⟩,⟨37,8,[]⟩,⟨39,4,[]⟩,⟨47,3,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,4,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB004))⟩
end NOTTKernel.R08420

namespace NOTTKernel.R08420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08420

namespace NOTTKernel.R08420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08420

namespace NOTTKernel.R08420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08420

namespace NOTTKernel.R08420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08420

namespace NOTTKernel.R08420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08420

namespace NOTTKernel.R08420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08420

namespace NOTTKernel.R08420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08420

namespace NOTTKernel.R08420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB004))
end NOTTKernel.R08420

namespace NOTTKernel.R08420
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,31,31,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08420
