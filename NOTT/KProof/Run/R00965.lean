import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00965
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,31,43],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10051934541888,[],[[48543515579810000,7,4,5],[2146755952864000000000,5,5,7],[14564844201900000,25,6,20000,159707],[135379780255850000000,25,7,20,173],[64918177360000000,1,0],[64918177360000000,1,1],[64918177360000000,1,2],[64918177360000000,1,3],[64918177360000000,1,4],[64918177360000000,1,5],[64918177360000000,1,6],[64918177360000000,1,7]]⟩
def wire : List Int := (([8,4,-24433918761190,24,0,0,0,3050827031042,0,0,1,1,1,3044335213306,0,1,0,6491817736,2,1,1,3044335213306,0,1,0,6491817736,3,2,1,6391148428171,0,2,2,-6693626429730,1,-6693626429730,5,2,1,3037843395570,0,1,1,12983635472,7,3,1,6384656610435] ++ [0,2,5,-10040439644595,3,19475453208,9,2,1,3037843395570,0,1,1,12983635472,11,3,1,6384656610435,0,2,9,-10040439644595,3,19475453208,13,3,1,3031351577834,0,2,9,19475453208,5,19475453208,15,4,1,6378164792699,0,3,13,-13387252859460,11,25967270944,7,25967270944,23,4]) ++ ([1,317264154982,0,1,7,24269569821812,31,5,1,310772337246,0,2,23,32459088680,15,30336962277265,35,3,1,6945496262688,0,1,3,-1663043503551,39,4,1,6939004444952,0,2,35,25967270944,7,-2217391338068,43,4,1,6939004444952,0,2,35,25967270944,11,-2217391338068,47,5,1,6932512627216] ++ ([0,3,43,32459088680,39,32459088680,15,-2771739172585,55,5,1,871611989499,0,2,39,30336962277265,23,-2771739172585,63,6,1,865120171763,0,3,55,38950906416,47,36404354732718,31,-3326087007102,95,6,1,12983635472,0,1,31,1786732210644,127,7,1,567331469989,0,2,95,-3880434841619,63,2084520912418] ++ [171,5,1,6371672974963,0,1,43,2836657349945,175,6,1,6365181157227,0,2,171,38950906416,47,3403988819934,191,7,1,297788701774,0,2,175,42471747188171,63,3971320289923,255,8,1,0,0,2,191,2382309614192,127,4538651759912])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,171,175,191,255],24,255,-24433918761190,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3050827031042,0,16726013848042,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,171,175,191,255]⟩] [⟨1,3044335213306,0,16719522030306,[(0, 6491817736)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,171,175,191,255]⟩]) (HAppend.hAppend [⟨2,3044335213306,0,20072827062907,[(0, 6491817736)],[2,3,7,11,15,23,31,35,39,43,47,55,63,95,127,171,175,191,255]⟩] (HAppend.hAppend [⟨3,6391148428171,0,26766453492637,[(2, -6693626429730),(1, -6693626429730)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,171,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3037843395570,0,16706538394834,[(1, 12983635472)],[5,7,13,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6384656610435,0,26746978039429,[(5, -10040439644595),(3, 19475453208)],[7,15,23,31,39,47,55,63,95,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3037843395570,0,19414133999950,[(1, 12983635472)],[9,11,13,15,31,43,47,63,95,127,171,175,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6384656610435,0,32807878677146,[(9, -10040439644595),(3, 19475453208)],[11,15,31,43,47,63,95,127,171,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3031351577834,0,19394658546742,[(9, 19475453208),(5, 19475453208)],[13,15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6378164792699,0,32781911406202,[(13, -13387252859460),(11, 25967270944),(7, 25967270944)],[15,31,47,63,95,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,317264154982,0,2477408217617,[(7, 24269569821812)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,310772337246,0,2444949128937,[(23, 32459088680),(15, 30336962277265)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,6945496262688,0,36755510358740,[(3, -1663043503551)],[35,39,43,47,55,63,127,171,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,6939004444952,0,36729543087796,[(35, 25967270944),(7, -2217391338068)],[39,47,55,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,6939004444952,0,42790443725513,[(35, 25967270944),(11, -2217391338068)],[43,47,63,127,171,175,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,6932512627216,0,42757984636833,[(43, 32459088680),(39, 32459088680),(15, -2771739172585)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,871611989499,0,6392580810531,[(39, 30336962277265),(23, -2771739172585)],[55,63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,865120171763,0,6353629904115,[(55, 38950906416),(47, 36404354732718),(31, -3326087007102)],[63,127,191,255]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,12983635472,0,658216918293,[(31, 1786732210644)],[95,127,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,567331469989,0,4538651759912,[(95, -3880434841619),(63, 2084520912418)],[127,255]⟩] (HAppend.hAppend (List.replicate 43 (default : Site)) [⟨20,6371672974963,0,44893007708779,[(43, 2836657349945)],[171,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨21,6365181157227,0,44854056802363,[(171, 38950906416),(47, 3403988819934)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,297788701774,0,2382309614192,[(175, 42471747188171),(63, 3971320289923)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(191, 2382309614192),(127, 4538651759912)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,95,127,171,175,191]⟩
def initial : Sparse.Cells := [(23, 108, 550872612546506),(22, 60, 294074298895139),(21, 23, -721403613896070),(20, 5, -154643185268590),(19, 48, -103995547675929),(18, 11, -30126914913711),(17, 37, -108311123263875),(16, 8, -49306207476838),(15, 18, -628226981918372),(14, 5, -168826472018315),(13, 5, -168826472018315),(12, 2, -65568193753470),(11, 11, -49780969230795),(10, 3, -23849329327093),(9, 8, -268724715387862),(8, 2, -48789935709548),(7, 3, -96658038792529),(6, 1, -24414443307982),(5, 3, -96658038792529),(4, 1, -24414443307982),(3, 2, -62242106746368),(2, 1, -24427426943454),(1, 1, -24427426943454),(0, 1, -24433918761190)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,7,[]⟩,⟨2,4,[]⟩,⟨3,3,[]⟩,⟨5,11,[]⟩,⟨7,4,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,4,[]⟩,⟨15,0,[]⟩,⟨23,15,[]⟩,⟨31,4,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00965

namespace NOTTKernel.R00965
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00965

namespace NOTTKernel.R00965
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00965

namespace NOTTKernel.R00965
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00965

namespace NOTTKernel.R00965
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00965

namespace NOTTKernel.R00965
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00965

namespace NOTTKernel.R00965
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,31,43],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00965
