import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06390
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,11,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10026211204816,[],[[213712168004950000,2,5,6],[725756639901000000000,5,3,6],[1451513279802000000000,5,6,7],[3548486720198000000,27,8688],[32764006020000000,1,0],[32764006020000000,1,1],[32764006020000000,1,2],[32764006020000000,1,3],[32764006020000000,1,4],[32764006020000000,1,5],[32764006020000000,1,6],[32764006020000000,1,7]]⟩
def wire : List Int := (([8,6,-28141974446039,19,0,0,0,3574697925014,-21290920321188,0,1,1,0,4297178164313,-21290920321188,1,0,-722480239299,2,1,1,3571421524412,0,1,0,3276400602,3,2,1,4293901763711,0,2,2,-1444960478598,1,6552801204,5,2,1,4293901763711,-21290920321188,1,1,6552801204,7,3,1,4290625363109] ++ [0,2,5,9829201806,3,9829201806,9,2,1,2842388483909,-21290920321188,1,1,2909579360808,11,3,1,4290625363109,0,2,9,-4344710637600,3,9829201806,13,3,1,2839112083307,-21290920321188,2,9,9829201806,5,4364369041212,15,4,1,4287348962507,0,3,13,-5792947516800,11,13105602408,7,13105602408,23,4]) ++ ([1,4287348962507,0,1,7,13105602408,31,5,1,4284072561905,0,2,23,16382003010,15,16382003010,55,5,1,9829201806,0,1,23,21387598803505,63,6,1,6552801204,0,2,55,19658403612,31,25665118564206,75,4,1,6384322402903,0,1,11,-8374788159176,79,5,1,6381046002301,0,2] ++ [75,16382003010,15,-10468485198970,95,6,1,6377769601699,0,2,79,19658403612,31,-12562182238764,127,7,1,2100249840998,0,2,95,29942638324907,63,-14655879278558,255,8,1,0,0,1,127,16801998727984]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,75,79,95,127,255],19,255,-28141974446039,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3574697925014,-21290920321188,22134627382761,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,75,79,95,127,255]⟩] [⟨1,4297178164313,-21290920321188,23582864261961,[(0, -722480239299)],[1,3,5,7,9,11,13,15,23,31,55,63,75,79,95,127,255]⟩]) (HAppend.hAppend [⟨2,3571421524412,0,22131350982159,[(0, 3276400602)],[2,3,7,11,15,23,31,55,63,75,79,95,127,255]⟩] [⟨3,4293901763711,0,23576311460757,[(2, -1444960478598),(1, 6552801204)],[3,7,11,15,23,31,55,63,75,79,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4293901763711,-21290920321188,23576311460757,[(1, 6552801204)],[5,7,13,15,23,31,55,63,79,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4290625363109,0,23566482258951,[(5, 9829201806),(3, 9829201806)],[7,15,23,31,55,63,79,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2842388483909,-21290920321188,22044501701648,[(1, 2909579360808)],[9,11,13,15,31,63,75,79,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4290625363109,0,27840725619050,[(9, -4344710637600),(3, 9829201806)],[11,15,31,63,75,79,95,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,2839112083307,-21290920321188,22034672499842,[(9, 9829201806),(5, 4364369041212)],[13,15,31,63,79,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4287348962507,0,27827620016642,[(13, -5792947516800),(11, 13105602408),(7, 13105602408)],[15,31,63,79,95,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,4287348962507,0,23553376656543,[(7, 13105602408)],[23,31,55,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,4284072561905,0,27811238013632,[(23, 16382003010),(15, 16382003010)],[31,63,95,127,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,9829201806,0,2165777853038,[(23, 21387598803505)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,6552801204,0,2146119449426,[(55, 19658403612),(31, 25665118564206)],[63,127,255]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,6384322402903,0,46780677459513,[(11, -8374788159176)],[75,79,95,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,6381046002301,0,46764295456503,[(75, 16382003010),(15, -10468485198970)],[79,95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,6377769601699,0,46744637052891,[(79, 19658403612),(31, -12562182238764)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,2100249840998,0,16801998727984,[(95, 29942638324907),(63, -14655879278558)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨18,0,0,0,[(127, 16801998727984)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,75,79,95,127]⟩
def initial : Sparse.Cells := [(18, 36, 94309934381693),(17, 36, -510562019825731),(16, 22, -898437412136908),(15, 11, -435481891065315),(14, 3, -113845852444215),(13, 14, -65680340936965),(12, 3, -23067861469146),(11, 11, -324987758884921),(10, 3, -87230657879661),(9, 8, -237937303038370),(8, 2, -93020419608022),(7, 3, -88721487966687),(6, 1, -47245795645718),(5, 3, -87269974686885),(4, 1, -50148822205322),(3, 2, -58441560408169),(2, 1, -28138698045437),(1, 1, -50155375006526),(0, 1, -49432894767227)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,23,[]⟩,⟨7,5,[]⟩,⟨9,12,[]⟩,⟨11,0,[]⟩,⟨13,4,[]⟩,⟨15,0,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06390

namespace NOTTKernel.R06390
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06390

namespace NOTTKernel.R06390
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06390

namespace NOTTKernel.R06390
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06390

namespace NOTTKernel.R06390
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06390

namespace NOTTKernel.R06390
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06390

namespace NOTTKernel.R06390
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,11,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06390
