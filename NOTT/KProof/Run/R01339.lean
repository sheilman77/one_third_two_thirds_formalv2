import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01339
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,15],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10044941683024,[],[[47853791860080000,7,7,8],[43332975891000000,26,6,5000,37427],[249897796726850000000,26,8,20,177],[49935203360000000,1,0],[49935203360000000,1,1],[49935203360000000,1,2],[49935203360000000,1,3],[49935203360000000,1,4],[49935203360000000,1,5],[49935203360000000,1,6],[49935203360000000,1,7],[49935203360000000,1,8]]⟩
def wire : List Int := (([9,4,-43548518863139,25,0,0,0,5259562497015,0,0,1,1,1,5254568976679,0,1,0,4993520336,2,1,1,5254568976679,0,1,0,4993520336,3,2,1,5249575456343,0,2,2,9987040672,1,9987040672,5,2,1,5249575456343,0,1,1,9987040672,7,3,1,5244581936007] ++ [0,2,5,14980561008,3,14980561008,9,2,1,5249575456343,0,1,1,9987040672,11,3,1,5244581936007,0,2,9,14980561008,3,14980561008,13,3,1,5244581936007,0,2,9,14980561008,5,14980561008,15,4,1,6428994412354,0,3,13,-4737649905388,11,-4737649905388,7,-4737649905388,23,4]) ++ ([1,5239588415671,0,1,7,19974081344,31,5,1,6424000892018,0,2,23,-5922062381735,15,24967601680,63,6,1,6419007371682,0,1,31,29961122016,87,5,1,5017930015880,0,1,23,1108291998955,95,6,1,6202342492227,0,2,87,-7106474858082,31,1329950398746,127,7,1,6197348971891,0,2] ++ ([95,34954642352,63,1551608798537,191,7,1,439228668656,0,1,63,41858450921182,255,8,1,217570268865,0,2,191,1773267198328,127,47838229624208,271,5,1,6211424143489,0,1,15,1087851344325,287,6,1,6206430623153,0,2,271,29961122016,31,1305421613190,319,7,1,6201437102817,0,2,287,34954642352] ++ [63,1522991882055,351,7,1,5984772223362,0,2,287,1551608798537,95,1522991882055,383,8,1,5979778703026,0,3,351,39948162688,319,1773267198328,127,1740562150920,447,8,1,221658399791,0,2,319,47838229624208,191,1740562150920,511,9,1,0,0,3,447,1994925598119,383,53818008327234,255,1958132419785])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,271,287,319,351,383,447,511],25,511,-43548518863139,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5259562497015,0,39747684482936,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,271,287,319,351,383,447,511]⟩] [⟨1,5254568976679,0,39742690962600,[(0, 4993520336)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,5254568976679,0,39742690962600,[(0, 4993520336)],[2,3,7,11,15,23,31,63,87,95,127,191,255,271,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,5249575456343,0,39732703921928,[(2, 9987040672),(1, 9987040672)],[3,7,11,15,23,31,63,87,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5249575456343,0,39732703921928,[(1, 9987040672)],[5,7,13,15,23,31,63,87,95,127,191,255,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5244581936007,0,39717723360920,[(5, 14980561008),(3, 14980561008)],[7,15,23,31,63,87,95,127,191,255,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,5249575456343,0,40922109918611,[(1, 9987040672)],[9,11,13,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,5244581936007,0,40907129357603,[(9, 14980561008),(3, 14980561008)],[11,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,5244581936007,0,40907129357603,[(9, 14980561008),(5, 14980561008)],[13,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6428994412354,0,45644779262991,[(13, -4737649905388),(11, -4737649905388),(7, -4737649905388)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,5239588415671,0,39697749279576,[(7, 19974081344)],[23,31,63,87,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,6424000892018,0,45619811661311,[(23, -5922062381735),(15, 24967601680)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨12,6419007371682,0,45589850539295,[(31, 29961122016)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 23 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,5017930015880,0,42724841828263,[(23, 1108291998955)],[87,95,127,255,351,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,6202342492227,0,49831316686345,[(87, -7106474858082),(31, 1329950398746)],[95,127,255,351,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,6197348971891,0,49796362043993,[(95, 34954642352),(63, 1551608798537)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,439228668656,0,3731399618113,[(63, 41858450921182)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨17,217570268865,0,1958132419785,[(191, 1773267198328),(127, 47838229624208)],[255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,6211424143489,0,49898070986695,[(15, 1087851344325)],[271,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,6206430623153,0,49868109864679,[(271, 29961122016),(31, 1305421613190)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,6201437102817,0,49833155222327,[(287, 34954642352),(63, 1522991882055)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,5984772223362,0,53857956489922,[(287, 1551608798537),(95, 1522991882055)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,5979778703026,0,53818008327234,[(351, 39948162688),(319, 1773267198328),(127, 1740562150920)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,221658399791,0,1994925598119,[(319, 47838229624208),(191, 1740562150920)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 1994925598119),(383, 53818008327234),(255, 1958132419785)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,271,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(24, 165, 800501181506106),(23, 41, -32270873034833),(22, 88, -4013421820651707),(21, 33, -1514029632312189),(20, 30, -1413224619413181),(19, 19, -896859382179460),(18, 8, -377346850417488),(17, 36, -42075574239085),(16, 11, -73339326008012),(15, 25, -1184197928017881),(14, 14, -667972703653702),(13, 3, -127170874982472),(12, 11, -533782286141014),(11, 11, -534111858483190),(10, 3, -130495750979337),(9, 8, -386049661172088),(8, 2, -87037115482246),(7, 3, -130555673223369),(6, 1, -43533538302131),(5, 3, -130555673223369),(4, 1, -43533538302131),(3, 2, -87067076604262),(2, 1, -43543525342803),(1, 1, -43543525342803),(0, 1, -43548518863139)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,5,[1,2]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01339

namespace NOTTKernel.R01339
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01339

namespace NOTTKernel.R01339
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01339

namespace NOTTKernel.R01339
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01339

namespace NOTTKernel.R01339
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01339

namespace NOTTKernel.R01339
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01339

namespace NOTTKernel.R01339
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,15],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01339
