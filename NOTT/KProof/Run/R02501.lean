import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02501
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,45],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004639080586,[],[[43111434279100000,0,2,3],[408507893424400000,0,3,4],[483686541777900000,0,4,5],[3234706525930000,7,2,3],[3241333783910000000,1,6],[6627257980000000,1,0],[6627257980000000,1,1],[6627257980000000,1,2],[6627257980000000,1,3],[6627257980000000,1,4],[6627257980000000,1,5]]⟩
def wire : List Int := (([7,2,-5742431576172,23,0,0,0,328109733178,0,0,1,1,0,407845638082,0,1,0,-79735904904,2,1,1,327447007380,0,1,0,662725798,3,2,1,407182912284,0,2,2,-159471809808,1,1325451596,5,2,1,3313628990,0,1,1,809064018184,7,3,1,2650903192] ++ [0,2,5,1988177394,3,1213596027276,9,2,1,730653564877,0,1,1,-214501510799,11,3,1,729990839079,0,2,9,1988177394,3,-537309437594,13,3,1,326121555785,0,2,9,1213596027276,5,-968423780385,15,4,1,325458829987,0,3,13,2650903192,11,1618128036368,7,-1291231707180,19,3]) ++ ([1,406520186486,0,1,3,4087067111638,23,4,1,1988177394,0,2,19,1618128036368,7,4087729837436,27,4,1,729328113281,0,2,19,-860117364389,11,2650903192,31,5,1,324796104189,0,3,27,2022660045460,23,-1614039633975,15,3313628990,37,3,1,2650903192,0,1,5,4838853595173,39,4] ++ ([1,1988177394,0,2,37,2650903192,7,4839516320971,45,4,1,325458829987,0,2,37,-1291231707180,13,4839516320971,47,5,1,324796104189,0,3,45,3313628990,39,-1614039633975,15,4840179046769,55,5,1,1325451596,0,2,39,4088392563234,23,3313628990,63,6,1,324133378391,0,3,55,-1936847560770] ++ [47,3976354788,31,3976354788,109,5,1,1325451596,0,1,45,1620666891955,111,6,1,662725798,0,2,109,3976354788,47,1944800270346,127,7,1,0,0,2,111,4639080586,63,2268933648737])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,109,111,127],23,127,-5742431576172,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,328109733178,0,1716308216009,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,109,111,127]⟩] [⟨1,407845638082,0,1796044120913,[(0, -79735904904)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,109,111,127]⟩]) (HAppend.hAppend [⟨2,327447007380,0,2039116142803,[(0, 662725798)],[2,3,7,11,15,19,23,27,31,39,47,55,63,111,127]⟩] (HAppend.hAppend [⟨3,407182912284,0,2198587952611,[(2, -159471809808),(1, 1325451596)],[3,7,11,15,19,23,27,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3313628990,0,986980102729,[(1, 809064018184)],[5,7,13,15,23,31,37,39,45,47,55,63,109,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2650903192,0,984991925335,[(5, 1988177394),(3, 1213596027276)],[7,15,23,31,39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,730653564877,0,3492470562983,[(1, -214501510799)],[9,11,13,15,27,31,45,47,63,109,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,729990839079,0,3894351668883,[(9, 1988177394),(3, -537309437594)],[11,15,27,31,47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,326121555785,0,2278874535707,[(9, 1213596027276),(5, -968423780385)],[13,15,31,45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,325458829987,0,2276223632515,[(13, 2650903192),(11, 1618128036368),(7, -1291231707180)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,406520186486,0,1953527753325,[(3, 4087067111638)],[19,23,27,31,55,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨11,1988177394,0,335399716957,[(19, 1618128036368),(7, 4087729837436)],[23,31,55,63,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,729328113281,0,4295570048985,[(19, -860117364389),(11, 2650903192)],[27,31,63,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨13,324796104189,0,2272910003525,[(27, 2022660045460),(23, -1614039633975),(15, 3313628990)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,2650903192,0,338050620149,[(5, 4838853595173)],[37,39,45,47,55,63,109,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,1988177394,0,335399716957,[(37, 2650903192),(7, 4839516320971)],[39,47,55,63,111,127]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,325458829987,0,1629282327329,[(37, -1291231707180),(13, 4839516320971)],[45,47,63,109,111,127]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,324796104189,0,1949439350932,[(45, 3313628990),(39, -1614039633975),(15, 4840179046769)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,1325451596,0,332086087967,[(39, 4088392563234),(23, 3313628990)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,324133378391,0,2268933648737,[(55, -1936847560770),(47, 3976354788),(31, 3976354788)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 45 (default : Site)) (HAppend.hAppend [⟨20,1325451596,0,8615435374,[(45, 1620666891955)],[109,111,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,662725798,0,4639080586,[(109, 3976354788),(47, 1944800270346)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(111, 4639080586),(63, 2268933648737)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,109,111]⟩
def initial : Sparse.Cells := [(22, 60, 29795482292085),(21, 18, 18223996602886),(20, 3, 2270951535032),(19, 42, -83807231008303),(18, 9, 14056573673714),(17, 15, -13230888051700),(16, 3, -2591049140833),(15, 4, 40944077778),(14, 1, -174249867719),(13, 18, -67332508291391),(12, 5, -24091612864919),(11, 5, -2354508801950),(10, 2, -3547948466386),(9, 8, -42955997713867),(8, 2, -10804600207876),(7, 3, -18831382379331),(6, 1, -6036668991875),(5, 3, -14306005920608),(4, 1, -5013103462892),(3, 2, -11722082689662),(2, 1, -5741768850374),(1, 1, -5822167481076),(0, 1, -5742431576172)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,51,[]⟩,⟨3,30,[]⟩]
def batchB002 : List Choice := [⟨5,48,[]⟩,⟨7,14,[]⟩,⟨9,26,[]⟩]
def batchB005 : List Choice := [⟨11,15,[]⟩,⟨13,10,[]⟩,⟨15,6,[]⟩,⟨19,4,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨109,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R02501

namespace NOTTKernel.R02501
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02501

namespace NOTTKernel.R02501
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02501

namespace NOTTKernel.R02501
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02501

namespace NOTTKernel.R02501
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02501

namespace NOTTKernel.R02501
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02501

namespace NOTTKernel.R02501
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02501

namespace NOTTKernel.R02501
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB005))
end NOTTKernel.R02501

namespace NOTTKernel.R02501
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,45],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02501
