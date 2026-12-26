import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,11,31,63,43],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010729672282,[],[[162249133067050000,2,4,5],[21148202932040000,7,7,8],[279042876823000000,26,6,5000,37427],[162249133067050000000,26,8,20,177],[11921858090000000,1,0],[11921858090000000,1,1],[11921858090000000,1,2],[11921858090000000,1,3],[11921858090000000,1,4],[11921858090000000,1,5],[11921858090000000,1,6],[11921858090000000,1,7],[11921858090000000,1,8]]⟩
def wire : List Int := (([9,1,-36368744922899,24,0,0,0,4650926717736,0,0,1,1,1,4649734531927,0,1,0,1192185809,2,1,1,4649734531927,0,1,0,1192185809,3,2,1,4648542346118,0,2,2,2384371618,1,2384371618,5,2,1,4648542346118,0,1,1,2384371618,7,3,1,4647350160309] ++ [0,2,5,3576557427,3,3576557427,11,3,1,4647350160309,0,1,3,3576557427,15,4,1,4646157974500,0,2,11,4768743236,7,4768743236,21,3,1,1402367498968,0,1,5,9738524541450,23,4,1,1401175313159,0,2,21,4768743236,7,12984699388600,31,5,1,1399983127350,0,2]) ++ ([23,5960929045,15,16230874235750,43,4,1,8416779219717,0,1,11,-15077716237632,47,5,1,8415587033908,0,2,43,5960929045,15,-18847145297040,63,6,1,5169412186758,0,2,47,19477049082900,31,-22616574356448,95,6,1,3576557426,0,1,31,8378439419544,127,7,1,3773005616834,0,2,95,-26386003415856] ++ ([63,9774845989468,191,7,1,2527761123870,0,1,63,18491557440216,255,8,1,1131354553946,0,2,191,11171252559392,127,21133208503104,299,5,1,7285424665771,0,1,43,5656772769730,303,6,1,7284232479962,0,2,299,7153114854,47,6788127323676,319,7,1,4038057632812,0,2,303,22723223930050,63,7919481877622] ++ [383,8,1,2641651062888,0,2,319,11171252559392,127,9050836431568,447,8,1,1396406569924,0,2,319,21133208503104,191,9050836431568,511,9,1,0,0,3,447,12567659129316,383,23774859565992,255,10182190985514])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,299,303,319,383,447,511],24,511,-36368744922899,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4650926717736,0,23060666263464,[],[0,1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,299,303,319,383,447,511]⟩] [⟨1,4649734531927,0,23059474077655,[(0, 1192185809)],[1,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,299,303,319,383,447,511]⟩]) (HAppend.hAppend [⟨2,4649734531927,0,26304456738996,[(0, 1192185809)],[2,3,7,11,15,23,31,43,47,63,95,127,191,255,299,303,319,383,447,511]⟩] (HAppend.hAppend [⟨3,4648542346118,0,26302072367378,[(2, 2384371618),(1, 2384371618)],[3,7,11,15,23,31,43,47,63,95,127,191,255,299,303,319,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4648542346118,0,23057089706037,[(1, 2384371618)],[5,7,15,21,23,31,47,63,95,127,191,255,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4647350160309,0,26298495809951,[(5, 3576557427),(3, 3576557427)],[7,15,23,31,47,63,95,127,191,255,303,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,4647350160309,0,29543478471292,[(3, 3576557427)],[11,15,31,43,47,63,95,127,191,255,299,303,319,383,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4646157974500,0,29538709728056,[(11, 4768743236),(7, 4768743236)],[15,31,47,63,95,127,191,255,303,319,383,447,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,1402367498968,0,13318565164587,[(5, 9738524541450)],[21,23,31,63,95,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1401175313159,0,13313796421351,[(21, 4768743236),(7, 12984699388600)],[23,31,63,95,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,1399983127350,0,13307835492306,[(23, 5960929045),(15, 16230874235750)],[31,63,95,127,191,255,319,383,447,511]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend [⟨11,8416779219717,0,59328010997067,[(11, -15077716237632)],[43,47,63,127,191,255,299,303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,8415587033908,0,59322050068022,[(43, 5960929045),(15, -18847145297040)],[47,63,127,191,255,303,319,383,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,5169412186758,0,39845000985122,[(47, 19477049082900),(31, -22616574356448)],[63,127,191,255,319,383,447,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,3576557426,0,4929396072762,[(31, 8378439419544)],[95,127,255,383,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,3773005616834,0,31315399488618,[(95, -26386003415856),(63, 9774845989468)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨16,2527761123870,0,21353443544906,[(63, 18491557440216)],[191,255,447,511]⟩])) (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨17,1131354553946,0,10182190985514,[(191, 11171252559392),(127, 21133208503104)],[255,511]⟩] (List.replicate 43 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,7285424665771,0,56431244677324,[(43, 5656772769730)],[299,303,319,383,447,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨19,7284232479962,0,56424091562470,[(299, 7153114854),(47, 6788127323676)],[303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,4038057632812,0,33700867632420,[(303, 22723223930050),(63, 7919481877622)],[319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨21,2641651062888,0,23774859565992,[(319, 11171252559392),(127, 9050836431568)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨22,1396406569924,0,12567659129316,[(319, 21133208503104),(191, 9050836431568)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(447, 12567659129316),(383, 23774859565992),(255, 10182190985514)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,43,47,63,95,127,191,255,299,303,319,383,447]⟩
def initial : Sparse.Cells := [(23, 132, 148796505068006),(22, 41, -409600798037371),(21, 50, -1076086080693071),(20, 25, -735154498125038),(19, 9, -422920409098963),(18, 2, -91565070551894),(17, 41, -487003449209182),(16, 16, -347589895395021),(15, 25, -846483807342033),(14, 9, -121952497992340),(13, 16, -643454814438477),(12, 7, -378886536042509),(11, 2, -102878616091354),(10, 9, -197358452768236),(9, 4, -96752552339121),(8, 1, -26626643824022),(7, 5, -181784115324045),(6, 2, -72723183616090),(5, 3, -109084775424135),(4, 1, -36365168365472),(3, 2, -72730336730944),(2, 1, -36367552737090),(1, 1, -36367552737090),(0, 1, -36368744922899)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,66,[]⟩]
def batchB001 : List Choice := [⟨2,40,[]⟩,⟨3,31,[]⟩]
def batchB003 : List Choice := [⟨5,42,[]⟩,⟨7,20,[]⟩,⟨11,13,[]⟩,⟨15,8,[]⟩]
def batchB007 : List Choice := [⟨21,31,[]⟩,⟨23,17,[]⟩,⟨31,6,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,3,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,1,[]⟩,⟨299,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R07068

namespace NOTTKernel.R07068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07068

namespace NOTTKernel.R07068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07068

namespace NOTTKernel.R07068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07068

namespace NOTTKernel.R07068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07068

namespace NOTTKernel.R07068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07068

namespace NOTTKernel.R07068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07068

namespace NOTTKernel.R07068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07068

namespace NOTTKernel.R07068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB007))
end NOTTKernel.R07068

namespace NOTTKernel.R07068
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,11,31,63,43],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07068
