import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,29,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018762560688,[],[[407895982185800000,4,1,2],[184208035628400000,4,5,6],[2998035469070000,14],[3779156274951000000,27,8688],[23453200860000000,1,0],[23453200860000000,1,1],[23453200860000000,1,2],[23453200860000000,1,3],[23453200860000000,1,4],[23453200860000000,1,5],[23453200860000000,1,6],[23453200860000000,1,7]]⟩
def wire : List Int := (([8,6,-31090519964450,23,0,0,0,4394670657574,-22674937649706,0,1,1,0,4389470065613,-22674937649706,1,0,5200591961,2,1,1,16417240599,0,1,0,4378253416975,3,2,1,11216648638,0,2,2,10401183922,1,8756506833950,5,2,1,8169136292354,-22674937649706,1,1,-7559332453482,7,3,1,3924986325317] ++ [0,2,5,12732449901111,3,-11741309030037,9,2,1,4387124745527,-22674937649706,1,1,4690640172,11,3,1,8871328552,0,2,9,13134760250925,3,7035960258,13,3,1,8166790972268,-22674937649706,2,9,-11338998680223,5,7035960258,15,4,1,3922641005231,0,3,13,16976599868148,11,-15655078706716,7,9381280344,21,3]) ++ ([1,8166790972268,-22674937649706,1,5,7035960258,23,4,1,3922641005231,0,2,21,16976599868148,7,9381280344,29,4,1,8298549102120,-22674937649706,2,21,-527032519408,13,-527032519408,31,5,1,4054399135083,0,3,29,21220749835185,23,-658790649260,15,-658790649260,39,4,1,1946457199010,0,1,7,7914116505228,47,5] ++ ([1,1944111878924,0,2,39,11726600430,15,9892645631535,55,5,1,1944111878924,0,2,39,11726600430,23,9892645631535,63,6,1,2075870008776,0,3,55,-790548779112,47,-790548779112,31,11871174757842,93,5,1,10004180688381,-22674937649706,1,29,-8528157931305,95,6,1,5760030721344,0,2,93,25464899802222,31,-10233789517566] ++ [127,7,1,3781501595037,0,2,95,13849703884149,63,-11939421103827,223,7,1,1978529126307,0,1,95,26470511165259,255,8,1,0,0,2,223,15828233010456,127,30252012760296])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,223,255],23,255,-31090519964450,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4394670657574,-22674937649706,16155300363331,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,223,255]⟩] [⟨1,4389470065613,-22674937649706,20523152596384,[(0, 5200591961)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,16417240599,0,11777046946356,[(0, 4378253416975)],[2,3,7,11,15,23,31,39,47,55,63,95,127,223,255]⟩] (HAppend.hAppend [⟨3,11216648638,0,11766645762434,[(2, 10401183922),(1, 8756506833950)],[3,7,11,15,23,31,39,47,55,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,8169136292354,-22674937649706,38180335884126,[(1, -7559332453482)],[5,7,13,15,21,23,29,31,39,47,55,63,93,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3924986325317,0,25447885983015,[(5, 12732449901111),(3, -11741309030037)],[7,15,23,31,39,47,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,4387124745527,-22674937649706,24894370053101,[(1, 4690640172)],[9,11,13,15,29,31,47,63,93,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,8871328552,0,11759609802176,[(9, 13134760250925),(3, 7035960258)],[11,15,31,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,8166790972268,-22674937649706,44391288377040,[(9, -11338998680223),(5, 7035960258)],[13,15,29,31,47,63,93,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3922641005231,0,27414688508892,[(13, 16976599868148),(11, -15655078706716),(7, 9381280344)],[15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,8166790972268,-22674937649706,44391288377040,[(5, 7035960258)],[21,23,29,31,55,63,93,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,3922641005231,0,27414688508892,[(21, 16976599868148),(7, 9381280344)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,8298549102120,-22674937649706,51404516249496,[(21, -527032519408),(13, -527032519408)],[29,31,63,93,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,4054399135083,0,30183766414311,[(29, 21220749835185),(23, -658790649260),(15, -658790649260)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1946457199010,0,17533769477787,[(7, 7914116505228)],[39,47,55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1944111878924,0,17522042877357,[(39, 11726600430),(15, 9892645631535)],[47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1944111878924,0,17522042877357,[(39, 11726600430),(23, 9892645631535)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,2075870008776,0,18312591656469,[(55, -790548779112),(47, -790548779112),(31, 11871174757842)],[63,127,255]⟩] (List.replicate 29 (default : Site))) (HAppend.hAppend [⟨18,10004180688381,-22674937649706,67763643977937,[(29, -8528157931305)],[93,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,5760030721344,0,42298744175715,[(93, 25464899802222),(31, -10233789517566)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,3781501595037,0,30252012760296,[(95, 13849703884149),(63, -11939421103827)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨21,1978529126307,0,15828233010456,[(95, 26470511165259)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(223, 15828233010456),(127, 30252012760296)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,93,95,127,223]⟩
def initial : Sparse.Cells := [(22, 69, 130324727680660),(21, 18, -192510046080648),(20, 51, -1504926071201996),(19, 18, -668979247055310),(18, 3, -214885243445223),(17, 33, -691240597635077),(16, 7, -155135756087471),(15, 11, -254935911688839),(14, 3, -74683148371342),(13, 15, -445006673202381),(12, 3, -189300769651308),(11, 4, -120058370043559),(10, 1, -61312553515419),(9, 8, -259429108171067),(8, 2, -126407118577665),(7, 3, -66962474462968),(6, 1, -53755566382023),(5, 3, -98425497887026),(4, 1, -61319589475677),(3, 2, -49030677902092),(2, 1, -26712266547475),(1, 1, -53760257022195),(0, 1, -53765457614156)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,54,[]⟩,⟨3,21,[]⟩,⟨5,15,[]⟩]
def batchB003 : List Choice := [⟨7,8,[]⟩,⟨9,19,[]⟩,⟨11,5,[]⟩,⟨13,6,[]⟩,⟨15,2,[]⟩,⟨21,4,[]⟩,⟨23,2,[]⟩,⟨29,1,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R03533

namespace NOTTKernel.R03533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03533

namespace NOTTKernel.R03533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03533

namespace NOTTKernel.R03533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03533

namespace NOTTKernel.R03533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03533

namespace NOTTKernel.R03533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03533

namespace NOTTKernel.R03533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R03533

namespace NOTTKernel.R03533
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,29,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03533
