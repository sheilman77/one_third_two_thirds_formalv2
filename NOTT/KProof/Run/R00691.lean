import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,7,63],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003011107729,[],[[307138298572800000,0,2,3],[294407943712300000,0,3,4],[378788823600700000,0,4,5],[9832467057100000000,25,6,20,157],[4301582470000000,1,0],[4301582470000000,1,1],[4301582470000000,1,2],[4301582470000000,1,3],[4301582470000000,1,4],[4301582470000000,1,5],[4301582470000000,1,6]]⟩
def wire : List Int := (([7,4,-4831214990257,19,0,0,0,199660448871,0,0,1,1,1,199230290624,0,1,0,430158247,2,1,1,199230290624,0,1,0,430158247,3,2,1,198800132377,0,2,2,860316494,1,860316494,5,2,1,198800132377,0,1,1,860316494,7,3,1,198369974130] ++ [0,2,5,1290474741,3,1290474741,9,2,1,198800132377,0,1,1,3072243302222,11,3,1,198369974130,0,2,9,1290474741,3,3072673460469,13,3,1,198369974130,0,2,9,1290474741,5,1290474741,15,4,1,197939815883,0,3,13,1720632988,11,1720632988,7,1720632988,19,3]) ++ ([1,198369974130,0,1,3,2945369911864,23,4,1,197939815883,0,2,19,1720632988,7,2945800070111,27,4,1,197939815883,0,2,19,3073103618716,11,1720632988,31,5,1,197509657636,0,3,27,2150791235,23,2150791235,15,2150791235,39,4,1,197939815883,0,1,7,3789608868995,47,5] ++ [1,197509657636,0,2,39,2150791235,15,3790039027242,55,5,1,197509657636,0,2,39,2946230228358,23,2150791235,63,6,1,197079499389,0,3,55,2580949482,47,2580949482,31,2580949482,127,7,1,0,0,1,63,1379556495723]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,127],19,127,-4831214990257,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,199660448871,0,1388589818910,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,127]⟩] [⟨1,199230290624,0,1388159660663,[(0, 430158247)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,127]⟩]) (HAppend.hAppend [⟨2,199230290624,0,1388159660663,[(0, 430158247)],[2,3,7,11,15,19,23,27,31,39,47,55,63,127]⟩] [⟨3,198800132377,0,1387299344169,[(2, 860316494),(1, 860316494)],[3,7,11,15,19,23,27,31,39,47,55,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,198800132377,0,1387299344169,[(1, 860316494)],[5,7,13,15,23,31,39,47,55,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,198369974130,0,1386008869428,[(5, 1290474741),(3, 1290474741)],[7,15,23,31,39,47,55,63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,198800132377,0,1387299344169,[(1, 3072243302222)],[9,11,13,15,27,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,198369974130,0,1386008869428,[(9, 1290474741),(3, 3072673460469)],[11,15,27,31,47,63,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,198369974130,0,1386008869428,[(9, 1290474741),(5, 1290474741)],[13,15,31,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,197939815883,0,1384288236440,[(13, 1720632988),(11, 1720632988),(7, 1720632988)],[15,31,47,63,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,198369974130,0,1386008869428,[(3, 2945369911864)],[19,23,27,31,55,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,197939815883,0,1384288236440,[(19, 1720632988),(7, 2945800070111)],[23,31,55,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,197939815883,0,1384288236440,[(19, 3073103618716),(11, 1720632988)],[27,31,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,197509657636,0,1382137445205,[(27, 2150791235),(23, 2150791235),(15, 2150791235)],[31,63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,197939815883,0,1384288236440,[(7, 3789608868995)],[39,47,55,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,197509657636,0,1382137445205,[(39, 2150791235),(15, 3790039027242)],[47,63,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,197509657636,0,1382137445205,[(39, 2946230228358),(23, 2150791235)],[55,63,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,197079499389,0,1379556495723,[(55, 2580949482),(47, 2580949482),(31, 2580949482)],[63,127]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(63, 1379556495723)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63]⟩
def initial : Sparse.Cells := [(18, 37, 9742474335568),(17, 37, -41301116006183),(16, 8, -3681800727411),(15, 11, 879913756917),(14, 3, -3117075515340),(13, 18, -38594724166523),(12, 5, -2889493236049),(11, 5, -9414169853320),(10, 2, -3769109207304),(9, 8, -26329775319384),(8, 2, -6585885095822),(7, 3, -5271753165141),(6, 1, -1758541529788),(5, 3, -14485902122325),(4, 1, -4829924515516),(3, 2, -9659849031032),(2, 1, -4830784832010),(1, 1, -4830784832010),(0, 1, -4831214990257)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,108,[]⟩]
def batchB001 : List Choice := [⟨2,57,[]⟩,⟨3,26,[]⟩]
def batchB003 : List Choice := [⟨5,43,[42]⟩,⟨7,14,[]⟩,⟨9,21,[]⟩,⟨11,6,[]⟩]
def batchB007 : List Choice := [⟨13,10,[]⟩,⟨15,6,[]⟩,⟨19,4,[]⟩,⟨23,2,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB007))⟩
end NOTTKernel.R00691

namespace NOTTKernel.R00691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00691

namespace NOTTKernel.R00691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00691

namespace NOTTKernel.R00691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00691

namespace NOTTKernel.R00691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 17, 10589341546401568698874506976535279320281036633186252370515945449604488294757313689620191344676746000335034412651300200548720718240710874853295586149160494811956651202562820199023091691509077768710944890383820815653917675380029036260577755368819723105002786670909567673595091998766929057627921631998406358565138261875136950511720638333434626990297989390862834211889664239001375042875580540287609009138996717732563191661646246748840097738347579350267482592251757979283739370380464263243571023446715670731099940924477613824230339075261647165850413779265744914)] 12 82447198326324279713311236525094082561)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(562949953421312, 7, 273534949185404293500101599099492477059789422114683406812360062489980127561703840291331538124254489560457597687948571745775339549855824357001980505855475515069334082799705807977642177305955385773072296562162187213483179754913810)] 1 31),(Sparse.frame 127 [(562949953421312, 17, 10589341546401568698874506976535279320281036633186252370515945449604488294757313689620191344676746000335034412651300200548720718240710874853295586149160494811956651202562820199023091691509077768710944890383820815653917675380029036260577755368819723105002786670909567673595091998766929057627921631998406358565138261875136950511720638333434626990297989390862834211889664239001375042875580540287609009138996717732563191661646246748840097738347579350267482592251757979283739370380464263243571023446715670731099940924477613824230339075261647165850413779265744914)] 6 1117367894259300365)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 108 :=
  Sparse.segment view sB000P00000_1 96 [] [] 12 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00691

namespace NOTTKernel.R00691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00691

namespace NOTTKernel.R00691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00691

namespace NOTTKernel.R00691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00691

namespace NOTTKernel.R00691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00691

namespace NOTTKernel.R00691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB007))
end NOTTKernel.R00691

namespace NOTTKernel.R00691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,7,63],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00691
