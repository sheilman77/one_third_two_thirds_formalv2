import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,63,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012369261042,[],[[22449786640040000,7,5,6],[2224787614053000000000,5,6,8],[2755021335996000,12,4,6],[138760619297350000000,26,8,20,177],[13743623380000000,1,0],[13743623380000000,1,1],[13743623380000000,1,2],[13743623380000000,1,3],[13743623380000000,1,4],[13743623380000000,1,5],[13743623380000000,1,6],[13743623380000000,1,7],[13743623380000000,1,8]]⟩
def wire : List Int := (([9,1,-20131881368858,21,0,0,0,2787581646988,0,0,1,1,1,2786207284650,0,1,0,1374362338,2,1,1,2786207284650,0,1,0,1374362338,3,2,1,2784832922312,0,2,2,2748724676,1,2748724676,5,2,1,2784832922312,0,1,1,2748724676,7,3,1,2783458559974] ++ [0,2,5,4123087014,3,4123087014,11,3,1,2783458559974,0,1,3,4123087014,15,4,1,5564861258628,0,2,11,-11125610794616,7,-11125610794616,21,3,1,28437223978,0,1,5,8269187095002,23,4,1,27062861640,0,2,21,5497449352,7,11025582793336,31,5,1,2808465560294,0,2]) ++ ([23,-13907013493270,15,13781978491670,47,5,1,2760518785348,0,1,15,14021712366400,63,6,1,4123087014,0,2,47,16538374190004,31,16826054839680,79,5,1,6113911668184,0,1,15,-2745252047780,95,6,1,3357515969850,0,2,79,16538374190004,31,-3294302457336,111,6,1,3309569194904,0,2,79,16826054839680] ++ ([47,-3294302457336,127,7,1,553173496570,0,3,111,19294769888338,95,19630397312960,63,-3843352866892,191,7,1,2748724676,0,1,63,9620536366,255,8,1,551799134232,0,2,191,-4392403276448,127,10994898704,383,8,1,1374362338,0,1,127,4414393073856,511,9,1,0,0,2,383,12369261042] ++ [255,4966192208088])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,383,511],21,511,-20131881368858,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2787581646988,0,11781258445784,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,383,511]⟩] [⟨1,2786207284650,0,11779884083446,[(0, 1374362338)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,383,511]⟩]) (HAppend.hAppend [⟨2,2786207284650,0,14534905419442,[(0, 1374362338)],[2,3,7,11,15,23,31,47,63,79,95,111,127,191,255,383,511]⟩] [⟨3,2784832922312,0,14532156694766,[(2, 2748724676),(1, 2748724676)],[3,7,11,15,23,31,47,63,79,95,111,127,191,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2784832922312,0,11777135358770,[(1, 2748724676)],[5,7,15,21,23,31,47,63,79,95,111,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,2783458559974,0,14528033607752,[(5, 4123087014),(3, 4123087014)],[7,15,23,31,47,63,79,95,111,127,191,255,383,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2783458559974,0,20017885229794,[(3, 4123087014)],[11,15,31,47,63,79,95,111,127,191,255,383,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,5564861258628,0,31143496024410,[(11, -11125610794616),(7, -11125610794616)],[15,31,47,63,79,95,111,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,28437223978,0,3507948263768,[(5, 8269187095002)],[21,23,31,63,95,127,191,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,27062861640,0,3502450814416,[(21, 5497449352),(7, 11025582793336)],[23,31,63,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,2808465560294,0,17409464307686,[(23, -13907013493270),(15, 13781978491670)],[31,63,95,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,2760518785348,0,17121783658010,[(15, 14021712366400)],[47,63,111,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,4123087014,0,583409468006,[(47, 16538374190004),(31, 16826054839680)],[63,127,191,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6113911668184,0,40547587062916,[(15, -2745252047780)],[79,95,111,127,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,3357515969850,0,24057159647858,[(79, 16538374190004),(31, -3294302457336)],[95,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,3309569194904,0,23721532223236,[(79, 16826054839680),(47, -3294302457336)],[111,127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,553173496570,0,4426762334898,[(111, 19294769888338),(95, 19630397312960),(63, -3843352866892)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,2748724676,0,573788931640,[(63, 9620536366)],[191,255,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,551799134232,0,4966192208088,[(191, -4392403276448),(127, 10994898704)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨19,1374362338,0,12369261042,[(127, 4414393073856)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨20,0,0,0,[(383, 12369261042),(255, 4966192208088)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,191,255,383]⟩
def initial : Sparse.Cells := [(20, 90, 116096955265490),(19, 38, 60097971777132),(18, 52, -202713043251814),(17, 14, -33988238502898),(16, 38, -107648965029396),(15, 10, -188451396389640),(14, 14, -299040963756066),(13, 5, -169972490186130),(12, 14, -34122926012022),(11, 5, -86137668115230),(10, 9, -182111622403932),(9, 4, -39147230941972),(8, 1, -11858571186842),(7, 5, -156246229947230),(6, 2, -40247270389660),(5, 3, -60370905584490),(4, 1, -20127758281844),(3, 2, -40255516563688),(2, 1, -20130507006520),(1, 1, -20130507006520),(0, 1, -20131881368858)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,25,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,17,[]⟩,⟨7,7,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩]
def batchB007 : List Choice := [⟨21,43,[]⟩,⟨23,16,[]⟩,⟨31,8,[]⟩,⟨47,5,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R07164

namespace NOTTKernel.R07164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07164

namespace NOTTKernel.R07164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07164

namespace NOTTKernel.R07164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07164

namespace NOTTKernel.R07164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07164

namespace NOTTKernel.R07164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07164

namespace NOTTKernel.R07164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R07164

namespace NOTTKernel.R07164
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,63,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07164
