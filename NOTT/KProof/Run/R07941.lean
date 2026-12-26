import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07941
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,63,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10059705044488,[],[[19165168432300000,4,6,7],[47773548450750000,7,7,8],[50309934706020000000,25,8,100,943],[66338938320000000,1,0],[66338938320000000,1,1],[66338938320000000,1,2],[66338938320000000,1,3],[66338938320000000,1,4],[66338938320000000,1,5],[66338938320000000,1,6],[66338938320000000,1,7],[66338938320000000,1,8]]⟩
def wire : List Int := (([9,1,-43170514371423,25,0,0,0,5090698515088,0,0,1,1,1,5084064621256,0,1,0,6633893832,2,1,1,6271476168000,0,1,0,-1180777652912,3,2,1,6264842274168,0,2,2,13267787664,1,-2361555305824,5,2,1,5077430727424,0,1,1,13267787664,7,3,1,6258208380336] ++ [0,2,5,-3542332958736,3,19901681496,15,4,1,6251574486504,0,1,7,26535575328,31,5,1,6258892835291,0,1,15,-36591743935,47,5,1,6244940592672,0,1,15,33169469160,63,6,1,6266211184078,0,2,47,-127623548436,31,-43910092722,95,6,1,6046655014518,0,1,31,1273426924638]) ++ ([127,7,1,6053973363305,0,2,95,-51228441509,63,1485664745411,191,7,1,472510340132,0,1,63,40555905907622,255,8,1,260272519359,0,2,191,1697902566184,127,46349606751568,258,2,1,6011203648641,0,1,2,520545038718,259,3,1,6004569754809,0,2,258,19901681496,3,780817558077,263,4] ++ ([1,5997935860977,0,2,259,26535575328,7,1041090077436,271,5,1,5991301967145,0,2,263,33169469160,15,1301362596795,287,6,1,5998620315932,0,2,271,-43910092722,31,1561635116154,303,6,1,5984668073313,0,2,271,39803362992,47,1561635116154,319,7,1,6005938664719,0,3,303,-148894139842,287,-51228441509] ++ [63,1821907635513,351,7,1,5786382495159,0,2,287,1485664745411,95,1821907635513,383,8,1,5793700843946,0,3,351,-58546790296,319,1697902566184,127,2082180154872,447,8,1,212237820773,0,2,319,46349606751568,191,2082180154872,511,9,1,0,0,3,447,1910140386957,383,52143307595514,255,2342452674231])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,191,255,258,259,263,271,287,303,319,351,383,447,511],25,511,-43170514371423,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5090698515088,0,40957876668263,[],[0,1,2,3,5,7,15,31,47,63,95,127,191,255,258,259,263,271,287,303,319,351,383,447,511]⟩] [⟨1,5084064621256,0,40951242774431,[(0, 6633893832)],[1,3,5,7,15,31,47,63,95,127,191,255,259,263,271,287,303,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,6271476168000,0,44513477414663,[(0, -1180777652912)],[2,3,7,15,31,47,63,95,127,191,255,258,259,263,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,6264842274168,0,44500209626999,[(2, 13267787664),(1, -2361555305824)],[3,7,15,31,47,63,95,127,191,255,259,263,271,287,303,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5077430727424,0,40937974986767,[(1, 13267787664)],[5,7,15,31,47,63,95,127,191,255,263,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6258208380336,0,44480307945503,[(5, -3542332958736),(3, 19901681496)],[7,15,31,47,63,95,127,191,255,263,271,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,6251574486504,0,44453772370175,[(7, 26535575328)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6258892835291,0,44504316356729,[(15, -36591743935)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨8,6244940592672,0,44420602901015,[(15, 33169469160)],[47,63,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,6266211184078,0,44548226449451,[(47, -127623548436),(31, -43910092722)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,6046655014518,0,48640830984290,[(31, 1273426924638)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨11,6053973363305,0,48692059425799,[(95, -51228441509),(63, 1485664745411)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,472510340132,0,3992320541829,[(63, 40555905907622)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,260272519359,0,2342452674231,[(191, 1697902566184),(127, 46349606751568)],[255,511]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨14,6011203648641,0,48230263087659,[(2, 520545038718)],[258,259,263,271,287,303,319,351,383,447,511]⟩] [⟨15,6004569754809,0,48210361406163,[(258, 19901681496),(3, 780817558077)],[259,263,271,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,5997935860977,0,48183825830835,[(259, 26535575328),(7, 1041090077436)],[263,271,287,303,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,5991301967145,0,48150656361675,[(263, 33169469160),(15, 1301362596795)],[271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,5998620315932,0,48208518697016,[(271, -43910092722),(31, 1561635116154)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,5984668073313,0,48110852998683,[(271, 39803362992),(47, 1561635116154)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,6005938664719,0,48259747138525,[(303, -148894139842),(287, -51228441509),(63, 1821907635513)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,5786382495159,0,52084760805218,[(287, 1485664745411),(95, 1821907635513)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,5793700843946,0,52143307595514,[(351, -58546790296),(319, 1697902566184),(127, 2082180154872)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,212237820773,0,1910140386957,[(319, 46349606751568),(191, 2082180154872)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 1910140386957),(383, 52143307595514),(255, 2342452674231)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,191,255,258,259,263,271,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(24, 105, 676565308863194),(23, 36, 48976995029771),(22, 54, -2291957547270783),(21, 15, -639450133013753),(20, 30, -1323940864984888),(19, 12, -529054638086849),(18, 12, -530017342827560),(17, 9, -397760286529946),(16, 6, -265426395555518),(15, 3, -132112670208053),(14, 1, -43830746985617),(13, 15, -94593097467),(12, 6, -30063423461613),(11, 9, -397365045797070),(10, 3, -132726490037664),(9, 6, -273398858907345),(8, 3, -136337487172293),(7, 3, -136546770811578),(6, 3, -136436995579773),(5, 3, -136516602305757),(4, 1, -43150612689927),(3, 2, -89863460020086),(2, 1, -44351292024335),(1, 1, -43163880477591),(0, 1, -43170514371423)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨258,0,[]⟩,⟨259,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07941

namespace NOTTKernel.R07941
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07941

namespace NOTTKernel.R07941
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07941

namespace NOTTKernel.R07941
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07941

namespace NOTTKernel.R07941
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07941

namespace NOTTKernel.R07941
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07941

namespace NOTTKernel.R07941
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,63,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07941
