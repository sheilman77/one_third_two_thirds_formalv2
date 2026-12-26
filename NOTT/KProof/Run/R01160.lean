import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,87],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004123181784,[],[[540980174887400000,0,3,4],[314673662829100000,0,5,6],[57137410028100000,4,1,2],[43604376127700000000,25,7,20,173],[5153977230000000,1,0],[5153977230000000,1,1],[5153977230000000,1,2],[5153977230000000,1,3],[5153977230000000,1,4],[5153977230000000,1,5],[5153977230000000,1,6],[5153977230000000,1,7]]⟩
def wire : List Int := (([8,4,-10200828394212,24,0,0,0,917806738837,0,0,1,1,1,958887375615,0,1,0,-41080636778,2,1,1,304321206333,0,1,0,613485532504,3,2,1,345401843111,0,2,2,-82161273556,1,1226971065008,5,2,1,1488150043673,0,1,1,-1058525336116,7,3,1,874664511169] ++ [0,2,5,1840456597512,3,-1587788004174,9,2,1,958371977892,0,1,1,1030795446,11,3,1,344886445388,0,2,9,1840456597512,3,1546193169,13,3,1,1487634645950,0,2,9,-1587788004174,5,1546193169,15,4,1,874149113446,0,3,13,2453942130016,11,-2117050672232,7,2061590892,23,4]) ++ ([1,874149113446,0,1,7,5411863339766,31,5,1,873633715723,0,2,23,2576988615,15,2576988615,39,4,1,874149113446,0,1,7,2061590892,47,5,1,873633715723,0,2,39,2576988615,15,2576988615,55,5,1,873633715723,0,2,39,5412378737489,23,2576988615,63,6,1,873118318000] ++ ([0,3,55,3092386338,47,3092386338,31,3092386338,87,5,1,873633715723,0,1,23,3149313616906,95,6,1,873118318000,0,2,87,3092386338,31,3149829014629,119,6,1,873118318000,0,2,87,3092386338,55,3092386338,127,7,1,872602920277,0,3,119,3607784061,95,3607784061,63,3607784061] ++ [215,6,1,1030795446,0,1,87,5235617521662,223,7,1,515397723,0,2,215,3607784061,95,6108220441939,247,7,1,515397723,0,2,215,3607784061,119,6108220441939,255,8,1,0,0,3,247,4123181784,223,4123181784,127,6980823362216])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255],24,255,-10200828394212,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,917806738837,0,5405920301115,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] [⟨1,958887375615,0,6101567107175,[(0, -41080636778)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩]) (HAppend.hAppend [⟨2,304321206333,0,4792434768611,[(0, 613485532504)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend [⟨3,345401843111,0,4874596042167,[(2, -82161273556),(1, 1226971065008)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1488150043673,0,8832618709634,[(1, -1058525336116)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,874664511169,0,6992162112122,[(5, 1840456597512),(3, -1587788004174)],[7,15,23,31,39,47,55,63,87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,958371977892,0,6713506446510,[(1, 1030795446)],[9,11,13,15,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,344886445388,0,4873049848998,[(9, 1840456597512),(3, 1546193169)],[11,15,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1487634645950,0,9444042651246,[(9, -1587788004174),(5, 1546193169)],[13,15,31,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,874149113446,0,6990100521230,[(13, 2453942130016),(11, -2117050672232),(7, 2061590892)],[15,31,47,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,874149113446,0,6118012998676,[(7, 5411863339766)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,873633715723,0,6987523532615,[(23, 2576988615),(15, 2576988615)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,874149113446,0,6990100521230,[(7, 2061590892)],[39,47,55,63,119,127,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,873633715723,0,6987523532615,[(39, 2576988615),(15, 2576988615)],[47,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,873633715723,0,6115436010061,[(39, 5412378737489),(23, 2576988615)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,873118318000,0,6984431146277,[(55, 3092386338),(47, 3092386338),(31, 3092386338)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,873633715723,0,5243348487507,[(23, 3149313616906)],[87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,873118318000,0,6112343623723,[(87, 3092386338),(31, 3149829014629)],[95,127,223,255]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,873118318000,0,6112343623723,[(87, 3092386338),(55, 3092386338)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,872602920277,0,6980823362216,[(119, 3607784061),(95, 3607784061),(63, 3607784061)],[127,255]⟩] (HAppend.hAppend (List.replicate 87 (default : Site)) [⟨20,1030795446,0,7730965845,[(87, 5235617521662)],[215,223,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,515397723,0,4123181784,[(215, 3607784061),(95, 6108220441939)],[223,255]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend [⟨22,515397723,0,4123181784,[(215, 3607784061),(119, 6108220441939)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,0,0,0,[(247, 4123181784),(223, 4123181784),(127, 6980823362216)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(23, 80, 65108926016704),(22, 12, 29293211565228),(21, 17, 26594764791008),(20, 3, 10070387555814),(19, 51, -346920614084284),(18, 9, -35761983320220),(17, 14, -69001532304135),(16, 3, -5636465009172),(15, 28, -242341095447040),(14, 6, -30153349788090),(13, 11, -114251868861518),(12, 3, -31313811106512),(11, 11, -98022463614896),(10, 3, -15084405859890),(9, 8, -82966404629771),(8, 2, -23127554413655),(7, 3, -27081771352940),(6, 1, -10240878235544),(5, 3, -31319995879188),(4, 1, -11300434367106),(3, 2, -18684442101246),(2, 1, -9587342861708),(1, 1, -10241909030990),(0, 1, -10200828394212)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,61,[]⟩]
def batchB001 : List Choice := [⟨2,56,[]⟩,⟨3,31,[]⟩]
def batchB003 : List Choice := [⟨5,20,[]⟩,⟨7,12,[]⟩,⟨9,30,[]⟩,⟨11,16,[]⟩]
def batchB007 : List Choice := [⟨13,14,[]⟩,⟨15,8,[]⟩,⟨23,2,[]⟩,⟨31,2,[]⟩,⟨39,4,[]⟩,⟨47,2,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R01160

namespace NOTTKernel.R01160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01160

namespace NOTTKernel.R01160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01160

namespace NOTTKernel.R01160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01160

namespace NOTTKernel.R01160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01160

namespace NOTTKernel.R01160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01160

namespace NOTTKernel.R01160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01160

namespace NOTTKernel.R01160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01160

namespace NOTTKernel.R01160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB007))
end NOTTKernel.R01160

namespace NOTTKernel.R01160
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,87],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01160
