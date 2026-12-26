import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01338
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,31,23,63,13],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10047612909754,[],[[47842464622440000,7,7,8],[43007356391600000,26,6,5000,37427],[250035837789900000000,26,8,20,177],[52903233060000000,1,0],[52903233060000000,1,1],[52903233060000000,1,2],[52903233060000000,1,3],[52903233060000000,1,4],[52903233060000000,1,5],[52903233060000000,1,6],[52903233060000000,1,7],[52903233060000000,1,8]]⟩
def wire : List Int := (([9,4,-43578367485582,26,0,0,0,5263366447509,0,0,1,1,1,5258076124203,0,1,0,5290323306,2,1,1,5258076124203,0,1,0,5290323306,3,2,1,5252785800897,0,2,2,10580646612,1,10580646612,5,2,1,5252785800897,0,1,1,10580646612,7,3,1,5247495477591] ++ ([0,2,5,15870969918,3,15870969918,9,2,1,5252785800897,0,1,1,10580646612,11,3,1,5247495477591,0,2,9,15870969918,3,15870969918,13,3,1,6436619935782,0,2,9,-3551502404655,5,-3551502404655,15,4,1,6431329612476,0,3,13,21161293224,11,-4735336539540,7,-4735336539540,23,4] ++ [1,5242205154285,0,1,7,21161293224,31,5,1,6426039289170,0,2,23,-5919170674425,15,26451616530,63,6,1,6420748965864,0,1,31,31741939836,87,5,1,5021878049021,0,1,23,1101635526320,95,6,1,6205712183906,0,2,87,-7103004809310,31,1321962631584,127,7,1,6200421860600,0,2])) ++ ([95,37032263142,63,1542289736848,191,7,1,442087722124,0,1,63,41850628706180,255,8,1,221760616860,0,2,191,1762616842112,127,47829289949920,269,4,1,6214859318922,0,1,13,887042467440,271,5,1,6209568995616,0,2,269,26451616530,15,1108803084300,287,6,1,6204278672310,0,2,271,31741939836] ++ ([31,1330563701160,319,7,1,6198988349004,0,2,287,37032263142,63,1552324318020,351,7,1,5983951567046,0,2,287,1542289736848,95,1552324318020,383,8,1,5978661243740,0,3,351,42322586448,319,1762616842112,127,1774084934880,447,8,1,220327105264,0,2,319,47829289949920,191,1774084934880,511,9,1,0] ++ [0,3,447,1982943947376,383,53807951193660,255,1995845551740])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,269,271,287,319,351,383,447,511],26,511,-43578367485582,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5263366447509,0,39773132086907,[],[0,1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,269,271,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨1,5258076124203,0,39767841763601,[(0, 5290323306)],[1,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,269,271,287,319,351,383,447,511]⟩] [⟨2,5258076124203,0,39767841763601,[(0, 5290323306)],[2,3,7,11,15,23,31,63,87,95,127,191,255,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend [⟨3,5252785800897,0,39757261116989,[(2, 10580646612),(1, 10580646612)],[3,7,11,15,23,31,63,87,95,127,191,255,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5252785800897,0,39757261116989,[(1, 10580646612)],[5,7,13,15,23,31,63,87,95,127,191,255,269,271,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5247495477591,0,39741390147071,[(5, 15870969918),(3, 15870969918)],[7,15,23,31,63,87,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,5252785800897,0,40946385575180,[(1, 10580646612)],[9,11,13,15,31,63,95,127,191,255,269,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5247495477591,0,40930514605262,[(9, 15870969918),(3, 15870969918)],[11,15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,6436619935782,0,45687012438026,[(9, -3551502404655),(5, -3551502404655)],[13,15,31,63,95,127,191,255,269,271,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,6431329612476,0,45665851144802,[(13, 21161293224),(11, -4735336539540),(7, -4735336539540)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5242205154285,0,39720228853847,[(7, 21161293224)],[23,31,63,87,95,127,191,255,287,319,351,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,6426039289170,0,45639399528272,[(23, -5919170674425),(15, 26451616530)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,6420748965864,0,45607657588436,[(31, 31741939836)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨13,5021878049021,0,42759162955492,[(23, 1101635526320)],[87,95,127,255,351,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,6205712183906,0,49862167764802,[(87, -7103004809310),(31, 1321962631584)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨15,6200421860600,0,49825135501660,[(95, 37032263142),(63, 1542289736848)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,442087722124,0,3757028882256,[(63, 41850628706180)],[191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,221760616860,0,1995845551740,[(191, 1762616842112),(127, 47829289949920)],[255,511]⟩] (List.replicate 13 (default : Site)))) (HAppend.hAppend [⟨18,6214859318922,0,49907459716804,[(13, 887042467440)],[269,271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,6209568995616,0,49881008100274,[(269, 26451616530),(15, 1108803084300)],[271,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,6204278672310,0,49849266160438,[(271, 31741939836),(31, 1330563701160)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,6198988349004,0,49812233897296,[(287, 37032263142),(63, 1552324318020)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,5983951567046,0,53850273780108,[(287, 1542289736848),(95, 1552324318020)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,5978661243740,0,53807951193660,[(351, 42322586448),(319, 1762616842112),(127, 1774084934880)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,220327105264,0,1982943947376,[(319, 47829289949920),(191, 1774084934880)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 1982943947376),(383, 53807951193660),(255, 1995845551740)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,63,87,95,127,191,255,269,271,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(25, 171, 878985282761732),(24, 43, -19492935346911),(23, 92, -4172592102050172),(22, 35, -1596372178615122),(21, 32, -1498251485519700),(20, 21, -984454152267591),(19, 10, -467408032764204),(18, 2, -92453912905758),(17, 36, -36378219257713),(16, 11, -71293662508331),(15, 25, -1180205590760614),(14, 14, -666038651273619),(13, 3, -127271486178606),(12, 11, -531650578276311),(11, 11, -531999739614507),(10, 3, -130576392757566),(9, 8, -383877447765906),(8, 2, -94227997840638),(7, 3, -130639876637238),(6, 1, -43562496515664),(5, 3, -130639876637238),(4, 1, -43562496515664),(3, 2, -87124993031328),(2, 1, -43573077162276),(1, 1, -43573077162276),(0, 1, -43578367485582)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,3,[1,2]⟩,⟨255,0,[]⟩,⟨269,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01338

namespace NOTTKernel.R01338
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01338

namespace NOTTKernel.R01338
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01338

namespace NOTTKernel.R01338
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01338

namespace NOTTKernel.R01338
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01338

namespace NOTTKernel.R01338
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01338

namespace NOTTKernel.R01338
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,31,23,63,13],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01338
