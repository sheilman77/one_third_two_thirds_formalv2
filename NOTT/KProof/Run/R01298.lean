import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,7],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004386794392,[],[[445863066178600000,0,3,4],[433690180495700000,0,5,6],[5910190619170000,7,6,7],[30672423567000000000,25,7,20,173],[5483492990000000,1,0],[5483492990000000,1,1],[5483492990000000,1,2],[5483492990000000,1,3],[5483492990000000,1,4],[5483492990000000,1,5],[5483492990000000,1,6],[5483492990000000,1,7]]⟩
def wire : List Int := (([8,4,-7947097815310,24,0,0,0,617835265731,0,0,1,1,1,617286916432,0,1,0,548349299,2,1,1,617286916432,0,1,0,548349299,3,2,1,616738567133,0,2,2,1096698598,1,1096698598,5,2,1,616738567133,0,1,1,1096698598,7,3,1,763088005674] ++ [0,2,5,-439048315623,3,-439048315623,9,2,1,616738567133,0,1,1,1096698598,11,3,1,616190217834,0,2,9,1645047897,3,1645047897,13,3,1,616190217834,0,2,9,1645047897,5,1645047897,15,4,1,762539656375,0,3,13,-585397754164,11,-585397754164,7,2193397196,23,4]) ++ ([1,762539656375,0,1,7,4460824058982,31,5,1,761991307076,0,2,23,2741746495,15,2741746495,55,5,1,761991307076,0,1,23,2741746495,63,6,1,761442957777,0,2,55,3290095794,31,3290095794,95,6,1,23526108021,0,1,31,8767692999287,127,7,1,22977758722,0,2] ++ ([95,3838445093,63,5169256393385,135,4,1,740110246952,0,1,7,91911034888,143,5,1,739561897653,0,2,135,2741746495,15,114888793610,151,5,1,739561897653,0,2,135,4461372408281,23,114888793610,159,6,1,739013548354,0,3,151,3290095794,143,3290095794,31,137866552332,183,6,1,739013548354] ++ [0,2,151,3290095794,55,137866552332,191,7,1,738465199055,0,3,183,3838445093,159,3838445093,63,160844311054,223,7,1,548349299,0,2,159,9506158198342,95,160844311054,255,8,1,0,0,3,223,4386794392,191,5907721592440,127,183822069776])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,135,143,151,159,183,191,223,255],24,255,-7947097815310,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,617835265731,0,4777002647080,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,135,143,151,159,183,191,223,255]⟩] [⟨1,617286916432,0,4776454297781,[(0, 548349299)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,135,143,151,159,183,191,223,255]⟩]) (HAppend.hAppend [⟨2,617286916432,0,4776454297781,[(0, 548349299)],[2,3,7,11,15,23,31,55,63,95,127,135,143,151,159,183,191,223,255]⟩] (HAppend.hAppend [⟨3,616738567133,0,4775357599183,[(2, 1096698598),(1, 1096698598)],[3,7,11,15,23,31,55,63,95,127,135,143,151,159,183,191,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,616738567133,0,4775357599183,[(1, 1096698598)],[5,7,13,15,23,31,55,63,95,127,135,143,151,159,183,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,763088005674,0,5361303702646,[(5, -439048315623),(3, -439048315623)],[7,15,23,31,55,63,95,127,135,143,151,159,183,191,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,616738567133,0,4775357599183,[(1, 1096698598)],[9,11,13,15,31,63,95,127,143,159,191,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,616190217834,0,4773712551286,[(9, 1645047897),(3, 1645047897)],[11,15,31,63,95,127,143,159,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,616190217834,0,4773712551286,[(9, 1645047897),(5, 1645047897)],[13,15,31,63,95,127,143,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,762539656375,0,5359110305450,[(13, -585397754164),(11, -585397754164),(7, 2193397196)],[15,31,63,95,127,143,159,191,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,762539656375,0,5359110305450,[(7, 4460824058982)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,761991307076,0,5356368558955,[(23, 2741746495),(15, 2741746495)],[31,63,95,127,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,761991307076,0,5356368558955,[(23, 2741746495)],[55,63,127,183,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,761442957777,0,5353078463161,[(55, 3290095794),(31, 3290095794)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,23526108021,0,165231105446,[(31, 8767692999287)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,22977758722,0,183822069776,[(95, 3838445093),(63, 5169256393385)],[127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,740110246952,0,5917591879822,[(7, 91911034888)],[135,143,151,159,183,191,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,739561897653,0,5914850133327,[(135, 2741746495),(15, 114888793610)],[143,159,191,223,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,739561897653,0,5914850133327,[(135, 4461372408281),(23, 114888793610)],[151,159,183,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,739013548354,0,5911560037533,[(151, 3290095794),(143, 3290095794),(31, 137866552332)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,739013548354,0,5911560037533,[(151, 3290095794),(55, 137866552332)],[183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,738465199055,0,5907721592440,[(183, 3838445093),(159, 3838445093),(63, 160844311054)],[191,255]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨22,548349299,0,4386794392,[(159, 9506158198342),(95, 160844311054)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 4386794392),(191, 5907721592440),(127, 183822069776)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,135,143,151,159,183,191,223]⟩
def initial : Sparse.Cells := [(23, 115, 80629272433864),(22, 39, 92227756505271),(21, 51, -315730968342270),(20, 9, -34249483211850),(19, 28, -192624761175419),(18, 6, -22920017610933),(17, 11, -91743384981999),(16, 3, -24877770144444),(15, 25, -1927953669265),(14, 11, 16910800705520),(13, 14, -91250566778198),(12, 3, -11762805832677),(11, 11, -79533822286637),(10, 3, -11771031072162),(9, 8, -67792950425920),(8, 2, -15887615439032),(7, 3, -23831423158548),(6, 1, -7945452767413),(5, 3, -25153503249108),(4, 1, -7945452767413),(3, 2, -15890905534826),(2, 1, -7946549466011),(1, 1, -7946549466011),(0, 1, -7947097815310)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,65,[]⟩]
def batchB001 : List Choice := [⟨2,36,[]⟩,⟨3,28,[]⟩,⟨5,25,[]⟩]
def batchB004 : List Choice := [⟨7,10,[]⟩,⟨9,39,[32,34,35]⟩,⟨11,17,[13]⟩,⟨13,15,[11]⟩,⟨15,10,[6]⟩]
def batchB009 : List Choice := [⟨23,2,[]⟩,⟨31,3,[]⟩,⟨55,0,[]⟩,⟨63,4,[2,3]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨135,4,[]⟩,⟨143,3,[]⟩,⟨151,0,[]⟩,⟨159,1,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB004 batchB009))⟩
end NOTTKernel.R01298

namespace NOTTKernel.R01298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01298

namespace NOTTKernel.R01298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01298

namespace NOTTKernel.R01298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01298

namespace NOTTKernel.R01298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01298

namespace NOTTKernel.R01298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01298

namespace NOTTKernel.R01298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01298

namespace NOTTKernel.R01298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01298

namespace NOTTKernel.R01298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB004 passB009))
end NOTTKernel.R01298

namespace NOTTKernel.R01298
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,7],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01298
