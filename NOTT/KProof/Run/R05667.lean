import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05667
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,7,127],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10051286184487,[],[[38459644912150000,7,4,5],[30770177543920000,7,5,6],[1291685348935000000000,5,6,7],[1785332405457000000,27,8688],[64107730610000000,1,0],[64107730610000000,1,1],[64107730610000000,1,2],[64107730610000000,1,3],[64107730610000000,1,4],[64107730610000000,1,5],[64107730610000000,1,6],[64107730610000000,1,7]]⟩
def wire : List Int := (([8,6,-13505113454638,25,0,0,0,1836618589943,-10711994432742,0,1,1,0,1830207816882,-10711994432742,1,0,6410773061,2,1,1,1830207816882,0,1,0,6410773061,3,2,1,1823797043821,0,2,2,12821546122,1,12821546122,5,2,1,1823797043821,-10711994432742,1,1,12821546122,7,3,1,4829778856842] ++ ([0,2,5,-9017945439063,3,-9017945439063,9,2,1,1823797043821,-10711994432742,1,1,12821546122,11,3,1,1817386270760,0,2,9,19232319183,3,19232319183,13,3,1,1817386270760,-10711994432742,2,9,19232319183,5,19232319183,15,4,1,4823368083781,0,3,13,-12023927252084,11,-12023927252084,7,25643092244,23,4] ++ [1,21489118275,0,1,7,19233158954268,31,5,1,15078345214,0,2,23,32053865305,15,24041448692835,39,4,1,4827522057750,0,1,7,9027196368,47,5,1,4821111284689,0,2,39,32053865305,15,11283995460,55,5,1,19232319183,0,2,39,24041448692835,23,11283995460,63,6,1,12821546122])) ++ ([0,3,55,38464638366,47,28849738431402,31,13540794552,71,4,1,5317015140303,0,1,7,-1948945133844,79,5,1,5310604367242,0,2,71,32053865305,15,-2436181417305,87,5,1,508725401736,0,2,71,24041448692835,23,-2436181417305,95,6,1,502314628675,0,3,87,38464638366,79,28849738431402,31,-2923417700766] ++ ([103,5,1,5314758341211,0,2,71,11283995460,39,-2436181417305,111,6,1,5308347568150,0,3,103,38464638366,79,13540794552,47,-2923417700766,119,6,1,506468602644,0,3,103,28849738431402,87,13540794552,55,-2923417700766,127,7,1,500057829583,0,4,119,44875411427,111,33658028169969,95,15797593644,63,-3410653984227] ++ [255,8,1,0,0,1,127,4000462636664])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255],25,255,-13505113454638,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1836618589943,-10711994432742,10869849146682,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] [⟨1,1830207816882,-10711994432742,10863438373621,[(0, 6410773061)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩]) (HAppend.hAppend [⟨2,1830207816882,0,10863438373621,[(0, 6410773061)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend [⟨3,1823797043821,0,10850616827499,[(2, 12821546122),(1, 12821546122)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1823797043821,-10711994432742,10850616827499,[(1, 12821546122)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4829778856842,0,19868562266562,[(5, -9017945439063),(3, -9017945439063)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,1823797043821,-10711994432742,12640103206923,[(1, 12821546122)],[9,11,13,15,31,47,63,79,95,111,127,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,1817386270760,0,12620870887740,[(9, 19232319183),(3, 19232319183)],[11,15,31,47,63,79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1817386270760,-10711994432742,12620870887740,[(9, 19232319183),(5, 19232319183)],[13,15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4823368083781,0,24644798139824,[(13, -12023927252084),(11, -12023927252084),(7, 25643092244)],[15,31,47,63,79,95,111,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,21489118275,0,635403312294,[(7, 19233158954268)],[23,31,55,63,87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,15078345214,0,603349446989,[(23, 32053865305),(15, 24041448692835)],[31,63,95,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,4827522057750,0,24669721983638,[(7, 9027196368)],[39,47,55,63,103,111,119,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,4821111284689,0,29439547083839,[(39, 32053865305),(15, 11283995460)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,19232319183,0,628273290803,[(39, 24041448692835),(23, 11283995460)],[55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,12821546122,0,589808652437,[(55, 38464638366),(47, 28849738431402),(31, 13540794552)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,5317015140303,0,28096173561509,[(7, -1948945133844)],[71,79,87,95,103,111,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨17,5310604367242,0,32865998661710,[(71, 32053865305),(15, -2436181417305)],[79,95,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,508725401736,0,4054724868674,[(71, 24041448692835),(23, -2436181417305)],[87,95,119,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,502314628675,0,4016260230308,[(87, 38464638366),(79, 28849738431402),(31, -2923417700766)],[95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,5314758341211,0,32895076479493,[(71, 11283995460),(39, -2436181417305)],[103,111,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,5308347568150,0,37658490806633,[(103, 38464638366),(79, 13540794552),(47, -2923417700766)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,506468602644,0,4045338048091,[(103, 28849738431402),(87, 13540794552),(55, -2923417700766)],[119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨23,500057829583,0,4000462636664,[(119, 44875411427),(111, 33658028169969),(95, 15797593644),(63, -3410653984227)],[127,255]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨24,0,0,0,[(127, 4000462636664)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩
def initial : Sparse.Cells := [(24, 102, 515819766073956),(23, 102, 107772577134228),(22, 18, -15970955463504),(21, 28, -729719694682899),(20, 6, -148117405525071),(19, 28, -32844918459024),(18, 6, -18354516159246),(17, 11, -287639035656213),(16, 3, -73358315125086),(15, 28, 38131578511161),(14, 6, -5138202930315),(13, 11, -262185395363457),(12, 3, -67484398134450),(11, 11, -12271682510757),(10, 3, -9812002860750),(9, 8, -194887430788602),(8, 2, -48357286498028),(7, 3, -40399946448816),(6, 1, -24197875568197),(5, 3, -67511479723554),(4, 1, -24197875568197),(3, 2, -26971762270910),(2, 1, -13498702681577),(1, 1, -24210697114319),(0, 1, -24217107887380)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,15,[]⟩,⟨3,14,[]⟩,⟨5,17,[]⟩,⟨7,9,[]⟩,⟨9,8,[]⟩,⟨11,0,[]⟩,⟨13,1,[]⟩,⟨15,0,[]⟩,⟨23,20,[]⟩]
def batchB009 : List Choice := [⟨31,3,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,3,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R05667

namespace NOTTKernel.R05667
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05667

namespace NOTTKernel.R05667
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05667

namespace NOTTKernel.R05667
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05667

namespace NOTTKernel.R05667
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05667

namespace NOTTKernel.R05667
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05667

namespace NOTTKernel.R05667
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R05667

namespace NOTTKernel.R05667
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,7,127],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05667
