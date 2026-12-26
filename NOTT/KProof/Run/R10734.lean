import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,31,31,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010782418320,[],[[47961094172880000,7,5,6],[20389058271200000,3,7,8,7],[1755770012858000000000,5,6,8],[16221149935710000000,32,8,200,1849,9245,3],[11980464800000000,1,0],[11980464800000000,1,1],[11980464800000000,1,2],[11980464800000000,1,3],[11980464800000000,1,4],[11980464800000000,1,5],[11980464800000000,1,6],[11980464800000000,1,7],[11980464800000000,1,8]]⟩
def wire : List Int := (([9,7,-28373620487959,17,0,0,0,3255012405460,0,0,1,1,0,3253814358980,0,1,0,1198046480,2,1,0,3253814358980,0,1,0,1198046480,3,2,1,3252616312500,0,2,2,2396092960,1,2396092960,5,2,1,3252616312500,0,1,1,2396092960,7,3,1,3251418266020] ++ [0,2,5,3594139440,3,3594139440,15,4,1,3250220219540,0,1,7,4792185920,31,5,1,6215827005778,0,1,15,-14828033931190,63,6,1,226446546344,0,1,31,35936282756604,95,6,1,7499198350870,0,1,31,-7700228070552,127,7,1,1509817891436,0,2,95,41925663216038,63,-8983599415644]) ++ ([159,6,1,5991776552394,0,1,31,1344302720304,191,7,1,2396092960,0,2,159,41925663216038,63,1568353173688,223,7,1,7275147897486,0,2,159,-8983599415644,95,1568353173688,255,8,1,1285767438052,0,3,223,47915043675472,191,-10266970760736,127,1792403627072,383,8,1,224050453384,0,1,127,10286139504416] ++ [511,9,1,0,0,2,383,2016454080456,255,11571906942468]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,95,127,159,191,223,255,383,511],17,511,-28373620487959,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3255012405460,0,23993518645634,[],[0,1,2,3,5,7,15,31,63,95,127,159,191,223,255,383,511]⟩] (HAppend.hAppend [⟨1,3253814358980,0,23992320599154,[(0, 1198046480)],[1,3,5,7,15,31,63,95,127,159,191,223,255,383,511]⟩] [⟨2,3253814358980,0,23992320599154,[(0, 1198046480)],[2,3,7,15,31,63,95,127,159,191,223,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3252616312500,0,23989924506194,[(2, 2396092960),(1, 2396092960)],[3,7,15,31,63,95,127,159,191,223,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3252616312500,0,23989924506194,[(1, 2396092960)],[5,7,15,31,63,95,127,159,191,223,255,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3251418266020,0,23986330366754,[(5, 3594139440),(3, 3594139440)],[7,15,31,63,95,127,159,191,223,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,3250220219540,0,23981538180834,[(7, 4792185920)],[15,31,63,95,127,159,191,223,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,6215827005778,0,38809572112024,[(15, -14828033931190)],[31,63,95,127,159,191,223,255,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨8,226446546344,0,2873289355420,[(31, 35936282756604)],[63,127,191,255,383,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,7499198350870,0,54228256800910,[(31, -7700228070552)],[95,127,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,1509817891436,0,12302593584872,[(95, 41925663216038),(63, -8983599415644)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,5991776552394,0,43230599397770,[(31, 1344302720304)],[159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,2396092960,0,1304936181732,[(159, 41925663216038),(63, 1568353173688)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,7275147897486,0,59486950617940,[(159, -8983599415644),(95, 1568353173688)],[223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,1285767438052,0,11571906942468,[(223, 47915043675472),(191, -10266970760736),(127, 1792403627072)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,224050453384,0,2016454080456,[(127, 10286139504416)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,0,0,0,[(383, 2016454080456),(255, 11571906942468)],[511]⟩])))))).toArray,[3,5,7,15,31,63,95,127,159,191,223,255,383]⟩
def initial : Sparse.Cells := [(16, 24, 50279572562094),(15, 6, -13886851240260),(14, 18, -156226625644806),(13, 6, -300451558502706),(12, 6, -16814238126192),(11, 3, -125536113702135),(10, 6, -75603688266756),(9, 3, -152669706074703),(8, 3, -21760173593235),(7, 3, -129569021863047),(6, 3, -85084920069477),(5, 3, -85099296627237),(4, 1, -28370026348519),(3, 2, -56740052697038),(2, 1, -28372422441479),(1, 1, -28372422441479),(0, 1, -28373620487959)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,7,[]⟩,⟨5,7,[]⟩,⟨7,6,[]⟩,⟨15,5,[]⟩,⟨31,4,[]⟩,⟨63,7,[6]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨383,1,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10734

namespace NOTTKernel.R10734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10734

namespace NOTTKernel.R10734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10734

namespace NOTTKernel.R10734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10734

namespace NOTTKernel.R10734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10734

namespace NOTTKernel.R10734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10734

namespace NOTTKernel.R10734
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,31,31,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10734
