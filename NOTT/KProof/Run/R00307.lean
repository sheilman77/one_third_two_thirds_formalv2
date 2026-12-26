import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,7,31],0)
def packet : Insertion.Rows.Replay.Packet := ⟨102035788610280000000000,1020807919506914496104259000,[1,1,1,2,1,3,2,5,3,8,8],[[54424460508050862932260740000000,0,0,1],[8478381173642907109629312000000,0,3,4],[469016830882395294530262000000,7,0,1],[2345084154411976472651310000000,2,3,4],[8950872143615919536093970000000000,10,0],[38611367962860000000,24,5,1214711769170000,7714446721778647],[750055673354100526081200000000,1,0],[750055673354100526081200000000,1,1],[750055673354100526081200000000,1,2],[750055673354100526081200000000,1,3],[750055673354100526081200000000,1,4],[750055673354100526081200000000,1,5],[1,33,0,1,8950872143615919536093970000000000],[1,34,0,1,241673547877629827474537190000000000],[1,33,1,1,8950872143615919536093970000000000],[1,34,1,0,8950872143615919536093970000000000],[1,33,2,1,8950872143615919536093970000000000],[1,34,2,0,8950872143615919536093970000000000],[1,33,3,1,17901744287231839072187940000000000],[1,34,3,0,8950872143615919536093970000000000],[1,33,5,1,8950872143615919536093970000000000],[1,34,5,0,8950872143615919536093970000000000],[1,33,7,1,26852616430847758608281910000000000],[1,34,7,0,8950872143615919536093970000000000],[1,33,11,1,17901744287231839072187940000000000],[1,34,11,0,8950872143615919536093970000000000],[1,33,15,1,44754360718079597680469850000000000],[1,34,15,0,8950872143615919536093970000000000],[1,33,23,1,26852616430847758608281910000000000],[1,34,23,0,8950872143615919536093970000000000],[1,33,31,1,71606977148927356288751760000000000],[1,34,31,0,8950872143615919536093970000000000],[1,33,63,1,71606977148927356288751760000000000],[1,34,63,0,8950872143615919536093970000000000]]⟩
def wire : List Int := ([6,0,-4539199372920,11,0,0,1,578317966936,-2368517469892,0,1,1,1,3675453895,87722869255,1,0,574642513041,2,1,1,1037242018572,87722869255,1,0,4874935886069,3,2,1,462599505531,87722869255,2,2,1149285026082,1,-917848103272,5,2,1,2940363116,87722869255,1,1,1470181558,7,3,1,461864414752] ++ ([87722869255,2,5,-1376772154908,3,2205272337,11,3,1,2205272337,87722869255,1,3,1381182699582,15,4,1,1470181558,87722869255,2,11,2940363116,7,1841576932776,23,4,1,920788466388,87722869255,1,7,-1004773910640,31,5,1,460394233194,87722869255,2,23,2301971165970,15,-2294620258180,63,6,1,0,87722869255,1] ++ [31,2762365399164]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,63],11,63,-4539199372920,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,578317966936,-2368517469892,1508662613451,[],[0,1,2,3,5,7,11,15,23,31,63]⟩] [⟨1,3675453895,87722869255,934020100410,[(0, 574642513041)],[1,3,5,7,11,15,23,31,63]⟩]) (HAppend.hAppend [⟨2,1037242018572,87722869255,3001153229764,[(0, 4874935886069)],[2,3,7,11,15,23,31,63]⟩] [⟨3,462599505531,87722869255,1851868203682,[(2, 1149285026082),(1, -917848103272)],[3,7,11,15,23,31,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2940363116,87722869255,932549918852,[(1, 1470181558)],[5,7,15,23,31,63]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,461864414752,87722869255,2309322073760,[(5, -1376772154908),(3, 2205272337)],[7,15,23,31,63]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2205272337,87722869255,470685504100,[(3, 1381182699582)],[11,15,31,63]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,1470181558,87722869255,467745140984,[(11, 2940363116),(7, 1841576932776)],[15,31,63]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,920788466388,87722869255,5064336565134,[(7, -1004773910640)],[23,31,63]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨9,460394233194,87722869255,2762365399164,[(23, 2301971165970),(15, -2294620258180)],[31,63]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,0,87722869255,0,[(31, 2762365399164)],[63]⟩])))))).toArray,[0,1,2,3,5,7,11,15,23,31]⟩
def initial : Sparse.Cells := [(10, 8, 2649126697296),(9, 8, -19449796496016),(8, 3, -11483984836630),(7, 5, -3398623866396),(6, 2, -459572286246),(5, 3, -8469663104710),(4, 1, -3875363809066),(3, 2, -3221937685410),(2, 1, 423459382404),(1, 1, -3876833990624),(0, 1, -6907716842812)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,116,[]⟩]
def batchB001 : List Choice := [⟨1,51,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,13,[]⟩,⟨7,2,[]⟩,⟨11,2,[]⟩,⟨15,1,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R00307

namespace NOTTKernel.R00307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00307

namespace NOTTKernel.R00307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00307

namespace NOTTKernel.R00307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00307

namespace NOTTKernel.R00307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 11, 92311873642900987811879226281641375605275126751547649153658983454324282662650534024844908633339125321804853273697407958081891916797607377704937802430170192185032970990547981990993426827113610683475404026114615787748875678675649790096546989984038183351600335841294423574162769607942158256006192808463975150521075744072438577404727937478795430455853416458)] 8 2267547820806238764009472)]
theorem rootB000 : Sparse.beginGate view 0 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(562949953421312, 9, 533736532050344363195914883555749207741149807911942979135718449956196522519691655798757868955738981388249859808721547555203537165934786885497685761286932691192148152743249096054650173108605165604470634650850539996349317883486218847548212541234064614322474592212112332599659708332865070145546)] 2 30731),(Sparse.frame 127 [(281474976710656, 11, 92311873642900987811879226281641375605275126751547649153658983454324282662650534024844908633339125321804853273697407958081891916797607377704937802430170192185032970990547981990993426827113610683475404026114615787748875678675649790096546989984038183351600335841294423574162769607942158256006192808463975150521075744072438577404727937478795430455853416458)] 6 540625529481467906)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 116 :=
  Sparse.segment view sB000P00000_1 96 [] [] 20 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00307

namespace NOTTKernel.R00307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 0 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00307

namespace NOTTKernel.R00307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00307

namespace NOTTKernel.R00307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R00307

namespace NOTTKernel.R00307
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,7,31],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00307
