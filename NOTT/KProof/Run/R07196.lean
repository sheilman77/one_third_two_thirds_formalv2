import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,21,47,127],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003878085258,[],[[908917098298700000,0,3,4],[12891934974350000,26,7,20000,163707],[32649515876300000000,26,8,20,177],[4308983620000000,1,0],[4308983620000000,1,1],[4308983620000000,1,2],[4308983620000000,1,3],[4308983620000000,1,4],[4308983620000000,1,5],[4308983620000000,1,6],[4308983620000000,1,7],[4308983620000000,1,8]]⟩
def wire : List Int := (([9,1,-10947185298219,22,0,0,0,914707102271,0,0,1,1,1,914276203909,0,1,0,430898362,2,1,1,914276203909,0,1,0,430898362,3,2,1,913845305547,0,2,2,861796724,1,861796724,5,2,1,913845305547,0,1,1,861796724,7,3,1,913414407185] ++ [0,2,5,1292695086,3,1292695086,11,3,1,913414407185,0,1,3,1292695086,15,4,1,912983508823,0,2,11,1723593448,7,1723593448,21,3,1,913414407185,0,1,5,9090463678073,23,4,1,912983508823,0,2,21,1723593448,7,9090894576435,31,5,1,912552610461,0,2]) ++ ([23,2154491810,15,2154491810,47,5,1,912552610461,0,1,15,2154491810,63,6,1,912121712099,0,2,47,2585390172,31,2585390172,85,4,1,912983508823,0,1,21,1723593448,87,5,1,912552610461,0,2,85,2154491810,23,2154491810,95,6,1,912121712099,0,2,87,2585390172] ++ ([31,2585390172,127,7,1,911690813737,0,2,95,3016288534,63,3016288534,175,6,1,654283012612,0,1,47,1549617587094,191,7,1,653852114250,0,2,175,3016288534,63,1807887184943,255,8,1,653421215888,0,2,191,3447186896,127,2066156782792,383,8,1,258269597849,0,1,127,5227369727104] ++ [511,9,1,0,0,2,383,2324426380641,255,5880790942992])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,383,511],22,511,-10947185298219,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,914707102271,0,7443335480946,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,383,511]⟩] [⟨1,914276203909,0,7442904582584,[(0, 430898362)],[1,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,383,511]⟩]) (HAppend.hAppend [⟨2,914276203909,0,7442904582584,[(0, 430898362)],[2,3,7,11,15,23,31,47,63,87,95,127,175,191,255,383,511]⟩] (HAppend.hAppend [⟨3,913845305547,0,7442042785860,[(2, 861796724),(1, 861796724)],[3,7,11,15,23,31,47,63,87,95,127,175,191,255,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,913845305547,0,7442042785860,[(1, 861796724)],[5,7,15,21,23,31,47,63,85,87,95,127,175,191,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,913414407185,0,7440750090774,[(5, 1292695086),(3, 1292695086)],[7,15,23,31,47,63,87,95,127,175,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,913414407185,0,7440750090774,[(3, 1292695086)],[11,15,31,47,63,95,127,175,191,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,912983508823,0,7439026497326,[(11, 1723593448),(7, 1723593448)],[15,31,47,63,95,127,175,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,913414407185,0,7561275871709,[(5, 9090463678073)],[21,23,31,63,85,87,95,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,912983508823,0,7559552278261,[(21, 1723593448),(7, 9090894576435)],[23,31,63,87,95,127,191,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,912552610461,0,7557397786451,[(23, 2154491810),(15, 2154491810)],[31,63,95,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,912552610461,0,7436872005516,[(15, 2154491810)],[47,63,127,175,191,255,383,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,912121712099,0,7554812396279,[(47, 2585390172),(31, 2585390172)],[63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 21 (default : Site)) (HAppend.hAppend [⟨13,912983508823,0,7559552278261,[(21, 1723593448)],[85,87,95,127,255,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,912552610461,0,7557397786451,[(85, 2154491810),(23, 2154491810)],[87,95,127,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,912121712099,0,7554812396279,[(87, 2585390172),(31, 2585390172)],[95,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,911690813737,0,7551796107745,[(95, 3016288534),(63, 3016288534)],[127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨17,654283012612,0,5887254418422,[(47, 1549617587094)],[175,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨18,653852114250,0,5884238129888,[(175, 3016288534),(63, 1807887184943)],[191,255,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,653421215888,0,5880790942992,[(191, 3447186896),(127, 2066156782792)],[255,511]⟩] (List.replicate 127 (default : Site))) (HAppend.hAppend [⟨20,258269597849,0,2324426380641,[(127, 5227369727104)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨21,0,0,0,[(383, 2324426380641),(255, 5880790942992)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,85,87,95,127,175,191,255,383]⟩
def initial : Sparse.Cells := [(21, 75, 31309824024405),(20, 28, -41657788896581),(19, 47, -268513500057586),(18, 19, -138407245271293),(17, 5, -46955521178475),(16, 28, -188024141255493),(15, 14, -71331371209755),(14, 5, -9257754199010),(13, 1, -1853705331612),(12, 14, -116777226124690),(11, 5, -54703609113945),(10, 9, -62109812473153),(9, 4, -7414821326448),(8, 1, -1855428925060),(7, 5, -54714381572995),(6, 2, -21889199816094),(5, 3, -32833799724141),(4, 1, -10945892603133),(3, 2, -21891785206266),(2, 1, -10946754399857),(1, 1, -10946754399857),(0, 1, -10947185298219)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,45,[]⟩,⟨2,38,[]⟩]
def batchB002 : List Choice := [⟨3,29,[]⟩,⟨5,24,[]⟩,⟨7,17,[]⟩]
def batchB005 : List Choice := [⟨11,24,[]⟩,⟨15,14,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,6,[]⟩,⟨63,2,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨175,2,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R07196

namespace NOTTKernel.R07196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07196

namespace NOTTKernel.R07196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07196

namespace NOTTKernel.R07196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07196

namespace NOTTKernel.R07196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07196

namespace NOTTKernel.R07196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07196

namespace NOTTKernel.R07196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07196

namespace NOTTKernel.R07196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB005))
end NOTTKernel.R07196

namespace NOTTKernel.R07196
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,21,47,127],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07196
