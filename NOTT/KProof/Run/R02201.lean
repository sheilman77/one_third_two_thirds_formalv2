import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,2,39],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055215349071,[],[[86497631520600000,4,3,4],[38935955866860000,7,4,5],[22206967336390000000,1,6],[1680786760057000000000,5,5,6],[1347832511423000,13,2,4,5],[78879070100000000,1,0],[78879070100000000,1,1],[78879070100000000,1,2],[78879070100000000,1,3],[78879070100000000,1,4],[78879070100000000,1,5]]⟩
def wire : List Int := (([7,2,-15322243167913,27,0,0,0,2268024175697,0,0,1,1,0,2323106544434,0,1,0,-55082368737,2,1,1,4908676211815,0,1,0,-2640652036118,3,2,1,5026728856299,0,2,2,-236105288968,1,-5407244623730,5,2,1,967386126001,0,1,1,2711440836866,7,3,1,3671008437866] ++ ([0,2,5,-8110866935595,3,4067161255299,9,2,1,1387272046472,0,1,1,1871668995924,11,3,1,4090894358337,0,2,9,-8110866935595,3,2807503493886,13,3,1,31551628039,0,2,9,4067161255299,5,2807503493886,15,4,1,2735173939904,0,3,13,-10814489247460,11,5422881673732,7,3743337991848,19,3] ++ [1,2307330730415,0,1,3,8158194377652,23,4,1,951610311982,0,2,19,5422881673732,7,10877592503536,27,4,1,1371496232453,0,2,19,3743337991848,11,10877592503536,31,5,1,15775814020,0,3,27,6778602092165,23,4679172489810,15,13596990629420,34,2,1,5432810371377,0,1,2,-1048268319124,35,3])) ++ ([1,5550863015861,0,2,34,-354157933452,3,-1572402478686,39,4,1,4195142597428,0,2,35,5422881673732,7,-2096536638248,43,4,1,4615028517899,0,2,35,3743337991848,11,-2096536638248,47,5,1,3259308099466,0,3,43,6778602092165,39,4679172489810,15,-2620670797810,51,4,1,2831464889977,0,2,35,10877592503536] ++ ([19,-2096536638248,55,5,1,1475744471544,0,3,51,6778602092165,39,13596990629420,23,-2620670797810,59,5,1,1895630392015,0,3,51,4679172489810,43,13596990629420,27,-2620670797810,63,6,1,539909973582,0,4,59,8134322510598,55,5615006987772,47,16316388755304,31,-3144804957372,103,5,1,3655232623846,0,1,39,2699549867910] ++ [111,6,1,2719398125884,0,2,103,5615006987772,47,3239459841492,119,6,1,935834497962,0,2,103,16316388755304,55,3239459841492,127,7,1,0,0,3,119,6550841485734,111,19035786881188,63,3779369815074])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,103,111,119,127],27,127,-15322243167913,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2268024175697,0,8880928201677,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,103,111,119,127]⟩] (HAppend.hAppend [⟨1,2323106544434,0,8936010570414,[(0, -55082368737)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,103,111,119,127]⟩] [⟨2,4908676211815,0,18658708109928,[(0, -2640652036118)],[2,3,7,11,15,19,23,27,31,34,35,39,43,47,51,55,59,63,103,111,119,127]⟩])) (HAppend.hAppend [⟨3,5026728856299,0,18894813398896,[(2, -236105288968),(1, -5407244623730)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,967386126001,0,6224569733548,[(1, 2711440836866)],[5,7,13,15,23,31,39,47,55,63,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3671008437866,0,16191329851048,[(5, -8110866935595),(3, 4067161255299)],[7,15,23,31,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1387272046472,0,7484227494961,[(1, 1871668995924)],[9,11,13,15,27,31,43,47,59,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4090894358337,0,18290759453403,[(9, -8110866935595),(3, 2807503493886)],[11,15,27,31,43,47,59,63,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,31551628039,0,3417066239662,[(9, 4067161255299),(5, 2807503493886)],[13,15,31,47,63,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2735173939904,0,14231555487122,[(13, -10814489247460),(11, 5422881673732),(7, 3743337991848)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,2307330730415,0,10736619021244,[(3, 8158194377652)],[19,23,27,31,51,55,59,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,951610311982,0,5313737347512,[(19, 5422881673732),(7, 10877592503536)],[23,31,55,63,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨12,1371496232453,0,7413166949867,[(19, 3743337991848),(11, 10877592503536)],[27,31,59,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,15775814020,0,634564857702,[(27, 6778602092165),(23, 4679172489810),(15, 13596990629420)],[31,63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨14,5432810371377,0,26696413465095,[(2, -1048268319124)],[34,35,39,43,47,51,55,59,63,103,111,119,127]⟩] [⟨15,5550863015861,0,27050571398547,[(34, -354157933452),(3, -1572402478686)],[35,39,43,47,51,55,59,63,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,4195142597428,0,22991367432266,[(35, 5422881673732),(7, -2096536638248)],[39,47,55,63,103,111,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,4615028517899,0,25510682955092,[(35, 3743337991848),(11, -2096536638248)],[43,47,59,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,3259308099466,0,20095758570378,[(43, 6778602092165),(39, 4679172489810),(15, -2620670797810)],[47,63,111,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,2831464889977,0,16172978895011,[(35, 10877592503536),(19, -2096536638248)],[51,55,59,63,119,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1475744471544,0,9394376802846,[(51, 6778602092165),(39, 13596990629420),(23, -2620670797810)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,1895630392015,0,11913692325672,[(51, 4679172489810),(43, 13596990629420),(27, -2620670797810)],[59,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,539909973582,0,3779369815074,[(59, 8134322510598),(55, 5615006987772),(47, 16316388755304),(31, -3144804957372)],[63,127]⟩] (List.replicate 39 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,3655232623846,0,22867230241038,[(39, 2699549867910)],[103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,2719398125884,0,19035786881188,[(103, 5615006987772),(47, 3239459841492)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,935834497962,0,6550841485734,[(103, 16316388755304),(55, 3239459841492)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,0,0,0,[(119, 6550841485734),(111, 19035786881188),(63, 3779369815074)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,34,35,39,43,47,51,55,59,63,103,111,119]⟩
def initial : Sparse.Cells := [(26, 118, 583916919215210),(25, 22, -24518549576165),(24, 26, -275400167462909),(23, 6, -86943362531606),(22, 70, -19769222397932),(21, 16, -112917918188986),(20, 16, -87304877040255),(19, 5, -55721174731321),(18, 20, -286936043687775),(17, 6, -111538380148486),(16, 6, -103140661739066),(15, 3, -61493697067358),(14, 1, -19011163523155),(13, 18, -22320941328220),(12, 5, -37532815545699),(11, 5, -30814640818163),(10, 2, -22667181898075),(9, 8, -120038282909593),(8, 2, -19296876491325),(7, 3, -54985087141928),(6, 1, -13505656540726),(5, 3, -51625999778160),(4, 1, -12665884699784),(3, 2, -38983570653379),(2, 1, -17962895204031),(1, 1, -15377325536650),(0, 1, -15322243167913)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,4,[]⟩,⟨7,0,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,3,[]⟩,⟨15,0,[]⟩,⟨19,0,[]⟩,⟨23,2,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R02201

namespace NOTTKernel.R02201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02201

namespace NOTTKernel.R02201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02201

namespace NOTTKernel.R02201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02201

namespace NOTTKernel.R02201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02201

namespace NOTTKernel.R02201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R02201

namespace NOTTKernel.R02201
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,2,39],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02201
