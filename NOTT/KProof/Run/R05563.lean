import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,31,55],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011701056065,[],[[228150729502000000,4,1,2],[36577129064000000,3,3,4,3],[34942192429850000,7,4,5],[18214146418600000,4,6,7],[1196772907694000000000,5,5,7],[2479587799476000000,27,8688],[14626320080000000,1,0],[14626320080000000,1,1],[14626320080000000,1,2],[14626320080000000,1,3],[14626320080000000,1,4],[14626320080000000,1,5],[14626320080000000,1,6],[14626320080000000,1,7]]⟩
def wire : List Int := (([8,6,-19327490255192,23,0,0,0,2657382586612,-14877526796856,0,1,1,0,2856030415712,-14877526796856,1,0,-198647829100,2,1,1,208318928507,0,1,0,2449063658105,3,2,1,406966757607,0,2,2,-397295658200,1,4898127316210,5,2,1,7035242448185,-14877526796856,1,1,-8358424064946,7,3,1,4586178790080] ++ [0,2,5,7347190974315,3,-12537636097419,9,2,1,2454779763035,-14877526796856,1,1,802501305354,11,3,1,5716104930,0,2,9,7347190974315,3,1203751958031,13,3,1,6633991795508,-14877526796856,2,9,-12537636097419,5,1203751958031,15,4,1,4184928137403,0,3,13,9796254632420,11,-16716848129892,7,1605002610708,23,4]) ++ ([1,587780012884,0,1,7,15993595108784,31,5,1,199789258800,0,2,23,1939953770420,15,19925694393015,37,3,1,8134453243774,-14877526796856,1,5,-3297632386767,39,4,1,5685389585669,0,2,37,9796254632420,7,-4396843182356,45,4,1,7733202591097,-14877526796856,2,37,1605002610708,13,-4396843182356,47,5,1,5284138932992] ++ ([0,3,45,12245318290525,39,2006253263385,15,-5496053977945,55,5,1,1700250707066,0,2,39,19925694393015,23,-5562353470910,63,6,1,1312259952982,0,3,55,2327944524504,47,23831273880060,31,-6674824165092,95,6,1,2925264014,0,1,31,1181183968716,127,7,1,1115395958196,0,2,95,-7787294859274,63,1378047963502] ++ [183,6,1,584854748870,0,1,55,6692375749176,191,7,1,196863994786,0,2,183,2715935278588,63,7807771707372,255,8,1,0,0,2,191,1574911958288,127,8923167665568])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,183,191,255],23,255,-19327490255192,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2657382586612,-14877526796856,8781422996069,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,183,191,255]⟩] [⟨1,2856030415712,-14877526796856,11627782312374,[(0, -198647829100)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,183,191,255]⟩]) (HAppend.hAppend [⟨2,208318928507,0,6332359337964,[(0, 2449063658105)],[2,3,7,11,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (HAppend.hAppend [⟨3,406966757607,0,6729654996164,[(2, -397295658200),(1, 4898127316210)],[3,7,11,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,7035242448185,-14877526796856,27597796628529,[(1, -8358424064946)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,4586178790080,0,20250605654214,[(5, 7347190974315),(3, -12537636097419)],[7,15,23,31,39,47,55,63,95,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2454779763035,-14877526796856,12873094012448,[(1, 802501305354)],[9,11,13,15,31,45,47,63,95,127,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,5716104930,0,5525903038133,[(9, 7347190974315),(3, 1203751958031)],[11,15,31,47,63,95,127,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,6633991795508,-14877526796856,32039005800445,[(9, -12537636097419),(5, 1203751958031)],[13,15,31,45,47,63,95,127,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4184928137403,0,22242751168025,[(13, 9796254632420),(11, -16716848129892),(7, 1605002610708)],[15,31,47,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,587780012884,0,4257010545430,[(7, 15993595108784)],[23,31,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,199789258800,0,2317056775010,[(23, 1939953770420),(15, 19925694393015)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,8134453243774,-14877526796856,40705172011487,[(5, -3297632386767)],[37,39,45,47,55,63,127,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,5685389585669,0,30908917379067,[(37, 9796254632420),(7, -4396843182356)],[39,47,55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,7733202591097,-14877526796856,45459275836245,[(37, 1605002610708),(13, -4396843182356)],[45,47,63,127,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,5284138932992,0,33213957545720,[(45, 12245318290525),(39, 2006253263385),(15, -5496053977945)],[47,63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,1700250707066,0,10983222986052,[(39, 19925694393015),(23, -5562353470910)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,1312259952982,0,9382683665660,[(55, 2327944524504),(47, 23831273880060),(31, -6674824165092)],[63,127,191,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨18,2925264014,0,1135872806294,[(31, 1181183968716)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨19,1115395958196,0,8923167665568,[(95, -7787294859274),(63, 1378047963502)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) (HAppend.hAppend [⟨20,584854748870,0,4290847236876,[(55, 6692375749176)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,196863994786,0,1574911958288,[(183, 2715935278588),(63, 7807771707372)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 1574911958288),(127, 8923167665568)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,183,191]⟩
def initial : Sparse.Cells := [(22, 84, 98256136652227),(21, 40, -9440910950293),(20, 7, -31766089506999),(19, 44, -347918808013992),(18, 11, -53391312620858),(17, 33, -254342834736686),(16, 7, -78612719751231),(15, 15, -409687432765137),(14, 3, -140945541748141),(13, 4, -112092845843783),(12, 1, -46059721332861),(11, 11, -66384336276734),(10, 3, -29535591066778),(9, 8, -202074161665336),(8, 2, -87697136661276),(7, 3, -40872674911930),(6, 1, -33601163575794),(5, 3, -77516376393130),(4, 1, -42762088946094),(3, 2, -31903733023369),(2, 1, -16878426597087),(1, 1, -34403664881148),(0, 1, -34205017052048)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,95,[]⟩]
def batchB001 : List Choice := [⟨3,41,[]⟩,⟨5,17,[]⟩,⟨7,15,[]⟩]
def batchB004 : List Choice := [⟨9,46,[]⟩,⟨11,13,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩,⟨23,14,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩]
def batchB012 : List Choice := [⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB004 batchB012))⟩
end NOTTKernel.R05563

namespace NOTTKernel.R05563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05563

namespace NOTTKernel.R05563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05563

namespace NOTTKernel.R05563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05563

namespace NOTTKernel.R05563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05563

namespace NOTTKernel.R05563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05563

namespace NOTTKernel.R05563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05563

namespace NOTTKernel.R05563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05563

namespace NOTTKernel.R05563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB004 passB012))
end NOTTKernel.R05563

namespace NOTTKernel.R05563
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,31,55],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05563
