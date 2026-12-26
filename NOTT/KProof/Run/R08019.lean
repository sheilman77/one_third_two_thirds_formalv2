import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,63,63,63],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015595472295,[],[[17106163482290000,7,7,8],[1085496605084400000,26,6,5000,37427],[143095031317450000000,26,8,20,177],[17328302550000000,1,0],[17328302550000000,1,1],[17328302550000000,1,2],[17328302550000000,1,3],[17328302550000000,1,4],[17328302550000000,1,5],[17328302550000000,1,6],[17328302550000000,1,7],[17328302550000000,1,8]]⟩
def wire : List Int := ([9,1,-65483997359082,16,0,0,0,8304979124065,0,0,1,1,1,8303246293810,0,1,0,1732830255,2,1,1,8303246293810,0,1,0,1732830255,3,2,1,8301513463555,0,2,2,3465660510,1,3465660510,5,2,1,8301513463555,0,1,1,3465660510,7,3,1,8299780633300] ++ ([0,2,5,5198490765,3,5198490765,15,4,1,8298047803045,0,1,7,6931321020,31,5,1,8296314972790,0,1,15,8664151275,63,6,1,8719755835888,0,1,31,-2540645178588,127,7,1,3290539980211,0,1,63,38004510989739,191,7,1,6582232964052,0,1,63,14962660102852,255,8] ++ [1,1153017108375,0,2,191,43433726845416,127,17100182974688,319,7,1,7566738727513,0,1,63,8071119758625,383,8,1,2137522871836,0,2,319,43433726845416,127,9224136867000,447,8,1,5429215855677,0,2,319,17100182974688,191,9224136867000,511,9,1,0,0,3,447,48862942701093,383,19237705846524,255,10377153975375]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,127,191,255,319,383,447,511],16,511,-65483997359082,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,8304979124065,0,62967195215039,[],[0,1,2,3,5,7,15,31,63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend [⟨1,8303246293810,0,62965462384784,[(0, 1732830255)],[1,3,5,7,15,31,63,127,191,255,319,383,447,511]⟩] [⟨2,8303246293810,0,62965462384784,[(0, 1732830255)],[2,3,7,15,31,63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,8301513463555,0,62961996724274,[(2, 3465660510),(1, 3465660510)],[3,7,15,31,63,127,191,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,8301513463555,0,62961996724274,[(1, 3465660510)],[5,7,15,31,63,127,191,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,8299780633300,0,62956798233509,[(5, 5198490765),(3, 5198490765)],[7,15,31,63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,8298047803045,0,62949866912489,[(7, 6931321020)],[15,31,63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,8296314972790,0,62941202761214,[(15, 8664151275)],[31,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,8719755835888,0,65481847939802,[(31, -2540645178588)],[63,127,191,255,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨9,3290539980211,0,27477336950063,[(63, 38004510989739)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6582232964052,0,53810880820791,[(63, 14962660102852)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨11,1153017108375,0,10377153975375,[(191, 43433726845416),(127, 17100182974688)],[255,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,7566738727513,0,62671432691940,[(63, 8071119758625)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,2137522871836,0,19237705846524,[(319, 43433726845416),(127, 9224136867000)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,5429215855677,0,48862942701093,[(319, 17100182974688),(191, 9224136867000)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,0,0,0,[(447, 48862942701093),(383, 19237705846524),(255, 10377153975375)],[511]⟩])))))).toArray,[1,2,3,5,7,15,31,63,127,191,255,319,383,447]⟩
def initial : Sparse.Cells := [(15, 18, 31669138858662),(14, 6, -259917601393575),(13, 6, -111791417120730),(12, 3, -179782590975660),(11, 6, -67488657764985),(10, 3, -159107969942979),(9, 3, -89982417282318),(8, 3, -203995950251535),(7, 3, -196374014715771),(6, 3, -196400007169596),(5, 3, -196420801132656),(4, 1, -65478798868317),(3, 2, -130957597736634),(2, 1, -65482264528827),(1, 1, -65482264528827),(0, 1, -65483997359082)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R08019

namespace NOTTKernel.R08019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08019

namespace NOTTKernel.R08019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08019

namespace NOTTKernel.R08019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08019

namespace NOTTKernel.R08019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08019

namespace NOTTKernel.R08019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R08019

namespace NOTTKernel.R08019
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,63,63,63],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08019
