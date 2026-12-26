import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,7,71],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10100000000000,[],[[234460811109600000,0,4,5],[38276959444520000,7,5,6],[1673301029682000000000,5,6,7],[107719745738500000000,25,7,20,173],[125000000000000000,1,0],[125000000000000000,1,1],[125000000000000000,1,2],[125000000000000000,1,3],[125000000000000000,1,4],[125000000000000000,1,5],[125000000000000000,1,6],[125000000000000000,1,7]]⟩
def wire : List Int := (([8,1,-17931405780410,23,0,0,0,2254394914769,0,0,1,1,1,2241894914769,0,1,0,12500000000,2,1,1,2241894914769,0,1,0,12500000000,3,2,1,2229394914769,0,2,2,25000000000,1,25000000000,5,2,1,2229394914769,0,1,1,25000000000,7,3,1,4841569771445] ++ [0,2,5,-7836524570028,3,-7836524570028,15,4,1,4829069771445,0,1,7,50000000000,23,4,1,4829069771445,0,1,7,50000000000,31,5,1,4816569771445,0,2,23,62500000000,15,62500000000,47,5,1,37500000000,0,1,15,26302456968321,63,6,1,25000000000,0,2,47,75000000000]) ++ ([31,28749418628670,71,4,1,5310163656533,0,1,7,-1874375540352,79,5,1,5297663656533,0,2,71,62500000000,15,-2342969425440,87,5,1,5297663656533,0,2,71,62500000000,23,-2342969425440,95,6,1,5285163656533,0,3,87,75000000000,79,75000000000,31,-2811563310528,111,6,1,506093885088,0,2] ++ ([79,31094026739766,47,-2811563310528,127,7,1,493593885088,0,3,111,87500000000,95,33540988400115,63,-3280157195616,199,5,1,4816569771445,0,1,71,2467969425440,207,6,1,4804069771445,0,2,199,75000000000,79,2961563310528,215,6,1,4804069771445,0,2,199,75000000000,87,2961563310528,223,7,1,4791569771445] ++ [0,3,215,87500000000,207,87500000000,95,3455157195616,239,7,1,12500000000,0,2,207,35885596511211,111,3455157195616,255,8,1,0,0,3,239,100000000000,223,38332558171560,127,3948751080704])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255],23,255,-17931405780410,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2254394914769,0,19297026283381,[],[0,1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] [⟨1,2241894914769,0,19284526283381,[(0, 12500000000)],[1,3,5,7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩]) (HAppend.hAppend [⟨2,2241894914769,0,19284526283381,[(0, 12500000000)],[2,3,7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend [⟨3,2229394914769,0,19259526283381,[(2, 25000000000),(1, 25000000000)],[3,7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2229394914769,0,19259526283381,[(1, 25000000000)],[5,7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4841569771445,0,27096050853409,[(5, -7836524570028),(3, -7836524570028)],[7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4829069771445,0,27046050853409,[(7, 50000000000)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,4829069771445,0,29480512513758,[(7, 50000000000)],[23,31,63,87,95,127,215,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,4816569771445,0,29418012513758,[(23, 62500000000),(15, 62500000000)],[31,63,95,127,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,37500000000,0,743593885088,[(15, 26302456968321)],[47,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,25000000000,0,668593885088,[(47, 75000000000),(31, 28749418628670)],[63,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,5310163656533,0,34711683935382,[(7, -1874375540352)],[71,79,87,95,111,127,199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,5297663656533,0,34649183935382,[(71, 62500000000),(15, -2342969425440)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,5297663656533,0,37564739480819,[(71, 62500000000),(23, -2342969425440)],[87,95,127,215,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,5285163656533,0,37489739480819,[(87, 75000000000),(79, 75000000000),(31, -2811563310528)],[95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,506093885088,0,3555157195616,[(79, 31094026739766),(47, -2811563310528)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,493593885088,0,3948751080704,[(111, 87500000000),(95, 33540988400115),(63, -3280157195616)],[127,255]⟩] (List.replicate 71 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,4816569771445,0,36060596511211,[(71, 2467969425440)],[199,207,215,223,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,4804069771445,0,35985596511211,[(199, 75000000000),(79, 2961563310528)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,4804069771445,0,38420058171560,[(199, 75000000000),(87, 2961563310528)],[215,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,4791569771445,0,38332558171560,[(215, 87500000000),(207, 87500000000),(95, 3455157195616)],[223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,12500000000,0,100000000000,[(207, 35885596511211),(111, 3455157195616)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(239, 100000000000),(223, 38332558171560),(127, 3948751080704)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,23,31,47,63,71,79,87,95,111,127,199,207,215,223,239]⟩
def initial : Sparse.Cells := [(22, 90, 885760367119650),(21, 18, 143251970189214),(20, 36, -887529859510488),(19, 9, -224113246532886),(18, 9, -224113246532886),(17, 3, -75410509396050),(16, 36, 106111123359420),(15, 9, 13298433360657),(14, 18, -503071195965804),(13, 6, -166697117000004),(12, 6, -166697117000004),(11, 3, -82814417672370),(10, 9, 20880009523041),(9, 3, 1866079853649),(8, 6, -153707582102628),(7, 3, -77041291051314),(6, 3, -77041291051314),(5, 3, -77191291051314),(4, 1, -17893905780410),(3, 2, -35787811560820),(2, 1, -17918905780410),(1, 1, -17918905780410),(0, 1, -17931405780410)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07691

namespace NOTTKernel.R07691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07691

namespace NOTTKernel.R07691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07691

namespace NOTTKernel.R07691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07691

namespace NOTTKernel.R07691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07691

namespace NOTTKernel.R07691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07691

namespace NOTTKernel.R07691
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,7,71],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07691
