import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09917
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,15,15,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006410698249,[],[[490829571817400000,0,1,2],[180073472192700000,4,1,2],[834190359933000000000,5,2,3],[12283895999830000,7,5,6],[8349916972140000000,1,7],[394199240051000000000,5,6,7],[8013372810000000,1,0],[8013372810000000,1,1],[8013372810000000,1,2],[8013372810000000,1,3],[8013372810000000,1,4],[8013372810000000,1,5],[8013372810000000,1,6]]⟩
def wire : List Int := (([8,7,-8373943023276,18,0,0,0,971694545935,0,0,1,1,0,1936177056344,0,1,0,-964482510409,2,1,0,-960935001029,0,1,0,1932629546964,3,2,1,3547509380,0,2,2,-1928965020818,1,3865259093928,5,2,1,1936636233368,0,1,1,4907377364126,7,3,1,4006686404] ++ [0,2,5,5797888640892,3,-1377531072,13,3,1,2770025256020,0,1,5,-2500167067956,15,4,1,1536911184183,0,2,13,4932456287348,7,-6131617991116,19,3,1,2746172099,0,1,3,2404011843,23,4,1,3205349123,0,2,19,-1836708096,7,3205349124,31,5,1,1536109846902,0,2]) ++ ([23,-7664522488895,15,4006686405,47,5,1,2404011844,0,1,15,7672535861695,63,6,1,1602674563,0,2,47,4808023686,31,9207043034034,79,5,1,1976100966783,0,1,15,-2195948913000,95,6,1,1975299629502,0,2,79,4808023686,31,-2635138695600,111,6,1,441593794444,0,2,79,9207043034034] ++ [47,-2635138695600,127,7,1,440792457163,0,3,111,5609360967,95,10741550206373,63,-3074328478200,255,8,1,0,0,1,127,3526339657304]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,47,63,79,95,111,127,255],18,255,-8373943023276,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,971694545935,0,1998763554136,[],[0,1,2,3,5,7,13,15,19,23,31,47,63,79,95,111,127,255]⟩] [⟨1,1936177056344,0,5860358121918,[(0, -964482510409)],[1,3,5,7,13,15,19,23,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend [⟨2,-960935001029,0,66134007172,[(0, 1932629546964)],[2,3,7,15,19,23,31,47,63,79,95,111,127,255]⟩] [⟨3,3547509380,0,1995099027990,[(2, -1928965020818),(1, 3865259093928)],[3,7,15,19,23,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1936636233368,0,7795625714259,[(1, 4907377364126)],[5,7,13,15,23,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4006686404,0,1997737073367,[(5, 5797888640892),(3, -1377531072)],[7,15,23,31,47,63,79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,2770025256020,0,13061811351833,[(5, -2500167067956)],[13,15,31,47,63,79,95,111,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1536911184183,0,8129355064485,[(13, 4932456287348),(7, -6131617991116)],[15,31,47,63,79,95,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨8,2746172099,0,1992695016147,[(3, 2404011843)],[19,23,31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨9,3205349123,0,1994531724243,[(19, -1836708096),(7, 3205349124)],[23,31,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1536109846902,0,9659054213138,[(23, -7664522488895),(15, 4006686405)],[31,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,2404011844,0,456819202790,[(15, 7672535861695)],[47,63,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,1602674563,0,452011179104,[(47, 4808023686),(31, 9207043034034)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,1976100966783,0,12738992052305,[(15, -2195948913000)],[79,95,111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1975299629502,0,14267889863677,[(79, 4808023686),(31, -2635138695600)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,441593794444,0,3531949018271,[(79, 9207043034034),(47, -2635138695600)],[111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,440792457163,0,3526339657304,[(111, 5609360967),(95, 10741550206373),(63, -3074328478200)],[127,255]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,0,0,[(127, 3526339657304)],[255]⟩])))))).toArray,[3,5,7,13,15,19,23,31,47,63,79,95,111,127]⟩
def initial : Sparse.Cells := [(17, 34, 22425108156585),(16, 34, -97470440191751),(15, 8, -17551979753910),(14, 13, -162845396228656),(13, 4, -41656768103213),(12, 13, -16791821563170),(11, 4, -2182829004433),(10, 9, -97491611959787),(9, 5, -26312053809719),(8, 2, -13838636913201),(7, 4, -32872972451213),(6, 1, -6931215237515),(5, 3, -12479359527698),(4, 1, -4431048169559),(3, 2, -13843444936887),(2, 1, -6441313476312),(1, 1, -9338425533685),(0, 1, -8373943023276)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,73,[]⟩,⟨5,5,[]⟩,⟨7,10,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩]
def batchB005 : List Choice := [⟨19,18,[]⟩,⟨23,6,[]⟩,⟨31,2,[]⟩,⟨47,4,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB005)⟩
end NOTTKernel.R09917

namespace NOTTKernel.R09917
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09917

namespace NOTTKernel.R09917
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09917

namespace NOTTKernel.R09917
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09917

namespace NOTTKernel.R09917
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09917

namespace NOTTKernel.R09917
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09917

namespace NOTTKernel.R09917
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB005)
end NOTTKernel.R09917

namespace NOTTKernel.R09917
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,15,15,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09917
