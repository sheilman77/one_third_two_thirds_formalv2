import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10698
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,31,15,63,5],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10016189111502,[],[[26268073788270000,7,5,6],[283645249677200000,3,6,7,6],[22710696959620000,7,7,8],[226567042843800000,6,8],[17987901670000000,1,0],[17987901670000000,1,1],[17987901670000000,1,2],[17987901670000000,1,3],[17987901670000000,1,4],[17987901670000000,1,5],[17987901670000000,1,6],[17987901670000000,1,7],[17987901670000000,1,8]]⟩
def wire : List Int := (([9,7,-19989798164976,24,0,0,0,2281859539937,0,0,1,1,0,2280060749770,0,1,0,1798790167,2,1,0,2280060749770,0,1,0,1798790167,3,2,1,2278261959603,0,2,2,3597580334,1,3597580334,5,2,1,3053443682380,0,1,1,-1546765865220,7,3,1,3051644892213] ++ [0,2,5,5396370501,3,-2320148797830,15,4,1,3966529158254,0,1,7,-3659537064164,31,5,1,3964730368087,0,1,15,8993950835,63,6,1,683231225086,0,1,31,19688994858006,79,5,1,3491295167943,0,1,15,2376169951555,95,6,1,3489496377776,0,2,79,10792741002,31,2851403941866]) ++ ([127,7,1,207997234775,0,2,95,22970494001007,63,3326637932177,191,7,1,682340862798,0,1,63,6232536016,255,8,1,207106872487,0,2,191,3801871922488,127,7122898304,261,3,1,2846336809893,0,1,5,621320617461,263,4,1,2844538019726,0,2,261,7195160668,7,828427489948,271,5] ++ ([1,3759422285767,0,2,263,-4574421330205,15,1035534362435,287,6,1,3757623495600,0,2,271,10792741002,31,1242641234922,319,7,1,476124352599,0,2,287,22970494001007,63,1449748107409,335,6,1,3284188295456,0,2,271,2851403941866,79,1242641234922,351,7,1,3282389505289,0,3,335,12591531169,287,3326637932177] ++ [95,1449748107409,383,8,1,890362288,0,3,351,26251993144008,319,3801871922488,127,1656854979896,447,8,1,475233990311,0,2,319,7122898304,191,1656854979896,511,9,1,0,0,3,447,4277105912799,383,8013260592,255,1863961852383])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,63,79,95,127,191,255,261,263,271,287,319,335,351,383,447,511],24,511,-19989798164976,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2281859539937,0,18715205490013,[],[0,1,2,3,5,7,15,31,63,79,95,127,191,255,261,263,271,287,319,335,351,383,447,511]⟩] [⟨1,2280060749770,0,18713406699846,[(0, 1798790167)],[1,3,5,7,15,31,63,79,95,127,191,255,261,263,271,287,319,335,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,2280060749770,0,18713406699846,[(0, 1798790167)],[2,3,7,15,31,63,79,95,127,191,255,263,271,287,319,335,351,383,447,511]⟩] (HAppend.hAppend [⟨3,2278261959603,0,18709809119512,[(2, 3597580334),(1, 3597580334)],[3,7,15,31,63,79,95,127,191,255,263,271,287,319,335,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3053443682380,0,21035354287843,[(1, -1546765865220)],[5,7,15,31,63,79,95,127,191,255,261,263,271,287,319,335,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3051644892213,0,21029957917342,[(5, 5396370501),(3, -2320148797830)],[7,15,31,63,79,95,127,191,255,263,271,287,319,335,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨6,3966529158254,0,24689494981506,[(7, -3659537064164)],[15,31,63,79,95,127,191,255,271,287,319,335,351,383,447,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3964730368087,0,24680501030671,[(15, 8993950835)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨8,683231225086,0,4991506172665,[(31, 19688994858006)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,3491295167943,0,24646154982497,[(15, 2376169951555)],[79,95,127,255,335,351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,3489496377776,0,24635362241495,[(79, 10792741002),(31, 2851403941866)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨11,207997234775,0,1664868240488,[(95, 22970494001007),(63, 3326637932177)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨12,682340862798,0,5665833774871,[(63, 6232536016)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,207106872487,0,1863961852383,[(191, 3801871922488),(127, 7122898304)],[255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,2846336809893,0,22223945755552,[(5, 621320617461)],[261,263,271,287,319,335,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,2844538019726,0,22216750594884,[(261, 7195160668),(7, 828427489948)],[263,271,287,319,335,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,3759422285767,0,26791171925089,[(263, -4574421330205),(15, 1035534362435)],[271,287,319,335,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,3757623495600,0,26780379184087,[(271, 10792741002),(31, 1242641234922)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,476124352599,0,3809885183080,[(287, 22970494001007),(63, 1449748107409)],[319,383,447,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,3284188295456,0,26272597935769,[(271, 2851403941866),(79, 1242641234922)],[335,351,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,3282389505289,0,26260006404600,[(335, 12591531169),(287, 3326637932177),(95, 1449748107409)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,890362288,0,8013260592,[(351, 26251993144008),(319, 3801871922488),(127, 1656854979896)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨22,475233990311,0,4277105912799,[(319, 7122898304),(191, 1656854979896)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨23,0,0,0,[(447, 4277105912799),(383, 8013260592),(255, 1863961852383)],[511]⟩]))))))).toArray,[3,5,7,15,31,63,79,95,127,191,255,261,263,271,287,319,335,351,383,447]⟩
def initial : Sparse.Cells := [(23, 76, 163202879291374),(22, 16, -47064412110913),(21, 48, 134328431175370),(20, 26, -569723945108732),(19, 10, -223168420620476),(18, 13, -34123157516494),(17, 10, -250154227028684),(16, 7, -176867600526339),(15, 4, -84559437046194),(14, 1, -20913444622568),(13, 12, -15247013114879),(12, 3, -18004417212059),(11, 9, -8712317755020),(10, 6, -138492080737486),(9, 3, -69988571391965),(8, 3, -18023114820107),(7, 3, -77090099394125),(6, 3, -77117081246630),(5, 3, -66138470054138),(4, 1, -21534765240029),(3, 2, -39968803588950),(2, 1, -19987999374809),(1, 1, -19987999374809),(0, 1, -19989798164976)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨63,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨261,0,[]⟩,⟨263,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨319,0,[]⟩,⟨335,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R10698

namespace NOTTKernel.R10698
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10698

namespace NOTTKernel.R10698
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10698

namespace NOTTKernel.R10698
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10698

namespace NOTTKernel.R10698
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10698

namespace NOTTKernel.R10698
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R10698

namespace NOTTKernel.R10698
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,31,15,63,5],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10698
