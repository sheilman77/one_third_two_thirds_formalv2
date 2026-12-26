import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,13,79],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034441687614,[],[[76385788786600000,4,5,6],[244840842202000000000,5,3,6],[433538129646000000000,5,6,7],[4019373047310000,12,4,6],[226919504648700000000,25,7,20,173],[43052109520000000,1,0],[43052109520000000,1,1],[43052109520000000,1,2],[43052109520000000,1,3],[43052109520000000,1,4],[43052109520000000,1,5],[43052109520000000,1,6],[43052109520000000,1,7]]⟩
def wire : List Int := (([8,4,-33677001810739,25,0,0,0,4572831780588,0,0,1,1,1,4813367411838,0,1,0,-240535631250,2,1,1,4568526569636,0,1,0,4305210952,3,2,1,4809062200886,0,2,2,-481071262500,1,8610421904,5,2,1,4809062200886,0,1,1,8610421904,7,3,1,4860365844171] ++ ([0,2,5,-153910929855,3,-153910929855,9,2,1,4319380516482,0,1,1,987973790712,11,3,1,4315075305530,0,2,9,12915632856,3,1481960686068,13,3,1,4804222289413,0,2,9,-1454525318793,5,14519734419,15,4,1,4855525932698,0,3,13,-205214573140,11,-2161802508672,7,19359645892,23,4] ++ [1,836687585909,0,1,7,16094713033048,31,5,1,831847674436,0,2,23,24199557365,15,20118391291310,39,4,1,4036593891117,0,1,7,3295087812216,47,5,1,4031753979644,0,2,39,24199557365,15,4118859765270,55,5,1,12915632855,0,2,39,20118391291310,23,4118859765270,63,6,1,8075721382])) ++ ([0,3,55,29039468838,47,24142069549572,31,4942631718324,77,4,1,8905303742311,0,1,13,-16404325811592,79,5,1,8956607385596,0,2,77,-256518216425,15,-20505407264490,95,6,1,4932929127334,0,2,79,24142069549572,31,-24606488717388,111,6,1,8132835432542,0,2,79,4942631718324,47,-24606488717388,127,7] ++ ([1,4109157174280,0,3,111,28165747807834,95,5766403671378,63,-28707570170286,207,6,1,4847450211316,0,1,79,24654943045680,223,7,1,823771953054,0,2,207,28165747807834,95,28764100219960,239,7,1,4023678258262,0,2,207,5766403671378,111,28764100219960,255,8,1,0,0,3,239,32189426066096,223,6590175624432] ++ [127,32873257394240])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,207,223,239,255],25,255,-33677001810739,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4572831780588,0,23777622509707,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,207,223,239,255]⟩] [⟨1,4813367411838,0,24262998983159,[(0, -240535631250)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,4568526569636,0,23773317298755,[(0, 4305210952)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨3,4809062200886,0,24254388561255,[(2, -481071262500),(1, 8610421904)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4809062200886,0,24254388561255,[(1, 8610421904)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4860365844171,0,24408299491110,[(5, -153910929855),(3, -153910929855)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,4319380516482,0,27077823357772,[(1, 987973790712)],[9,11,13,15,31,47,63,77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4315075305530,0,27064907724916,[(9, 12915632856),(3, 1481960686068)],[11,15,31,47,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4804222289413,0,29021495660448,[(9, -1454525318793),(5, 14519734419)],[13,15,31,47,63,77,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4855525932698,0,29226710233588,[(13, -205214573140),(11, -2161802508672),(7, 19359645892)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,836687585909,0,8313586458062,[(7, 16094713033048)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,831847674436,0,9108318942278,[(23, 24199557365),(15, 20118391291310)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,4036593891117,0,24313117984102,[(7, 3295087812216)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,4031753979644,0,28307756773526,[(39, 24199557365),(15, 4118859765270)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,12915632855,0,4194726692792,[(39, 20118391291310),(23, 4118859765270)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,8075721382,0,4165687223954,[(55, 29039468838),(47, 24142069549572),(31, 4942631718324)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨16,8905303742311,0,59154348261521,[(13, -16404325811592)],[77,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨17,8956607385596,0,59410866477946,[(77, -256518216425),(15, -20505407264490)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,4932929127334,0,35354275844392,[(79, 24142069549572),(31, -24606488717388)],[95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,8132835432542,0,60953526286056,[(79, 4942631718324),(47, -24606488717388)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,4109157174280,0,32873257394240,[(111, 28165747807834),(95, 5766403671378),(63, -28707570170286)],[127,255]⟩] (HAppend.hAppend (List.replicate 79 (default : Site)) [⟨21,4847450211316,0,34755923432266,[(79, 24654943045680)],[207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,823771953054,0,6590175624432,[(207, 28165747807834),(95, 28764100219960)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨23,4023678258262,0,32189426066096,[(207, 5766403671378),(111, 28764100219960)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 32189426066096),(223, 6590175624432),(127, 32873257394240)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(24, 132, 439097069864046),(23, 31, -730492076867892),(22, 31, -148109129320036),(21, 10, -294659042181925),(20, 70, -2185597393951194),(19, 21, -1097543176018907),(18, 21, -739153669835611),(17, 10, -541208472638725),(16, 2, -101087147878920),(15, 28, -257663764392120),(14, 6, -73985553678512),(13, 11, -335089644672154),(12, 3, -92548091255374),(11, 11, -168694516801338),(10, 3, -54149215592878),(9, 8, -275565030211035),(8, 2, -68278496255736),(7, 3, -98015421528657),(6, 1, -32929563651277),(5, 3, -102433354692022),(4, 1, -33908927020085),(3, 2, -68062694882372),(2, 1, -33672696599787),(1, 1, -33917537441989),(0, 1, -33677001810739)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,39,[]⟩,⟨2,48,[]⟩]
def batchB002 : List Choice := [⟨3,37,[]⟩,⟨5,39,[]⟩]
def batchB004 : List Choice := [⟨7,30,[]⟩,⟨9,9,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩,⟨23,20,[]⟩,⟨31,4,[]⟩]
def batchB011 : List Choice := [⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB004 batchB011))⟩
end NOTTKernel.R01075

namespace NOTTKernel.R01075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01075

namespace NOTTKernel.R01075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01075

namespace NOTTKernel.R01075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01075

namespace NOTTKernel.R01075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01075

namespace NOTTKernel.R01075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01075

namespace NOTTKernel.R01075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01075

namespace NOTTKernel.R01075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01075

namespace NOTTKernel.R01075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB004 passB011))
end NOTTKernel.R01075

namespace NOTTKernel.R01075
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,13,79],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01075
