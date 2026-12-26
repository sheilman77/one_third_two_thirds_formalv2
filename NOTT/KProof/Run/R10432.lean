import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,63,63],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005151637782,[],[[446880558422200000,0,4,5],[69786327136450000,2,4,5],[137985837525800000,4,6,7],[13598829550620000,7,7,8],[6978632713645000000,32,8,200,1849,9245,3],[5724041980000000,1,0],[5724041980000000,1,1],[5724041980000000,1,2],[5724041980000000,1,3],[5724041980000000,1,4],[5724041980000000,1,5],[5724041980000000,1,6],[5724041980000000,1,7],[5724041980000000,1,8]]⟩
def wire : List Int := (([9,7,-12510155162042,19,0,0,0,1400878180509,0,0,1,1,0,1400305776311,0,1,0,572404198,2,1,0,1400305776311,0,1,0,572404198,3,2,1,1399733372113,0,2,2,1144808396,1,1144808396,5,2,1,1399733372113,0,1,1,1144808396,7,3,1,1399160967915] ++ [0,2,5,1717212594,3,1717212594,15,4,1,1398588563717,0,1,7,2289616792,23,4,1,2862020988,0,1,7,5585195787708,31,5,1,2289616790,0,2,23,2862020990,15,6981494734635,47,5,1,2894196391967,0,1,15,-3009233557028,63,6,1,1936350043240,0,2,47,5747078092362]) ++ ([31,-11604362558700,111,6,1,1413311922793,0,1,47,8885306815044,127,7,1,455465574066,0,2,111,6704924441089,63,10366191284218,191,7,1,1517300461039,0,1,63,2933347075407,255,8,1,36415991865,0,2,191,11847075753392,127,3352396657608,319,7,1,1899934051375,0,1,63,254911943055,383,8] ++ [1,419049582201,0,2,319,11847075753392,127,291327934920,447,8,1,1480884469174,0,2,319,3352396657608,191,291327934920,511,9,1,0,0,3,447,13327960222566,383,3771446239809,255,327743926785]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,191,255,319,383,447,511],19,511,-12510155162042,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1400878180509,0,8033461543797,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,191,255,319,383,447,511]⟩] [⟨1,1400305776311,0,8032889139599,[(0, 572404198)],[1,3,5,7,15,23,31,47,63,111,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,1400305776311,0,8032889139599,[(0, 572404198)],[2,3,7,15,23,31,47,63,111,127,191,255,319,383,447,511]⟩] [⟨3,1399733372113,0,8031744331203,[(2, 1144808396),(1, 1144808396)],[3,7,15,23,31,47,63,111,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1399733372113,0,8031744331203,[(1, 1144808396)],[5,7,15,23,31,47,63,111,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1399160967915,0,8030027118609,[(5, 1717212594),(3, 1717212594)],[7,15,23,31,47,63,111,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,1398588563717,0,9423464044546,[(7, 2289616792)],[15,31,47,63,111,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,2862020988,0,2444831330901,[(7, 5585195787708)],[23,31,63,127,191,255,319,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,2289616790,0,2441969309911,[(23, 2862020990),(15, 6981494734635)],[31,63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,2894196391967,0,19270371840526,[(15, -3009233557028)],[47,63,111,127,191,255,319,383,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,1936350043240,0,14046331868611,[(47, 5747078092362),(31, -11604362558700)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 47 (default : Site))) (HAppend.hAppend [⟨11,1413311922793,0,10385065025482,[(47, 8885306815044)],[111,127,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,455465574066,0,3680140584393,[(111, 6704924441089),(63, 10366191284218)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨13,1517300461039,0,12174819680177,[(63, 2933347075407)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,36415991865,0,327743926785,[(191, 11847075753392),(127, 3352396657608)],[255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨15,1899934051375,0,15618521993201,[(63, 254911943055)],[319,383,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,419049582201,0,3771446239809,[(319, 11847075753392),(127, 291327934920)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,1480884469174,0,13327960222566,[(319, 3352396657608),(191, 291327934920)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(447, 13327960222566),(383, 3771446239809),(255, 327743926785)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,111,127,191,255,319,383,447]⟩
def initial : Sparse.Cells := [(18, 60, 42686964148506),(17, 18, -211013613595356),(16, 21, -66562220312112),(15, 9, -133956525559638),(14, 21, -5723479448688),(13, 9, -109850609368470),(12, 12, -42725311752042),(11, 3, -19885073586138),(10, 9, -136250733047133),(9, 3, -46540994031270),(8, 6, -37324797940749),(7, 3, -20764574847438),(6, 3, -37513293360186),(5, 3, -37520162210562),(4, 1, -12508437949448),(3, 2, -25016875898896),(2, 1, -12509582757844),(1, 1, -12509582757844),(0, 1, -12510155162042)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,23,[]⟩,⟨5,23,[]⟩,⟨7,15,[]⟩,⟨15,4,[]⟩]
def batchB004 : List Choice := [⟨23,45,[1,12,14,15,16,17,18,21,22,23,24,31,33,34,35,36,37,40,41,42,43,44]⟩,⟨31,3,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R10432

namespace NOTTKernel.R10432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10432

namespace NOTTKernel.R10432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10432

namespace NOTTKernel.R10432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10432

namespace NOTTKernel.R10432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10432

namespace NOTTKernel.R10432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10432

namespace NOTTKernel.R10432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R10432

namespace NOTTKernel.R10432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,63,63],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10432
