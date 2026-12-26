import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,31,47],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024836611080,[],[[302010141929700000,4,1,2],[34123529780010000,7,4,5],[547444183405000000000,5,5,7],[7759631235050000,25,6,20000,159707],[143245439729800000000,25,7,20,173],[31045763850000000,1,0],[31045763850000000,1,1],[31045763850000000,1,2],[31045763850000000,1,3],[31045763850000000,1,4],[31045763850000000,1,5],[31045763850000000,1,6],[31045763850000000,1,7]]⟩
def wire : List Int := (([8,4,-23854928213280,23,0,0,0,3264801413699,0,0,1,1,1,3481560220639,0,1,0,-216758806940,2,1,1,21732034693,0,1,0,3243069379006,3,2,1,238490841633,0,2,2,-433517613880,1,6486138758012,5,2,1,7674278196315,0,1,1,-8385435951352,7,3,1,4431208817309] ++ [0,2,5,9729208137018,3,-12578153927028,9,2,1,3478455644254,0,1,1,6209152770,11,3,1,235386265248,0,2,9,9729208137018,3,9313729155,13,3,1,7671173619930,0,2,9,-12578153927028,5,9313729155,15,4,1,4428104240924,0,3,13,12972277516024,11,-16770871902704,7,12418305540,23,4]) ++ ([1,167610930241,0,1,7,17054391548272,31,5,1,164506353856,0,2,23,15522881925,15,21317989435340,37,3,1,9988638231121,0,1,5,-6943080104418,39,4,1,6745568852115,0,2,37,12972277516024,7,-9257440139224,45,4,1,9985533654736,0,2,37,12418305540,13,-9257440139224,47,5,1,6742464275730] ++ ([0,3,45,16215346895030,39,15522881925,15,-11571800174030,55,5,1,2481970965047,0,2,39,21317989435340,23,-11571800174030,63,6,1,2478866388662,0,3,55,18627458310,47,25581587322408,31,-13886160208836,95,6,1,6209152770,0,1,31,949783206516,127,7,1,2320569187576,0,2,95,-16200520243642,63,1108080407602] ++ [175,6,1,4421895088154,0,1,47,13923415125456,191,7,1,158297201086,0,2,175,29845185209476,63,16243984313032,255,8,1,0,0,2,191,1266377608688,127,18564553500608])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,175,191,255],23,255,-23854928213280,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3264801413699,0,10615128731777,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,175,191,255]⟩] [⟨1,3481560220639,0,14291715724663,[(0, -216758806940)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,175,191,255]⟩]) (HAppend.hAppend [⟨2,21732034693,0,7372059352771,[(0, 3243069379006)],[2,3,7,11,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (HAppend.hAppend [⟨3,238490841633,0,7805576966651,[(2, -433517613880),(1, 6486138758012)],[3,7,11,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,7674278196315,0,30112939030697,[(1, -8385435951352)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4431208817309,0,20383730893679,[(5, 9729208137018),(3, -12578153927028)],[7,15,23,31,39,47,55,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3478455644254,0,17590142133136,[(1, 6209152770)],[9,11,13,15,31,45,47,63,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,235386265248,0,7860933996118,[(9, 9729208137018),(3, 9313729155)],[11,15,31,47,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,7671173619930,0,37604083414846,[(9, -12578153927028),(5, 9313729155)],[13,15,31,45,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4428104240924,0,24631805898822,[(13, 12972277516024),(11, -16770871902704),(7, 12418305540)],[15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,167610930241,0,3329339345407,[(7, 17054391548272)],[23,31,55,63,95,127,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,164506353856,0,3313816463482,[(23, 15522881925),(15, 21317989435340)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,9988638231121,0,51819256331394,[(5, -6943080104418)],[37,39,45,47,55,63,127,175,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,6745568852115,0,38846978815370,[(37, 12972277516024),(7, -9257440139224)],[39,47,55,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,9985533654736,0,59307296139158,[(37, 12418305540),(13, -9257440139224)],[45,47,63,127,175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,6742464275730,0,43091949244128,[(45, 16215346895030),(39, 15522881925),(15, -11571800174030)],[47,63,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,2481970965047,0,17528989380030,[(39, 21317989435340),(23, -11571800174030)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,2478866388662,0,17510361921720,[(55, 18627458310),(47, 25581587322408),(31, -13886160208836)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,6209152770,0,2364033256966,[(31, 949783206516)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,2320569187576,0,18564553500608,[(95, -16200520243642),(63, 1108080407602)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨20,4421895088154,0,31111562818164,[(47, 13923415125456)],[175,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,158297201086,0,1266377608688,[(175, 29845185209476),(63, 16243984313032)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 1266377608688),(127, 18564553500608)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,175,191]⟩
def initial : Sparse.Cells := [(22, 92, 223879235442176),(21, 48, 111605208746882),(20, 15, -335610502937808),(19, 44, -765352452548482),(18, 11, -87199834531780),(17, 33, -536513548787506),(16, 7, -125510808911496),(15, 15, -544461729819648),(14, 3, -126994106085793),(13, 4, -140715393376610),(12, 1, -39400203075990),(11, 11, -97647449803456),(10, 3, -35351972754156),(9, 8, -232885961177795),(8, 2, -69091441036895),(7, 3, -52948566982484),(6, 1, -24065477867450),(5, 3, -86515147398972),(4, 1, -32457122971572),(3, 2, -38630924710362),(2, 1, -20611858834274),(1, 1, -24071687020220),(0, 1, -23854928213280)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,59,[]⟩]
def batchB001 : List Choice := [⟨2,156,[]⟩]
def batchB002 : List Choice := [⟨3,77,[]⟩,⟨5,17,[]⟩]
def batchB004 : List Choice := [⟨7,23,[]⟩,⟨9,15,[]⟩,⟨11,15,[]⟩,⟨13,6,[]⟩,⟨15,8,[]⟩,⟨23,14,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩]
def batchB015 : List Choice := [⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB015)))⟩
end NOTTKernel.R01001

namespace NOTTKernel.R01001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01001

namespace NOTTKernel.R01001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01001

namespace NOTTKernel.R01001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01001

namespace NOTTKernel.R01001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01001

namespace NOTTKernel.R01001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 16, 1542592194743371759409610257890099706100689420660382050798932887947270488458076608392971594823220924561619614458048814879540860047249187303158372619024287394872224762576037055543144867926507553273223335924637941193128391903622935181862332487025080644911007438968921193437464308305014698075901049524581436743144072717103539615278651692674194414112407480519752577495135696169637557842611790997313793128295316513512898328688835657927560084905406683773564868198189035363258499578445791095265737190962089676897328745054592144283049077450553098353762487848397879668758)] 8 14358282333115170179520514)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(36028797018963968, 10, 691158033843303509637278416590638201374863921879095817342917974296829946288421886256000590368969030464380662422988366918934862624193455145470108118997720236720020306330833232246489232047489019550748789733931778587800219484553738694658545529835256027926645389253048112377488956642602586555313604300808736501217472566409860725860268849740889481518092398409809942)] 3 398522383),(Sparse.frame 126 [(18014398509481984, 15, 173199028212628851516650802872004019757955235987661216803661230231183973886757827651912902253092618059096169265789745995474562324047526185064221373275710772485107221419899190352948451007823650380401018927947093593102962774831677230691576677893793883177828066044585405184450204955731365645855914846903817352412791912586011199135617285416951063725694745972771478267278565567937128974661605596600474316336966147148445345040421982679974934320874198010098817427893467396088342202387592138999421995561163325193842210258289811958036619894806)] 4 816173856783),(Sparse.frame 127 [(9007199254740992, 16, 1542592194743371759409610257890099706100689420660382050798932887947270488458076608392971594823220924561619614458048814879540860047249187303158372619024287394872224762576037055543144867926507553273223335924637941193128391903622935181862332487025080644911007438968921193437464308305014698075901049524581436743144072717103539615278651692674194414112407480519752577495135696169637557842611790997313793128295316513512898328688835657927560084905406683773564868198189035363258499578445791095265737190962089676897328745054592144283049077450553098353762487848397879668758)] 6 3423281272200386567)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 156 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 60 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01001

namespace NOTTKernel.R01001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R01001

namespace NOTTKernel.R01001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01001

namespace NOTTKernel.R01001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01001

namespace NOTTKernel.R01001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01001

namespace NOTTKernel.R01001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB015)))
end NOTTKernel.R01001

namespace NOTTKernel.R01001
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,31,47],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01001
