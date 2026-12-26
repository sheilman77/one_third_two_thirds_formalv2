import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,31,11],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004788654423,[],[[819607550551900000,0,1,2],[14417413980200000,0,5,6],[11720041510000000,4,5,6],[7712749697890000,7,6,7],[771274969789000000,27,8688],[5985818030000000,1,0],[5985818030000000,1,1],[5985818030000000,1,2],[5985818030000000,1,3],[5985818030000000,1,4],[5985818030000000,1,5],[5985818030000000,1,6],[5985818030000000,1,7]]⟩
def wire : List Int := (([8,6,-9209510271483,27,0,0,0,776063624210,-4627649818734,0,1,1,0,775465042407,-4627649818734,1,0,598581803,2,1,1,775465042407,0,1,0,598581803,3,2,1,774866460604,0,2,2,1197163606,1,1197163606,5,2,1,774866460604,-4627649818734,1,1,8197272669125,7,3,1,782800069021] ++ ([0,2,5,-23800825251,3,-23800825251,9,2,1,774866460604,-4627649818734,1,1,1197163606,11,3,1,965968272543,0,2,9,-573305435817,3,-573305435817,13,3,1,774267878801,-4627649818734,2,9,8197871250928,5,1795745409,15,4,1,973901880960,0,3,13,-798536008636,11,-31734433668,7,-764407247756,21,3] ++ [1,774267878801,-4627649818734,1,5,1795745409,23,4,1,782201487218,0,2,21,-31734433668,7,2394327212,29,4,1,773669296998,-4627649818734,2,21,2394327212,13,2394327212,31,5,1,981835489377,0,3,29,-1040830961895,23,-998170010795,15,-39668042085,39,4,1,656468881899,0,1,7,505324748488,47,5])) ++ ([1,847570693838,0,2,39,-955509059695,15,631655935610,55,5,1,655870300096,0,2,39,2992909015,23,631655935610,63,6,1,855504302255,0,3,55,-1197804012954,47,-47601650502,31,757987122732,95,6,1,126929768925,0,1,31,5273608462514,127,7,1,598581803,0,2,95,884318309854,63,5984340043164] ++ ([139,4,1,965369690740,0,1,11,2394327212,143,5,1,973303299157,0,2,139,-39668042085,15,2992909015,159,6,1,981236907574,0,2,143,-47601650502,31,3591490818,175,6,1,846972112035,0,2,143,757987122732,47,3591490818,191,7,1,854905720452,0,3,175,-55535258919,159,884318309854] ++ [63,4190072621,223,7,1,126331187122,0,2,159,6128514182966,95,4190072621,255,8,1,0,0,3,223,1010649496976,191,6839245763616,127,4788654424])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,139,143,159,175,191,223,255],27,255,-9209510271483,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,776063624210,-4627649818734,5144934663367,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,139,143,159,175,191,223,255]⟩] (HAppend.hAppend [⟨1,775465042407,-4627649818734,5144336081564,[(0, 598581803)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,139,143,159,175,191,223,255]⟩] [⟨2,775465042407,0,5144336081564,[(0, 598581803)],[2,3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223,255]⟩])) (HAppend.hAppend [⟨3,774866460604,0,5143138917958,[(2, 1197163606),(1, 1197163606)],[3,7,11,15,23,31,39,47,55,63,95,127,139,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,774866460604,-4627649818734,5126074537518,[(1, 8197272669125)],[5,7,13,15,21,23,29,31,39,47,55,63,95,127,143,159,175,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,782800069021,0,5166939743209,[(5, -23800825251),(3, -23800825251)],[7,15,23,31,39,47,55,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,774866460604,-4627649818734,5518007515222,[(1, 1197163606)],[9,11,13,15,29,31,47,63,95,127,139,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,965968272543,0,6091312951039,[(9, -573305435817),(3, -573305435817)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,774267878801,-4627649818734,5124278792109,[(9, 8197871250928),(5, 1795745409)],[13,15,29,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,973901880960,0,6123047384707,[(13, -798536008636),(11, -31734433668),(7, -764407247756)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,774267878801,-4627649818734,5124278792109,[(5, 1795745409)],[21,23,29,31,55,63,95,127,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,782201487218,0,5164545415997,[(21, -31734433668),(7, 2394327212)],[23,31,55,63,95,127,159,191,223,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,773669296998,-4627649818734,5121884464897,[(21, 2394327212),(13, 2394327212)],[29,31,63,95,127,159,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,981835489377,0,6162715426792,[(29, -1040830961895),(23, -998170010795),(15, -39668042085)],[31,63,95,127,159,191,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,656468881899,0,4794317593649,[(7, 505324748488)],[39,47,55,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,847570693838,0,5941527047086,[(39, -955509059695),(15, 631655935610)],[47,63,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,655870300096,0,4791324684634,[(39, 2992909015),(23, 631655935610)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,855504302255,0,5989128697588,[(55, -1197804012954),(47, -47601650502),(31, 757987122732)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,126929768925,0,889106964278,[(31, 5273608462514)],[95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,598581803,0,4788654424,[(95, 884318309854),(63, 5984340043164)],[127,255]⟩] (List.replicate 11 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,965369690740,0,7051893987355,[(11, 2394327212)],[139,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,973303299157,0,7091562029440,[(139, -39668042085),(15, 2992909015)],[143,159,175,191,223,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,981236907574,0,7139163679942,[(143, -47601650502),(31, 3591490818)],[159,191,223,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,846972112035,0,6783710504697,[(143, 757987122732),(47, 3591490818)],[175,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,854905720452,0,6839245763616,[(175, -55535258919),(159, 884318309854),(63, 4190072621)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,126331187122,0,1010649496976,[(159, 6128514182966),(95, 4190072621)],[223,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,0,0,0,[(223, 1010649496976),(191, 6839245763616),(127, 4788654424)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,95,127,139,143,159,175,191,223]⟩
def initial : Sparse.Cells := [(26, 170, 106549024198067),(25, 41, -17907937675140),(24, 81, -485210977358574),(23, 22, -146542777098249),(22, 26, -170581841028335),(21, 11, -84277651804137),(20, 3, -29335876904037),(19, 48, 14022547590517),(18, 15, -6730316493236),(17, 33, -189995131988469),(16, 7, -35979759109141),(15, 11, -70642490043162),(14, 3, -17982496302992),(13, 15, -85834443430946),(12, 3, -16905296300004),(11, 4, -20532865275634),(10, 1, -5637493093880),(9, 8, -54846714045965),(8, 2, -11274986187760),(7, 3, -29343059885673),(6, 1, -13835364344808),(5, 3, -19498470548456),(4, 1, -5639288839289),(3, 2, -18415429052148),(2, 1, -9208911689680),(1, 1, -13836561508414),(0, 1, -13837160090217)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,48,[1,21]⟩,⟨3,17,[]⟩,⟨5,3,[]⟩,⟨7,2,[]⟩,⟨9,12,[]⟩,⟨11,4,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩]
def batchB010 : List Choice := [⟨29,0,[]⟩,⟨31,0,[]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨139,2,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB010)⟩
end NOTTKernel.R03540

namespace NOTTKernel.R03540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03540

namespace NOTTKernel.R03540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03540

namespace NOTTKernel.R03540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03540

namespace NOTTKernel.R03540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03540

namespace NOTTKernel.R03540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03540

namespace NOTTKernel.R03540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB010)
end NOTTKernel.R03540

namespace NOTTKernel.R03540
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,31,11],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03540
