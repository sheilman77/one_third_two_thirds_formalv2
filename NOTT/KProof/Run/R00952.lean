import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,31,39],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025872966586,[],[[47871576509540000,7,4,5],[1534664215706000000000,5,5,8],[42568469809200000,26,6,5000,37427],[10642117452300000,26,7,20000,163707],[162624671762450000000,26,8,20,177],[28747740650000000,1,0],[28747740650000000,1,1],[28747740650000000,1,2],[28747740650000000,1,3],[28747740650000000,1,4],[28747740650000000,1,5],[28747740650000000,1,6],[28747740650000000,1,7],[28747740650000000,1,8]]⟩
def wire : List Int := (([9,4,-30689676649358,31,0,0,0,3704051099925,0,0,1,1,1,3701176325860,0,1,0,2874774065,2,1,1,3701176325860,0,1,0,2874774065,3,2,1,6422813801646,0,2,2,-5443274951572,1,-5443274951572,5,2,1,3698301551795,0,1,1,5749548130,7,3,1,6419939027581] ++ ([0,2,5,-8164912427358,3,8624322195,9,2,1,3698301551795,0,1,1,5749548130,11,3,1,6419939027581,0,2,9,-8164912427358,3,8624322195,13,3,1,3695426777730,0,2,9,8624322195,5,8624322195,15,4,1,6417064253516,0,3,13,-10886549903144,11,11499096260,7,11499096260,23,4] ++ [1,440058568418,0,1,7,23919521836652,31,5,1,437183794353,0,2,23,14373870325,15,29899402295815,35,3,1,8137768247123,0,1,3,-5144863336431,39,4,1,8134893473058,0,2,35,11499096260,7,-6859817781908,43,4,1,8134893473058,0,2,35,11499096260,11,-6859817781908,47,5,1,8132018698993])) ++ (([0,3,43,14373870325,39,14373870325,15,-8574772227385,55,5,1,2155013013895,0,2,39,29899402295815,23,-8574772227385,63,6,1,2152138239830,0,3,55,17248644390,47,35879282754978,31,-10289726672862,95,6,1,221466671242,0,1,31,1294302738666,127,7,1,1936421116719,0,2,95,-12004681118339,63,1510019861777] ++ [159,6,1,221466671242,0,1,31,1294302738666,191,7,1,1936421116719,0,2,159,-12004681118339,63,1510019861777,223,7,1,5749548131,0,2,159,1510019861777,95,1510019861777,255,8,1,1720703993608,0,3,223,-13719635563816,191,1725736984888,127,1725736984888,295,5,1,6414189479450,0,1,39,8603519968040]) ++ ([303,6,1,6411314705385,0,2,295,17248644390,47,10324223961648,311,6,1,434309020287,0,2,295,35879282754978,55,10324223961648,319,7,1,431434246222,0,3,311,20123418455,303,41859163214141,63,12044927955256,383,8,1,215717123111,0,2,319,1725736984888,127,13765631948864,447,8,1,215717123111,0,2] ++ [319,1725736984888,191,13765631948864,511,9,1,0,0,3,447,1941454107999,383,1941454107999,255,15486335942472])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,295,303,311,319,383,447,511],31,511,-30689676649358,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3704051099925,0,20348630580913,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,295,303,311,319,383,447,511]⟩] (HAppend.hAppend [⟨1,3701176325860,0,20345755806848,[(0, 2874774065)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,295,303,311,319,383,447,511]⟩] [⟨2,3701176325860,0,23070268056699,[(0, 2874774065)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,295,303,311,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,6422813801646,0,28513543008271,[(2, -5443274951572),(1, -5443274951572)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,295,303,311,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3698301551795,0,20340006258718,[(1, 5749548130)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,295,303,311,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6419939027581,0,28504918686076,[(5, -8164912427358),(3, 8624322195)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,295,303,311,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3698301551795,0,23592499693965,[(1, 5749548130)],[9,11,13,15,31,43,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6419939027581,0,34481924371174,[(9, -8164912427358),(3, 8624322195)],[11,15,31,43,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3695426777730,0,23583875371770,[(9, 8624322195),(5, 8624322195)],[13,15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6417064253516,0,34470425274914,[(13, -10886549903144),(11, 11499096260),(7, 11499096260)],[15,31,47,63,95,127,159,191,223,255,303,319,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,440058568418,0,4585396849424,[(7, 23919521836652)],[23,31,55,63,95,127,159,191,223,255,311,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,437183794353,0,4571022979099,[(23, 14373870325),(15, 29899402295815)],[31,63,95,127,159,191,223,255,319,383,447,511]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,8137768247123,0,43922439865065,[(3, -5144863336431)],[35,39,43,47,55,63,127,191,255,295,303,311,319,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,8134893473058,0,43910940768805,[(35, 11499096260),(7, -6859817781908)],[39,47,55,63,127,191,255,295,303,311,319,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,8134893473058,0,51605775673446,[(35, 11499096260),(11, -6859817781908)],[43,47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,8132018698993,0,51591401803121,[(43, 14373870325),(39, 14373870325),(15, -8574772227385)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,2155013013895,0,14011538472990,[(39, 29899402295815),(23, -8574772227385)],[55,63,127,191,255,311,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,2152138239830,0,15712119048143,[(55, 17248644390),(47, 35879282754978),(31, -10289726672862)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,221466671242,0,3276720240433,[(31, 1294302738666)],[95,127,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,1936421116719,0,15707086056863,[(95, -12004681118339),(63, 1510019861777)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,221466671242,0,3276720240433,[(31, 1294302738666)],[159,191,223,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,1936421116719,0,15707086056863,[(159, -12004681118339),(63, 1510019861777)],[191,255,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨22,5749548131,0,1766700378656,[(159, 1510019861777),(95, 1510019861777)],[223,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,1720703993608,0,15486335942472,[(223, -13719635563816),(191, 1725736984888),(127, 1725736984888)],[255,511]⟩] (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨24,6414189479450,0,39566597266320,[(39, 8603519968040)],[295,303,311,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,6411314705385,0,45526354307028,[(295, 17248644390),(47, 10324223961648)],[303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,434309020287,0,3687314511342,[(295, 35879282754978),(55, 10324223961648)],[311,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,431434246222,0,3667191092887,[(311, 20123418455),(303, 41859163214141),(63, 12044927955256)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨28,215717123111,0,1941454107999,[(319, 1725736984888),(127, 13765631948864)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨29,215717123111,0,1941454107999,[(319, 1725736984888),(191, 13765631948864)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨30,0,0,0,[(447, 1941454107999),(383, 1941454107999),(255, 15486335942472)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,295,303,311,319,383,447]⟩
def initial : Sparse.Cells := [(30, 360, 1055171493213804),(29, 121, 193154748401626),(28, 121, 193154748401626),(27, 73, 78052652062506),(26, 13, -38940214636025),(25, 23, -787326881241373),(24, 5, -171177605403457),(23, 118, -1628357538936902),(22, 22, -148942232875846),(21, 48, -671627037103176),(20, 11, -91081334917470),(19, 48, -671627037103176),(18, 11, -91081334917470),(17, 37, -504364944769726),(16, 8, -129752814700642),(15, 18, -802071550369530),(14, 5, -214195205243657),(13, 5, -214195205243657),(12, 2, -82549880326592),(11, 11, -105318665042796),(10, 3, -39330304253905),(9, 8, -305226700766386),(8, 2, -61344856009936),(7, 3, -111088869763861),(6, 1, -30681052327163),(5, 3, -111088869763861),(4, 1, -30681052327163),(3, 2, -72260153653730),(2, 1, -30686801875293),(1, 1, -30686801875293),(0, 1, -30689676649358)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,47,[]⟩,⟨2,36,[]⟩]
def batchB002 : List Choice := [⟨3,35,[]⟩]
def batchB003 : List Choice := [⟨5,82,[]⟩]
def batchB004 : List Choice := [⟨7,65,[]⟩,⟨9,20,[]⟩]
def batchB006 : List Choice := [⟨11,14,[]⟩,⟨13,33,[]⟩,⟨15,26,[]⟩]
def batchB009 : List Choice := [⟨23,64,[]⟩,⟨31,20,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩]
def batchB017 : List Choice := [⟨95,4,[]⟩,⟨127,0,[]⟩,⟨159,4,[]⟩,⟨191,0,[]⟩,⟨223,1,[]⟩,⟨255,0,[]⟩,⟨295,0,[]⟩,⟨303,0,[]⟩,⟨311,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB003)) (HAppend.hAppend (HAppend.hAppend batchB004 batchB006) (HAppend.hAppend batchB009 batchB017)))⟩
end NOTTKernel.R00952

namespace NOTTKernel.R00952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00952

namespace NOTTKernel.R00952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00952

namespace NOTTKernel.R00952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00952

namespace NOTTKernel.R00952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00952

namespace NOTTKernel.R00952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00952

namespace NOTTKernel.R00952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00952

namespace NOTTKernel.R00952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00952

namespace NOTTKernel.R00952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00952

namespace NOTTKernel.R00952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00952

namespace NOTTKernel.R00952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB017 : batchB017.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00952

namespace NOTTKernel.R00952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB002 passB003)) (Sparse.both (Sparse.both passB004 passB006) (Sparse.both passB009 passB017)))
end NOTTKernel.R00952

namespace NOTTKernel.R00952
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,31,39],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00952
