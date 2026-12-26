import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00367
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,7],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1221423964878045074223232,[],[[25169833574483374053974200000,3,5,6,5],[4815067167125831297301290000,7,6,7],[396395860263700000,24,7,1214711769170000,9492800247880647],[8390244635056342779040000000,1,0],[8390244635056342779040000000,1,1],[8390244635056342779040000000,1,2],[8390244635056342779040000000,1,3],[8390244635056342779040000000,1,4],[8390244635056342779040000000,1,5],[8390244635056342779040000000,1,6],[8390244635056342779040000000,1,7]]⟩
def wire : List Int := (([8,0,-27414573788117,19,0,0,1,4019216120331,0,0,1,1,1,4012308930619,0,1,0,6907189712,2,1,1,4012308930619,0,1,0,6907189712,3,2,1,4005401740907,0,2,2,13814379424,1,13814379424,5,2,1,4005401740907,0,1,1,13814379424,7,3,1,4983736461881] ++ [0,2,5,-2935004162922,3,-2935004162922,15,4,1,5169532972079,0,1,7,-743186040792,31,5,1,5162625782367,0,1,15,34535948560,47,5,1,2897839287732,0,1,15,11358468421735,63,6,1,2890932098020,0,2,47,41443138272,31,13630162106082,95,6,1,2278600874059,0,1,31,17304149449848]) ++ ([127,7,1,6907189712,0,2,95,15901855790429,63,20188174358156,135,4,1,4976829272169,0,1,7,27628758848,143,5,1,5162625782367,0,2,135,-928982550990,15,34535948560,159,6,1,5155718592655,0,2,143,41443138272,31,41443138272,175,6,1,2890932098020,0,2,143,13630162106082,47,41443138272] ++ [191,7,1,2884024908308,0,3,175,48350327984,159,15901855790429,63,48350327984,223,7,1,2271693684347,0,2,159,20188174358156,95,48350327984,255,8,1,0,0,3,223,18173549474776,191,23072199266464,127,55257517696]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,135,143,159,175,191,223,255],19,255,-27414573788117,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4019216120331,0,27985874801281,[],[0,1,2,3,5,7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩] [⟨1,4012308930619,0,27978967611569,[(0, 6907189712)],[1,3,5,7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend [⟨2,4012308930619,0,27978967611569,[(0, 6907189712)],[2,3,7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩] [⟨3,4005401740907,0,27965153232145,[(2, 13814379424),(1, 13814379424)],[3,7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4005401740907,0,27965153232145,[(1, 13814379424)],[5,7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4983736461881,0,30900157395067,[(5, -2935004162922),(3, -2935004162922)],[7,15,31,47,63,95,127,135,143,159,175,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5169532972079,0,31643343435859,[(7, -743186040792)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5162625782367,0,33261262757973,[(15, 34535948560)],[31,63,95,127,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,2897839287732,0,20284875014124,[(15, 11358468421735)],[47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,2890932098020,0,20243431875852,[(47, 41443138272),(31, 13630162106082)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,2278600874059,0,15957113308125,[(31, 17304149449848)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,6907189712,0,55257517696,[(95, 15901855790429),(63, 20188174358156)],[127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,4976829272169,0,35821729149540,[(7, 27628758848)],[135,143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,5162625782367,0,36750711700530,[(135, -928982550990),(15, 34535948560)],[143,159,175,191,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5155718592655,0,38361723832932,[(143, 41443138272),(31, 41443138272)],[159,191,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,2890932098020,0,23120549594448,[(143, 13630162106082),(47, 41443138272)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,2884024908308,0,23072199266464,[(175, 48350327984),(159, 15901855790429),(63, 48350327984)],[191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨17,2271693684347,0,18173549474776,[(159, 20188174358156),(95, 48350327984)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,0,0,0,[(223, 18173549474776),(191, 23072199266464),(127, 55257517696)],[255]⟩]))))))).toArray,[0,1,2,3,5,7,15,31,47,63,95,127,135,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(18, 45, 238826958841638),(17, 12, -138904131988002),(16, 24, -410977719677211),(15, 9, -164038569896112),(14, 9, -279542681122497),(13, 6, -186803149944540),(12, 3, -90903682869165),(11, 9, 16396116755139),(10, 3, -41200071072861),(9, 6, -111238425692223),(8, 3, -59140722002880),(7, 3, -93112519422405),(6, 3, -93216127268085),(5, 3, -90986569145709),(4, 1, -27393852218981),(3, 2, -54787704437962),(2, 1, -27407666598405),(1, 1, -27407666598405),(0, 1, -27414573788117)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00367

namespace NOTTKernel.R00367
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00367

namespace NOTTKernel.R00367
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00367

namespace NOTTKernel.R00367
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00367

namespace NOTTKernel.R00367
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00367

namespace NOTTKernel.R00367
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00367

namespace NOTTKernel.R00367
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,7],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00367
