import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,7,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10033938268943,[],[[37526726997010000,7,5,6],[31641215286490000,7,6,7],[308320577164900000,6,7],[42422836180000000,1,0],[42422836180000000,1,1],[42422836180000000,1,2],[42422836180000000,1,3],[42422836180000000,1,4],[42422836180000000,1,5],[42422836180000000,1,6],[42422836180000000,1,7]]⟩
def wire : List Int := (([8,7,-26911652947699,22,0,0,0,3117144040590,0,0,1,1,0,3112901756972,0,1,0,4242283618,2,1,0,3112901756972,0,1,0,4242283618,3,2,1,3108659473354,0,2,2,8484567236,1,8484567236,5,2,1,4181840016064,0,1,1,-2137876518184,7,3,1,5110324531957] ++ [0,2,5,-2785453547679,3,-6004995175809,15,4,1,5106082248339,0,1,7,16969134472,31,5,1,5101839964721,0,1,15,21211418090,63,6,1,412198181892,0,1,31,28137850696974,71,4,1,4908191013446,0,1,7,808534074044,79,5,1,4903948729828,0,2,71,21211418090,15,1010667592555]) ++ ([95,6,1,4899706446210,0,2,79,25453701708,31,1212801111066,127,7,1,210064663381,0,2,95,32827492479803,63,1414934629577,133,3,1,3971775352683,0,1,5,630193990143,135,4,1,4900259868576,0,2,133,-3713938063572,7,840258653524,143,5,1,4896017584958,0,2,135,21211418090,15,1050323316905] ++ ([159,6,1,4891775301340,0,2,143,25453701708,31,1260387980286,191,7,1,202133518511,0,2,159,32827492479803,63,1470452643667,199,5,1,4698126350065,0,2,135,1010667592555,71,1050323316905,207,6,1,4693884066447,0,3,199,25453701708,143,1212801111066,79,1260387980286,223,7,1,4689641782829,0,3] ++ [207,29695985326,159,1414934629577,95,1470452643667,255,8,1,0,0,3,223,37517134262632,191,1617068148088,127,1680517307048])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,71,79,95,127,133,135,143,159,191,199,207,223,255],22,255,-26911652947699,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3117144040590,0,25271283716336,[],[0,1,2,3,5,7,15,31,63,71,79,95,127,133,135,143,159,191,199,207,223,255]⟩] [⟨1,3112901756972,0,25267041432718,[(0, 4242283618)],[1,3,5,7,15,31,63,71,79,95,127,133,135,143,159,191,199,207,223,255]⟩]) (HAppend.hAppend [⟨2,3112901756972,0,25267041432718,[(0, 4242283618)],[2,3,7,15,31,63,71,79,95,127,135,143,159,191,199,207,223,255]⟩] (HAppend.hAppend [⟨3,3108659473354,0,25258556865482,[(2, 8484567236),(1, 8484567236)],[3,7,15,31,63,71,79,95,127,135,143,159,191,199,207,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4181840016064,0,28478098493612,[(1, -2137876518184)],[5,7,15,31,63,71,79,95,127,133,135,143,159,191,199,207,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5110324531957,0,31263552041291,[(5, -2785453547679),(3, -6004995175809)],[7,15,31,63,71,79,95,127,135,143,159,191,199,207,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5106082248339,0,31246582906819,[(7, 16969134472)],[15,31,63,79,95,127,143,159,191,207,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5101839964721,0,31225371488729,[(15, 21211418090)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨8,412198181892,0,3087520791755,[(31, 28137850696974)],[63,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4908191013446,0,34554674906649,[(7, 808534074044)],[71,79,95,127,199,207,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,4903948729828,0,34533463488559,[(71, 21211418090),(15, 1010667592555)],[79,95,127,207,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,4899706446210,0,34508009786851,[(79, 25453701708),(31, 1212801111066)],[95,127,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,210064663381,0,1680517307048,[(95, 32827492479803),(63, 1414934629577)],[127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨13,3971775352683,0,30777287684117,[(5, 630193990143)],[133,135,143,159,191,199,207,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,4900259868576,0,34491225747689,[(133, -3713938063572),(7, 840258653524)],[135,143,159,191,199,207,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,4896017584958,0,34470014329599,[(135, 21211418090),(15, 1050323316905)],[143,159,191,207,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,4891775301340,0,34444560627891,[(143, 25453701708),(31, 1260387980286)],[159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨17,202133518511,0,1617068148088,[(159, 32827492479803),(63, 1470452643667)],[191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,4698126350065,0,37572283949666,[(135, 1010667592555),(71, 1050323316905)],[199,207,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4693884066447,0,37546830247958,[(199, 25453701708),(143, 1212801111066),(79, 1260387980286)],[207,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨20,4689641782829,0,37517134262632,[(207, 29695985326),(159, 1414934629577),(95, 1470452643667)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,0,0,0,[(223, 37517134262632),(191, 1617068148088),(127, 1680517307048)],[255]⟩]))))))).toArray,[3,5,7,15,31,63,71,79,95,127,133,135,143,159,191,199,207,223]⟩
def initial : Sparse.Cells := [(21, 64, 330948749984725),(20, 39, -1180963783199316),(19, 20, -610339786443581),(18, 7, -215266179302559),(17, 13, 4412392618500),(16, 10, -315163400583887),(15, 7, -221598698819135),(14, 4, -127246838570374),(13, 1, -28415093192122),(12, 12, 3143810713173),(11, 9, -283437935967141),(10, 6, -189705019893021),(9, 3, -95212981053120),(8, 3, -13110489526644),(7, 3, -97524041617566),(6, 3, -97587675871836),(5, 3, -97638583275252),(4, 1, -29045287182265),(3, 2, -53797852193690),(2, 1, -26907410664081),(1, 1, -26907410664081),(0, 1, -26911652947699)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨133,0,[]⟩,⟨135,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨199,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10683

namespace NOTTKernel.R10683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10683

namespace NOTTKernel.R10683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10683

namespace NOTTKernel.R10683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10683

namespace NOTTKernel.R10683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10683

namespace NOTTKernel.R10683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10683

namespace NOTTKernel.R10683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,7,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10683
