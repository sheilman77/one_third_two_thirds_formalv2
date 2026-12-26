import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07100
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,95],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10100000000000,[],[[177959892960200000,0,0,1],[41102005351990000,7,5,6],[1809782755188000000000,5,6,7],[115020889000550000000,25,7,20,173],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6],[125000000000000000,1,7]]⟩
def wire : List Int := (([8,1,-19709152661702,23,0,0,0,2400417780010,0,0,1,1,1,2387917780010,0,1,0,12500000000,2,1,1,2387917780010,0,1,0,1792098929602,3,2,1,2375417780010,0,2,2,25000000000,1,25000000000,5,2,1,5206790878222,0,1,1,-5637746196424,7,3,1,5194290878222] ++ [0,2,5,37500000000,3,-8456619294636,11,3,1,2362917780010,0,1,3,37500000000,15,4,1,5181790878222,0,2,11,-11275492392848,7,50000000000,21,3,1,5194290878222,0,1,5,37500000000,23,4,1,5181790878222,0,2,21,50000000000,7,50000000000,31,5,1,5169290878222,0,2]) ++ ([23,62500000000,15,62500000000,47,5,1,37500000000,0,1,15,25721454391110,63,6,1,25000000000,0,2,47,75000000000,31,30865745269332,69,3,1,5684925903045,0,1,5,-1434405074469,71,4,1,5672425903045,0,2,69,50000000000,7,-1912540099292,79,5,1,5659925903045,0,2,71,62500000000] ++ ([15,-2390675124115,85,4,1,5672425903045,0,2,69,50000000000,21,-1912540099292,87,5,1,5659925903045,0,3,85,62500000000,71,62500000000,23,-2390675124115,95,6,1,5647425903045,0,3,87,75000000000,79,75000000000,31,-2868810148938,111,6,1,515635024823,0,2,79,30865745269332,47,-2868810148938,127,7] ++ [1,503135024823,0,3,111,87500000000,95,36010036147554,63,-3346945173761,223,7,1,5144290878222,0,1,95,3521945173761,255,8,1,0,0,2,223,41154327025776,127,4025080198584])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,223,255],23,255,-19709152661702,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2400417780010,0,15274097023085,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,223,255]⟩] [⟨1,2387917780010,0,15261597023085,[(0, 12500000000)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,2387917780010,0,15261597023085,[(0, 1792098929602)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,2375417780010,0,15236597023085,[(2, 25000000000),(1, 25000000000)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5206790878222,0,26562089415933,[(1, -5637746196424)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5194290878222,0,26524589415933,[(5, 37500000000),(3, -8456619294636)],[7,15,23,31,47,63,71,79,87,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,2362917780010,0,15199097023085,[(3, 37500000000)],[11,15,31,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,5181790878222,0,26474589415933,[(11, -11275492392848),(7, 50000000000)],[15,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,5194290878222,0,31656380294155,[(5, 37500000000)],[21,23,31,63,85,87,95,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,5181790878222,0,31606380294155,[(21, 50000000000),(7, 50000000000)],[23,31,63,87,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,5169290878222,0,31543880294155,[(23, 62500000000),(15, 62500000000)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,37500000000,0,753135024823,[(15, 25721454391110)],[47,63,111,127,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,25000000000,0,678135024823,[(47, 75000000000),(31, 30865745269332)],[63,127,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨13,5684925903045,0,35090825467916,[(5, -1434405074469)],[69,71,79,85,87,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,5672425903045,0,35040825467916,[(69, 50000000000),(7, -1912540099292)],[71,79,87,95,111,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,5659925903045,0,34978325467916,[(71, 62500000000),(15, -2390675124115)],[79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,5672425903045,0,40172616346138,[(69, 50000000000),(21, -1912540099292)],[85,87,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,5659925903045,0,40110116346138,[(85, 62500000000),(71, 62500000000),(23, -2390675124115)],[87,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,5647425903045,0,40035116346138,[(87, 75000000000),(79, 75000000000),(31, -2868810148938)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,515635024823,0,4112580198584,[(79, 30865745269332),(47, -2868810148938)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,503135024823,0,4025080198584,[(111, 87500000000),(95, 36010036147554),(63, -3346945173761)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨21,5144290878222,0,41154327025776,[(95, 3521945173761)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(223, 41154327025776),(127, 4025080198584)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,223]⟩
def initial : Sparse.Cells := [(22, 84, 826561370084860),(21, 28, -713565737065572),(20, 56, 162401459308000),(19, 14, -11205785098794),(18, 28, -812180201930880),(17, 10, -280216954157470),(16, 2, -53928242890013),(15, 9, -263597178712944),(14, 4, -112230268071671),(13, 1, -26768803932595),(12, 14, 23138666638816),(11, 5, -11056263065148),(10, 9, -243971777720024),(9, 4, -104870742699326),(8, 1, -25296898858126),(7, 5, -139663535020698),(6, 2, -37488706393802),(5, 3, -79773843841200),(4, 1, -25334398858126),(3, 2, -37563706393802),(2, 1, -17917053732100),(1, 1, -19696652661702),(0, 1, -19709152661702)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,3,[]⟩,⟨2,3,[]⟩,⟨3,2,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨11,1,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,3,[]⟩,⟨63,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07100

namespace NOTTKernel.R07100
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07100

namespace NOTTKernel.R07100
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07100

namespace NOTTKernel.R07100
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07100

namespace NOTTKernel.R07100
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07100

namespace NOTTKernel.R07100
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07100

namespace NOTTKernel.R07100
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,95],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07100
