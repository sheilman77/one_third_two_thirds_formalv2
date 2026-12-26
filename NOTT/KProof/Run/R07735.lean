import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,31,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10032669698608,[],[[49317338458370000,7,5,6],[520758185554000000000,5,6,8],[6826615416300000,26,7,20000,163707],[220548783014150000000,26,8,20,177],[36299665120000000,1,0],[36299665120000000,1,1],[36299665120000000,1,2],[36299665120000000,1,3],[36299665120000000,1,4],[36299665120000000,1,5],[36299665120000000,1,6],[36299665120000000,1,7],[36299665120000000,1,8]]⟩
def wire : List Int := (([9,1,-38719471485900,21,0,0,0,4580177667216,0,0,1,1,1,4576547700704,0,1,0,3629966512,2,1,1,4576547700704,0,1,0,3629966512,3,2,1,4572917734192,0,2,2,7259933024,1,7259933024,5,2,1,4572917734192,0,1,1,7259933024,7,3,1,4569287767680] ++ [0,2,5,10889899536,3,10889899536,15,4,1,6312198434105,0,1,7,-6971642665700,23,4,1,4565657801168,0,1,7,14519866048,31,5,1,6308568467593,0,2,23,-8714553332125,15,18149832560,47,5,1,151052174374,0,1,15,30805731298655,63,6,1,147422207862,0,2,47,21779799072]) ++ ([31,36966877558386,79,5,1,10198785942322,0,1,15,-19432937541085,95,6,1,10195155975810,0,2,79,21779799072,31,-23319525049302,111,6,1,4037639682591,0,2,79,36966877558386,47,-23319525049302,127,7,1,4034009716079,0,3,111,25409765584,95,43128023818117,63,-27206112557519,159,6,1,6168406192755,0,1] ++ ([31,840973649028,191,7,1,7259933024,0,2,159,43128023818117,63,981135923866,223,7,1,10054993700972,0,2,159,-27206112557519,95,981135923866,255,8,1,3893847441241,0,3,223,49289170077848,191,-31092700065736,127,1121298198704,383,8,1,140162274838,0,1,127,31150779529928,511,9,1,0,0,2] ++ [383,1261460473542,255,35044626971169])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,383,511],21,511,-38719471485900,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4580177667216,0,28810711060398,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩] [⟨1,4576547700704,0,28807081093886,[(0, 3629966512)],[1,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩]) (HAppend.hAppend [⟨2,4576547700704,0,28807081093886,[(0, 3629966512)],[2,3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩] [⟨3,4572917734192,0,28799821160862,[(2, 7259933024),(1, 7259933024)],[3,7,15,23,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4572917734192,0,28799821160862,[(1, 7259933024)],[5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4569287767680,0,28788931261326,[(5, 10889899536),(3, 10889899536)],[7,15,23,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,6312198434105,0,35760573927026,[(7, -6971642665700)],[15,31,47,63,79,95,111,127,159,191,223,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,4565657801168,0,33185387055560,[(7, 14519866048)],[23,31,63,95,127,159,191,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,6308568467593,0,41899940387685,[(23, -8714553332125),(15, 18149832560)],[31,63,95,127,159,191,223,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,151052174374,0,4954842628371,[(15, 30805731298655)],[47,63,111,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,147422207862,0,4933062829299,[(47, 21779799072),(31, 36966877558386)],[63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,10198785942322,0,69404527327440,[(15, -19432937541085)],[79,95,111,127,223,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,10195155975810,0,75540263821587,[(79, 21779799072),(31, -23319525049302)],[95,127,223,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,4037639682591,0,32437649769054,[(79, 36966877558386),(47, -23319525049302)],[111,127,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,4034009716079,0,32412240003470,[(111, 25409765584),(95, 43128023818117),(63, -27206112557519)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,6168406192755,0,47079950723550,[(31, 840973649028)],[159,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,7259933024,0,3951926905433,[(159, 43128023818117),(63, 981135923866)],[191,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,10054993700972,0,84333797049017,[(159, -27206112557519),(95, 981135923866)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3893847441241,0,35044626971169,[(223, 49289170077848),(191, -31092700065736),(127, 1121298198704)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨19,140162274838,0,1261460473542,[(127, 31150779529928)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(383, 1261460473542),(255, 35044626971169)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127,159,191,223,255,383]⟩
def initial : Sparse.Cells := [(20, 78, 275611281576336),(19, 24, -24063487688808),(18, 54, -1623010138542990),(17, 15, -1042812694752825),(16, 15, -108373454333661),(15, 6, -274100887124451),(14, 24, -771682196407080),(13, 6, -198955567315206),(12, 9, -614305355598054),(11, 3, -195306815680839),(10, 9, -101870933432706),(9, 3, -44590809161619),(8, 6, -279146729018619),(7, 3, -116049515462340),(6, 3, -137008003057584),(5, 3, -116093075060484),(4, 1, -38708581586364),(3, 2, -77417163172728),(2, 1, -38715841519388),(1, 1, -38715841519388),(0, 1, -38719471485900)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,19,[]⟩,⟨2,18,[]⟩,⟨3,17,[]⟩,⟨5,17,[]⟩,⟨7,16,[]⟩]
def batchB005 : List Choice := [⟨15,16,[]⟩,⟨23,5,[]⟩,⟨31,6,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R07735

namespace NOTTKernel.R07735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07735

namespace NOTTKernel.R07735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07735

namespace NOTTKernel.R07735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07735

namespace NOTTKernel.R07735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07735

namespace NOTTKernel.R07735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07735

namespace NOTTKernel.R07735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R07735

namespace NOTTKernel.R07735
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,31,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07735
