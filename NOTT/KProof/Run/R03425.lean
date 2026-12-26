import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,7,9,79],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10047565163607,[],[[289248008630600000,4,1,2],[71376399731600000,4,5,6],[343755348721000000000,5,3,6],[635049043639000000000,5,6,7],[2522471437711000,12,4,6],[2892480086306000000,27,8688],[59456454510000000,1,0],[59456454510000000,1,1],[59456454510000000,1,2],[59456454510000000,1,3],[59456454510000000,1,4],[59456454510000000,1,5],[59456454510000000,1,6],[59456454510000000,1,7]]⟩
def wire : List Int := (([8,6,-20563966010596,30,0,0,0,3150617800194,-17354880517836,0,1,1,0,3699000053748,-17354880517836,1,0,-548382253554,2,1,1,41619518154,0,1,0,3108998282040,3,2,1,590001771708,0,2,2,-1096764507108,1,6217996564080,5,2,1,6374961944320,-17354880517836,1,1,-5351923781144,7,3,1,3317925681285] ++ ([0,2,5,9171108789105,3,-8183771728731,9,2,1,3692554773499,-17354880517836,1,1,12890560498,11,3,1,583556491459,0,2,9,9326994846120,3,19335840747,13,3,1,6368516664071,-17354880517836,2,9,-8027885671716,5,19335840747,15,4,1,3311480401036,0,3,13,12228145052140,11,-10911695638308,7,25781120996,21,3] ++ [1,3846544861158,-17354880517836,1,5,7585251249486,23,4,1,789508598123,0,2,21,12228145052140,7,10113668332648,29,4,1,3840099580909,-17354880517836,2,21,25781120996,13,10113668332648,31,5,1,783063317874,0,3,29,15285181315175,23,32226401245,15,12642085415810,39,4,1,2546254019514,0,1,7,3086686647084,47,5])) ++ (([1,2539808739265,0,2,39,32226401245,15,3858358308855,55,5,1,17836936352,0,2,39,12642085415810,23,3858358308855,63,6,1,11391656103,0,3,55,38671681494,47,15170502498972,31,4630029970626,73,3,1,5944539805514,-17354880517836,1,9,-6755955096045,75,4,1,2835541523474,0,2,73,12435993128160,11,-9007940128060] ++ [77,4,1,8620501696086,-17354880517836,2,73,-10703847562288,13,-9007940128060,79,5,1,5563465433051,0,3,77,15285181315175,75,-13639619547885,15,-11259925160075,93,5,1,6092084612924,-17354880517836,2,77,12642085415810,29,-11259925160075,95,6,1,3035048349889,0,3,93,18342217578210,79,15170502498972,31,-13511910192090,111,6,1,4791793771280]) ++ ([0,2,79,4630029970626,47,-13511910192090,127,7,1,2263376688118,0,3,111,17698919582134,95,5401701632397,63,-15763895224105,207,6,1,3300088744933,0,1,79,13580260128708,223,7,1,771671661771,0,2,207,17698919582134,95,15843636816826,239,7,1,2528417083162,0,2,207,5401701632397,111,15843636816826,255,8] ++ [1,0,0,3,239,20227336665296,223,6173373294168,127,18107013504944])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,73,75,77,79,93,95,111,127,207,223,239,255],30,255,-20563966010596,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3150617800194,-17354880517836,10182278650037,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,73,75,77,79,93,95,111,127,207,223,239,255]⟩] (HAppend.hAppend [⟨1,3699000053748,-17354880517836,14388041439185,[(0, -548382253554)],[1,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,73,75,77,79,93,95,111,127,207,223,239,255]⟩] [⟨2,41619518154,0,7073280367997,[(0, 3108998282040)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,590001771708,0,8170044875105,[(2, -1096764507108),(1, 6217996564080)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6374961944320,-17354880517836,25524925392941,[(1, -5351923781144)],[5,7,13,15,21,23,29,31,39,47,55,63,77,79,93,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,3317925681285,0,16353816603836,[(5, 9171108789105),(3, -8183771728731)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3692554773499,-17354880517836,18030532875087,[(1, 12890560498)],[9,11,13,15,29,31,47,63,73,75,77,79,93,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,583556491459,0,8703538028967,[(9, 9326994846120),(3, 19335840747)],[11,15,31,47,63,75,79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,6368516664071,-17354880517836,31843378719415,[(9, -8027885671716),(5, 19335840747)],[13,15,29,31,47,63,77,79,93,95,111,127,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3311480401036,0,19615233667275,[(13, 12228145052140),(11, -10911695638308),(7, 25781120996)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,3846544861158,-17354880517836,18468293323328,[(5, 7585251249486)],[21,23,29,31,55,63,93,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨11,789508598123,0,6240148271188,[(21, 12228145052140),(7, 10113668332648)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,3840099580909,-17354880517836,22258329566640,[(21, 25781120996),(13, 10113668332648)],[29,31,63,93,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,783063317874,0,6973148251465,[(29, 15285181315175),(23, 32226401245),(15, 12642085415810)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2546254019514,0,15023875378143,[(7, 3086686647084)],[39,47,55,63,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,2539808739265,0,17513620779811,[(39, 32226401245),(15, 3858358308855)],[47,63,111,127,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,17836936352,0,2381789962333,[(39, 12642085415810),(23, 3858358308855)],[55,63,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,11391656103,0,2343118280839,[(55, 38671681494),(47, 15170502498972),(31, 4630029970626)],[63,127,255]⟩] (List.replicate 9 (default : Site))) (HAppend.hAppend [⟨18,5944539805514,-17354880517836,35983886190241,[(9, -6755955096045)],[73,75,77,79,93,95,111,127,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,2835541523474,0,23547893062081,[(73, 12435993128160),(11, -9007940128060)],[75,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,8620501696086,-17354880517836,52472693925141,[(73, -10703847562288),(13, -9007940128060)],[77,79,93,95,111,127,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,5563465433051,0,37187512609966,[(77, 15285181315175),(75, -13639619547885),(15, -11259925160075)],[79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨22,6092084612924,-17354880517836,40359227689204,[(77, 12642085415810),(29, -11259925160075)],[93,95,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,3035048349889,0,22017010110994,[(93, 18342217578210),(79, 15170502498972),(31, -13511910192090)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,4791793771280,0,35805933087078,[(79, 4630029970626),(47, -13511910192090)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,2263376688118,0,18107013504944,[(111, 17698919582134),(95, 5401701632397),(63, -15763895224105)],[127,255]⟩] (List.replicate 79 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,3300088744933,0,23872292876302,[(79, 13580260128708)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,771671661771,0,6173373294168,[(207, 17698919582134),(95, 15843636816826)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,2528417083162,0,20227336665296,[(207, 5401701632397),(111, 15843636816826)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 20227336665296),(223, 6173373294168),(127, 18107013504944)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,39,47,55,63,73,75,77,79,93,95,111,127,207,223,239]⟩
def initial : Sparse.Cells := [(29, 187, 874601642432729),(28, 41, -534686702083539),(27, 51, -63488960137377),(26, 15, -270909367750232),(25, 95, -1391551819595739),(24, 26, -756737416056738),(23, 36, -628434311524891),(22, 6, -266328405127262),(21, 15, -474613269680852),(20, 3, -164212061751528),(19, 4, -87623115167489),(18, 1, -45210293317533),(17, 33, -140804717520421),(16, 7, -47903702620392),(15, 11, -202943583822286),(14, 3, -57846730708133),(13, 15, -126554109896283),(12, 3, -106262824142939),(11, 4, -43416661395109),(10, 1, -36233901313644),(9, 8, -176060398788728),(8, 2, -90282040615587),(7, 3, -45179875111772),(6, 1, -38454338221488),(5, 3, -67106790649385),(4, 1, -43819152563130),(3, 2, -33446083935734),(2, 1, -17454967728556),(1, 1, -38467228781986),(0, 1, -37918846528432)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,109,[]⟩]
def batchB001 : List Choice := [⟨3,48,[]⟩]
def batchB002 : List Choice := [⟨5,92,[]⟩]
def batchB003 : List Choice := [⟨7,20,[]⟩,⟨9,43,[]⟩,⟨11,5,[]⟩,⟨13,11,[]⟩,⟨15,4,[]⟩]
def batchB008 : List Choice := [⟨21,52,[]⟩,⟨23,14,[]⟩,⟨29,8,[]⟩,⟨31,2,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩]
def batchB015 : List Choice := [⟨63,1,[]⟩,⟨73,1,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨93,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB008 batchB015)))⟩
end NOTTKernel.R03425

namespace NOTTKernel.R03425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03425

namespace NOTTKernel.R03425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03425

namespace NOTTKernel.R03425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03425

namespace NOTTKernel.R03425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 20, 546615817362380107743250089958724344722417873555382042592430219006550412704501857270036653271268997868498154531820083874204388192328062583534866945819800138634982815469827604642029409282942967905338426713355921312714760028528506926564931413403699904563073470226403403845460959614623770537598113866881659073125860134831647487180605803215847443483811575394248208108669966468333391578750969548954501840486657228291305550744641318853083812937371823544360240279408114315674400403758022605000942318971383086787527995867282439752914104284152772963073324177301177765946526823461238057819131630070621024268303887576645829673694875604436992653834729681495090606007611367823942369321508047581474361496202091006348967717208093)] 11 81813550465121074656927472544651266)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 20, 546615817362380107743250089958724344722417873555382042592430219006550412704501857270036653271268997868498154531820083874204388192328062583534866945819800138634982815469827604642029409282942967905338426713355921312714760028528506926564931413403699904563073470226403403845460959614623770537598113866881659073125860134831647487180605803215847443483811575394248208108669966468333391578750969548954501840486657228291305550744641318853083812937371823544360240279408114315674400403758022605000942318971383086787527995867282439752914104284152772963073324177301177765946526823461238057819131630070621024268303887576645829673694875604436992653834729681495090606007611367823942369321508047581474361496202091006348967717208093)] 5 1108780364412959)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 109 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 13 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03425

namespace NOTTKernel.R03425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03425

namespace NOTTKernel.R03425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03425

namespace NOTTKernel.R03425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03425

namespace NOTTKernel.R03425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03425

namespace NOTTKernel.R03425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03425

namespace NOTTKernel.R03425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03425

namespace NOTTKernel.R03425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB008 passB015)))
end NOTTKernel.R03425

namespace NOTTKernel.R03425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,7,9,79],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03425
