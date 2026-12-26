import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,13,109],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10038138301760,[],[[341012199408400000,4,1,2],[25637738982970000,7,4,5],[40308713953390000000,1,7],[47672877200000000,1,0],[47672877200000000,1,1],[47672877200000000,1,2],[47672877200000000,1,3],[47672877200000000,1,4],[47672877200000000,1,5],[47672877200000000,1,6]]⟩
def wire : List Int := (([8,6,-35727507187949,27,0,0,0,4312499290546,0,0,1,1,0,4555988883996,0,1,0,-243489593450,2,1,1,649353127573,0,1,0,3663146162973,3,2,1,892842721023,0,2,2,-486979186900,1,7326292325946,5,2,1,8350312711613,0,1,1,-7588647655234,7,3,1,4687166548640] ++ ([0,2,5,10989438488919,3,-11382971482851,9,2,1,4551221596276,0,1,1,9534575440,11,3,1,888075433303,0,2,9,10989438488919,3,14301863160,13,3,1,8345545423893,0,2,9,-11382971482851,5,14301863160,15,4,1,4682399260920,0,3,13,14652584651892,11,-15177295310468,7,19069150880,23,4] ++ [1,1481399360202,0,1,7,12823068753752,31,5,1,1476632072482,0,2,23,23836438600,15,16028835942190,37,3,1,10909319322190,0,1,5,-7677019831731,39,4,1,7246173159217,0,2,37,14652584651892,7,-10236026442308,45,4,1,10904552034470,0,2,37,19069150880,13,-10236026442308,47,5,1,7241405871497])) ++ ([0,3,45,18315730814865,39,23836438600,15,-12795033052885,55,5,1,4040405970779,0,2,39,16028835942190,23,-12795033052885,63,6,1,4035638683059,0,3,55,28603726320,47,19234603130628,31,-15354039663462,77,4,1,8340778136173,0,1,13,19069150880,79,5,1,4677631973200,0,2,77,18315730814865,15,23836438600] ++ ([95,6,1,1471864784762,0,2,79,19234603130628,31,28603726320,109,5,1,10899784746750,0,2,77,-12795033052885,45,23836438600,111,6,1,7236638583777,0,3,109,21978876977838,79,-15354039663462,47,28603726320,127,7,1,4030871395339,0,3,111,22440370319066,95,-17913046274039,63,33371014040,237,6,1,6868913351411] ++ [0,1,109,24185228372034,239,7,1,3205767188438,0,2,237,25642023140811,111,28216099767373,255,8,1,0,0,2,239,25646137507504,127,32246971162712])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,237,239,255],27,255,-35727507187949,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4312499290546,0,18404538085948,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,237,239,255]⟩] (HAppend.hAppend [⟨1,4555988883996,0,22554663435821,[(0, -243489593450)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,237,239,255]⟩] [⟨2,649353127573,0,14741391922975,[(0, 3663146162973)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩])) (HAppend.hAppend [⟨3,892842721023,0,15228371109875,[(2, -486979186900),(1, 7326292325946)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,8350312711613,0,38198872296264,[(1, -7588647655234)],[5,7,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,237,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4687166548640,0,27209433807345,[(5, 10989438488919),(3, -11382971482851)],[7,15,23,31,39,47,55,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,4551221596276,0,26203507735634,[(1, 9534575440)],[9,11,13,15,31,45,47,63,77,79,95,109,111,127,237,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,888075433303,0,15214069246715,[(9, 10989438488919),(3, 14301863160)],[11,15,31,47,63,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,8345545423893,0,45043949209075,[(9, -11382971482851),(5, 14301863160)],[13,15,31,45,47,63,77,79,95,109,111,127,237,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4682399260920,0,30391364557183,[(13, 14652584651892),(11, -15177295310468),(7, 19069150880)],[15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1481399360202,0,14386365053593,[(7, 12823068753752)],[23,31,55,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,1476632072482,0,14362528614993,[(23, 23836438600),(15, 16028835942190)],[31,63,95,127,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,10909319322190,0,62990366497154,[(5, -7677019831731)],[37,39,45,47,55,63,109,111,127,237,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,7246173159217,0,48337781845262,[(37, 14652584651892),(7, -10236026442308)],[39,47,55,63,111,127,239,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,10904552034470,0,69830676122245,[(37, 19069150880),(13, -10236026442308)],[45,47,63,109,111,127,237,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,7241405871497,0,51514945307380,[(45, 18315730814865),(39, 23836438600),(15, -12795033052885)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,4040405970779,0,32308945903072,[(39, 16028835942190),(23, -12795033052885)],[55,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,4035638683059,0,32280342176752,[(55, 28603726320),(47, 19234603130628),(31, -15354039663462)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨18,8340778136173,0,51884258834166,[(13, 19069150880)],[77,79,95,109,111,127,237,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,4677631973200,0,33568528019301,[(77, 18315730814865),(15, 23836438600)],[79,95,111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1471864784762,0,14333924888673,[(79, 19234603130628),(31, 28603726320)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 13 (default : Site)) [⟨21,10899784746750,0,75473389020349,[(77, -12795033052885),(45, 23836438600)],[109,111,127,237,239,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨22,7236638583777,0,53862237274877,[(109, 21978876977838),(79, -15354039663462),(47, 28603726320)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,4030871395339,0,32246971162712,[(111, 22440370319066),(95, -17913046274039),(63, 33371014040)],[127,255]⟩] (HAppend.hAppend (List.replicate 109 (default : Site)) [⟨24,6868913351411,0,51288160648315,[(109, 24185228372034)],[237,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,3205767188438,0,25646137507504,[(237, 25642023140811),(111, 28216099767373)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 25646137507504),(127, 32246971162712)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,77,79,95,109,111,127,237,239]⟩
def initial : Sparse.Cells := [(26, 119, 432541573513709),(25, 35, -572709818481683),(24, 5, -158023477154706),(23, 84, -2601108998435056),(22, 30, -1389379450052222),(21, 5, -278949619014876),(20, 21, -430591490344476),(19, 10, -363760428498050),(18, 2, -90851637960523),(17, 33, -1079276439318839),(16, 7, -236157095233525),(15, 15, -703452446688666),(14, 3, -162579424264383),(13, 4, -183824352524141),(12, 1, -51236664268364),(11, 11, -259491734142226),(10, 3, -78062987319489),(9, 8, -309730943676057),(8, 2, -90889776262283),(7, 3, -86139464658049),(6, 1, -35961462205959),(5, 3, -116532193580745),(4, 1, -43559644436633),(3, 2, -61196044667329),(2, 1, -32064361024976),(1, 1, -35970996781399),(0, 1, -35727507187949)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,69,[]⟩]
def batchB001 : List Choice := [⟨3,36,[]⟩,⟨5,12,[]⟩,⟨7,11,[]⟩,⟨9,8,[]⟩,⟨11,10,[]⟩,⟨13,6,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨23,8,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,3,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨237,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB008))⟩
end NOTTKernel.R05525

namespace NOTTKernel.R05525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05525

namespace NOTTKernel.R05525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05525

namespace NOTTKernel.R05525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05525

namespace NOTTKernel.R05525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05525

namespace NOTTKernel.R05525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05525

namespace NOTTKernel.R05525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05525

namespace NOTTKernel.R05525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB008))
end NOTTKernel.R05525

namespace NOTTKernel.R05525
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,13,109],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05525
