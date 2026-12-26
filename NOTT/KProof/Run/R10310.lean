import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,15,47,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10010347821127,[],[[227639346315900000,4,4,5],[37321421230720000,7,5,6],[1159598713285000000000,5,6,8],[12966114534850000,32,7,20000,171607,9245,3],[12862717048935000000,32,8,200,1849,9245,3],[11497579030000000,1,0],[11497579030000000,1,1],[11497579030000000,1,2],[11497579030000000,1,3],[11497579030000000,1,4],[11497579030000000,1,5],[11497579030000000,1,6],[11497579030000000,1,7],[11497579030000000,1,8]]⟩
def wire : List Int := (([9,7,-23945399426717,23,0,0,0,2842213521609,0,0,1,1,0,2841063763706,0,1,0,1149757903,2,1,0,2841063763706,0,1,0,1149757903,3,2,1,2839914005803,0,2,2,2299515806,1,2299515806,5,2,1,2839914005803,0,1,1,2299515806,7,3,1,3004485692018] ++ [0,2,5,-493715058645,3,-493715058645,15,4,1,5256280016208,0,1,7,-9007177296760,23,4,1,561221026839,0,1,7,9773058660716,31,5,1,2813015351029,0,2,23,-11258971620950,15,12216323325895,47,5,1,2706036229585,0,1,15,12751218933115,63,6,1,262771564406,0,2,47,14659587991074]) ++ ([31,15301462719738,79,5,1,6668074954807,0,1,15,-7058974692995,95,6,1,4224810289628,0,2,79,14659587991074,31,-8470769631594,111,6,1,4117831168184,0,2,79,15301462719738,47,-8470769631594,127,7,1,1674566503005,0,3,111,17102852656253,95,17851706506361,63,-9882564570193,175,6,1,2445564180985,0,1] ++ ([47,1562832291600,191,7,1,2299515806,0,2,175,17102852656253,63,1823304340200,239,7,1,3857359119584,0,2,175,-9882564570193,111,1823304340200,255,8,1,1414094454405,0,3,239,19546117321432,191,-11294359508792,127,2083776388800,367,7,1,2703736713779,0,1,111,9898661180835,383,8,1,260472048600,0,2] ++ [367,19546117321432,127,11312755635240,495,8,1,2443264665179,0,2,367,2083776388800,239,11312755635240,511,9,1,0,0,3,495,21989381986611,383,2344248437400,255,12726850089645])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,367,383,495,511],23,511,-23945399426717,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2842213521609,0,16581078895621,[],[0,1,2,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,367,383,495,511]⟩] [⟨1,2841063763706,0,16579929137718,[(0, 1149757903)],[1,3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,367,383,495,511]⟩]) (HAppend.hAppend [⟨2,2841063763706,0,16579929137718,[(0, 1149757903)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,367,383,495,511]⟩] (HAppend.hAppend [⟨3,2839914005803,0,16577629621912,[(2, 2299515806),(1, 2299515806)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,367,383,495,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,2839914005803,0,16577629621912,[(1, 2299515806)],[5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,367,383,495,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,3004485692018,0,17071344680557,[(5, -493715058645),(3, -493715058645)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,367,383,495,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,5256280016208,0,30666601845242,[(7, -9007177296760)],[15,31,47,63,79,95,111,127,175,191,239,255,367,383,495,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,561221026839,0,7298286019841,[(7, 9773058660716)],[23,31,63,95,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,2813015351029,0,18557257640791,[(23, -11258971620950),(15, 12216323325895)],[31,63,95,127,191,255,383,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2706036229585,0,17915382912127,[(15, 12751218933115)],[47,63,111,127,175,191,239,255,367,383,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,262771564406,0,3255794921053,[(47, 14659587991074),(31, 15301462719738)],[63,127,191,255,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨11,6668074954807,0,46061319448631,[(15, -7058974692995)],[79,95,111,127,239,255,367,383,495,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,4224810289628,0,31508710579001,[(79, 14659587991074),(31, -8470769631594)],[95,127,255,383,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨13,4117831168184,0,30759856728893,[(79, 15301462719738),(47, -8470769631594)],[111,127,239,255,367,383,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨14,1674566503005,0,13657004072640,[(111, 17102852656253),(95, 17851706506361),(63, -9882564570193)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,2445564180985,0,18535343237106,[(47, 1562832291600)],[175,191,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,2299515806,0,1432490580853,[(175, 17102852656253),(63, 1823304340200)],[191,255,511]⟩] (List.replicate 47 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,3857359119584,0,32272967411077,[(175, -9882564570193),(111, 1823304340200)],[239,255,495,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,1414094454405,0,12726850089645,[(239, 19546117321432),(191, -11294359508792),(127, 2083776388800)],[255,511]⟩] (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨19,2703736713779,0,21890365758832,[(111, 9898661180835)],[367,383,495,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,260472048600,0,2344248437400,[(367, 19546117321432),(127, 11312755635240)],[383,511]⟩] (List.replicate 111 (default : Site)))) (HAppend.hAppend [⟨21,2443264665179,0,21989381986611,[(367, 2083776388800),(239, 11312755635240)],[495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(495, 21989381986611),(383, 2344248437400),(255, 12726850089645)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,79,95,111,127,175,191,239,255,367,383,495]⟩
def initial : Sparse.Cells := [(22, 90, 170660750478630),(21, 15, -228561301516875),(20, 30, -41189506490220),(19, 6, -103696275980676),(18, 45, -532464878469465),(17, 9, -239182484586159),(16, 12, -57399699317994),(15, 3, -57386373851094),(14, 24, -326276069683896),(13, 6, -163088243065686),(12, 9, -269795597483781),(11, 3, -121505451604224),(10, 9, -67731622497459),(9, 3, -62074870725894),(8, 6, -141444292063215),(7, 3, -43987819652811),(6, 3, -100328527525239),(5, 3, -73306995634959),(4, 1, -23941950153008),(3, 2, -47883900306016),(2, 1, -23944249668814),(1, 1, -23944249668814),(0, 1, -23945399426717)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,25,[]⟩,⟨5,25,[]⟩,⟨7,21,[]⟩,⟨15,11,[]⟩]
def batchB004 : List Choice := [⟨23,24,[]⟩,⟨31,8,[]⟩,⟨47,6,[]⟩,⟨63,4,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,2,[]⟩,⟨191,1,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R10310

namespace NOTTKernel.R10310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10310

namespace NOTTKernel.R10310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10310

namespace NOTTKernel.R10310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10310

namespace NOTTKernel.R10310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10310

namespace NOTTKernel.R10310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10310

namespace NOTTKernel.R10310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R10310

namespace NOTTKernel.R10310
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,15,47,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10310
