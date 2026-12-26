import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,31,119],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006642273420,[],[[459219083069700000,4,3,4],[51290408348000000,26,7,20000,163707],[219100050117150000000,26,8,20,177],[7380303800000000,1,0],[7380303800000000,1,1],[7380303800000000,1,2],[7380303800000000,1,3],[7380303800000000,1,4],[7380303800000000,1,5],[7380303800000000,1,6],[7380303800000000,1,7],[7380303800000000,1,8]]⟩
def wire : List Int := (([9,4,-45433649605062,27,0,0,0,5414451442721,0,0,1,1,1,5748024904816,0,1,0,-333573462095,2,1,1,5413713412341,0,1,0,738030380,3,2,1,5747286874436,0,2,2,-667146924190,1,1476060760,5,2,1,5747286874436,0,1,1,1476060760,7,3,1,6080860336531] ++ ([0,2,5,-1000720386285,3,-1000720386285,9,2,1,820784551265,0,1,1,9854480707102,11,3,1,820046520885,0,2,9,2214091140,3,14781721060653,13,3,1,820046520885,0,2,9,2214091140,5,14781721060653,15,4,1,1153619982980,0,3,13,-1334293848380,11,-1334293848380,7,19708961414204,23,4] ++ [1,10338001644374,0,1,7,-17028565231372,31,5,1,5410761290823,0,2,23,24636201767755,15,-21285706539215,39,4,1,6080122306151,0,1,7,2952121520,47,5,1,1152881952600,0,2,39,24636201767755,15,3690151900,55,5,1,10337263613994,0,2,39,-21285706539215,23,3690151900,63,6,1,5410023260443])) ++ ([0,3,55,29563442121306,47,-25542847847058,31,4428182280,87,5,1,10337263613994,0,1,23,3690151900,95,6,1,5410023260443,0,2,87,29563442121306,31,4428182280,119,6,1,10336525583614,0,2,87,4428182280,55,4428182280,127,7,1,5409285230063,0,3,119,34490682474857,95,5166212660,63,5166212660] ++ ([159,6,1,4384215093483,0,1,31,6159277184040,191,7,1,4383477063103,0,2,159,5166212660,63,7185823381380,223,7,1,4383477063103,0,2,159,5166212660,95,7185823381380,255,8,1,4382739032723,0,3,223,5904243040,191,5904243040,127,8212369578720,375,7,1,5953786550891,0,1,119,30679173229061] ++ [383,8,1,1026546197340,0,2,375,39417922828408,127,35061912261784,511,9,1,0,0,2,383,9238915776060,255,39444651294507])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,375,383,511],27,511,-45433649605062,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5414451442721,0,26955664043113,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,375,383,511]⟩] (HAppend.hAppend [⟨1,5748024904816,0,27289237505208,[(0, -333573462095)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,375,383,511]⟩] [⟨2,5413713412341,0,31547116843429,[(0, 738030380)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,375,383,511]⟩])) (HAppend.hAppend [⟨3,5747286874436,0,32214263767619,[(2, -667146924190),(1, 1476060760)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,375,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5747286874436,0,32214263767619,[(1, 1476060760)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,375,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6080860336531,0,38475797969550,[(5, -1000720386285),(3, -1000720386285)],[7,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,375,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,820784551265,0,17434756798106,[(1, 9854480707102)],[9,11,13,15,31,47,63,95,127,159,191,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,820046520885,0,17432542706966,[(9, 2214091140),(3, 14781721060653)],[11,15,31,47,63,95,127,159,191,223,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,820046520885,0,17432542706966,[(9, 2214091140),(5, 14781721060653)],[13,15,31,47,63,95,127,159,191,223,255,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1153619982980,0,18766836555346,[(13, -1334293848380),(11, -1334293848380),(7, 19708961414204)],[15,31,47,63,95,127,159,191,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,10338001644374,0,68946624200539,[(7, -17028565231372)],[23,31,55,63,87,95,119,127,159,191,223,255,375,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,5410761290823,0,44310422432784,[(23, 24636201767755),(15, -21285706539215)],[31,63,95,127,159,191,223,255,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,6080122306151,0,43399348171201,[(7, 2952121520)],[39,47,55,63,119,127,191,255,375,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,1152881952600,0,18763146403446,[(39, 24636201767755),(15, 3690151900)],[47,63,127,191,255,383,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,10337263613994,0,73869436371810,[(39, -21285706539215),(23, 3690151900)],[55,63,119,127,191,255,375,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5410023260443,0,44305994250504,[(55, 29563442121306),(47, -25542847847058),(31, 4428182280)],[63,127,191,255,383,511]⟩])) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨16,10337263613994,0,73869436371810,[(23, 3690151900)],[87,95,119,127,223,255,375,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,5410023260443,0,44305994250504,[(87, 29563442121306),(31, 4428182280)],[95,127,223,255,383,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,10336525583614,0,78791510512701,[(87, 4428182280),(55, 4428182280)],[119,127,255,375,383,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,5409285230063,0,44300828037844,[(119, 34490682474857),(95, 5166212660),(63, 5166212660)],[127,255,383,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,4384215093483,0,39455721750207,[(31, 6159277184040)],[159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,4383477063103,0,39450555537547,[(159, 5166212660),(63, 7185823381380)],[191,255,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,4383477063103,0,39450555537547,[(159, 5166212660),(95, 7185823381380)],[223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,4382739032723,0,39444651294507,[(223, 5904243040),(191, 5904243040),(127, 8212369578720)],[255,511]⟩] (HAppend.hAppend (List.replicate 119 (default : Site)) [⟨24,5953786550891,0,48656838604468,[(119, 30679173229061)],[375,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1026546197340,0,9238915776060,[(375, 39417922828408),(127, 35061912261784)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨26,0,0,0,[(383, 9238915776060),(255, 39444651294507)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,159,191,223,255,375,383]⟩
def initial : Sparse.Cells := [(26, 175, 124742356077094),(25, 60, -451491548235204),(24, 9, -311746242039411),(23, 115, -4514235941119607),(22, 25, -1017323299661795),(21, 39, -1633457224524643),(20, 11, -473630151887998),(19, 51, -2282664137002449),(18, 9, -587858801100960),(17, 14, -644351503452377),(16, 3, -191708338908937),(15, 28, -1361086955654545),(14, 6, -396190315832543),(13, 11, -319972475324842),(12, 3, -140624857305961),(11, 11, -541382200912438),(10, 3, -191719409364637),(9, 8, -253285744537346),(8, 2, -66894554214659),(7, 3, -98212891652878),(6, 1, -35912742360055),(5, 3, -140633713670521),(4, 1, -45765747006397),(3, 2, -91865805505269),(2, 1, -45432911574682),(1, 1, -45767223067157),(0, 1, -45433649605062)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,79,[]⟩]
def batchB001 : List Choice := [⟨2,23,[]⟩,⟨3,19,[]⟩,⟨5,17,[]⟩,⟨7,6,[]⟩]
def batchB005 : List Choice := [⟨9,57,[]⟩,⟨11,21,[]⟩]
def batchB007 : List Choice := [⟨13,18,[]⟩,⟨15,9,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,2,[]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨375,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB005 batchB007))⟩
end NOTTKernel.R01150

namespace NOTTKernel.R01150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01150

namespace NOTTKernel.R01150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01150

namespace NOTTKernel.R01150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01150

namespace NOTTKernel.R01150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01150

namespace NOTTKernel.R01150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01150

namespace NOTTKernel.R01150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01150

namespace NOTTKernel.R01150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01150

namespace NOTTKernel.R01150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB005 passB007))
end NOTTKernel.R01150

namespace NOTTKernel.R01150
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,31,119],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01150
