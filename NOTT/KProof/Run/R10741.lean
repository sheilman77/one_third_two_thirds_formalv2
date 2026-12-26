import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10741
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,63,7],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10047901591197,[],[[185620636100500000,3,6,7,6],[40718968194970000,7,7,8],[8143793638994000000,32,8,500,4721,9442,3],[53223990220000000,1,0],[53223990220000000,1,1],[53223990220000000,1,2],[53223990220000000,1,3],[53223990220000000,1,4],[53223990220000000,1,5],[53223990220000000,1,6],[53223990220000000,1,7],[53223990220000000,1,8]]⟩
def wire : List Int := (([9,7,-34030722422819,21,0,0,0,4119798410693,0,0,1,1,0,4114476011671,0,1,0,5322399022,2,1,0,4114476011671,0,1,0,5322399022,3,2,1,4109153612649,0,2,2,10644798044,1,10644798044,5,2,1,4109153612649,0,1,1,10644798044,7,3,1,5115901168113] ++ [0,2,5,-3020242666392,3,-3020242666392,15,4,1,5110578769091,0,1,7,21289596088,31,5,1,5277883561643,0,1,15,-836523962760,63,6,1,5272561162621,0,1,31,31934394132,95,6,1,3243727610043,0,1,31,12204935709600,127,7,1,3238405211021,0,2,95,37256793154,63,14239091661200]) ++ ([191,7,1,2039478350622,0,1,63,22631579683993,255,8,1,5322399022,0,2,191,16273247612800,127,25864662495992,263,4,1,5110578769091,0,1,7,21289596088,271,5,1,5105256370069,0,2,263,26611995110,15,26611995110,287,6,1,5272561162621,0,2,271,-1003828755312,31,31934394132,319,7] ++ ([1,5267238763599,0,2,287,37256793154,63,37256793154,351,7,1,3238405211021,0,2,287,14239091661200,95,37256793154,383,8,1,3233082811999,0,3,351,42579192176,319,16273247612800,127,42579192176,447,8,1,2034155951600,0,2,319,25864662495992,191,42579192176,511,9,1,0,0,3,447,18307403564400] ++ [383,29097745307991,255,47901591198])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511],21,511,-34030722422819,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4119798410693,0,34335246753946,[],[0,1,2,3,5,7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511]⟩] [⟨1,4114476011671,0,34329924354924,[(0, 5322399022)],[1,3,5,7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,4114476011671,0,34329924354924,[(0, 5322399022)],[2,3,7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511]⟩] [⟨3,4109153612649,0,34319279556880,[(2, 10644798044),(1, 10644798044)],[3,7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4109153612649,0,34319279556880,[(1, 10644798044)],[5,7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,5115901168113,0,37339522223272,[(5, -3020242666392),(3, -3020242666392)],[7,15,31,63,95,127,191,255,263,271,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,5110578769091,0,37318232627184,[(7, 21289596088)],[15,31,63,95,127,191,255,271,287,319,351,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨7,5277883561643,0,38154756589944,[(15, -836523962760)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨8,5272561162621,0,38952728887991,[(31, 31934394132)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨9,3243727610043,0,25949820880344,[(31, 12204935709600)],[95,127,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨10,3238405211021,0,25912564087190,[(95, 37256793154),(63, 14239091661200)],[127,255,383,511]⟩] (List.replicate 63 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,2039478350622,0,16321149203998,[(63, 22631579683993)],[191,255,447,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨12,5322399022,0,47901591198,[(191, 16273247612800),(127, 25864662495992)],[255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,5110578769091,0,42402199401165,[(7, 21289596088)],[263,271,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,5105256370069,0,42375587406055,[(263, 26611995110),(15, 26611995110)],[271,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,5272561162621,0,43379416161367,[(271, -1003828755312),(31, 31934394132)],[287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,5267238763599,0,44172066060392,[(287, 37256793154),(63, 37256793154)],[319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,3238405211021,0,29140324500167,[(287, 14239091661200),(95, 37256793154)],[351,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3233082811999,0,29097745307991,[(351, 42579192176),(319, 16273247612800),(127, 42579192176)],[383,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨19,2034155951600,0,18307403564400,[(319, 25864662495992),(191, 42579192176)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨20,0,0,0,[(447, 18307403564400),(383, 29097745307991),(255, 47901591198)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,95,127,191,255,263,271,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(20, 54, 273398294075994),(19, 15, -189464723021460),(18, 30, -695997335322690),(17, 12, -290072738248998),(16, 12, -454408256007816),(15, 9, -341400443931609),(14, 6, -221922577805682),(13, 3, -111041124888171),(12, 9, 10885825393632),(11, 3, -45560154542076),(10, 6, -147561737878644),(9, 3, -76935889647651),(8, 3, -113454893594055),(7, 3, -113550696776451),(6, 3, -111041124888171),(5, 3, -111104993676435),(4, 1, -34014755225753),(3, 2, -68029510451506),(2, 1, -34025400023797),(1, 1, -34025400023797),(0, 1, -34030722422819)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10741

namespace NOTTKernel.R10741
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10741

namespace NOTTKernel.R10741
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10741

namespace NOTTKernel.R10741
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10741

namespace NOTTKernel.R10741
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10741

namespace NOTTKernel.R10741
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10741

namespace NOTTKernel.R10741
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,63,7],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10741
