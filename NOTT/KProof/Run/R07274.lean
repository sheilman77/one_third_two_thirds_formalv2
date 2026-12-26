import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,63,47],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005136640893,[],[[254675683051900000,4,6,7],[33060834647660000,7,7,8],[207357985235750000000,26,8,20,177],[5707378770000000,1,0],[5707378770000000,1,1],[5707378770000000,1,2],[5707378770000000,1,3],[5707378770000000,1,4],[5707378770000000,1,5],[5707378770000000,1,6],[5707378770000000,1,7],[5707378770000000,1,8]]⟩
def wire : List Int := (([9,1,-34643176995137,22,0,0,0,4152296345606,0,0,1,1,1,4151725607729,0,1,0,570737877,2,1,1,4151725607729,0,1,0,570737877,3,2,1,4151154869852,0,2,2,1141475754,1,1141475754,5,2,1,4151154869852,0,1,1,1141475754,7,3,1,4150584131975] ++ [0,2,5,1712213631,3,1712213631,11,3,1,4150584131975,0,1,3,1712213631,15,4,1,4150013394098,0,2,11,2282951508,7,2282951508,21,3,1,4150584131975,0,1,5,1712213631,23,4,1,4150013394098,0,2,21,2282951508,7,2282951508,31,5,1,4334846553483,0,2]) ++ ([23,-924165796925,15,-924165796925,47,5,1,4971169701389,0,1,15,-4105781536455,63,6,1,5341406758036,0,2,47,-2221422339882,31,-6039361227318,95,6,1,1602115087826,0,1,31,16396388793942,127,7,1,2608675292379,0,2,95,-7045921431871,63,19129120259599,191,7,1,3574378443483,0,1,63,12369198201871] ++ ([255,8,1,841646977826,0,2,191,21861851725256,127,14136226516424,303,6,1,4129522723563,0,1,47,5049881866956,319,7,1,4499759780210,0,2,303,-2591659396529,63,5891528844782,383,8,1,1767028314553,0,2,319,21861851725256,127,6733175822608,447,8,1,2732731465657,0,2,319,14136226516424,191,6733175822608] ++ [511,9,1,0,0,3,447,24594583190913,383,15903254830977,255,7574822800434])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511],22,511,-34643176995137,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4152296345606,0,30143058260774,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511]⟩] [⟨1,4151725607729,0,30142487522897,[(0, 570737877)],[1,3,5,7,11,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,4151725607729,0,30142487522897,[(0, 570737877)],[2,3,7,11,15,23,31,47,63,95,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend [⟨3,4151154869852,0,30141346047143,[(2, 1141475754),(1, 1141475754)],[3,7,11,15,23,31,47,63,95,127,191,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4151154869852,0,30141346047143,[(1, 1141475754)],[5,7,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4150584131975,0,30139633833512,[(5, 1712213631),(3, 1712213631)],[7,15,23,31,47,63,95,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4150584131975,0,30139633833512,[(3, 1712213631)],[11,15,31,47,63,95,127,191,255,303,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,4150013394098,0,30137350882004,[(11, 2282951508),(7, 2282951508)],[15,31,47,63,95,127,191,255,303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,4150584131975,0,30139633833512,[(5, 1712213631)],[21,23,31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4150013394098,0,30137350882004,[(21, 2282951508),(7, 2282951508)],[23,31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,4334846553483,0,31061516678929,[(23, -924165796925),(15, -924165796925)],[31,63,95,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,4971169701389,0,38618747236575,[(15, -4105781536455)],[47,63,127,191,255,303,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,5341406758036,0,40840169576457,[(47, -2221422339882),(31, -6039361227318)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨13,1602115087826,0,14665127884987,[(31, 16396388793942)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,2608675292379,0,21711049316858,[(95, -7045921431871),(63, 19129120259599)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,3574378443483,0,29436674525690,[(63, 12369198201871)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,841646977826,0,7574822800434,[(191, 21861851725256),(127, 14136226516424)],[255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨17,4129522723563,0,35173447159704,[(47, 5049881866956)],[303,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,4499759780210,0,37765106556233,[(303, -2591659396529),(63, 5891528844782)],[319,383,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,1767028314553,0,15903254830977,[(319, 21861851725256),(127, 6733175822608)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨20,2732731465657,0,24594583190913,[(319, 14136226516424),(191, 6733175822608)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,0,0,0,[(447, 24594583190913),(383, 15903254830977),(255, 7574822800434)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,303,319,383,447]⟩
def initial : Sparse.Cells := [(21, 112, 60986907332041),(20, 33, -721386873888285),(19, 42, -655263016169802),(18, 19, -678176076814037),(17, 5, -168466846429330),(16, 37, -322189594427093),(15, 14, -406063562402816),(14, 23, -547325166055613),(13, 9, -172487219574150),(12, 14, -579232337229010),(11, 5, -193716255764110),(10, 9, -320054718719628),(9, 4, -138549878465468),(8, 1, -34639752567875),(7, 5, -173187348081835),(6, 2, -69279505135750),(5, 3, -103919257703625),(4, 1, -34641464781506),(3, 2, -69282929563012),(2, 1, -34642606257260),(1, 1, -34642606257260),(0, 1, -34643176995137)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,10,[]⟩,⟨2,8,[]⟩,⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,5,[]⟩,⟨11,4,[]⟩,⟨15,3,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,3,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07274

namespace NOTTKernel.R07274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07274

namespace NOTTKernel.R07274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07274

namespace NOTTKernel.R07274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07274

namespace NOTTKernel.R07274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07274

namespace NOTTKernel.R07274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07274

namespace NOTTKernel.R07274
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,63,47],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07274
