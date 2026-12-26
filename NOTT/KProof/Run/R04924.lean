import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,43],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10008259683112,[],[[108536789036600000,3,3,4,3],[44573160548170000,7,4,5],[30611332134820000000,1,7],[1397215301724000000000,5,5,7],[10324603890000000,1,0],[10324603890000000,1,1],[10324603890000000,1,2],[10324603890000000,1,3],[10324603890000000,1,4],[10324603890000000,1,5],[10324603890000000,1,6]]⟩
def wire : List Int := (([8,2,-26726691497948,26,0,0,0,3068360436203,0,0,1,1,0,3168267189619,0,1,0,-99906753416,2,1,1,3067327975814,0,1,0,1032460389,3,2,1,5672315936379,0,2,2,-5209975921130,1,-5008097493520,5,2,1,3167234729230,0,1,1,2064920778,7,3,1,5671283475990] ++ ([0,2,5,-7512146240280,3,3097381167,9,2,1,1980927625060,0,1,1,2374679129118,11,3,1,4484976371820,0,2,9,-7512146240280,3,3562018693677,13,3,1,1979895164671,0,2,9,3097381167,5,3562018693677,15,4,1,4483943911431,0,3,13,-10016194987040,11,4129841556,7,4749358258236,23,4] ++ [1,1190436945726,0,1,7,17923386121056,31,5,1,3097381167,0,2,23,5936697822795,15,22404232651320,35,3,1,7334168927359,0,1,3,-4985558972940,39,4,1,7333136466970,0,2,35,4129841556,7,-6647411963920,43,4,1,6146829362800,0,2,35,4749358258236,11,-6647411963920,47,5,1,6145796902411])) ++ ([0,3,43,5162301945,39,5936697822795,15,-8309264954900,55,5,1,2852289936706,0,2,39,22404232651320,23,-8309264954900,63,6,1,1664950372147,0,3,55,7124037387354,47,26885079181584,31,-9971117945880,87,5,1,1189404485337,0,1,23,5162301945,95,6,1,2064920778,0,2,87,7124037387354,31,6194762334] ++ ([119,6,1,2851257476317,0,2,87,-9971117945880,55,6194762334,127,7,1,1663917911758,0,3,119,8311376951913,95,-11632970936860,63,7227222723,171,5,1,4482911451042,0,1,43,8319589558790,175,6,1,4481878990653,0,2,171,6194762334,47,9983507470548,191,7,1,1032460389,0,2,175,31365925711848] ++ [63,11647425382306,255,8,1,0,0,2,191,8259683112,127,13311343294064])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,171,175,191,255],26,255,-26726691497948,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3068360436203,0,16350474540687,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,171,175,191,255]⟩] (HAppend.hAppend [⟨1,3168267189619,0,16450381294103,[(0, -99906753416)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,171,175,191,255]⟩] [⟨2,3067327975814,0,20337772523426,[(0, 1032460389)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,171,175,191,255]⟩])) (HAppend.hAppend [⟨3,5672315936379,0,25547748444556,[(2, -5209975921130),(1, -5008097493520)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,171,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3167234729230,0,17634623477495,[(1, 2064920778)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5671283475990,0,25544651063389,[(5, -7512146240280),(3, 3097381167)],[7,15,23,31,39,47,55,63,87,95,119,127,175,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1980927625060,0,14075702164985,[(1, 2374679129118)],[9,11,13,15,31,43,47,63,95,127,171,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4484976371820,0,24092929612414,[(9, -7512146240280),(3, 3562018693677)],[11,15,31,43,47,63,95,127,171,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1979895164671,0,14072604783818,[(9, 3097381167),(5, 3562018693677)],[13,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4483943911431,0,24088799770858,[(13, -10016194987040),(11, 4129841556),(7, 4749358258236)],[15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1190436945726,0,7621264942333,[(7, 17923386121056)],[23,31,55,63,87,95,119,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,3097381167,0,1684567119538,[(23, 5936697822795),(15, 22404232651320)],[31,63,95,127,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,7334168927359,0,41188084945648,[(3, -4985558972940)],[35,39,43,47,55,63,119,127,171,175,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,7333136466970,0,41183955104092,[(35, 4129841556),(7, -6647411963920)],[39,47,55,63,119,127,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,6146829362800,0,38545926548947,[(35, 4749358258236),(11, -6647411963920)],[43,47,63,127,171,175,191,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,6145796902411,0,38540764247002,[(43, 5162301945),(39, 5936697822795),(15, -8309264954900)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,2852289936706,0,18779722452772,[(39, 22404232651320),(23, -8309264954900)],[55,63,119,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,1664950372147,0,11655685065418,[(55, 7124037387354),(47, 26885079181584),(31, -9971117945880)],[63,127,191,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨18,1189404485337,0,8802409744558,[(23, 5162301945)],[87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,2064920778,0,1678372357204,[(87, 7124037387354),(31, 6194762334)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨20,2851257476317,0,21622720245977,[(87, -9971117945880),(55, 6194762334)],[119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,1663917911758,0,13311343294064,[(119, 8311376951913),(95, -11632970936860),(63, 7227222723)],[127,255]⟩] (HAppend.hAppend (List.replicate 43 (default : Site)) [⟨22,4482911451042,0,31380380157294,[(43, 8319589558790)],[171,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,4481878990653,0,31374185394960,[(171, 6194762334),(47, 9983507470548)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨24,1032460389,0,8259683112,[(175, 31365925711848),(63, 11647425382306)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(191, 8259683112),(127, 13311343294064)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,171,175,191]⟩
def initial : Sparse.Cells := [(25, 122, 86890087431625),(24, 60, 112592874346243),(23, 23, -592994092960736),(22, 5, -131197378909536),(21, 62, -851501652133306),(20, 11, -223192495109313),(19, 14, -110356054408900),(18, 3, -44315170243102),(17, 37, -446784063210847),(16, 8, -149013529127243),(15, 18, -641530822332734),(14, 5, -172795326703486),(13, 5, -191776240370206),(12, 2, -73741448649453),(11, 11, -87481138713534),(10, 3, -44330657148937),(9, 8, -240194436243542),(8, 2, -47711336377988),(7, 3, -88610358678745),(6, 1, -24451919122246),(5, 3, -98100815512105),(4, 1, -26824533330586),(3, 2, -63770330703573),(2, 1, -26725659037559),(1, 1, -26826598251364),(0, 1, -26726691497948)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,22,[]⟩,⟨3,21,[]⟩,⟨5,39,[]⟩]
def batchB003 : List Choice := [⟨7,25,[]⟩,⟨9,25,[]⟩,⟨11,13,[]⟩,⟨13,13,[]⟩,⟨15,8,[]⟩]
def batchB008 : List Choice := [⟨23,25,[14]⟩,⟨31,9,[1]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,4,[]⟩,⟨95,2,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB008))⟩
end NOTTKernel.R04924

namespace NOTTKernel.R04924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04924

namespace NOTTKernel.R04924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04924

namespace NOTTKernel.R04924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04924

namespace NOTTKernel.R04924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04924

namespace NOTTKernel.R04924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04924

namespace NOTTKernel.R04924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04924

namespace NOTTKernel.R04924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB008))
end NOTTKernel.R04924

namespace NOTTKernel.R04924
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,43],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04924
