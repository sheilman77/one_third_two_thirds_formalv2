import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,47,63,15],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009560450664,[],[[414572024661200000,0,7,8],[159153155728900000,4,4,5],[129206062756800000,4,6,7],[12097234918610000,7,7,8],[17609640766700000000,32,8,100,997,9970,5],[10622722960000000,1,0],[10622722960000000,1,1],[10622722960000000,1,2],[10622722960000000,1,3],[10622722960000000,1,4],[10622722960000000,1,5],[10622722960000000,1,6],[10622722960000000,1,7],[10622722960000000,1,8]]⟩
def wire : List Int := (([9,7,-17224609381568,25,0,0,0,1770524527330,0,0,1,1,0,1769462255034,0,1,0,1062272296,2,1,0,1769462255034,0,1,0,1062272296,3,2,1,1768399982738,0,2,2,2124544592,1,2124544592,5,2,1,1884263480109,0,1,1,-229602450150,7,3,1,1883201207813] ++ [0,2,5,3186816888,3,-344403675225,11,3,1,1767337710442,0,1,3,3186816888,15,4,1,2298679206791,0,2,11,-2125365985396,7,-1661911995912,21,3,1,175806153154,0,1,5,5125371980865,23,4,1,174743880858,0,2,21,4249089184,7,6833829307820,31,5,1,590221879836,0,2]) ++ ([23,-2077389994890,15,8542286634775,47,5,1,3867347008101,0,1,15,-7843339006550,63,6,1,2252951694833,0,2,47,9686371879608,31,-9976378889982,111,6,1,2480162094551,0,1,47,8323109481300,127,7,1,865766781283,0,2,111,11300767192876,63,9710294394850,191,7,1,1939487770655,0,1,63,2194247469246] ++ ([255,8,1,552302857105,0,2,191,11097479308400,127,2507711393424,271,5,1,1746376349686,0,1,15,6907234532137,287,6,1,37919022731,0,2,271,10250743961730,31,7459537389242,303,6,1,3315044150996,0,2,271,-9412006807860,47,7459537389242,319,7,1,1700648837728,0,3,303,11300767192876,287,-11639108704979] ++ [63,8011840246347,367,7,1,1927859237446,0,2,303,9710294394850,111,8011840246347,383,8,1,313463924178,0,3,367,12915162506144,319,11097479308400,127,8564143103452,447,8,1,1387184913550,0,2,319,2507711393424,191,4418422856840,511,9,1,0,0,3,447,12484664221950,383,2821175317602,255,4970725713945])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511],25,511,-17224609381568,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1770524527330,0,10036043509542,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511]⟩] [⟨1,1769462255034,0,10034981237246,[(0, 1062272296)],[1,3,5,7,11,15,21,23,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511]⟩]) (HAppend.hAppend [⟨2,1769462255034,0,11626512794534,[(0, 1062272296)],[2,3,7,11,15,23,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511]⟩] (HAppend.hAppend [⟨3,1768399982738,0,11624388249942,[(2, 2124544592),(1, 2124544592)],[3,7,11,15,23,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1884263480109,0,10264583687396,[(1, -229602450150)],[5,7,15,21,23,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1883201207813,0,11968791925167,[(5, 3186816888),(3, -344403675225)],[7,15,23,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,1767337710442,0,13629273261616,[(3, 3186816888)],[11,15,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,2298679206791,0,15754639247012,[(11, -2125365985396),(7, -1661911995912)],[15,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,175806153154,0,5139211706531,[(5, 5125371980865)],[21,23,31,63,127,191,255,287,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,174743880858,0,5134962617347,[(21, 4249089184),(7, 6833829307820)],[23,31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,590221879836,0,7212352612237,[(23, -2077389994890),(15, 8542286634775)],[31,63,127,191,255,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,3867347008101,0,26875103381827,[(15, -7843339006550)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,2252951694833,0,17188731502219,[(47, 9686371879608),(31, -9976378889982)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 47 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,2480162094551,0,18779204300245,[(47, 8323109481300)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,865766781283,0,7478437107369,[(111, 11300767192876),(63, 9710294394850)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,1939487770655,0,16068205022345,[(63, 2194247469246)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨16,552302857105,0,4970725713945,[(191, 11097479308400),(127, 2507711393424)],[255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,1746376349686,0,12530289882753,[(15, 6907234532137)],[271,287,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,37919022731,0,2279545921023,[(271, 10250743961730),(31, 7459537389242)],[287,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,3315044150996,0,25219421818878,[(271, -9412006807860),(47, 7459537389242)],[303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,1700648837728,0,13918654626002,[(303, 11300767192876),(287, -11639108704979),(63, 8011840246347)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨21,1927859237446,0,15736337823746,[(303, 9710294394850),(111, 8011840246347)],[367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,313463924178,0,2821175317602,[(367, 12915162506144),(319, 11097479308400),(127, 8564143103452)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,1387184913550,0,12484664221950,[(319, 2507711393424),(191, 4418422856840)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 12484664221950),(383, 2821175317602),(255, 4970725713945)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,111,127,191,255,271,287,303,319,367,383,447]⟩
def initial : Sparse.Cells := [(24, 157, 162530282444499),(23, 52, -572607085951984),(22, 72, -47380413941316),(21, 15, -163645535940538),(20, 38, -477394365875898),(19, 10, -206951978818067),(18, 14, -49585162974341),(17, 5, -61718382015771),(16, 33, -233843328631130),(15, 14, -252363673021958),(14, 19, -184490882401828),(13, 5, -93855702302706),(12, 14, -283083137591402),(11, 5, -135471249709206),(10, 9, -106256337270398),(9, 4, -44403655788257),(8, 1, -12327777578557),(7, 5, -96254554676456),(6, 2, -34436471495584),(5, 3, -52581615222344),(4, 1, -17453149559422),(3, 2, -34442845129360),(2, 1, -17223547109272),(1, 1, -17223547109272),(0, 1, -17224609381568)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,25,[]⟩,⟨5,51,[48]⟩]
def batchB002 : List Choice := [⟨7,21,[]⟩,⟨11,9,[]⟩,⟨15,10,[]⟩]
def batchB005 : List Choice := [⟨21,71,[1,37,40,55,68,69]⟩]
def batchB006 : List Choice := [⟨23,27,[24,25]⟩,⟨31,10,[7,8]⟩,⟨47,6,[]⟩,⟨63,5,[4]⟩,⟨111,5,[3,4]⟩,⟨127,4,[2,3]⟩,⟨191,3,[2]⟩,⟨255,3,[1,2]⟩,⟨271,2,[]⟩,⟨287,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB005 batchB006))⟩
end NOTTKernel.R09616

namespace NOTTKernel.R09616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09616

namespace NOTTKernel.R09616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09616

namespace NOTTKernel.R09616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09616

namespace NOTTKernel.R09616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09616

namespace NOTTKernel.R09616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09616

namespace NOTTKernel.R09616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09616

namespace NOTTKernel.R09616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09616

namespace NOTTKernel.R09616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB005 passB006))
end NOTTKernel.R09616

namespace NOTTKernel.R09616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,47,63,15],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09616
