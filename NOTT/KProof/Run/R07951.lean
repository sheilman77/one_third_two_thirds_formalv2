import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,63,191],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031442920101,[],[[221311475409850000,2,6,7],[278688524590150000000,26,8,20,177],[34936577890000000,1,0],[34936577890000000,1,1],[34936577890000000,1,2],[34936577890000000,1,3],[34936577890000000,1,4],[34936577890000000,1,5],[34936577890000000,1,6],[34936577890000000,1,7],[34936577890000000,1,8]]⟩
def wire : List Int := ([9,1,-46585952391708,16,0,0,0,5605213411904,0,0,1,1,1,5601719754115,0,1,0,3493657789,2,1,1,5601719754115,0,1,0,3493657789,3,2,1,5598226096326,0,2,2,6987315578,1,6987315578,5,2,1,5598226096326,0,1,1,6987315578,7,3,1,5594732438537] ++ ([0,2,5,10480973367,3,10480973367,15,4,1,5591238780748,0,1,7,13974631156,31,5,1,5587745122959,0,1,15,17468288945,47,5,1,5587745122959,0,1,15,17468288945,63,6,1,5584251465170,0,2,47,20961946734,31,20961946734,95,6,1,1158021956973,0,1,31,26578338995916] ++ [127,7,1,1154528299184,0,2,95,24455604523,63,31008062161902,191,7,1,10006987315578,0,1,63,-30959150952856,255,8,1,5577264149592,0,2,191,35437785327888,127,-35381886803264,447,8,1,4429723165986,0,1,191,44618113196736,511,9,1,0,0,2,447,39867508493874,255,50195377346328]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,191,255,447,511],16,511,-46585952391708,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5605213411904,0,41468690010338,[],[0,1,2,3,5,7,15,31,47,63,95,127,191,255,447,511]⟩] (HAppend.hAppend [⟨1,5601719754115,0,41465196352549,[(0, 3493657789)],[1,3,5,7,15,31,47,63,95,127,191,255,447,511]⟩] [⟨2,5601719754115,0,41465196352549,[(0, 3493657789)],[2,3,7,15,31,47,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5598226096326,0,41458209036971,[(2, 6987315578),(1, 6987315578)],[3,7,15,31,47,63,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,5598226096326,0,41458209036971,[(1, 6987315578)],[5,7,15,31,47,63,95,127,191,255,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5594732438537,0,41447728063604,[(5, 10480973367),(3, 10480973367)],[7,15,31,47,63,95,127,191,255,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5591238780748,0,41433753432448,[(7, 13974631156)],[15,31,47,63,95,127,191,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5587745122959,0,41416285143503,[(15, 17468288945)],[31,63,95,127,191,255,447,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,5587745122959,0,45842514651700,[(15, 17468288945)],[47,63,127,191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨9,5584251465170,0,45821552704966,[(47, 20961946734),(31, 20961946734)],[63,127,191,255,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1158021956973,0,14837946147587,[(31, 26578338995916)],[95,127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨11,1154528299184,0,14813490543064,[(95, 24455604523),(63, 31008062161902)],[127,255,511]⟩] (List.replicate 63 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,10006987315578,0,84485621690610,[(63, -30959150952856)],[191,255,447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,5577264149592,0,50195377346328,[(191, 35437785327888),(127, -35381886803264)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 191 (default : Site)) [⟨14,4429723165986,0,39867508493874,[(191, 44618113196736)],[447,511]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨15,0,0,0,[(447, 39867508493874),(255, 50195377346328)],[511]⟩])))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,191,255,447]⟩
def initial : Sparse.Cells := [(15, 21, 71553883433868),(14, 6, -197121740005554),(13, 15, -723460087718742),(12, 6, -464830419185970),(11, 9, -152819399270724),(10, 3, -59865625586871),(9, 6, -279075513468834),(8, 3, -139600642574619),(7, 3, -139600642574619),(6, 3, -139653047441454),(5, 3, -139694971334922),(4, 1, -46575471418341),(3, 2, -93150942836682),(2, 1, -46582458733919),(1, 1, -46582458733919),(0, 1, -46585952391708)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,7,[]⟩,⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,5,[]⟩,⟨7,4,[]⟩,⟨15,3,[]⟩,⟨31,2,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07951

namespace NOTTKernel.R07951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07951

namespace NOTTKernel.R07951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07951

namespace NOTTKernel.R07951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07951

namespace NOTTKernel.R07951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07951

namespace NOTTKernel.R07951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07951

namespace NOTTKernel.R07951
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,63,191],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07951
