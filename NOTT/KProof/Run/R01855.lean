import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,2,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10040165702648,[],[[12246590858170000,7,2,3],[175506818283700000,4,3,4],[35101363656730000,7,4,5],[17608061403580000000,1,6],[1755068182837000000000,5,5,6],[57379575210000000,1,0],[57379575210000000,1,1],[57379575210000000,1,2],[57379575210000000,1,3],[57379575210000000,1,4],[57379575210000000,1,5]]⟩
def wire : List Int := (([7,2,-12627715063777,27,0,0,0,1795233885480,0,0,1,1,0,2221653907450,0,1,0,-426420021970,2,1,1,4544777468196,0,1,0,-2749543582716,3,2,1,4971197490166,0,2,2,-852840043940,1,-5499087165432,5,2,1,686867848333,0,1,1,3069572118234,7,3,1,3436411431049] ++ ([0,2,5,-8248630748148,3,4604358177351,9,2,1,1557737889199,0,1,1,1327832036502,11,3,1,4307281471915,0,2,9,-8248630748148,3,1991748054753,13,3,1,22951830082,0,2,9,4604358177351,5,1991748054753,15,4,1,2772495412798,0,3,13,-10998174330864,11,6139144236468,7,2655664073004,18,2] ++ [1,1783757970441,0,1,2,5522038995510,19,3,1,2210177992411,0,2,18,-1279260065910,3,8283058493265,23,4,1,675391933294,0,2,19,6139144236468,7,11044077991020,27,4,1,1546261974160,0,2,19,2655664073004,11,11044077991020,31,5,1,11475915043,0,3,27,7673930295585,23,3319580091255,15,13805097488775])) ++ ([34,2,1,4539039510674,0,1,2,11475915044,35,3,1,4965459532644,0,2,34,-1279260065910,3,17213872566,39,4,1,3430673473527,0,2,35,6139144236468,7,22951830088,43,4,1,4301543514393,0,2,35,2655664073004,11,22951830088,47,5,1,2766757455276,0,3,43,7673930295585,39,3319580091255] ++ ([15,28689787610,50,3,1,1778020012919,0,2,34,8283058493265,18,17213872566,51,4,1,2204440034889,0,3,50,-1705680087880,35,11044077991020,19,22951830088,55,5,1,669653975772,0,3,51,7673930295585,39,13805097488775,23,28689787610,59,5,1,1540524016638,0,3,51,3319580091255,43,13805097488775,27,28689787610] ++ [63,6,1,5737957521,0,4,59,9208716354702,55,3983496109506,47,16566116986530,31,34427745132,119,6,1,663916018251,0,1,55,34427745126,127,7,1,0,0,2,119,4647412127757,63,40165702647])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,119,127],27,127,-12627715063777,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1795233885480,0,7516416756707,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,119,127]⟩] [⟨1,2221653907450,0,7942836778677,[(0, -426420021970)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,119,127]⟩]) (HAppend.hAppend [⟨2,4544777468196,0,13776096705102,[(0, -2749543582716)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,119,127]⟩] (HAppend.hAppend [⟨3,4971197490166,0,17816376268767,[(2, -852840043940),(1, -5499087165432)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,686867848333,0,4873264660443,[(1, 3069572118234)],[5,7,13,15,23,31,39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3436411431049,0,14438251530054,[(5, -8248630748148),(3, 4604358177351)],[7,15,23,31,39,47,55,63,119,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,1557737889199,0,7485874783041,[(1, 1327832036502)],[9,11,13,15,27,31,43,47,59,63,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4307281471915,0,18792601734384,[(9, -8248630748148),(3, 1991748054753)],[11,15,27,31,43,47,59,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,22951830082,0,2881516605690,[(9, 4604358177351),(5, 1991748054753)],[13,15,31,47,63,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,2772495412798,0,13879690936554,[(13, -10998174330864),(11, 6139144236468),(7, 2655664073004)],[15,31,47,63,127]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,1783757970441,0,8254057709592,[(2, 5522038995510)],[18,19,23,27,31,50,51,55,59,63,119,127]⟩] (HAppend.hAppend [⟨11,2210177992411,0,9533317775502,[(18, -1279260065910),(3, 8283058493265)],[19,23,27,31,51,55,59,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,675391933294,0,3394173539034,[(19, 6139144236468),(7, 11044077991020)],[23,31,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1546261974160,0,7748523743364,[(19, 2655664073004),(11, 11044077991020)],[27,31,59,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,11475915043,0,74593447779,[(27, 7673930295585),(23, 3319580091255),(15, 13805097488775)],[31,63,127]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend [⟨15,4539039510674,0,18274970513123,[(2, 11475915044)],[34,35,39,43,47,50,51,55,59,63,119,127]⟩] (HAppend.hAppend [⟨16,4965459532644,0,22741670098758,[(34, -1279260065910),(3, 17213872566)],[35,39,43,47,51,55,59,63,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,3430673473527,0,17828759300928,[(35, 6139144236468),(7, 22951830088)],[39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,4301543514393,0,23053979546124,[(35, 2655664073004),(11, 22951830088)],[43,47,59,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,2766757455276,0,16606282689177,[(43, 7673930295585),(39, 3319580091255),(15, 28689787610)],[47,63,127]⟩] (List.replicate 2 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1778020012919,0,9991912019858,[(34, 8283058493265),(18, 17213872566)],[50,51,55,59,63,119,127]⟩] (HAppend.hAppend [⟨21,2204440034889,0,11697592107738,[(50, -1705680087880),(35, 11044077991020),(19, 22951830088)],[51,55,59,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨22,669653975772,0,4023661812153,[(51, 7673930295585),(39, 13805097488775),(23, 28689787610)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,1540524016638,0,9248882057349,[(51, 3319580091255),(43, 13805097488775),(27, 28689787610)],[59,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨24,5737957521,0,40165702647,[(59, 9208716354702),(55, 3983496109506),(47, 16566116986530),(31, 34427745132)],[63,127]⟩] (List.replicate 55 (default : Site)))) (HAppend.hAppend [⟨25,663916018251,0,4647412127757,[(55, 34427745126)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,0,0,0,[(119, 4647412127757),(63, 40165702647)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,119]⟩
def initial : Sparse.Cells := [(26, 100, 358101064576285),(25, 20, -21119160858165),(24, 80, 283058726667550),(23, 20, -91477319029965),(22, 20, -21807715760685),(21, 8, -67876620394851),(20, 2, -16920730016601),(19, 20, -209966952838920),(18, 6, -94132846914062),(17, 6, -76715446096742),(16, 3, -51393935993839),(15, 1, -15365782731449),(14, 20, 10455570379720),(13, 6, -39027216109402),(12, 6, -21609815292082),(11, 3, -29351683671975),(10, 1, -9855219650983),(9, 8, -105309240450036),(8, 2, -15114759784654),(7, 3, -50774758629499),(6, 1, -11726303049245),(5, 3, -43807798302571),(4, 1, -9984562967513),(3, 2, -34783320941612),(2, 1, -15377258646493),(1, 1, -13054135085747),(0, 1, -12627715063777)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨18,0,[]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨50,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R01855

namespace NOTTKernel.R01855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01855

namespace NOTTKernel.R01855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01855

namespace NOTTKernel.R01855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01855

namespace NOTTKernel.R01855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01855

namespace NOTTKernel.R01855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R01855

namespace NOTTKernel.R01855
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,2,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01855
