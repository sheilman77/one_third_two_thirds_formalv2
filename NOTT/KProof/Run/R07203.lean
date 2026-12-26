import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07203
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10013356597816,[],[[224885095206850000,2,5,6],[275114904793150000000,25,7,20,173],[16695747270000000,1,0],[16695747270000000,1,1],[16695747270000000,1,2],[16695747270000000,1,3],[16695747270000000,1,4],[16695747270000000,1,5],[16695747270000000,1,6],[16695747270000000,1,7]]⟩
def wire : List Int := (([8,1,-44683750631846,19,0,0,0,5515654693679,0,0,1,1,1,5513985118952,0,1,0,1669574727,2,1,1,5513985118952,0,1,0,1669574727,3,2,1,5512315544225,0,2,2,3339149454,1,3339149454,5,2,1,5512315544225,0,1,1,3339149454,7,3,1,5510645969498] ++ [0,2,5,5008724181,3,5008724181,11,3,1,5510645969498,0,1,3,5008724181,15,4,1,5508976394771,0,2,11,6678298908,7,6678298908,21,3,1,5510645969498,0,1,5,5008724181,23,4,1,5508976394771,0,2,21,6678298908,7,6678298908,31,5,1,5507306820044,0,2]) ++ ([23,8347873635,15,8347873635,47,5,1,1009604915907,0,1,15,22496857394320,63,6,1,1007935341180,0,2,47,10017448362,31,26996228873184,85,4,1,10006678298908,0,1,21,-17984129317640,87,5,1,10005008724181,0,2,85,8347873635,23,-22480161647050,95,6,1,10003339149454,0,2,87,10017448362] ++ [31,-26976193976460,127,7,1,5503967670590,0,2,95,31495600352048,63,-31472226305870,223,7,1,4499371478864,0,1,95,38527773694130,255,8,1,0,0,2,223,35994971830912,127,44031741364720]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,223,255],19,255,-44683750631846,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5515654693679,0,35083085648802,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,223,255]⟩] [⟨1,5513985118952,0,35081416074075,[(0, 1669574727)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,223,255]⟩]) (HAppend.hAppend [⟨2,5513985118952,0,35081416074075,[(0, 1669574727)],[2,3,7,11,15,23,31,47,63,87,95,127,223,255]⟩] [⟨3,5512315544225,0,35078076924621,[(2, 3339149454),(1, 3339149454)],[3,7,11,15,23,31,47,63,87,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5512315544225,0,35078076924621,[(1, 3339149454)],[5,7,15,21,23,31,47,63,85,87,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,5510645969498,0,35073068200440,[(5, 5008724181),(3, 5008724181)],[7,15,23,31,47,63,87,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,5510645969498,0,35073068200440,[(3, 5008724181)],[11,15,31,47,63,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5508976394771,0,35066389901532,[(11, 6678298908),(7, 6678298908)],[15,31,47,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,5510645969498,0,39570770104577,[(5, 5008724181)],[21,23,31,63,85,87,95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,5508976394771,0,39564091805669,[(21, 6678298908),(7, 6678298908)],[23,31,63,87,95,127,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,5507306820044,0,39555743932034,[(23, 8347873635),(15, 8347873635)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,1009604915907,0,12569532507212,[(15, 22496857394320)],[47,63,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1007935341180,0,12559515058850,[(47, 10017448362),(31, 26996228873184)],[63,127,255]⟩] (List.replicate 21 (default : Site))) (HAppend.hAppend [⟨13,10006678298908,0,74541110847039,[(21, -17984129317640)],[85,87,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,10005008724181,0,74532762973404,[(85, 8347873635),(23, -22480161647050)],[87,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,10003339149454,0,74522745525042,[(87, 10017448362),(31, -26976193976460)],[95,127,223,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,5503967670590,0,44031741364720,[(95, 31495600352048),(63, -31472226305870)],[127,255]⟩] (List.replicate 95 (default : Site))) (HAppend.hAppend [⟨17,4499371478864,0,35994971830912,[(95, 38527773694130)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(223, 35994971830912),(127, 44031741364720)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,223]⟩
def initial : Sparse.Cells := [(18, 42, 54966423962373),(17, 14, -436513570680972),(16, 28, -1245338369201583),(15, 14, -975902402398792),(14, 5, -331238380753993),(13, 1, -62657862501124),(12, 14, -269763203449283),(11, 5, -110850987451280),(10, 9, -401928363098469),(9, 4, -178668219538304),(8, 1, -44673733183484),(7, 5, -223335274422880),(6, 2, -89347466366968),(5, 3, -134021199550452),(4, 1, -44678741907665),(3, 2, -89357483815330),(2, 1, -44682081057119),(1, 1, -44682081057119),(0, 1, -44683750631846)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,13,[]⟩,⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,10,[]⟩,⟨7,8,[]⟩,⟨11,7,[]⟩,⟨15,6,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07203

namespace NOTTKernel.R07203
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07203

namespace NOTTKernel.R07203
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07203

namespace NOTTKernel.R07203
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07203

namespace NOTTKernel.R07203
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07203

namespace NOTTKernel.R07203
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07203

namespace NOTTKernel.R07203
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07203
