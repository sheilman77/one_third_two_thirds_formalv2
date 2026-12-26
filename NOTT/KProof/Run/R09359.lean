import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,15,175],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10041446717129,[],[[282970614172700000,4,6,7],[2066160672258000000000,5,7,8],[2274427044289000,28,5,7,5],[28297061417270000000,32,8,100,997,9970,5],[46051907920000000,1,0],[46051907920000000,1,1],[46051907920000000,1,2],[46051907920000000,1,3],[46051907920000000,1,4],[46051907920000000,1,5],[46051907920000000,1,6],[46051907920000000,1,7],[46051907920000000,1,8]]⟩
def wire : List Int := (([9,7,-24271615500840,26,0,0,0,2871152858853,0,0,1,1,0,2866547668061,0,1,0,4605190792,2,1,0,2866547668061,0,1,0,4605190792,3,2,1,2861942477269,0,2,2,9210381584,1,9210381584,5,2,1,2861942477269,0,1,1,9210381584,7,3,1,2857337286477] ++ ([0,2,5,13815572376,3,13815572376,11,3,1,2857337286477,0,1,3,13815572376,15,4,1,5124895375061,0,2,11,-9070232354336,7,-9070232354336,21,3,1,3063339893595,0,1,5,-604192248978,23,4,1,3058734702803,0,2,21,18420763168,7,-805589665304,31,5,1,5326292791387,0,2] ++ [23,-11337790442920,15,-1006987081630,47,5,1,2845863139980,0,1,15,11395161175405,63,6,1,3047260556306,0,2,47,-1208384497956,31,13674193410486,85,4,1,23025953959,0,1,21,12161255758544,87,5,1,18420763167,0,2,85,23025953960,23,15201569698180,95,6,1,2285978851751,0,2,87,-13605348531504])) ++ ([31,18241883637816,127,7,1,6946616670,0,2,95,15953225645567,63,21282197577452,143,5,1,5886099418652,0,1,15,-3806020217955,159,6,1,6087496834978,0,2,143,-1208384497956,31,-4567224261546,175,6,1,3607067183571,0,2,143,13674193410486,47,-4567224261546,191,7,1,3808464599897,0,3,175,-1409781914282] ++ ([159,15953225645567,63,-5328428305137,223,7,1,3047182895342,0,2,159,21282197577452,95,-5328428305137,255,8,1,768150660261,0,3,223,18232257880648,191,24322511517088,127,-6089632348728,431,7,1,2838916523310,0,1,175,5377054621827,447,8,1,3040313939636,0,2,431,-1611179330608,191,6145205282088,511,9,1,0] ++ [0,2,447,27362825456724,255,6913355942349])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,431,447,511],26,511,-24271615500840,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2871152858853,0,14765505743586,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend [⟨1,2866547668061,0,14760900552794,[(0, 4605190792)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,431,447,511]⟩] [⟨2,2866547668061,0,17590606694520,[(0, 4605190792)],[2,3,7,11,15,23,31,47,63,87,95,127,143,159,175,191,223,255,431,447,511]⟩])) (HAppend.hAppend [⟨3,2861942477269,0,17581396312936,[(2, 9210381584),(1, 9210381584)],[3,7,11,15,23,31,47,63,87,95,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2861942477269,0,14751690171210,[(1, 9210381584)],[5,7,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,431,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2857337286477,0,17567580740560,[(5, 13815572376),(3, 13815572376)],[7,15,23,31,47,63,87,95,127,143,159,175,191,223,255,431,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,2857337286477,0,23222465494186,[(3, 13815572376)],[11,15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5124895375061,0,32292697848522,[(11, -9070232354336),(7, -9070232354336)],[15,31,47,63,95,127,143,159,175,191,223,255,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,3063339893595,0,15355882420188,[(5, -604192248978)],[21,23,31,63,85,87,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3058734702803,0,18373170405864,[(21, 18420763168),(7, -805589665304)],[23,31,63,87,95,127,159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5326292791387,0,35018832877004,[(23, -11337790442920),(15, -1006987081630)],[31,63,95,127,159,191,223,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,2845863139980,0,20897536673117,[(15, 11395161175405)],[47,63,127,175,191,255,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,3047260556306,0,22105921171073,[(47, -1208384497956),(31, 13674193410486)],[63,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨13,23025953959,0,3194626661644,[(21, 12161255758544)],[85,87,95,127,223,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,18420763167,0,3171600707684,[(85, 23025953960),(23, 15201569698180)],[87,95,127,223,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,2285978851751,0,16776949239188,[(87, -13605348531504),(31, 18241883637816)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,6946616670,0,823723593621,[(95, 15953225645567),(63, 21282197577452)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,5886099418652,0,43500278955641,[(15, -3806020217955)],[143,159,175,191,223,255,431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,6087496834978,0,46427811400449,[(143, -1208384497956),(31, -4567224261546)],[159,191,223,255,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,3607067183571,0,29826085545155,[(143, 13674193410486),(47, -4567224261546)],[175,191,255,431,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,3808464599897,0,31235867459437,[(175, -1409781914282),(159, 15953225645567),(63, -5328428305137)],[191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,3047182895342,0,25145613822997,[(159, 21282197577452),(95, -5328428305137)],[223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,768150660261,0,6913355942349,[(223, 18232257880648),(191, 24322511517088),(127, -6089632348728)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 175 (default : Site)) (HAppend.hAppend [⟨23,2838916523310,0,25751646126116,[(175, 5377054621827)],[431,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,3040313939636,0,27362825456724,[(431, -1611179330608),(191, 6145205282088)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 27362825456724),(255, 6913355942349)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,85,87,95,127,143,159,175,191,223,255,431,447]⟩
def initial : Sparse.Cells := [(25, 142, 640683540455244),(24, 48, -952713869266736),(23, 10, -195891070354020),(22, 94, -369873670781578),(21, 28, -599007819161823),(20, 38, -974228806325980),(19, 10, -249661616572290),(18, 14, -549697599695989),(17, 5, -185601184641895),(16, 28, -60885997836879),(15, 14, -272662989278244),(14, 5, -51863725150668),(13, 1, -12700736418898),(12, 14, -309518933680901),(11, 5, -109595277675095),(10, 9, -316949474210400),(9, 4, -99992293478450),(8, 1, -24861992177442),(7, 5, -166571083552120),(6, 2, -48487968712176),(5, 3, -72731953068264),(4, 1, -24257799928464),(3, 2, -48515599856928),(2, 1, -24267010310048),(1, 1, -24267010310048),(0, 1, -24271615500840)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,13,[]⟩,⟨5,27,[]⟩,⟨7,8,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,18,[]⟩,⟨23,6,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩]
def batchB010 : List Choice := [⟨85,20,[]⟩,⟨87,6,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB010)⟩
end NOTTKernel.R09359

namespace NOTTKernel.R09359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09359

namespace NOTTKernel.R09359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09359

namespace NOTTKernel.R09359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09359

namespace NOTTKernel.R09359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09359

namespace NOTTKernel.R09359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09359

namespace NOTTKernel.R09359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB010)
end NOTTKernel.R09359

namespace NOTTKernel.R09359
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,15,175],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09359
