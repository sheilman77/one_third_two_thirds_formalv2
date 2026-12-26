import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R04195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,31,63],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10028547527688,[],[[50000000000000000,7,4,5],[28506180241230000000,1,7],[2152950416838000000000,5,5,7],[35684409610000000,1,0],[35684409610000000,1,1],[35684409610000000,1,2],[35684409610000000,1,3],[35684409610000000,1,4],[35684409610000000,1,5],[35684409610000000,1,6]]⟩
def wire : List Int := (([8,2,-25149922620677,23,0,0,0,2875597110850,0,0,1,1,0,2872028669889,0,1,0,3568440961,2,1,1,6267729086727,0,1,0,-3392131975877,3,2,1,6264160645766,0,2,2,7136881922,1,-6784263951754,5,2,1,2868460228928,0,1,1,7136881922,7,3,1,6260592204805] ++ [0,2,5,-10176395927631,3,10705322883,9,2,1,2868460228928,0,1,1,7136881922,11,3,1,6260592204805,0,2,9,-10176395927631,3,10705322883,13,3,1,2864891787967,0,2,9,10705322883,5,10705322883,15,4,1,6257023763844,0,3,13,-13568527903508,11,14273763844,7,14273763844,23,4]) ++ ([1,14273763844,0,1,7,24985273763844,31,5,1,10705322883,0,2,23,17842204805,15,31231592204805,34,2,1,6958259812090,0,1,2,-1381061450726,35,3,1,6954691371129,0,2,34,10705322883,3,-2071592176089,39,4,1,6951122930168,0,2,35,14273763844,7,-2762122901452,43,4,1,6951122930168] ++ ([0,2,35,14273763844,11,-2762122901452,47,5,1,6947554489207,0,3,43,17842204805,39,17842204805,15,-3452653626815,55,5,1,704804489207,0,2,39,31231592204805,23,-3452653626815,63,6,1,701236048246,0,3,55,21410645766,47,37477910645766,31,-4143184352178,95,6,1,7136881922,0,1,31,21410645766] ++ [127,7,1,697667607285,0,2,95,-4833715077541,63,24979086727,191,7,1,3568440961,0,1,63,4883673250995,255,8,1,0,0,2,191,28547527688,127,5581340858280])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,191,255],23,255,-25149922620677,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2875597110850,0,15606461790406,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,191,255]⟩] [⟨1,2872028669889,0,15602893349445,[(0, 3568440961)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,191,255]⟩]) (HAppend.hAppend [⟨2,6267729086727,0,25789994599959,[(0, -3392131975877)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,191,255]⟩] (HAppend.hAppend [⟨3,6264160645766,0,25782857718037,[(2, 7136881922),(1, -6784263951754)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2868460228928,0,15595756467523,[(1, 7136881922)],[5,7,13,15,23,31,39,47,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,6260592204805,0,25772152395154,[(5, -10176395927631),(3, 10705322883)],[7,15,23,31,39,47,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2868460228928,0,18442806050685,[(1, 7136881922)],[9,11,13,15,31,43,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,6260592204805,0,32014902395154,[(9, -10176395927631),(3, 10705322883)],[11,15,31,43,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,2864891787967,0,18432100727802,[(9, 10705322883),(5, 10705322883)],[13,15,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,6257023763844,0,32000628631310,[(13, -13568527903508),(11, 14273763844),(7, 14273763844)],[15,31,47,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,14273763844,0,786878631310,[(7, 24985273763844)],[23,31,55,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,10705322883,0,769036426505,[(23, 17842204805),(15, 31231592204805)],[31,63,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,6958259812090,0,36190202715981,[(2, -1381061450726)],[34,35,39,43,47,55,63,127,191,255]⟩]) (HAppend.hAppend [⟨13,6954691371129,0,36179497393098,[(34, 10705322883),(3, -2071592176089)],[35,39,43,47,55,63,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,6951122930168,0,36165223629254,[(35, 14273763844),(7, -2762122901452)],[39,47,55,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,6951122930168,0,42407973629254,[(35, 14273763844),(11, -2762122901452)],[43,47,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,6947554489207,0,42390131424449,[(43, 17842204805),(39, 17842204805),(15, -3452653626815)],[47,63,127,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,704804489207,0,4933631424449,[(39, 31231592204805),(23, -3452653626815)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,701236048246,0,4912220778683,[(55, 21410645766),(47, 37477910645766),(31, -4143184352178)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,7136881922,0,747625780739,[(31, 21410645766)],[95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,697667607285,0,5581340858280,[(95, -4833715077541),(63, 24979086727)],[127,255]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨21,3568440961,0,28547527688,[(63, 4883673250995)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 28547527688),(127, 5581340858280)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,95,127,191]⟩
def initial : Sparse.Cells := [(22, 91, 247214867322085),(21, 40, 124216632334600),(20, 51, -162792049892315),(19, 11, -39490049803244),(18, 40, -71130297705200),(17, 9, -42296741547106),(16, 20, -693283870104680),(15, 6, -198524416761262),(14, 6, -198524416761262),(13, 3, -94521130922677),(12, 1, -29923116047280),(11, 11, -39725566906670),(10, 3, -20803917134229),(9, 8, -268827914025296),(8, 2, -50257023949822),(7, 3, -95759738425761),(6, 1, -25139217297794),(5, 3, -95759738425761),(4, 1, -25139217297794),(3, 2, -60465535846102),(2, 1, -28542054596554),(1, 1, -25146354179716),(0, 1, -25149922620677)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,11,[]⟩,⟨3,10,[]⟩,⟨5,18,[]⟩,⟨7,13,[]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,6,[]⟩,⟨15,3,[]⟩]
def batchB008 : List Choice := [⟨23,55,[1,2,3,4,5,6]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R04195

namespace NOTTKernel.R04195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R04195

namespace NOTTKernel.R04195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R04195

namespace NOTTKernel.R04195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R04195

namespace NOTTKernel.R04195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04195

namespace NOTTKernel.R04195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R04195

namespace NOTTKernel.R04195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R04195

namespace NOTTKernel.R04195
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,31,63],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R04195
