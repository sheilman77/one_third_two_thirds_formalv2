import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,9,73],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10025113884664,[],[[13516119383320000,7,4,5],[189803056343800000,4,5,6],[69752623206000000000,5,3,6],[42575806432110000000,1,7],[2426163467396000,12,4,6],[31392355830000000,1,0],[31392355830000000,1,1],[31392355830000000,1,2],[31392355830000000,1,3],[31392355830000000,1,4],[31392355830000000,1,5],[31392355830000000,1,6]]⟩
def wire : List Int := (([8,6,-35469562678570,30,0,0,0,4279555292290,0,0,1,1,0,4346168679913,0,1,0,-66613387623,2,1,1,4276416056707,0,1,0,3139235583,3,2,1,4343029444330,0,2,2,-133226775246,1,6278471166,5,2,1,4343029444330,0,1,1,6278471166,7,3,1,4814009981038] ++ ([0,2,5,-1412941610124,3,-1412941610124,9,2,1,4341700822937,0,1,1,8935713952,11,3,1,4338561587354,0,2,9,9417706749,3,13403570928,13,3,1,4338561587354,0,2,9,9417706749,5,13403570928,15,4,1,4809542124062,0,3,13,-1883922146832,11,-1883922146832,7,17871427904,23,4] ++ [1,697152192455,0,1,7,16467431154332,31,5,1,692684335479,0,2,23,22339284880,15,20584288942915,39,4,1,4126275495331,0,1,7,2750937942828,47,5,1,4121807638355,0,2,39,22339284880,15,3438672428535,55,5,1,9417706748,0,2,39,20584288942915,23,3438672428535,63,6,1,4949849772])) ++ (([0,3,55,26807141856,47,24701146731498,31,4126406914242,73,3,1,8594331616376,0,1,9,-12757892380317,75,4,1,8591192380793,0,2,73,12556942332,11,-17010523173756,77,4,1,8591192380793,0,2,73,12556942332,13,-17010523173756,79,5,1,9062172917501,0,3,77,-2354902683540,75,-2354902683540,15,-21263153967195] ++ [95,6,1,4945315128918,0,2,79,24701146731498,31,-25515784760634,111,6,1,8374438431794,0,2,79,4126406914242,47,-25515784760634,127,7,1,4257580643211,0,3,111,28818004520081,95,4814141399949,63,-29768415554073,201,4,1,4336750973165,0,1,73,17030322572844,203,5,1,4333611737582,0,2,201,15696177915]) ++ ([75,21287903216055,205,5,1,4333611737582,0,2,201,15696177915,77,21287903216055,207,6,1,4804592274290,0,3,205,-2825883220248,203,-2825883220248,79,25545483859266,223,7,1,687734485707,0,2,207,28818004520081,95,29803064502477,239,7,1,4116857788583,0,2,207,4814141399949,111,29803064502477,255,8,1,0] ++ [0,3,239,32934862308664,223,5501875885656,127,34060645145688])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,201,203,205,207,223,239,255],30,255,-35469562678570,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4279555292290,0,22682111166551,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,201,203,205,207,223,239,255]⟩] (HAppend.hAppend [⟨1,4346168679913,0,22818477177380,[(0, -66613387623)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,201,203,205,207,223,239,255]⟩] [⟨2,4276416056707,0,22678971930968,[(0, 3139235583)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4343029444330,0,22812198706214,[(2, -133226775246),(1, 6278471166)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,203,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4343029444330,0,22812198706214,[(1, 6278471166)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4814009981038,0,24225140316338,[(5, -1412941610124),(3, -1412941610124)],[7,15,23,31,39,47,55,63,79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,4341700822937,0,27128421008689,[(1, 8935713952)],[9,11,13,15,31,47,63,73,75,77,79,95,111,127,201,203,205,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4338561587354,0,27119003301940,[(9, 9417706749),(3, 13403570928)],[11,15,31,47,63,75,79,95,111,127,203,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,4338561587354,0,27119003301940,[(9, 9417706749),(5, 13403570928)],[13,15,31,47,63,77,79,95,111,127,205,207,223,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4809542124062,0,29002925448772,[(13, -1883922146832),(11, -1883922146832),(7, 17871427904)],[15,31,47,63,79,95,111,127,207,223,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,697152192455,0,7757709162006,[(7, 16467431154332)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,692684335479,0,8418636505857,[(23, 22339284880),(15, 20584288942915)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4126275495331,0,24903325676386,[(7, 2750937942828)],[39,47,55,63,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4121807638355,0,28993376323113,[(39, 22339284880),(15, 3438672428535)],[47,63,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,9417706748,0,4319036733471,[(39, 20584288942915),(23, 3438672428535)],[55,63,127,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,4949849772,0,4292229591615,[(55, 26807141856),(47, 24701146731498),(31, 4126406914242)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨16,8594331616376,0,48540015936248,[(9, -12757892380317)],[73,75,77,79,95,111,127,201,203,205,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,8591192380793,0,52781900401544,[(73, 12556942332),(11, -17010523173756)],[75,79,95,111,127,203,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,8591192380793,0,52781900401544,[(73, 12556942332),(13, -17010523173756)],[77,79,95,111,127,205,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,9062172917501,0,59865364265003,[(77, -2354902683540),(75, -2354902683540),(15, -21263153967195)],[79,95,111,127,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,4945315128918,0,35304940388133,[(79, 24701146731498),(31, -25515784760634)],[95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,8374438431794,0,62737926811141,[(79, 4126406914242),(47, -25515784760634)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,4257580643211,0,34060645145688,[(111, 28818004520081),(95, 4814141399949),(63, -29768415554073)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 73 (default : Site)) (HAppend.hAppend [⟨23,4336750973165,0,31509693363404,[(73, 17030322572844)],[201,203,205,207,223,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,4333611737582,0,31493997185489,[(201, 15696177915),(75, 21287903216055)],[203,207,223,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨25,4333611737582,0,31493997185489,[(201, 15696177915),(77, 21287903216055)],[205,207,223,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,4804592274290,0,34319880405737,[(205, -2825883220248),(203, -2825883220248),(79, 25545483859266)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,687734485707,0,5501875885656,[(207, 28818004520081),(95, 29803064502477)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,4116857788583,0,32934862308664,[(207, 4814141399949),(111, 29803064502477)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 32934862308664),(223, 5501875885656),(127, 34060645145688)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,201,203,205,207,223,239]⟩
def initial : Sparse.Cells := [(29, 180, 416376444443688),(28, 50, -1303835597040495),(27, 50, -240807373148935),(26, 24, -758727588613827),(25, 4, -120703343140963),(24, 5, -152012209745969),(23, 1, -31254810159714),(22, 80, -2685669106737922),(21, 26, -1435527079089846),(20, 26, -948591570081454),(19, 15, -843761344633653),(18, 3, -153327938807329),(17, 4, -205924708628390),(16, 1, -48285132732558),(15, 28, -342470615973358),(14, 6, -92072549071488),(13, 11, -372988205802849),(12, 3, -102645456410175),(11, 11, -194673794053297),(10, 3, -61495976775663),(9, 8, -297919146675594),(8, 2, -71034316669591),(7, 3, -106620563316896),(6, 1, -35527240352241),(5, 3, -110898270238659),(4, 1, -35529897595027),(3, 2, -71129547813260),(2, 1, -35466423442987),(1, 1, -35536176066193),(0, 1, -35469562678570)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,86,[]⟩]
def batchB001 : List Choice := [⟨3,66,[]⟩]
def batchB002 : List Choice := [⟨5,66,[]⟩]
def batchB003 : List Choice := [⟨7,48,[]⟩,⟨9,9,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩]
def batchB008 : List Choice := [⟨23,21,[]⟩,⟨31,4,[]⟩,⟨39,12,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨201,0,[]⟩,⟨203,0,[]⟩,⟨205,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB008)))⟩
end NOTTKernel.R05682

namespace NOTTKernel.R05682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05682

namespace NOTTKernel.R05682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05682

namespace NOTTKernel.R05682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05682

namespace NOTTKernel.R05682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05682

namespace NOTTKernel.R05682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05682

namespace NOTTKernel.R05682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05682

namespace NOTTKernel.R05682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05682

namespace NOTTKernel.R05682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05682

namespace NOTTKernel.R05682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB008)))
end NOTTKernel.R05682

namespace NOTTKernel.R05682
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,9,73],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05682
