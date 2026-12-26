import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03351
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,3,39],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012876626288,[],[[178113210095100000,0,4,5],[197936761971700000,4,1,2],[92483258545100000,4,3,4],[275871668511900000,4,4,5],[19812071377580000000,1,6],[576583389046000000000,5,5,6],[18395180410000000,1,0],[18395180410000000,1,1],[18395180410000000,1,2],[18395180410000000,1,3],[18395180410000000,1,4],[18395180410000000,1,5]]⟩
def wire : List Int := (([7,2,-15008587431201,24,0,0,0,2136342208715,0,0,1,1,0,2345928465611,0,1,0,-209586256896,2,1,1,11037108242,0,1,0,2125305100473,3,2,1,998041328861,0,2,2,-1974008441238,1,2695774273500,5,2,1,4447520991470,0,1,1,-4203185051718,7,3,1,3099633854720] ++ [0,2,5,4043661410250,3,-6304777577577,9,2,1,1351928549899,0,1,1,1987999831424,11,3,1,4041413149,0,2,9,4043661410250,3,2981999747136,13,3,1,3453521075758,0,2,9,-6304777577577,5,2981999747136,15,4,1,2105633939008,0,3,13,5391548547000,11,-8406370103436,7,3975999662848,21,3]) ++ ([1,2343634986864,0,1,5,6311658013818,23,4,1,995747850114,0,2,21,5391548547000,7,8415544018424,29,4,1,1349635071152,0,2,21,3975999662848,13,8415544018424,31,5,1,1747934402,0,3,29,6739435683750,23,4969999578560,15,10519430023030,35,3,1,2400917143171,0,1,3,-2427495341979,39,4] ++ ([1,4502509669030,0,2,35,-8406370103436,7,-3830371156289,43,4,1,1406917227459,0,2,35,3975999662848,11,-3830371156289,47,5,1,3508509753318,0,3,43,-10507962629295,39,4969999578560,15,-5233246970599,55,5,1,2398623664424,0,2,39,10519430023030,23,-7014379071550,63,6,1,1404623748712,0,3,55,5963999494272] ++ [47,12623316027636,31,-8417254885860,103,5,1,3097885920318,0,1,39,7023118743560,111,6,1,2103886004606,0,2,103,5963999494272,47,8427742492272,119,6,1,993999915712,0,2,103,12623316027636,55,8427742492272,127,7,1,0,0,3,119,6957999409984,111,14727202032242,63,9832366240984])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,103,111,119,127],24,127,-15008587431201,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2136342208715,0,6661467681089,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,103,111,119,127]⟩] [⟨1,2345928465611,0,9205945295354,[(0, -209586256896)],[1,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,11037108242,0,4536162580616,[(0, 2125305100473)],[2,3,7,11,15,23,31,35,39,43,47,55,63,103,111,119,127]⟩] (HAppend.hAppend [⟨3,998041328861,0,6510171021854,[(2, -1974008441238),(1, 2695774273500)],[3,7,11,15,23,31,35,39,43,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4447520991470,0,18088317494502,[(1, -4203185051718)],[5,7,13,15,21,23,29,31,39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3099633854720,0,14800654952108,[(5, 4043661410250),(3, -6304777577577)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,1351928549899,0,7571832684968,[(1, 1987999831424)],[9,11,13,15,29,31,43,47,63,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4041413149,0,3528171274718,[(9, 4043661410250),(3, 2981999747136)],[11,15,31,43,47,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3453521075758,0,16570091057298,[(9, -6304777577577),(5, 2981999747136)],[13,15,29,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2105633939008,0,11934541378154,[(13, 5391548547000),(11, -8406370103436),(7, 3975999662848)],[15,31,47,63,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨10,2343634986864,0,11776659480684,[(5, 6311658013818)],[21,23,29,31,55,63,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨11,995747850114,0,6385110933684,[(21, 5391548547000),(7, 8415544018424)],[23,31,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,1349635071152,0,8154547038874,[(21, 3975999662848),(13, 8415544018424)],[29,31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,1747934402,0,1415111355124,[(29, 6739435683750),(23, 4969999578560),(15, 10519430023030)],[31,63,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,2400917143171,0,15923719302173,[(3, -2427495341979)],[35,39,43,47,55,63,103,111,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,4502509669030,0,25905171925286,[(35, -8406370103436),(7, -3830371156289)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,1406917227459,0,11947719639325,[(35, 3975999662848),(11, -3830371156289)],[43,47,63,111,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,3508509753318,0,22455682268620,[(43, -10507962629295),(39, 4969999578560),(15, -5233246970599)],[47,63,111,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,2398623664424,0,15385741902256,[(39, 10519430023030),(23, -7014379071550)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,1404623748712,0,9832366240984,[(55, 5963999494272),(47, 12623316027636),(31, -8417254885860)],[63,127]⟩] (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨20,3097885920318,0,19581315437620,[(39, 7023118743560)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,2103886004606,0,14727202032242,[(103, 5963999494272),(47, 8427742492272)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨22,993999915712,0,6957999409984,[(103, 12623316027636),(55, 8427742492272)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,0,0,0,[(119, 6957999409984),(111, 14727202032242),(63, 9832366240984)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,103,111,119]⟩
def initial : Sparse.Cells := [(23, 79, 85340541925464),(22, 14, -71027927114713),(21, 23, -275559258020590),(20, 5, -80789883499742),(19, 42, -417169293541903),(18, 9, -129204306183599),(17, 18, -376288736853104),(16, 5, -66375998152406),(15, 5, -115905477217542),(14, 2, -32234680870521),(13, 15, -66313111163196),(12, 3, -28276923453230),(11, 4, -37838462795007),(10, 1, -13109700725997),(9, 8, -124451470464689),(8, 2, -35974310426929),(7, 3, -30602203138714),(6, 1, -13230173856673),(5, 3, -55366942671282),(4, 1, -19421358739815),(3, 2, -27379690186563),(2, 1, -12883282330728),(1, 1, -15218173688097),(0, 1, -15008587431201)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,41,[]⟩,⟨3,25,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩]
def batchB004 : List Choice := [⟨9,14,[]⟩,⟨11,9,[]⟩,⟨13,4,[]⟩,⟨15,2,[]⟩,⟨21,6,[]⟩,⟨23,4,[]⟩,⟨29,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R03351

namespace NOTTKernel.R03351
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03351

namespace NOTTKernel.R03351
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03351

namespace NOTTKernel.R03351
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03351

namespace NOTTKernel.R03351
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03351

namespace NOTTKernel.R03351
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03351

namespace NOTTKernel.R03351
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R03351

namespace NOTTKernel.R03351
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,3,39],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03351
