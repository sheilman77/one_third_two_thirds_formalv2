import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09134
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10049842530015,[],[[153470475158700000,4,4,5],[42326476242060000,7,5,6],[21225541283550000000,1,7],[2116323812103000000000,5,6,7],[62303162520000000,1,0],[62303162520000000,1,1],[62303162520000000,1,2],[62303162520000000,1,3],[62303162520000000,1,4],[62303162520000000,1,5],[62303162520000000,1,6]]⟩
def wire : List Int := (([8,7,-18093914883332,22,0,0,0,2166166342116,0,0,1,1,0,2159936025864,0,1,0,6230316252,2,1,0,2159936025864,0,1,0,6230316252,3,2,1,2153705709612,0,2,2,12460632504,1,12460632504,5,2,1,5433780594628,0,1,1,-6547689137528,7,3,1,5427550278376] ++ [0,2,5,18690948756,3,-9821533706292,11,3,1,2147475393360,0,1,3,18690948756,15,4,1,5533046468040,0,2,11,-13542284298720,7,-421984758656,21,3,1,3781119020874,0,1,5,4957984721262,23,4,1,3774888704622,0,2,21,24921265008,7,6610646295016,31,5,1,3880384894286,0,2]) ++ ([23,-527480948320,15,8263307868770,47,5,1,1665122206258,0,1,15,19339621308910,63,6,1,12460632504,0,2,47,9915969442524,31,23207545570692,69,3,1,5427550278376,0,1,5,18690948756,71,4,1,5421319962124,0,2,69,24921265008,7,24921265008,79,5,1,5526816151788,0,2,71,-527480948320] ++ ([15,31151581260,85,4,1,3774888704622,0,2,69,6610646295016,21,24921265008,87,5,1,3768658388370,0,3,85,31151581260,71,8263307868770,23,31151581260,95,6,1,3874154578034,0,3,87,-632977137984,79,9915969442524,31,37381897512,111,6,1,1658891890006,0,2,79,23207545570692,47,37381897512,127,7] ++ [1,6230316252,0,3,111,11568631016278,95,27075469832474,63,43612213764,255,8,1,0,0,1,127,49842530016])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,255],22,255,-18093914883332,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2166166342116,0,15844143094006,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,255]⟩] [⟨1,2159936025864,0,15837912777754,[(0, 6230316252)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,2159936025864,0,15837912777754,[(0, 6230316252)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,255]⟩] (HAppend.hAppend [⟨3,2153705709612,0,15825452145250,[(2, 12460632504),(1, 12460632504)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5433780594628,0,27756425352422,[(1, -6547689137528)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5427550278376,0,28927060736558,[(5, 18690948756),(3, -9821533706292)],[7,15,23,31,47,63,71,79,87,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2147475393360,0,15806761196494,[(3, 18690948756)],[11,15,31,47,63,79,95,111,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5533046468040,0,29349045495214,[(11, -13542284298720),(7, -421984758656)],[15,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,3781119020874,0,22798440631160,[(5, 4957984721262)],[21,23,31,63,85,87,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,3774888704622,0,22773519366152,[(21, 24921265008),(7, 6610646295016)],[23,31,63,87,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,3880384894286,0,23301000314472,[(23, -527480948320),(15, 8263307868770)],[31,63,95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1665122206258,0,10009424186304,[(15, 19339621308910)],[47,63,111,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,12460632504,0,93454743780,[(47, 9915969442524),(31, 23207545570692)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨13,5427550278376,0,33134133100782,[(5, 18690948756)],[69,71,79,85,87,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,5421319962124,0,34298538168666,[(69, 24921265008),(7, 24921265008)],[71,79,87,95,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,5526816151788,0,34826019116986,[(71, -527480948320),(15, 31151581260)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨16,3774888704622,0,26523486805766,[(69, 6610646295016),(21, 24921265008)],[85,87,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨17,3768658388370,0,26492335224506,[(85, 31151581260),(71, 8263307868770),(23, 31151581260)],[87,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,3874154578034,0,27125312362490,[(87, -632977137984),(79, 9915969442524),(31, 37381897512)],[95,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1658891890006,0,11618473546294,[(79, 23207545570692),(47, 37381897512)],[111,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,6230316252,0,49842530016,[(111, 11568631016278),(95, 27075469832474),(63, 43612213764)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(127, 49842530016)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127]⟩
def initial : Sparse.Cells := [(21, 56, 312994969954948),(20, 56, 310203788274052),(19, 14, -90876009217322),(18, 28, -543978941846304),(17, 10, -189576285820820),(16, 2, -37658504179174),(15, 9, -251755148503024),(14, 4, -104927195733408),(13, 1, -24616682755852),(12, 14, 24374178807818),(11, 5, -48175680338086),(10, 9, -185897898202944),(9, 4, -80230726870878),(8, 1, -19677388983346),(7, 5, -144873786882636),(6, 2, -36113065971640),(5, 3, -80410198037588),(4, 1, -24635373704608),(3, 2, -36150447869152),(2, 1, -18087684567080),(1, 1, -18087684567080),(0, 1, -18093914883332)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R09134

namespace NOTTKernel.R09134
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09134

namespace NOTTKernel.R09134
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09134

namespace NOTTKernel.R09134
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09134

namespace NOTTKernel.R09134
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09134

namespace NOTTKernel.R09134
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R09134

namespace NOTTKernel.R09134
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09134
