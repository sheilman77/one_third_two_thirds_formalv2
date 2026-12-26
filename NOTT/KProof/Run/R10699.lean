import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10699
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,15,63,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055570685616,[],[[22187690202900000,3,6,7,6],[47647115989720000,7,7,8],[10026822997998000000,32,8,500,4721,9442,3],[61745206240000000,1,0],[61745206240000000,1,1],[61745206240000000,1,2],[61745206240000000,1,3],[61745206240000000,1,4],[61745206240000000,1,5],[61745206240000000,1,6],[61745206240000000,1,7],[61745206240000000,1,8]]⟩
def wire : List Int := (([9,7,-43027248156791,23,0,0,0,5068982184613,0,0,1,1,0,5062807663989,0,1,0,6174520624,2,1,0,5062807663989,0,1,0,6174520624,3,2,1,5056633143365,0,2,2,12349041248,1,12349041248,5,2,1,5056633143365,0,1,1,12349041248,7,3,1,6234727690666] ++ [0,2,5,-3534283641903,3,-3534283641903,15,4,1,6249187721931,0,1,7,-57840125060,31,5,1,6243013201307,0,1,15,30872603120,63,6,1,6236838680683,0,1,31,37047123744,79,5,1,6000501747390,0,1,15,1243429872705,95,6,1,5994327226766,0,2,79,37047123744,31,1492115847246]) ++ ([127,7,1,5988152706142,0,2,95,43221644368,63,1740801821787,191,7,1,503560395192,0,1,63,40132947998437,255,8,1,254874420651,0,2,191,1989487796328,127,45866226283928,263,4,1,5979853270015,0,1,7,1019497682604,271,5,1,5994313301280,0,2,263,-72300156325,15,1274372103255,287,6] ++ ([1,5988138780656,0,2,271,37047123744,31,1529246523906,319,7,1,5981964260032,0,2,287,43221644368,63,1784120944557,335,6,1,5745627326739,0,2,271,1492115847246,79,1529246523906,351,7,1,5739452806115,0,3,335,43221644368,287,1740801821787,95,1784120944557,383,8,1,5733278285491,0,3,351,49396164992] ++ [319,1989487796328,127,2038995365208,447,8,1,248685974541,0,2,319,45866226283928,191,2038995365208,511,9,1,0,0,3,447,2238173770869,383,51599504569419,255,2293869785859])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,79,95,127,191,255,263,271,287,319,335,351,383,447,511],23,511,-43027248156791,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5068982184613,0,40904436656287,[],[0,1,2,3,5,7,15,31,63,79,95,127,191,255,263,271,287,319,335,351,383,447,511]⟩] [⟨1,5062807663989,0,40898262135663,[(0, 6174520624)],[1,3,5,7,15,31,63,79,95,127,191,255,263,271,287,319,335,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,5062807663989,0,40898262135663,[(0, 6174520624)],[2,3,7,15,31,63,79,95,127,191,255,263,271,287,319,335,351,383,447,511]⟩] (HAppend.hAppend [⟨3,5056633143365,0,40885913094415,[(2, 12349041248),(1, 12349041248)],[3,7,15,31,63,79,95,127,191,255,263,271,287,319,335,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5056633143365,0,40885913094415,[(1, 12349041248)],[5,7,15,31,63,79,95,127,191,255,263,271,287,319,335,351,383,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6234727690666,0,44420196736318,[(5, -3534283641903),(3, -3534283641903)],[7,15,31,63,79,95,127,191,255,263,271,287,319,335,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,6249187721931,0,44478036861378,[(7, -57840125060)],[15,31,63,79,95,127,191,255,271,287,319,335,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,6243013201307,0,44447164258258,[(15, 30872603120)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,6236838680683,0,44410117134514,[(31, 37047123744)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6000501747390,0,48240364837899,[(15, 1243429872705)],[79,95,127,255,335,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5994327226766,0,48203317714155,[(79, 37047123744),(31, 1492115847246)],[95,127,255,351,383,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,5988152706142,0,48160096069787,[(95, 43221644368),(63, 1740801821787)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,503560395192,0,4277169136077,[(63, 40132947998437)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,254874420651,0,2293869785859,[(191, 1989487796328),(127, 45866226283928)],[255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,5979853270015,0,48112368666584,[(7, 1019497682604)],[263,271,287,319,335,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5994313301280,0,48184668822909,[(263, -72300156325),(15, 1274372103255)],[271,287,319,335,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,5988138780656,0,48147621699165,[(271, 37047123744),(31, 1529246523906)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,5981964260032,0,48104400054797,[(287, 43221644368),(63, 1784120944557)],[319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,5745627326739,0,51692122378779,[(271, 1492115847246),(79, 1529246523906)],[335,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,5739452806115,0,51648900734411,[(335, 43221644368),(287, 1740801821787),(95, 1784120944557)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,5733278285491,0,51599504569419,[(351, 49396164992),(319, 1989487796328),(127, 2038995365208)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,248685974541,0,2238173770869,[(319, 45866226283928),(191, 2038995365208)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(447, 2238173770869),(383, 51599504569419),(255, 2293869785859)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,79,95,127,191,255,263,271,287,319,335,351,383,447]⟩
def initial : Sparse.Cells := [(22, 72, 422292305397819),(21, 15, -4212434548668),(20, 45, -1950824823300972),(19, 24, -1047399204557571),(18, 9, -395298681719847),(17, 12, -541524194141685),(16, 9, -407666765869614),(15, 6, -272766860907510),(14, 3, -136570531662654),(13, 12, -5747186369739),(12, 3, -19199941909743),(11, 9, -405311744404332),(10, 6, -271194693830847),(9, 3, -136072255467531),(8, 3, -139598785905054),(7, 3, -139709927276286),(6, 3, -139802545085646),(5, 3, -139629024710466),(4, 1, -43008724594919),(3, 2, -86017449189838),(2, 1, -43021073636167),(1, 1, -43021073636167),(0, 1, -43027248156791)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10699

namespace NOTTKernel.R10699
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10699

namespace NOTTKernel.R10699
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10699

namespace NOTTKernel.R10699
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10699

namespace NOTTKernel.R10699
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10699

namespace NOTTKernel.R10699
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10699

namespace NOTTKernel.R10699
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,15,63,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10699
