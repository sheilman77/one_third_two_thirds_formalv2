import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,63],5)
def packet : Insertion.Rows.Replay.Packet := ⟨1609608000000000,16097684492113680456,[1,1,1,2,1,3,1,3,2,8,3,11,3,11,6,28,11,39,28,67],[[74663218553948824800000,0,4,5],[134741388689796688800000,0,6,7],[3424325089207102080000000,1,7],[608467728194027301600000,22],[757512469821718010400000,23],[2005615140088560000000,1,0],[2005615140088560000000,1,1],[2005615140088560000000,1,2],[2005615140088560000000,1,3],[2005615140088560000000,1,4],[2005615140088560000000,1,5],[2005615140088560000000,1,6],[1,33,7,0,6084677281940273016000000000],[1,34,7,1,2028225760646757672000000000],[1,33,11,0,22725374094651540312000000000],[1,34,11,1,7575124698217180104000000000],[1,33,13,1,48554530638689539464000000000],[1,34,13,0,24277265319344769732000000000],[1,33,15,1,19744479262097726136000000000],[1,34,15,0,2468059907762215767000000000],[1,33,23,0,6084677281940273016000000000],[1,34,23,1,2028225760646757672000000000],[1,33,31,1,13659801980157453120000000000],[1,34,31,0,1241800180014313920000000000],[1,33,39,0,6084677281940273016000000000],[1,34,39,1,2028225760646757672000000000],[1,33,47,1,13659801980157453120000000000],[1,34,47,0,1241800180014313920000000000],[1,33,55,0,12169354563880546032000000000],[1,34,55,1,2028225760646757672000000000],[1,33,63,1,15150249396434360208000000000],[1,34,63,0,541080335586941436000000000],[1,33,95,1,13659801980157453120000000000],[1,34,95,0,1241800180014313920000000000],[1,33,127,1,28810051376591813328000000000],[1,34,127,0,738719266066456752000000000],[1,33,191,1,15150249396434360208000000000],[1,34,191,0,541080335586941436000000000],[1,33,255,1,43960300773026173536000000000],[1,34,255,0,656123892134719008000000000]]⟩
def wire : List Int := (([8,5,-2439415263935,20,0,0,0,213615016525,0,0,1,1,0,213490413818,0,1,0,124602707,2,1,0,213490413818,0,1,0,124602707,3,2,0,213365811111,0,2,2,249205414,1,249205414,5,2,1,213365811111,0,1,1,249205414,7,3,1,213241208404] ++ [-1260074353909,2,5,373808121,3,373808121,9,2,1,213365811111,0,1,1,249205414,11,3,1,213241208404,-4706192251913,2,9,373808121,3,373808121,13,3,1,213241208404,15082719096416,2,9,373808121,5,373808121,15,4,1,213116605697,1533329796920,3,13,498410828,11,498410828,7,498410828,23,4]) ++ ([1,213116605697,-1260074353909,1,7,498410828,31,5,1,212992002990,771492301240,2,23,623013535,15,623013535,39,4,1,213116605697,-1260074353909,1,7,464358049659,47,5,1,212992002990,771492301240,2,39,623013535,15,464482652366,55,5,1,212992002990,-1260074353909,2,39,623013535,23,623013535,63,6,1,212867400283] ++ [336156589422,3,55,747616242,47,747616242,31,747616242,95,6,1,212867400283,771492301240,1,31,747616242,127,7,1,212742797576,458943585063,2,95,872218949,63,872218949,191,7,1,124602707,336156589422,1,63,2326306435693,255,8,1,0,407629616735,2,191,996821656,127,1701942380608]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,191,255],20,255,-2439415263935,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,213615016525,0,1705431256404,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,191,255]⟩] [⟨1,213490413818,0,1705306653697,[(0, 124602707)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,191,255]⟩]) (HAppend.hAppend [⟨2,213490413818,0,1705306653697,[(0, 124602707)],[2,3,7,11,15,23,31,39,47,55,63,95,127,191,255]⟩] [⟨3,213365811111,0,1705057448283,[(2, 249205414),(1, 249205414)],[3,7,11,15,23,31,39,47,55,63,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,213365811111,0,1705057448283,[(1, 249205414)],[5,7,13,15,23,31,39,47,55,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,213241208404,-1260074353909,1704683640162,[(5, 373808121),(3, 373808121)],[7,15,23,31,39,47,55,63,95,127,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,213365811111,0,1705057448283,[(1, 249205414)],[9,11,13,15,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,213241208404,-4706192251913,1704683640162,[(9, 373808121),(3, 373808121)],[11,15,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,213241208404,15082719096416,1704683640162,[(9, 373808121),(5, 373808121)],[13,15,31,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,213116605697,1533329796920,1704185229334,[(13, 498410828),(11, 498410828),(7, 498410828)],[15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,213116605697,-1260074353909,1704185229334,[(7, 498410828)],[23,31,55,63,95,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,212992002990,771492301240,1703562215799,[(23, 623013535),(15, 623013535)],[31,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,213116605697,-1260074353909,1704185229334,[(7, 464358049659)],[39,47,55,63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,212992002990,771492301240,1703562215799,[(39, 623013535),(15, 464482652366)],[47,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,212992002990,-1260074353909,1703562215799,[(39, 623013535),(23, 623013535)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,212867400283,336156589422,1702814599557,[(55, 747616242),(47, 747616242),(31, 747616242)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨16,212867400283,771492301240,1702814599557,[(31, 747616242)],[95,127,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,212742797576,458943585063,1701942380608,[(95, 872218949),(63, 872218949)],[127,255]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨18,124602707,336156589422,996821656,[(63, 2326306435693)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨19,0,407629616735,0,[(191, 996821656),(127, 1701942380608)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,95,127,191]⟩
def initial : Sparse.Cells := [(19, 67, 8608008122112),(18, 28, 12812638648390),(17, 39, -70608294376330),(16, 11, -18318369364328),(15, 28, -52323941551014),(14, 6, -20794144546941),(13, 11, -13224137115849),(12, 3, -9703151855829),(11, 11, -18326593142990),(10, 3, -11094730772322),(9, 8, -7238715519560),(8, 2, 25288102897446),(7, 3, -21434579698818),(6, 1, -2439041455814),(5, 3, -11096226004806),(4, 1, -2439041455814),(3, 2, -4878082911628),(2, 1, -2439290661228),(1, 1, -2439290661228),(0, 1, -2439415263935)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,20,[]⟩,⟨7,32,[]⟩,⟨9,18,[]⟩]
def batchB003 : List Choice := [⟨11,53,[1,2]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,14,[]⟩,⟨31,0,[]⟩,⟨39,11,[]⟩,⟨47,0,[]⟩,⟨55,5,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB003)⟩
end NOTTKernel.R01799

namespace NOTTKernel.R01799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01799

namespace NOTTKernel.R01799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01799

namespace NOTTKernel.R01799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01799

namespace NOTTKernel.R01799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01799

namespace NOTTKernel.R01799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01799

namespace NOTTKernel.R01799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB003)
end NOTTKernel.R01799

namespace NOTTKernel.R01799
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,63],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01799
