import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,11,23],5)
def packet : Insertion.Rows.Replay.Packet := ⟨5544000000000,55442376489105144,[1,1,1,2,1,3,1,3,2,8,3,11,3,11,22,3,14,36],[[970251321748816800000,0,5,6],[6142462267011840000000,1,5],[10567770418663920000000,1,6],[3944252213981956800000,22],[462462037101187200000,23],[3394984435920000000,1,0],[3394984435920000000,1,1],[3394984435920000000,1,2],[3394984435920000000,1,3],[3394984435920000000,1,4],[1,33,7,0,39442522139819568000000000],[1,34,7,1,13147507379939856000000000],[1,33,11,0,13873861113035616000000000],[1,34,11,1,4624620371011872000000000],[1,33,13,1,136826047903506192000000000],[1,34,13,0,68413023951753096000000000],[1,33,15,1,83509664650651008000000000],[1,34,15,0,10438708081331376000000000],[1,33,23,0,39442522139819568000000000],[1,34,23,1,13147507379939856000000000],[1,33,31,1,44067142510831440000000000],[1,34,31,0,4006103864621040000000000],[1,33,43,0,13873861113035616000000000],[1,34,43,1,4624620371011872000000000],[1,33,47,1,69635803537615392000000000],[1,34,47,0,6330527594328672000000000],[1,33,63,1,113702946048446832000000000],[1,34,63,0,5168315729474856000000000],[1,33,87,0,39442522139819568000000000],[1,34,87,1,13147507379939856000000000],[1,33,95,1,4624620371011872000000000],[1,34,95,0,330330026500848000000000],[1,33,127,1,118327566419458704000000000],[1,34,127,0,3286876844984964000000000]]⟩
def wire : List Int := (([7,5,-3003086568809,18,0,0,0,301717308944,0,0,1,1,0,301656071851,0,1,0,61237093,2,1,0,301656071851,0,1,0,61237093,3,2,0,301594834758,0,2,2,122474186,1,122474186,5,2,1,301594834758,0,1,1,122474186,7,3,1,301533597665] ++ [-2371484015141,2,5,183711279,3,183711279,9,2,1,301594834758,0,1,1,122474186,11,3,1,301533597665,-834166733588,2,9,183711279,3,183711279,13,3,1,301533597665,12340011535309,2,9,183711279,5,183711279,15,4,1,301472360572,1882883853054,3,13,244948372,11,244948372,7,244948372,23,4]) ++ ([1,301472360572,-2371484015141,1,7,244948372,31,5,1,301411123479,722601707182,2,23,306185465,15,306185465,43,4,1,190738823729,-834166733588,1,11,443179095744,47,5,1,190677586636,1141870056697,2,43,306185465,15,553973869680,63,6,1,190616349543,932235881939,2,47,367422558,31,664768643616,87,5,1,110856011029] ++ [-2371484015141,1,23,2703174319412,95,6,1,110794773936,59583338113,2,87,367422558,31,2893790668955,127,7,1,0,592871003785,2,95,775563417552,63,1334314446801]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,87,95,127],18,127,-3003086568809,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,301717308944,0,1778534573126,[],[0,1,2,3,5,7,9,11,13,15,23,31,43,47,63,87,95,127]⟩] [⟨1,301656071851,0,1778473336033,[(0, 61237093)],[1,3,5,7,9,11,13,15,23,31,43,47,63,87,95,127]⟩]) (HAppend.hAppend [⟨2,301656071851,0,1778473336033,[(0, 61237093)],[2,3,7,11,15,23,31,43,47,63,87,95,127]⟩] [⟨3,301594834758,0,1778350861847,[(2, 122474186),(1, 122474186)],[3,7,11,15,23,31,43,47,63,87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,301594834758,0,1889084398690,[(1, 122474186)],[5,7,13,15,23,31,47,63,87,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,301533597665,-2371484015141,1888900687411,[(5, 183711279),(3, 183711279)],[7,15,23,31,47,63,87,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,301594834758,0,1778350861847,[(1, 122474186)],[9,11,13,15,31,43,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,301533597665,-834166733588,1778167150568,[(9, 183711279),(3, 183711279)],[11,15,31,43,47,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,301533597665,12340011535309,1888900687411,[(9, 183711279),(5, 183711279)],[13,15,31,47,63,95,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,301472360572,1882883853054,1888655739039,[(13, 244948372),(11, 244948372),(7, 244948372)],[15,31,47,63,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,301472360572,-2371484015141,1999389275882,[(7, 244948372)],[23,31,63,87,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,301411123479,722601707182,1999083090417,[(23, 306185465),(15, 306185465)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨12,190738823729,-834166733588,1334988054824,[(11, 443179095744)],[43,47,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,190677586636,1141870056697,1334681869359,[(43, 306185465),(15, 553973869680)],[47,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,190616349543,932235881939,1334314446801,[(47, 367422558),(31, 664768643616)],[63,127]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨15,110856011029,-2371484015141,775930840110,[(23, 2703174319412)],[87,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,110794773936,59583338113,775563417552,[(87, 367422558),(31, 2893790668955)],[95,127]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,0,592871003785,0,[(95, 775563417552),(63, 1334314446801)],[127]⟩])))))).toArray,[5,7,9,11,13,15,23,31,43,47,63,87,95]⟩
def initial : Sparse.Cells := [(17, 36, 6494158036476),(16, 14, -1254781412194),(15, 3, -8012351680824),(14, 22, -32463866226700),(13, 11, -14705133597051),(12, 3, -10181120352285),(11, 11, -25075229357552),(10, 3, -16121874639060),(9, 8, -8956722758600),(8, 2, 18674584778116),(7, 3, -11510657639517),(6, 1, -3002902857530),(5, 3, -16122609484176),(4, 1, -3002902857530),(3, 2, -6005805715060),(2, 1, -3003025331716),(1, 1, -3003025331716),(0, 1, -3003086568809)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,20,[15,16,17]⟩]
def batchB001 : List Choice := [⟨7,81,[1,2,18,21,23,26,33,35,40,43,45,46,47,50,51,58,60,65,67,68,69,73,75,76,77,78]⟩,⟨9,11,[]⟩]
def batchB003 : List Choice := [⟨11,10,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,31,[1,2,9,11,16,18,19,20,23,25,26,27,28]⟩,⟨31,0,[]⟩,⟨43,8,[1]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨87,15,[1,2,3,4,5,6,7,8]⟩,⟨95,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB003))⟩
end NOTTKernel.R01813

namespace NOTTKernel.R01813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01813

namespace NOTTKernel.R01813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01813

namespace NOTTKernel.R01813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01813

namespace NOTTKernel.R01813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01813

namespace NOTTKernel.R01813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01813

namespace NOTTKernel.R01813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01813

namespace NOTTKernel.R01813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB003))
end NOTTKernel.R01813

namespace NOTTKernel.R01813
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,11,23],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01813
