import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10395
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,63,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10015943925916,[],[[76709632269600000,2,6,7],[40274424073220000,7,7,8],[22191824736430000000,32,8,200,1849,9245,3],[17715473240000000,1,0],[17715473240000000,1,1],[17715473240000000,1,2],[17715473240000000,1,3],[17715473240000000,1,4],[17715473240000000,1,5],[17715473240000000,1,6],[17715473240000000,1,7],[17715473240000000,1,8]]⟩
def wire : List Int := (([9,7,-37933727483297,23,0,0,0,4454308873201,0,0,1,1,0,4452537325877,0,1,0,1771547324,2,1,0,4452537325877,0,1,0,1771547324,3,2,1,4450765778553,0,2,2,3543094648,1,3543094648,5,2,1,4450765778553,0,1,1,3543094648,7,3,1,4448994231229] ++ [0,2,5,5314641972,3,5314641972,15,4,1,5448243494245,0,1,7,-3996997052064,23,4,1,4447222683905,0,1,7,7086189296,31,5,1,5446471946921,0,2,23,-4996246315080,15,8857736620,47,5,1,5446471946921,0,1,15,8857736620,63,6,1,5444700399597,0,2,47,10629283944]) ++ ([31,10629283944,95,6,1,3910507754205,0,1,31,9215785156296,127,7,1,3908736206881,0,2,95,12400831268,63,10751749349012,191,7,1,1948658280004,0,1,63,24472294837151,255,8,1,412694087288,0,2,191,12287713541728,127,27968336956744,271,5,1,5035549406957,0,1,15,2063470436440,287,6] ++ ([1,5033777859633,0,2,271,10629283944,31,2476164523728,303,6,1,5033777859633,0,2,271,10629283944,47,2476164523728,319,7,1,5032006312309,0,3,303,12400831268,287,12400831268,63,2888858611016,351,7,1,3497813666917,0,2,287,10751749349012,95,2888858611016,383,8,1,3496042119593,0,3,351,14172378592] ++ [319,12287713541728,127,3301552698304,447,8,1,1535964192716,0,2,319,27968336956744,191,3301552698304,511,9,1,0,0,3,447,13823677734444,383,31464379076337,255,3714246785592])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511],23,511,-37933727483297,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4454308873201,0,35506353606575,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] [⟨1,4452537325877,0,35504582059251,[(0, 1771547324)],[1,3,5,7,15,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,4452537325877,0,35504582059251,[(0, 1771547324)],[2,3,7,15,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,4450765778553,0,35501038964603,[(2, 3543094648),(1, 3543094648)],[3,7,15,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4450765778553,0,35501038964603,[(1, 3543094648)],[5,7,15,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4448994231229,0,35495724322631,[(5, 5314641972),(3, 5314641972)],[7,15,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5448243494245,0,40493742185035,[(7, -3996997052064)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4447222683905,0,35488638133335,[(7, 7086189296)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,5446471946921,0,40484884448415,[(23, -4996246315080),(15, 8857736620)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5446471946921,0,40484884448415,[(15, 8857736620)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5444700399597,0,40474255164471,[(47, 10629283944),(31, 10629283944)],[63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,3910507754205,0,31694984573604,[(31, 9215785156296)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,3908736206881,0,31682583742336,[(95, 12400831268),(63, 10751749349012)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,1948658280004,0,16001960327320,[(63, 24472294837151)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,412694087288,0,3714246785592,[(191, 12287713541728),(127, 27968336956744)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,5035549406957,0,41815044806400,[(15, 2063470436440)],[271,287,303,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,5033777859633,0,41804415522456,[(271, 10629283944),(31, 2476164523728)],[287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,5033777859633,0,41804415522456,[(271, 10629283944),(47, 2476164523728)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,5032006312309,0,41792014691188,[(303, 12400831268),(287, 12400831268),(63, 2888858611016)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,3497813666917,0,31478551454929,[(287, 10751749349012),(95, 2888858611016)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,3496042119593,0,31464379076337,[(351, 14172378592),(319, 12287713541728),(127, 3301552698304)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,1535964192716,0,13823677734444,[(319, 27968336956744),(191, 3301552698304)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 13823677734444),(383, 31464379076337),(255, 3714246785592)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(22, 111, 189441857068485),(21, 33, -409821310805118),(20, 54, -1532949019629822),(19, 15, -444228367745355),(18, 24, -950917489077372),(17, 6, -237843205566306),(16, 9, -359151486970533),(15, 3, -119569874444931),(14, 24, -112187570709633),(13, 9, -159857882974338),(12, 15, -482444163962007),(11, 6, -199175776582026),(10, 9, -380108536508697),(9, 3, -125733712544391),(8, 6, -254470487519802),(7, 3, -113748036030171),(6, 3, -125760285754251),(5, 3, -113769294598059),(4, 1, -37928412841325),(3, 2, -75856825682650),(2, 1, -37931955935973),(1, 1, -37931955935973),(0, 1, -37933727483297)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,2,[]⟩,⟨255,2,[1]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10395

namespace NOTTKernel.R10395
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10395

namespace NOTTKernel.R10395
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10395

namespace NOTTKernel.R10395
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10395

namespace NOTTKernel.R10395
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10395

namespace NOTTKernel.R10395
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10395

namespace NOTTKernel.R10395
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,63,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10395
