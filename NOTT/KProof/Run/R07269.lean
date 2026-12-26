import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,63,11],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10046044232227,[],[[47835006419450000,7,7,8],[42977285981000000,26,6,5000,37427],[250080646407500000000,26,8,20,177],[51160258030000000,1,0],[51160258030000000,1,1],[51160258030000000,1,2],[51160258030000000,1,3],[51160258030000000,1,4],[51160258030000000,1,5],[51160258030000000,1,6],[51160258030000000,1,7],[51160258030000000,1,8]]⟩
def wire : List Int := (([9,1,-43575600200968,26,0,0,0,5262543590281,0,0,1,1,1,5257427564478,0,1,0,5116025803,2,1,1,5257427564478,0,1,0,5116025803,3,2,1,5252311538675,0,2,2,10232051606,1,10232051606,5,2,1,5252311538675,0,1,1,10232051606,7,3,1,5247195512872] ++ ([0,2,5,15348077409,3,15348077409,11,3,1,6436134597428,0,1,3,-3551469176259,15,4,1,6431018571625,0,2,11,20464103212,7,-4735292235012,21,3,1,5247195512872,0,1,5,15348077409,23,4,1,5242079487069,0,2,21,20464103212,7,20464103212,31,5,1,6425902545822,0,2] ++ [23,-5919115293765,15,25580129015,47,5,1,6425902545822,0,1,15,25580129015,63,6,1,6420786520019,0,2,47,30696154818,31,30696154818,95,6,1,6205900090114,0,1,31,1320014734248,127,7,1,6200784064311,0,2,95,35812180621,63,1540017189956,191,7,1,443230767716,0,1,63,41842890266121])) ++ ([255,8,1,223228312008,0,2,191,1760019645664,127,47820446018424,267,4,1,6212906285420,0,1,11,892913248032,271,5,1,6207790259617,0,2,267,25580129015,15,1116141560040,287,6,1,6202674233814,0,2,271,30696154818,31,1339369872048,303,6,1,6202674233814,0,2,271,30696154818,47,1339369872048] ++ ([319,7,1,6197558208011,0,3,303,35812180621,287,35812180621,63,1562598184056,351,7,1,5982671778106,0,2,287,1540017189956,95,1562598184056,383,8,1,5977555752303,0,3,351,40928206424,319,1760019645664,127,1785826496064,447,8,1,220002455708,0,2,319,47820446018424,191,1785826496064,511,9,1,0] ++ [0,3,447,1980022101372,383,53798001770727,255,2009054808072])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,267,271,287,303,319,351,383,447,511],26,511,-43575600200968,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5262543590281,0,39771479982640,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,267,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,5257427564478,0,39766363956837,[(0, 5116025803)],[1,3,5,7,11,15,21,23,31,47,63,95,127,191,255,267,271,287,303,319,351,383,447,511]⟩] [⟨2,5257427564478,0,39766363956837,[(0, 5116025803)],[2,3,7,11,15,23,31,47,63,95,127,191,255,267,271,287,303,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,5252311538675,0,39756131905231,[(2, 10232051606),(1, 10232051606)],[3,7,11,15,23,31,47,63,95,127,191,255,267,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5252311538675,0,39756131905231,[(1, 10232051606)],[5,7,15,21,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5247195512872,0,39740783827822,[(5, 15348077409),(3, 15348077409)],[7,15,23,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,6436134597428,0,45685479250602,[(3, -3551469176259)],[11,15,31,47,63,95,127,191,255,267,271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6431018571625,0,45665015147390,[(11, 20464103212),(7, -4735292235012)],[15,31,47,63,95,127,191,255,271,287,303,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,5247195512872,0,39740783827822,[(5, 15348077409)],[21,23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,5242079487069,0,39720319724610,[(21, 20464103212),(7, 20464103212)],[23,31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,6425902545822,0,45639435018375,[(23, -5919115293765),(15, 25580129015)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,6425902545822,0,45639435018375,[(15, 25580129015)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,6420786520019,0,45608738863557,[(47, 30696154818),(31, 30696154818)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,6205900090114,0,49865313007117,[(31, 1320014734248)],[95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,6200784064311,0,49829500826496,[(95, 35812180621),(63, 1540017189956)],[127,255,383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨15,443230767716,0,3765848597436,[(63, 41842890266121)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,223228312008,0,2009054808072,[(191, 1760019645664),(127, 47820446018424)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨17,6212906285420,0,49892556584250,[(11, 892913248032)],[267,271,287,303,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨18,6207790259617,0,49866976455235,[(267, 25580129015),(15, 1116141560040)],[271,287,303,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,6202674233814,0,49836280300417,[(271, 30696154818),(31, 1339369872048)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,6202674233814,0,49836280300417,[(271, 30696154818),(47, 1339369872048)],[303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,6197558208011,0,49800468119796,[(303, 35812180621),(287, 35812180621),(63, 1562598184056)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,5982671778106,0,53838929977151,[(287, 1540017189956),(95, 1562598184056)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,5977555752303,0,53798001770727,[(351, 40928206424),(319, 1760019645664),(127, 1785826496064)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,220002455708,0,1980022101372,[(319, 47820446018424),(191, 1785826496064)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 1980022101372),(383, 53798001770727),(255, 2009054808072)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,191,255,267,271,287,303,319,351,383,447]⟩
def initial : Sparse.Cells := [(25, 183, 909364185705526),(24, 56, -16171281164656),(23, 90, -4058635454689044),(22, 25, -1136314705122720),(21, 42, -1960297168646448),(20, 12, -557812331429697),(19, 16, -750229072888317),(18, 7, -325828851282040),(17, 2, -92437616103572),(16, 37, -42865503381700),(15, 14, -89334416236912),(14, 23, -1078041620607836),(13, 9, -424789290930203),(12, 14, -675134879962606),(11, 5, -238895202591623),(10, 9, -436669423538435),(9, 4, -174097759771752),(8, 1, -43544904046150),(7, 5, -239023103236698),(6, 2, -94223442599636),(5, 3, -130634712138450),(4, 1, -43560252123559),(3, 2, -87120504247118),(2, 1, -43570484175165),(1, 1, -43570484175165),(0, 1, -43575600200968)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,5,[1,2]⟩,⟨255,0,[]⟩,⟨267,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07269

namespace NOTTKernel.R07269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07269

namespace NOTTKernel.R07269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07269

namespace NOTTKernel.R07269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07269

namespace NOTTKernel.R07269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07269

namespace NOTTKernel.R07269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07269

namespace NOTTKernel.R07269
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,63,11],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07269
