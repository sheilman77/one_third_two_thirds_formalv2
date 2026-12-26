import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01050
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,11,39],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005188849968,[],[[531722489574900000,0,4,5],[365397103629200000,0,6,7],[51440203397950000000,25,7,20,173],[6486062460000000,1,0],[6486062460000000,1,1],[6486062460000000,1,2],[6486062460000000,1,3],[6486062460000000,1,4],[6486062460000000,1,5],[6486062460000000,1,6],[6486062460000000,1,7]]⟩
def wire : List Int := (([8,4,-11923249941186,27,0,0,0,1033992917927,0,0,1,1,1,1033344311681,0,1,0,648606246,2,1,1,1033344311681,0,1,0,648606246,3,2,1,1032695705435,0,2,2,1297212492,1,1297212492,5,2,1,1032695705435,0,1,1,1297212492,7,3,1,1032047099189] ++ ([0,2,5,1945818738,3,1945818738,9,2,1,1032695705435,0,1,1,1297212492,11,3,1,1032047099189,0,2,9,1945818738,3,1945818738,13,3,1,1032047099189,0,2,9,1945818738,5,1945818738,15,4,1,1031398492943,0,3,13,2594424984,11,2594424984,7,2594424984,23,4] ++ [1,1031398492943,0,1,7,2594424984,31,5,1,1030749886697,0,2,23,3243031230,15,3243031230,39,4,1,1031398492943,0,1,7,5319819320733,47,5,1,1030749886697,0,2,39,3243031230,15,5320467926979,55,5,1,1030749886697,0,2,39,3243031230,23,3243031230,63,6,1,1030101280451])) ++ ([0,3,55,3891637476,47,3891637476,31,3891637476,75,4,1,1031398492943,0,1,11,2594424984,79,5,1,1030749886697,0,2,75,3243031230,15,3243031230,95,6,1,1030101280451,0,2,79,3891637476,31,3891637476,111,6,1,1030101280451,0,2,79,5321116533225,47,3891637476,127,7] ++ ([1,1029452674205,0,3,111,4540243722,95,4540243722,63,4540243722,167,5,1,1945818738,0,1,39,8801234407317,175,6,1,1297212492,0,2,167,3891637476,47,9830687081522,183,6,1,1297212492,0,2,167,3891637476,55,9830687081522,191,7,1,648606246,0,3,183,4540243722,175,4540243722] ++ [63,10860139755727,239,7,1,648606246,0,2,175,4540243722,111,7206168719435,255,8,1,0,0,3,239,5188849968,191,5188849968,127,8235621393640])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239,255],27,255,-11923249941186,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1033992917927,0,8253782368528,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,1033344311681,0,8253133762282,[(0, 648606246)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩] [⟨2,1033344311681,0,8253133762282,[(0, 648606246)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend [⟨3,1032695705435,0,8251836549790,[(2, 1297212492),(1, 1297212492)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1032695705435,0,8251836549790,[(1, 1297212492)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1032047099189,0,8249890731052,[(5, 1945818738),(3, 1945818738)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,1032695705435,0,8251836549790,[(1, 1297212492)],[9,11,13,15,31,47,63,75,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1032047099189,0,8249890731052,[(9, 1945818738),(3, 1945818738)],[11,15,31,47,63,75,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1032047099189,0,8249890731052,[(9, 1945818738),(5, 1945818738)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,1031398492943,0,8247296306068,[(13, 2594424984),(11, 2594424984),(7, 2594424984)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1031398492943,0,8247296306068,[(7, 2594424984)],[23,31,55,63,95,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,1030749886697,0,8244053274838,[(23, 3243031230),(15, 3243031230)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,1031398492943,0,7218492238109,[(7, 5319819320733)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,1030749886697,0,7215249206879,[(39, 3243031230),(15, 5320467926979)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1030749886697,0,8244053274838,[(39, 3243031230),(23, 3243031230)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,1030101280451,0,8240161637362,[(55, 3891637476),(47, 3891637476),(31, 3891637476)],[63,127,191,255]⟩])) (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨16,1031398492943,0,8247296306068,[(11, 2594424984)],[75,79,95,111,127,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,1030749886697,0,8244053274838,[(75, 3243031230),(15, 3243031230)],[79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,1030101280451,0,8240161637362,[(79, 3891637476),(31, 3891637476)],[95,127,255]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,1030101280451,0,7211357569403,[(79, 5321116533225),(47, 3891637476)],[111,127,239,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1029452674205,0,8235621393640,[(111, 4540243722),(95, 4540243722),(63, 4540243722)],[127,255]⟩] (HAppend.hAppend (List.replicate 39 (default : Site)) [⟨21,1945818738,0,13620731166,[(39, 8801234407317)],[167,175,183,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,1297212492,0,9729093690,[(167, 3891637476),(47, 9830687081522)],[175,191,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,1297212492,0,9729093690,[(167, 3891637476),(55, 9830687081522)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,648606246,0,5188849968,[(183, 4540243722),(175, 4540243722),(63, 10860139755727)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨25,648606246,0,5188849968,[(175, 4540243722),(111, 7206168719435)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 5188849968),(191, 5188849968),(127, 8235621393640)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127,167,175,183,191,239]⟩
def initial : Sparse.Cells := [(26, 159, 80857671217205),(25, 36, 55761443938689),(24, 51, 97426366315712),(23, 9, 10071433276851),(22, 14, 42195063612973),(21, 3, 6605086273020),(20, 72, -665746309326492),(19, 22, -145032894913962),(18, 22, -262011842620440),(17, 11, -131048729322456),(16, 3, -35750291636178),(15, 28, -259028469340074),(14, 6, -55529450397729),(13, 11, -72559255469217),(12, 3, -19798616948931),(11, 11, -131048729322456),(10, 3, -35750291636178),(9, 8, -95334111029808),(8, 2, -23838716607420),(7, 3, -35758074911130),(6, 1, -11921304122448),(5, 3, -35758074911130),(4, 1, -11921304122448),(3, 2, -23842608244896),(2, 1, -11922601334940),(1, 1, -11922601334940),(0, 1, -11923249941186)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,72,[]⟩]
def batchB001 : List Choice := [⟨2,45,[]⟩,⟨3,34,[]⟩]
def batchB003 : List Choice := [⟨5,31,[]⟩,⟨7,16,[]⟩,⟨9,31,[]⟩]
def batchB006 : List Choice := [⟨11,16,[]⟩,⟨13,14,[]⟩,⟨15,8,[]⟩,⟨23,8,[5]⟩,⟨31,6,[3]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,3,[]⟩,⟨79,2,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB006))⟩
end NOTTKernel.R01050

namespace NOTTKernel.R01050
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01050

namespace NOTTKernel.R01050
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01050

namespace NOTTKernel.R01050
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01050

namespace NOTTKernel.R01050
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01050

namespace NOTTKernel.R01050
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01050

namespace NOTTKernel.R01050
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01050

namespace NOTTKernel.R01050
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01050

namespace NOTTKernel.R01050
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB006))
end NOTTKernel.R01050

namespace NOTTKernel.R01050
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,11,39],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01050
