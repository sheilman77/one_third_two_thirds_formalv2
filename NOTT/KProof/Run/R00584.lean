import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00584
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,2,31],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003530831941,[],[[430657396411800000,0,2,3],[489076284927600000,0,3,4],[24236825097600000,0,5,6],[1355259944500000,3,5,6,5],[27337116809250000000,25,6,20,157],[5044045630000000,1,0],[5044045630000000,1,1],[5044045630000000,1,2],[5044045630000000,1,3],[5044045630000000,1,4],[5044045630000000,1,5],[5044045630000000,1,6]]⟩
def wire : List Int := (([7,4,-7454897360325,25,0,0,0,550273168125,0,0,1,1,1,549768763562,0,1,0,504404563,2,1,1,551029155311,0,1,0,-755987186,3,2,1,550524750748,0,2,2,1008809126,1,-1511974372,5,2,1,549264358999,0,1,1,1008809126,7,3,1,550020346185] ++ ([0,2,5,-2267961558,3,1513213689,9,2,1,549264358999,0,1,1,4307582773244,11,3,1,550020346185,0,2,9,-2267961558,3,4308087177807,13,3,1,548759954436,0,2,9,1513213689,5,1513213689,15,4,1,549515941622,0,3,13,-3023948744,11,2017618252,7,2017618252,19,3] ++ [1,550020346185,0,1,3,4892276062965,23,4,1,549515941622,0,2,19,2017618252,7,4892780467528,27,4,1,549515941622,0,2,19,4308591582370,11,2017618252,31,5,1,549011537059,0,3,27,2522022815,23,2522022815,15,2522022815,34,2,1,535711759555,0,1,2,30634791512,35,3])) ++ ([1,535207354992,0,2,34,1513213689,3,45952187268,39,4,1,534702950429,0,2,35,2017618252,7,61269583024,43,4,1,534702950429,0,2,35,4308591582370,11,61269583024,47,5,1,534198545866,0,3,43,2522022815,39,2522022815,15,76586978780,51,4,1,534702950429,0,2,35,4892780467528] ++ ([19,61269583024,55,5,1,534198545866,0,3,51,2522022815,39,4893284872091,23,76586978780,59,5,1,534198545866,0,3,51,4309095986933,43,2522022815,27,76586978780,63,6,1,533694141303,0,4,59,3026427378,55,3026427378,47,3026427378,31,91904374536,95,6,1,15317395756,0,1,31,3444533098794] ++ [127,7,1,0,0,2,95,107221770292,63,3735858989121])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,95,127],25,127,-7454897360325,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,550273168125,0,3554279370535,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,95,127]⟩] [⟨1,549768763562,0,3553774965972,[(0, 504404563)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,95,127]⟩]) (HAppend.hAppend [⟨2,551029155311,0,3558816532968,[(0, -755987186)],[2,3,7,11,15,19,23,27,31,34,35,39,43,47,51,55,59,63,95,127]⟩] (HAppend.hAppend [⟨3,550524750748,0,3557807723842,[(2, 1008809126),(1, -1511974372)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,95,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,549264358999,0,3552766156846,[(1, 1008809126)],[5,7,13,15,23,31,39,47,55,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,550020346185,0,3556294510153,[(5, -2267961558),(3, 1513213689)],[7,15,23,31,39,47,55,63,95,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,549264358999,0,3552766156846,[(1, 4307582773244)],[9,11,13,15,27,31,43,47,59,63,95,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,550020346185,0,3556294510153,[(9, -2267961558),(3, 4308087177807)],[11,15,27,31,43,47,59,63,95,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,548759954436,0,3551252943157,[(9, 1513213689),(5, 1513213689)],[13,15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,549515941622,0,3554276891901,[(13, -3023948744),(11, 2017618252),(7, 2017618252)],[15,31,47,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨10,550020346185,0,3556294510153,[(3, 4892276062965)],[19,23,27,31,51,55,59,63,95,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨11,549515941622,0,3554276891901,[(19, 2017618252),(7, 4892780467528)],[23,31,55,63,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,549515941622,0,3554276891901,[(19, 4308591582370),(11, 2017618252)],[27,31,59,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,549011537059,0,3551754869086,[(27, 2522022815),(23, 2522022815),(15, 2522022815)],[31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨14,535711759555,0,3744938271255,[(2, 30634791512)],[34,35,39,43,47,51,55,59,63,127]⟩] [⟨15,535207354992,0,3743425057566,[(34, 1513213689),(3, 45952187268)],[35,39,43,47,51,55,59,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,534702950429,0,3741407439314,[(35, 2017618252),(7, 61269583024)],[39,47,55,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨17,534702950429,0,3741407439314,[(35, 4308591582370),(11, 61269583024)],[43,47,59,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,534198545866,0,3738885416499,[(43, 2522022815),(39, 2522022815),(15, 76586978780)],[47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,534702950429,0,3741407439314,[(35, 4892780467528),(19, 61269583024)],[51,55,59,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨20,534198545866,0,3738885416499,[(51, 2522022815),(39, 4893284872091),(23, 76586978780)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,534198545866,0,3738885416499,[(51, 4309095986933),(43, 2522022815),(27, 76586978780)],[59,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,533694141303,0,3735858989121,[(59, 3026427378),(55, 3026427378),(47, 3026427378),(31, 91904374536)],[63,127]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨23,15317395756,0,107221770292,[(31, 3444533098794)],[95,127]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(95, 107221770292),(63, 3735858989121)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,95]⟩
def initial : Sparse.Cells := [(24, 88, 45116174413440),(23, 18, 896243259984),(22, 70, -219220189950270),(21, 16, -15145955021961),(20, 16, -40034272804365),(19, 5, -12567267210250),(18, 20, -104746262570940),(17, 6, -18576020197092),(16, 6, -44415463981800),(15, 3, -22242150436293),(14, 1, -7425018555999),(13, 18, -61105352518308),(12, 5, -5946214580074),(11, 5, -12806795852836),(10, 2, -5125997342589),(9, 8, -42397738496068),(8, 2, -10597167901776),(7, 3, -9443453256981),(6, 1, -3146810182518),(5, 3, -22363175149335),(4, 1, -7453384146636),(3, 2, -14910549468519),(2, 1, -7455653347511),(1, 1, -7454392955762),(0, 1, -7454897360325)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,56,[]⟩]
def batchB001 : List Choice := [⟨2,49,[]⟩,⟨3,24,[]⟩]
def batchB003 : List Choice := [⟨5,25,[13]⟩,⟨7,10,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,3,[]⟩,⟨15,2,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨34,12,[]⟩,⟨35,8,[]⟩,⟨39,4,[]⟩,⟨43,2,[]⟩,⟨47,1,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩]
def batchB022 : List Choice := [⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB022))⟩
end NOTTKernel.R00584

namespace NOTTKernel.R00584
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00584

namespace NOTTKernel.R00584
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00584

namespace NOTTKernel.R00584
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00584

namespace NOTTKernel.R00584
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00584

namespace NOTTKernel.R00584
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00584

namespace NOTTKernel.R00584
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00584

namespace NOTTKernel.R00584
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB022 : batchB022.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00584

namespace NOTTKernel.R00584
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB022))
end NOTTKernel.R00584

namespace NOTTKernel.R00584
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,2,31],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00584
