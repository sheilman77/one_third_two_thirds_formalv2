import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,31,63,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006944762682,[],[[50000000000000000,7,3,4],[149811934673350000,26,7,20000,163707],[100188065326650000000,26,8,20,177],[7716402980000000,1,0],[7716402980000000,1,1],[7716402980000000,1,2],[7716402980000000,1,3],[7716402980000000,1,4],[7716402980000000,1,5],[7716402980000000,1,6],[7716402980000000,1,7],[7716402980000000,1,8]]⟩
def wire : List Int := (([9,1,-40636968653052,18,0,0,0,5006944762682,0,0,1,1,1,5006173122384,0,1,0,771640298,2,1,1,5006173122384,0,1,0,771640298,3,2,1,5005401482086,0,2,2,1543280596,1,1543280596,5,2,1,5005401482086,0,1,1,1543280596,7,3,1,6247379841788] ++ [0,2,5,-3725935079106,3,-3725935079106,15,4,1,3858201490,0,1,7,24974086561192,23,4,1,11246608201490,0,1,7,-19996913438808,31,5,1,5003086561192,0,2,23,31217608201490,15,-24996141798510,47,5,1,3086561192,0,1,15,3858201490,63,6,1,5002314920894,0,2,47,-29995370158212]) ++ ([31,4629841788,95,6,1,5002314920894,0,1,31,4629841788,127,7,1,5001543280596,0,2,95,5401482086,63,5401482086,191,7,1,2005304587129,0,1,63,20979072336355,255,8,1,2004532946831,0,2,191,6173122384,127,23976082670120,351,7,1,2997781974063,0,1,95,14031730627817,383,8] ++ [1,2997010333765,0,2,351,6173122384,127,16036263574648,511,9,1,0,0,2,383,26973093003885,255,18040796521479]))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,351,383,511],18,511,-40636968653052,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5006944762682,0,30284996426476,[],[0,1,2,3,5,7,15,23,31,47,63,95,127,191,255,351,383,511]⟩] [⟨1,5006173122384,0,30284224786178,[(0, 771640298)],[1,3,5,7,15,23,31,47,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend [⟨2,5006173122384,0,30284224786178,[(0, 771640298)],[2,3,7,15,23,31,47,63,95,127,191,255,351,383,511]⟩] [⟨3,5005401482086,0,30282681505582,[(2, 1543280596),(1, 1543280596)],[3,7,15,23,31,47,63,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,5005401482086,0,30282681505582,[(1, 1543280596)],[5,7,15,23,31,47,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6247379841788,0,34008616584688,[(5, -3725935079106),(3, -3725935079106)],[7,15,23,31,47,63,95,127,191,255,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,3858201490,0,9034530023496,[(7, 24974086561192)],[15,31,47,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,11246608201490,0,70248280023496,[(7, -19996913438808)],[23,31,63,95,127,191,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,5003086561192,0,39030671822006,[(23, 31217608201490),(15, -24996141798510)],[31,63,95,127,191,255,351,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,3086561192,0,9030671822006,[(15, 3858201490)],[47,63,127,191,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,5002314920894,0,39026041980218,[(47, -29995370158212),(31, 4629841788)],[63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,5002314920894,0,41010996754086,[(31, 4629841788)],[95,127,255,351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,5001543280596,0,42016879191599,[(95, 5401482086),(63, 5401482086)],[127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,2005304587129,0,18046969643863,[(63, 20979072336355)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,2004532946831,0,18040796521479,[(191, 6173122384),(127, 23976082670120)],[255,511]⟩]) (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨15,2997781974063,0,26979266126269,[(95, 14031730627817)],[351,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,2997010333765,0,26973093003885,[(351, 6173122384),(127, 16036263574648)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,0,0,[(383, 26973093003885),(255, 18040796521479)],[511]⟩])))))).toArray,[1,2,3,5,7,15,23,31,47,63,95,127,191,255,351,383]⟩
def initial : Sparse.Cells := [(17, 45, 33214800055308),(16, 21, -520901149990458),(15, 6, -148349451473862),(14, 24, -445298119551315),(13, 9, -191862226833951),(12, 15, -613132690870620),(11, 6, -232539835240764),(10, 9, -380673877861146),(9, 3, -58147932145746),(8, 6, -232567614291492),(7, 3, -193072506750216),(6, 3, -58159506750216),(5, 3, -133081766433792),(4, 1, -40634653732158),(3, 2, -81269307464316),(2, 1, -40636197012754),(1, 1, -40636197012754),(0, 1, -40636968653052)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,25,[]⟩,⟨2,19,[]⟩,⟨3,13,[]⟩,⟨5,13,[]⟩,⟨7,8,[]⟩,⟨15,7,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩]
def batchB008 : List Choice := [⟨47,3,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R07812

namespace NOTTKernel.R07812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07812

namespace NOTTKernel.R07812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07812

namespace NOTTKernel.R07812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07812

namespace NOTTKernel.R07812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07812

namespace NOTTKernel.R07812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07812

namespace NOTTKernel.R07812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R07812

namespace NOTTKernel.R07812
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,31,63,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07812
