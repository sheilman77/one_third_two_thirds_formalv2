import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10407
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012086986512,[],[[305886976210200000,4,4,5],[34760041274080000,7,6,7],[346512611049000000,6,7],[15108733140000000,1,0],[15108733140000000,1,1],[15108733140000000,1,2],[15108733140000000,1,3],[15108733140000000,1,4],[15108733140000000,1,5],[15108733140000000,1,6],[15108733140000000,1,7]]⟩
def wire : List Int := (([8,7,-30643608020251,22,0,0,0,3477213096999,0,0,1,1,0,3475702223685,0,1,0,1510873314,2,1,0,3475702223685,0,1,0,1510873314,3,2,1,3474191350371,0,2,2,3021746628,1,3021746628,5,2,1,4660408904514,0,1,1,-2369413361658,7,3,1,4881583749882] ++ [0,2,5,-663524536104,3,-4222177198533,15,4,1,5102758595250,0,1,7,-884699381472,23,4,1,1598517395785,0,1,7,13132265416388,31,5,1,1819692241153,0,2,23,-1105874226840,15,16415331770485,47,5,1,7937431765357,0,1,15,-14173365850535,63,6,1,4654365411260,0,2,47,19698398124582]) ++ ([31,-17008039020642,111,6,1,3595955938768,0,1,47,26048854959534,127,7,1,312889584671,0,2,111,22981464478679,63,30390330786123,133,3,1,4347519319843,0,1,5,938668754013,135,4,1,4568694165211,0,2,133,-884699381472,7,1251558338684,143,5,1,4789869010579,0,2,135,-1105874226840,15,1564447923355] ++ ([151,5,1,1285627811114,0,2,135,16415331770485,23,1564447923355,159,6,1,1506802656482,0,3,151,-1327049072208,143,19698398124582,31,1877337508026,175,6,1,7624542180686,0,2,143,-17008039020642,47,1877337508026,191,7,1,4341475826589,0,3,175,22981464478679,159,-19842712190749,63,2190227092697,239,7,1,3283066354097] ++ [0,2,175,30390330786123,111,2190227092697,255,8,1,0,0,3,239,26264530832776,191,34731806612712,127,2503116677368])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,133,135,143,151,159,175,191,239,255],22,255,-30643608020251,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3477213096999,0,23694155053806,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,133,135,143,151,159,175,191,239,255]⟩] [⟨1,3475702223685,0,23692644180492,[(0, 1510873314)],[1,3,5,7,15,23,31,47,63,111,127,133,135,143,151,159,175,191,239,255]⟩]) (HAppend.hAppend [⟨2,3475702223685,0,23692644180492,[(0, 1510873314)],[2,3,7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] (HAppend.hAppend [⟨3,3474191350371,0,23689622433864,[(2, 3021746628),(1, 3021746628)],[3,7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4660408904514,0,27248275096293,[(1, -2369413361658)],[5,7,15,23,31,47,63,111,127,133,135,143,151,159,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4881583749882,0,27911799632397,[(5, -663524536104),(3, -4222177198533)],[7,15,23,31,47,63,111,127,135,143,151,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5102758595250,0,32300740213334,[(7, -884699381472)],[15,31,47,63,111,127,143,159,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,1598517395785,0,14779534216009,[(7, 13132265416388)],[23,31,63,127,151,159,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,1819692241153,0,15885408442849,[(23, -1105874226840),(15, 16415331770485)],[31,63,127,159,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,7937431765357,0,51533436115581,[(15, -14173365850535)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,4654365411260,0,32893447463491,[(47, 19698398124582),(31, -17008039020642)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨11,3595955938768,0,25484581156047,[(47, 26048854959534)],[111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,312889584671,0,2503116677368,[(111, 22981464478679),(63, 30390330786123)],[127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨13,4347519319843,0,29092677738768,[(5, 938668754013)],[133,135,143,151,159,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,4568694165211,0,29977377120240,[(133, -884699381472),(7, 1251558338684)],[135,143,151,159,175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,4789869010579,0,34587492546545,[(135, -1105874226840),(15, 1564447923355)],[143,159,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,1285627811114,0,13562045349755,[(135, 16415331770485),(23, 1564447923355)],[151,159,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,1506802656482,0,14889094421963,[(151, -1327049072208),(143, 19698398124582),(31, 1877337508026)],[159,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,7624542180686,0,56654861618899,[(143, -17008039020642),(47, 1877337508026)],[175,191,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4341475826589,0,34731806612712,[(175, 22981464478679),(159, -19842712190749),(63, 2190227092697)],[191,255]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨20,3283066354097,0,26264530832776,[(175, 30390330786123),(111, 2190227092697)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,0,0,0,[(239, 26264530832776),(191, 34731806612712),(127, 2503116677368)],[255]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,111,127,133,135,143,151,159,175,191,239]⟩
def initial : Sparse.Cells := [(21, 64, 109827042697045),(20, 13, -260329376365780),(19, 39, -1312243753801196),(18, 10, -500378194445299),(17, 20, -348889218724387),(16, 7, -126246479503599),(15, 7, -238382197886479),(14, 4, -132600406362385),(13, 1, -32072841754582),(12, 12, -43616585986251),(11, 3, -70425171059802),(10, 9, -315648785437593),(9, 3, -148571735938404),(8, 6, -124124009749083),(7, 3, -64000743993219),(6, 3, -106051638386799),(5, 3, -103397540242383),(4, 1, -33011510508595),(3, 2, -61278150800618),(2, 1, -30642097146937),(1, 1, -30642097146937),(0, 1, -30643608020251)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,7,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨15,2,[]⟩,⟨23,8,[4,5]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,3,[1,2]⟩,⟨133,3,[]⟩,⟨135,2,[]⟩,⟨143,0,[]⟩,⟨151,2,[]⟩,⟨159,1,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10407

namespace NOTTKernel.R10407
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10407

namespace NOTTKernel.R10407
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10407

namespace NOTTKernel.R10407
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10407

namespace NOTTKernel.R10407
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10407

namespace NOTTKernel.R10407
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10407

namespace NOTTKernel.R10407
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10407
