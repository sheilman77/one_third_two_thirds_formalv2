import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07692
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,79],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10099999999999,[],[[1336237648143000000000,5,3,5],[40622063372560000,7,5,6],[2165940587964000000000,5,6,7],[269674838672000,12,4,6],[108297029398200000000,25,7,20,173],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6],[125000000000000000,1,7]]⟩
def wire : List Int := (([8,1,-16753906189830,21,0,0,0,2265940587963,0,0,1,1,1,2253440587963,0,1,0,12500000000,2,1,1,2253440587963,0,1,0,12500000000,3,2,1,2240940587963,0,2,2,25000000000,1,25000000000,5,2,1,2240940587963,0,1,1,25000000000,7,3,1,6740280209195] ++ [0,2,5,-13498018863696,3,-13498018863696,15,4,1,4055304912909,0,1,7,10739901185144,23,4,1,6458105370523,0,1,7,1128699354688,31,5,1,3773130074237,0,2,23,13424876481430,15,1410874193360,47,5,1,307174838672,0,1,15,18740650371185,63,6,1,25000000000,0,2,47,1693049032032]) ++ ([31,22488780445422,71,4,1,6727780209195,0,1,7,50000000000,79,5,1,4042804912909,0,2,71,13424876481430,15,62500000000,87,5,1,6445605370523,0,2,71,1410874193360,23,62500000000,95,6,1,3760630074237,0,3,87,16109851777716,79,1693049032032,31,75000000000,111,6,1,294674838672,0,2] ++ ([79,22488780445422,47,75000000000,127,7,1,12500000000,0,3,111,1975223870704,95,26236910519659,63,87500000000,207,6,1,4030304912909,0,1,79,75000000000,223,7,1,3748130074237,0,2,207,1975223870704,95,87500000000,239,7,1,282174838672,0,2,207,26236910519659,111,87500000000,255,8,1,0] ++ [0,3,239,2257398709376,223,29985040593896,127,100000000000])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255],21,255,-16753906189830,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2265940587963,0,17900581724665,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] [⟨1,2253440587963,0,17888081724665,[(0, 12500000000)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,2253440587963,0,17888081724665,[(0, 12500000000)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] [⟨3,2240940587963,0,17863081724665,[(2, 25000000000),(1, 25000000000)],[3,7,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2240940587963,0,17863081724665,[(1, 25000000000)],[5,7,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6740280209195,0,31361100588361,[(5, -13498018863696),(3, -13498018863696)],[7,15,23,31,47,63,71,79,87,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,4055304912909,0,20621199403217,[(7, 10739901185144)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨7,6458105370523,0,36101156926852,[(7, 1128699354688)],[23,31,63,87,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,3773130074237,0,22676280445422,[(23, 13424876481430),(15, 1410874193360)],[31,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,307174838672,0,1880549032032,[(15, 18740650371185)],[47,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,25000000000,0,187500000000,[(47, 1693049032032),(31, 22488780445422)],[63,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,6727780209195,0,37988880797556,[(7, 50000000000)],[71,79,87,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨12,4042804912909,0,24564004316126,[(71, 13424876481430),(15, 62500000000)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,6445605370523,0,42446762297375,[(71, 1410874193360),(23, 62500000000)],[87,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,3760630074237,0,26336910519659,[(87, 16109851777716),(79, 1693049032032),(31, 75000000000)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,294674838672,0,2075223870704,[(79, 22488780445422),(47, 75000000000)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,12500000000,0,100000000000,[(111, 1975223870704),(95, 26236910519659),(63, 87500000000)],[127,255]⟩]) (HAppend.hAppend (List.replicate 79 (default : Site)) (HAppend.hAppend [⟨17,4030304912909,0,28494309229035,[(79, 75000000000)],[207,223,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,3748130074237,0,29985040593896,[(207, 1975223870704),(95, 87500000000)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,282174838672,0,2257398709376,[(207, 26236910519659),(111, 87500000000)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,0,0,0,[(239, 2257398709376),(223, 29985040593896),(127, 100000000000)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(20, 75, 737813855467917),(19, 15, 74705590656027),(18, 24, -370269512914458),(17, 6, -108004717321434),(16, 36, 276275822832204),(15, 9, 24501344859507),(14, 18, -275691138817248),(13, 6, -173330329677012),(12, 6, -108454717321434),(11, 3, -90493275160578),(10, 9, 36636712599747),(9, 3, -2201620491591),(8, 6, -101173496677290),(7, 3, -87257177096514),(6, 3, -58423571605146),(5, 3, -90643275160578),(4, 1, -16716406189830),(3, 2, -33432812379660),(2, 1, -16741406189830),(1, 1, -16741406189830),(0, 1, -16753906189830)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07692

namespace NOTTKernel.R07692
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07692

namespace NOTTKernel.R07692
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07692

namespace NOTTKernel.R07692
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07692

namespace NOTTKernel.R07692
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07692

namespace NOTTKernel.R07692
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07692

namespace NOTTKernel.R07692
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,79],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07692
