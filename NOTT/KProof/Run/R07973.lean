import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07973
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,15,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10070679633592,[],[[39501995847590000,7,5,6],[31604125008070000,7,6,7],[288938791443400000,6,7],[88349541990000000,1,0],[88349541990000000,1,1],[88349541990000000,1,2],[88349541990000000,1,3],[88349541990000000,1,4],[88349541990000000,1,5],[88349541990000000,1,6],[88349541990000000,1,7]]⟩
def wire : List Int := (([8,3,-24563932915795,22,0,0,0,2960067548024,0,0,1,1,1,4005466196943,0,1,0,-1045398648919,2,1,1,2951232593825,0,1,0,8834954199,3,2,1,3996631242744,0,2,2,-2090797297838,1,17669908398,5,2,1,3996631242744,0,1,1,17669908398,7,3,1,3987796288545] ++ [0,2,5,26504862597,3,26504862597,15,4,1,4960783441138,0,1,7,-3891948610372,31,5,1,4951948486939,0,1,15,44174770995,63,6,1,11091841190,0,1,31,29645139874494,79,5,1,4956215043816,0,1,15,22841986610,95,6,1,4947380089617,0,2,79,53009725194,31,27410383932]) ++ ([127,7,1,6523443868,0,2,95,34585996520243,63,31978781254,129,2,1,3998942753075,0,1,1,13046887736,131,3,1,3990107798876,0,2,129,26504862597,3,19570331604,133,3,1,3990107798876,0,2,129,26504862597,5,19570331604,135,4,1,3981272844677,0,3,133,35339816796,131,35339816796] ++ ([7,26093775472,143,5,1,4954259997270,0,2,135,-4864935762965,15,32617219340,159,6,1,4945425043071,0,2,143,53009725194,31,39140663208,191,7,1,4568397322,0,2,159,34585996520243,63,45664107076,207,6,1,4949691599948,0,2,143,27410383932,79,39140663208,223,7,1,4940856645749,0,3] ++ [207,61844679393,159,31978781254,95,45664107076,255,8,1,0,0,3,223,39526853165992,191,36547178576,127,52187550944])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,79,95,127,129,131,133,135,143,159,191,207,223,255],22,255,-24563932915795,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2960067548024,0,23824119839727,[],[0,1,2,3,5,7,15,31,63,79,95,127,129,131,133,135,143,159,191,207,223,255]⟩] [⟨1,4005466196943,0,25923752091764,[(0, -1045398648919)],[1,3,5,7,15,31,63,79,95,127,129,131,133,135,143,159,191,207,223,255]⟩]) (HAppend.hAppend [⟨2,2951232593825,0,23815284885528,[(0, 8834954199)],[2,3,7,15,31,63,79,95,127,131,135,143,159,191,207,223,255]⟩] (HAppend.hAppend [⟨3,3996631242744,0,25906082183366,[(2, -2090797297838),(1, 17669908398)],[3,7,15,31,63,79,95,127,131,135,143,159,191,207,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3996631242744,0,25906082183366,[(1, 17669908398)],[5,7,15,31,63,79,95,127,133,135,143,159,191,207,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3987796288545,0,25879577320769,[(5, 26504862597),(3, 26504862597)],[7,15,31,63,79,95,127,135,143,159,191,207,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,4960783441138,0,29771525931141,[(7, -3891948610372)],[15,31,63,79,95,127,143,159,191,207,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,4951948486939,0,29727351160146,[(15, 44174770995)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,11091841190,0,82211285652,[(31, 29645139874494)],[63,127,191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4956215043816,0,34691193796381,[(15, 22841986610)],[79,95,127,207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨10,4947380089617,0,34638184071187,[(79, 53009725194),(31, 27410383932)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,6523443868,0,52187550944,[(95, 34585996520243),(63, 31978781254)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨12,3998942753075,0,29872462340441,[(1, 13046887736)],[129,131,133,135,143,159,191,207,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,3990107798876,0,29845957477844,[(129, 26504862597),(3, 19570331604)],[131,135,143,159,191,207,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,3990107798876,0,29845957477844,[(129, 26504862597),(5, 19570331604)],[133,135,143,159,191,207,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨15,3981272844677,0,29810617661048,[(133, 35339816796),(131, 35339816796),(7, 26093775472)],[135,143,159,191,207,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,4954259997270,0,34675553424013,[(135, -4864935762965),(15, 32617219340)],[143,159,191,207,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,4945425043071,0,34622543698819,[(143, 53009725194),(31, 39140663208)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨18,4568397322,0,36547178576,[(159, 34585996520243),(63, 45664107076)],[191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4949691599948,0,39588697845385,[(143, 27410383932),(79, 39140663208)],[207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,4940856645749,0,39526853165992,[(207, 61844679393),(159, 31978781254),(95, 45664107076)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 39526853165992),(191, 36547178576),(127, 52187550944)],[255]⟩]))))))).toArray,[1,2,3,5,7,15,31,63,79,95,127,129,131,133,135,143,159,191,207,223]⟩
def initial : Sparse.Cells := [(21, 60, 410932574143415),(20, 34, -1023655810199380),(19, 14, -423590062683671),(18, 17, 60738866149072),(17, 14, -423244471576634),(16, 11, -334651975040986),(15, 8, -206404790779895),(14, 2, -51141871139093),(13, 3, -77768196066923),(12, 1, -25596284676978),(11, 9, 28845520555707),(10, 6, -178408789030589),(9, 3, -89357023855561),(8, 3, -357605878924),(7, 3, -89293025502406),(6, 3, -89425549815391),(5, 3, -77749703984275),(4, 1, -25591661656316),(3, 2, -52237556915750),(2, 1, -24555097961596),(1, 1, -25609331564714),(0, 1, -24563932915795)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨129,0,[]⟩,⟨131,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07973

namespace NOTTKernel.R07973
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07973

namespace NOTTKernel.R07973
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07973

namespace NOTTKernel.R07973
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07973

namespace NOTTKernel.R07973
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07973

namespace NOTTKernel.R07973
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07973

namespace NOTTKernel.R07973
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,15,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07973
