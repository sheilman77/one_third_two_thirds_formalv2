import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1848000000000,18481191436502256,[1,1,1,2,1,3,1,3,2,8,3,11,3,14,14],[[479041389414588000000,0,1,2],[489142636770480000000,0,2,3],[500708679833392800000,0,3,4],[85602903520272600000000,11,1],[18347839950132000000000,25,6,20,157],[1702052148720000000,1,0],[1702052148720000000,1,1],[1702052148720000000,1,2],[1702052148720000000,1,3],[1702052148720000000,1,4],[1702052148720000000,1,5],[1702052148720000000,1,6],[1,33,1,1,85602903520272600000000],[1,34,1,1,3338513237290631400000000],[1,33,3,1,85602903520272600000000],[1,34,3,0,42801451760136300000000],[1,33,5,1,85602903520272600000000],[1,34,5,0,85602903520272600000000],[1,33,7,1,171205807040545200000000],[1,34,7,0,57068602346848400000000],[1,33,9,1,85602903520272600000000],[1,34,9,0,85602903520272600000000],[1,33,11,1,171205807040545200000000],[1,34,11,0,57068602346848400000000],[1,33,13,1,171205807040545200000000],[1,34,13,0,85602903520272600000000],[1,33,15,1,513617421121635600000000],[1,34,15,0,64202177640204450000000],[1,33,23,1,171205807040545200000000],[1,34,23,0,57068602346848400000000],[1,33,31,1,684823228162180800000000],[1,34,31,0,62256657105652800000000],[1,33,55,1,171205807040545200000000],[1,34,55,0,57068602346848400000000],[1,33,63,1,856029035202726000000000],[1,34,63,0,61144931085909000000000],[1,33,127,1,856029035202726000000000],[1,34,127,0,61144931085909000000000]]⟩
def wire : List Int := ([7,4,-4214660146265,15,0,0,0,199214413153,0,0,1,1,1,199122310764,-1806554782084,1,0,92102389,2,1,1,199122310764,0,1,0,92102389,3,2,1,199030208375,23160958744,2,2,184204778,1,184204778,5,2,1,199030208375,46321917489,1,1,2592399515463,7,3,1,198938105986] ++ ([30881278326,2,5,276307167,3,276307167,9,2,1,199030208375,46321917489,1,1,2647059944878,11,3,1,198938105986,30881278326,2,9,276307167,3,2647152047267,13,3,1,198938105986,46321917489,2,9,2592491617852,5,276307167,15,4,1,198846003597,34741438116,3,13,368409556,11,368409556,7,368409556,23,4] ++ [1,198846003597,30881278326,1,7,2709830962767,31,5,1,198753901208,33688667264,2,23,460511945,15,460511945,55,5,1,198753901208,30881278326,1,23,460511945,63,6,1,198661798819,33087083920,2,55,552614334,31,552614334,127,7,1,0,33087083920,1,63,1390632591733]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,127],15,127,-4214660146265,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,199214413153,0,1392566741902,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,127]⟩] (HAppend.hAppend [⟨1,199122310764,-1806554782084,1392474639513,[(0, 92102389)],[1,3,5,7,9,11,13,15,23,31,55,63,127]⟩] [⟨2,199122310764,0,1392474639513,[(0, 92102389)],[2,3,7,11,15,23,31,55,63,127]⟩])) (HAppend.hAppend [⟨3,199030208375,23160958744,1392290434735,[(2, 184204778),(1, 184204778)],[3,7,11,15,23,31,55,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,199030208375,46321917489,1392290434735,[(1, 2592399515463)],[5,7,13,15,23,31,55,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,198938105986,30881278326,1392014127568,[(5, 276307167),(3, 276307167)],[7,15,23,31,55,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,199030208375,46321917489,1392290434735,[(1, 2647059944878)],[9,11,13,15,31,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,198938105986,30881278326,1392014127568,[(9, 276307167),(3, 2647152047267)],[11,15,31,63,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,198938105986,46321917489,1392014127568,[(9, 2592491617852),(5, 276307167)],[13,15,31,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,198846003597,34741438116,1391645718012,[(13, 368409556),(11, 368409556),(7, 368409556)],[15,31,63,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,198846003597,30881278326,1391645718012,[(7, 2709830962767)],[23,31,55,63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,198753901208,33688667264,1391185206067,[(23, 460511945),(15, 460511945)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,198753901208,30881278326,1391185206067,[(23, 460511945)],[55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,198661798819,33087083920,1390632591733,[(55, 552614334),(31, 552614334)],[63,127]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨14,0,33087083920,0,[(63, 1390632591733)],[127]⟩])))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,55,63]⟩
def initial : Sparse.Cells := [(14, 14, 759266346889),(13, 14, -18709589937373),(12, 3, -1826589025994),(11, 11, -16890737512053),(10, 3, -1827970561829),(9, 8, -15067832581617),(8, 2, -504264867414),(7, 3, -4609051540515),(6, 1, -1521186181509),(5, 3, -9957463450130),(4, 1, -1575846610924),(3, 2, -8382445760708),(2, 1, -4214568043876),(1, 1, -6021122825960),(0, 1, -4214660146265)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,69,[]⟩]
def batchB001 : List Choice := [⟨2,42,[]⟩,⟨3,21,[]⟩,⟨5,6,[]⟩,⟨7,6,[]⟩,⟨9,0,[]⟩,⟨11,3,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R01310

namespace NOTTKernel.R01310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01310

namespace NOTTKernel.R01310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01310

namespace NOTTKernel.R01310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01310

namespace NOTTKernel.R01310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01310

namespace NOTTKernel.R01310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01310

namespace NOTTKernel.R01310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R01310

namespace NOTTKernel.R01310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01310
