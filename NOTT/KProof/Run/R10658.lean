import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,95,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10045221145229,[],[[267910281973100000,4,5,6],[38244327709330000,7,7,8],[349646440933700000,6,8],[50245716920000000,1,0],[50245716920000000,1,1],[50245716920000000,1,2],[50245716920000000,1,3],[50245716920000000,1,4],[50245716920000000,1,5],[50245716920000000,1,6],[50245716920000000,1,7],[50245716920000000,1,8]]⟩
def wire : List Int := (([9,7,-33757502597815,24,0,0,0,3541685554562,0,0,1,1,0,3536660982870,0,1,0,5024571692,2,1,0,3536660982870,0,1,0,5024571692,3,2,1,3531636411178,0,2,2,10049143384,1,10049143384,5,2,1,4807370366462,0,1,1,-2541418767184,7,3,1,4802345794770] ++ [0,2,5,15073715076,3,-3812128150776,15,4,1,4992359908355,0,1,7,-760056454340,31,5,1,5182374021940,0,1,15,-950070567925,47,5,1,2113193831656,0,1,15,14395830383495,63,6,1,2303207945241,0,2,47,-1140084681510,31,17274996460194,95,6,1,7661413584703,0,1,31,-14874237376578]) ++ ([127,7,1,4782247508004,0,2,95,20154162536893,63,-17353276939341,223,7,1,2881393476863,0,1,95,33460140754880,255,8,1,2227400164,0,2,223,23033328613592,127,38240160862720,261,3,1,4805142966298,0,1,5,6682200492,263,4,1,4800118394606,0,2,261,20098286768,7,8909600656,271,5] ++ ([1,4990132508191,0,2,263,-950070567925,15,11137000820,287,6,1,5180146621776,0,2,271,-1140084681510,31,13364400984,303,6,1,2110966431492,0,2,271,17274996460194,47,13364400984,319,7,1,2300980545077,0,3,303,-1330098795095,287,20154162536893,63,15591801148,351,7,1,7659186184539,0,2,287,-17353276939341] ++ [95,15591801148,383,8,1,4780020107840,0,3,351,23033328613592,319,-19832316502104,127,17819201312,479,8,1,2879166076699,0,2,351,38240160862720,223,17819201312,511,9,1,0,0,3,479,25912494690291,383,43020180970560,255,20046601476])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,223,255,261,263,271,287,303,319,351,383,479,511],24,511,-33757502597815,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3541685554562,0,29605565336800,[],[0,1,2,3,5,7,15,31,47,63,95,127,223,255,261,263,271,287,303,319,351,383,479,511]⟩] [⟨1,3536660982870,0,29600540765108,[(0, 5024571692)],[1,3,5,7,15,31,47,63,95,127,223,255,261,263,271,287,303,319,351,383,479,511]⟩]) (HAppend.hAppend [⟨2,3536660982870,0,29600540765108,[(0, 5024571692)],[2,3,7,15,31,47,63,95,127,223,255,263,271,287,303,319,351,383,479,511]⟩] (HAppend.hAppend [⟨3,3531636411178,0,29590491621724,[(2, 10049143384),(1, 10049143384)],[3,7,15,31,47,63,95,127,223,255,263,271,287,303,319,351,383,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4807370366462,0,33417693487576,[(1, -2541418767184)],[5,7,15,31,47,63,95,127,223,255,261,263,271,287,303,319,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4802345794770,0,33402619772500,[(5, 15073715076),(3, -3812128150776)],[7,15,31,47,63,95,127,223,255,263,271,287,303,319,351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,4992359908355,0,34162676226840,[(7, -760056454340)],[15,31,47,63,95,127,223,255,271,287,303,319,351,383,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5182374021940,0,38181926985049,[(15, -950070567925)],[31,63,95,127,223,255,287,319,351,383,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,2113193831656,0,19766845843345,[(15, 14395830383495)],[47,63,127,255,303,319,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,2303207945241,0,20906930524855,[(47, -1140084681510),(31, 17274996460194)],[63,127,255,319,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,7661413584703,0,56513515969948,[(31, -14874237376578)],[95,127,223,255,351,383,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨11,4782247508004,0,38260207464196,[(95, 20154162536893),(63, -17353276939341)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨12,2881393476863,0,23053375215068,[(95, 33460140754880)],[223,255,479,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,2227400164,0,20046601476,[(223, 23033328613592),(127, 38240160862720)],[255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,4805142966298,0,38202789852398,[(5, 6682200492)],[261,263,271,287,303,319,351,383,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,4800118394606,0,38182691565630,[(261, 20098286768),(7, 8909600656)],[263,271,287,303,319,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,4990132508191,0,39132762133555,[(263, -950070567925),(15, 11137000820)],[271,287,303,319,351,383,479,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,5180146621776,0,43342027005349,[(271, -1140084681510),(31, 13364400984)],[287,319,351,383,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,2110966431492,0,21857765673361,[(271, 17274996460194),(47, 13364400984)],[303,319,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,2300980545077,0,23187864468456,[(303, -1330098795095),(287, 20154162536893),(63, 15591801148)],[319,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,7659186184539,0,64152655553011,[(287, -17353276939341),(95, 15591801148)],[351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,4780020107840,0,43020180970560,[(351, 23033328613592),(319, -19832316502104),(127, 17819201312)],[383,511]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨22,2879166076699,0,25912494690291,[(351, 38240160862720),(223, 17819201312)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(479, 25912494690291),(383, 43020180970560),(255, 20046601476)],[511]⟩]))))))).toArray,[3,5,7,15,31,47,63,95,127,223,255,261,263,271,287,303,319,351,383,479]⟩
def initial : Sparse.Cells := [(23, 76, 363234268998990),(22, 16, -287734203796145),(21, 48, -1837949110981262),(20, 13, -724149144538291),(19, 26, -554360979575814),(18, 10, -214578849360347),(17, 10, -389522120206535),(16, 7, -265063302426861),(15, 4, -147628324649340),(14, 1, -36287214592815),(13, 12, 9108422927149),(12, 3, -60760608077150),(11, 9, -343392402600957),(10, 3, -161141030341790),(9, 6, -138594198233800),(8, 3, -70480615357796),(7, 3, -116518318212056),(6, 3, -113668106508281),(5, 3, -111387937145261),(4, 1, -36293896793307),(3, 2, -67484857765478),(2, 1, -33752478026123),(1, 1, -33752478026123),(0, 1, -33757502597815)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,1,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,2,[]⟩,⟨31,0,[]⟩,⟨47,2,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10658

namespace NOTTKernel.R10658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10658

namespace NOTTKernel.R10658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10658

namespace NOTTKernel.R10658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10658

namespace NOTTKernel.R10658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10658

namespace NOTTKernel.R10658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10658

namespace NOTTKernel.R10658
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,95,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10658
