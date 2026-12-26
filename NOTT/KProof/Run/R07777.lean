import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07777
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10018064735904,[],[[38417631927430000,7,5,6],[1915563707210000000000,5,6,7],[1158236807257000,12,4,6],[154221814639500000000,25,7,20,173],[22580919880000000,1,0],[22580919880000000,1,1],[22580919880000000,1,2],[22580919880000000,1,3],[22580919880000000,1,4],[22580919880000000,1,5],[22580919880000000,1,6],[22580919880000000,1,7]]⟩
def wire : List Int := (([8,1,-23925819940204,16,0,0,0,3102501028693,0,0,1,1,1,3100242936705,0,1,0,2258091988,2,1,1,3100242936705,0,1,0,2258091988,3,2,1,3097984844717,0,2,2,4516183976,1,4516183976,5,2,1,3097984844717,0,1,1,4516183976,7,3,1,3095726752729] ++ [0,2,5,6774275964,3,6774275964,15,4,1,5963902609508,0,1,7,-11472703427116,23,4,1,1935231853484,0,1,7,4641979596980,31,5,1,4803407710263,0,2,23,-14340879283895,15,5802474496225,47,5,1,1165011083221,0,1,15,23994457631435,63,6,1,4516183976,0,2,47,6962969395470]) ++ ([31,28793349157722,79,5,1,7130517103100,0,1,15,-5833072467960,95,6,1,5970022203855,0,2,79,6962969395470,31,-6999686961552,111,6,1,2331625576813,0,2,79,28793349157722,47,-6999686961552,127,7,1,1171130677568,0,3,111,8123464294715,95,33592240684009,63,-8166301455144,255,8,1,0,0,1] ++ [127,9369045420544]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,255],16,255,-23925819940204,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3102501028693,0,20310741988135,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend [⟨1,3100242936705,0,20308483896147,[(0, 2258091988)],[1,3,5,7,15,23,31,47,63,79,95,111,127,255]⟩] [⟨2,3100242936705,0,20308483896147,[(0, 2258091988)],[2,3,7,15,23,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,3097984844717,0,20303967712171,[(2, 4516183976),(1, 4516183976)],[3,7,15,23,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3097984844717,0,20303967712171,[(1, 4516183976)],[5,7,15,23,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3095726752729,0,20297193436207,[(5, 6774275964),(3, 6774275964)],[7,15,23,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5963902609508,0,32160170992305,[(7, -11472703427116)],[15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,1935231853484,0,15655213839227,[(7, 4641979596980)],[23,31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,4803407710263,0,29996093123122,[(23, -14340879283895),(15, 5802474496225)],[31,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,1165011083221,0,8165713360870,[(15, 23994457631435)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,4516183976,0,1202743965400,[(47, 6962969395470),(31, 28793349157722)],[63,127,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,7130517103100,0,46285858872981,[(15, -5833072467960)],[79,95,111,127,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,5970022203855,0,42961286104553,[(79, 6962969395470),(31, -6999686961552)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,2331625576813,0,17492509715259,[(79, 28793349157722),(47, -6999686961552)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1171130677568,0,9369045420544,[(111, 8123464294715),(95, 33592240684009),(63, -8166301455144)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨15,0,0,0,[(127, 9369045420544)],[255]⟩])))))).toArray,[1,2,3,5,7,15,23,31,47,63,79,95,111,127]⟩
def initial : Sparse.Cells := [(15, 24, 45538689889479),(14, 24, -179318400203577),(13, 6, -92444706813417),(12, 9, -334344369616032),(11, 3, -123654141850056),(10, 9, -30103562602203),(9, 3, -34171551551871),(8, 6, -189581014183074),(7, 3, -57810875373888),(6, 3, -106154924446176),(5, 3, -71736814164828),(4, 1, -23919045664240),(3, 2, -47838091328480),(2, 1, -23923561848216),(1, 1, -23923561848216),(0, 1, -23925819940204)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,5,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨15,0,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07777

namespace NOTTKernel.R07777
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07777

namespace NOTTKernel.R07777
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07777

namespace NOTTKernel.R07777
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07777

namespace NOTTKernel.R07777
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07777

namespace NOTTKernel.R07777
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07777

namespace NOTTKernel.R07777
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07777
