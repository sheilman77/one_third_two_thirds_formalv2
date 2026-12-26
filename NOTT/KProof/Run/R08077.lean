import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,7,111],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034948437863,[],[[186159762332400000,4,3,4],[29121916504540000,7,4,5],[271280079222500000,4,5,6],[18659661780570000000,1,7],[651812310672000000000,5,6,7],[43685547330000000,1,0],[43685547330000000,1,1],[43685547330000000,1,2],[43685547330000000,1,3],[43685547330000000,1,4],[43685547330000000,1,5],[43685547330000000,1,6]]⟩
def wire : List Int := (([8,7,-14880171418075,27,0,0,0,1896546061184,0,0,1,1,0,1892177506451,0,1,0,4368554733,2,1,0,1892177506451,0,1,0,4368554733,3,2,1,2023333258696,0,2,2,-262311504490,1,-262311504490,5,2,1,2944650391091,0,1,1,-2104945769280,7,3,1,3925110351682] ++ ([0,2,5,-2941379881773,3,-5705331278958,11,3,1,21842773662,0,1,3,6004471455102,15,4,1,1923619866648,0,2,11,-7607108371944,7,8005961940136,21,3,1,1030338267530,0,1,5,5742936370683,23,4,1,2010798228121,0,2,21,-3921839842364,7,7657248494244,31,5,1,9307743087,0,2] ++ [23,10007452425170,15,9571560617805,37,3,1,2942180796914,0,1,5,7408782531,39,4,1,3922640757505,0,2,37,-3921839842364,7,9878376708,47,5,1,1921150272471,0,2,39,10007452425170,15,12347970885,53,4,1,1027868673353,0,2,37,7657248494244,21,9878376708,55,5,1,2008328633944,0,3])) ++ ([53,-4902299802955,39,9571560617805,23,12347970885,63,6,1,6838148910,0,3,55,12008942910204,47,11485872741366,31,14817565062,71,4,1,5132426070157,0,1,7,-4829262873900,79,5,1,3130935585123,0,2,71,10007452425170,15,-6036578592375,87,5,1,3218113946596,0,2,71,9571560617805,23,-6036578592375,95,6] ++ ([1,1216623461562,0,3,87,12008942910204,79,11485872741366,31,-7243894310850,103,5,1,5129956475980,0,2,71,12347970885,39,-6036578592375,111,6,1,3128465990946,0,3,103,12008942910204,79,14817565062,47,-7243894310850,119,6,1,3215644352419,0,3,103,11485872741366,87,14817565062,55,-7243894310850,127,7,1,1214153867385] ++ [0,4,119,14010433395238,111,13400184864927,95,17287159239,63,-8451210029325,239,7,1,1914312123561,0,1,111,8499077071695,255,8,1,0,0,2,239,15314496988488,127,9713230939080])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,239,255],27,255,-14880171418075,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1896546061184,0,8987819226023,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend [⟨1,1892177506451,0,8983450671290,[(0, 4368554733)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,239,255]⟩] [⟨2,1892177506451,0,8983450671290,[(0, 4368554733)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩])) (HAppend.hAppend [⟨3,2023333258696,0,9245762175780,[(2, -262311504490),(1, -262311504490)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2944650391091,0,13105387428306,[(1, -2104945769280)],[5,7,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3925110351682,0,18854361032758,[(5, -2941379881773),(3, -5705331278958)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨6,21842773662,0,3241290720678,[(3, 6004471455102)],[11,15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1923619866648,0,10848399092622,[(11, -7607108371944),(7, 8005961940136)],[15,31,47,63,79,95,111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨8,1030338267530,0,7362451057623,[(5, 5742936370683)],[21,23,31,53,55,63,87,95,119,127,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,2010798228121,0,11284290899987,[(21, -3921839842364),(7, 7657248494244)],[23,31,55,63,87,95,119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,9307743087,0,1276838474817,[(23, 10007452425170),(15, 9571560617805)],[31,63,95,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,2942180796914,0,16025912511248,[(5, 7408782531)],[37,39,47,53,55,63,103,111,119,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,3922640757505,0,22755346076291,[(37, -3921839842364),(7, 9878376708)],[39,47,55,63,103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,1921150272471,0,12747893651121,[(39, 10007452425170),(15, 12347970885)],[47,63,111,127,239,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1027868673353,0,8368664017004,[(37, 7657248494244),(21, 9878376708)],[53,55,63,119,127,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,2008328633944,0,13270963819959,[(53, -4902299802955),(39, 9571560617805),(23, 12347970885)],[55,63,119,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,6838148910,0,1262020909755,[(55, 12008942910204),(47, 11485872741366),(31, 14817565062)],[63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,5132426070157,0,31223843264855,[(7, -4829262873900)],[71,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,3130935585123,0,21216390839685,[(71, 10007452425170),(15, -6036578592375)],[79,95,111,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,3218113946596,0,21739461008523,[(71, 9571560617805),(23, -6036578592375)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,1216623461562,0,9730518098319,[(87, 12008942910204),(79, 11485872741366),(31, -7243894310850)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,5129956475980,0,35122358714211,[(71, 12347970885),(39, -6036578592375)],[103,111,119,127,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,3128465990946,0,23113415804007,[(103, 12008942910204),(79, 14817565062),(47, -7243894310850)],[111,127,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,3215644352419,0,23723664334318,[(103, 11485872741366),(87, 14817565062),(55, -7243894310850)],[119,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,1214153867385,0,9713230939080,[(119, 14010433395238),(111, 13400184864927),(95, 17287159239),(63, -8451210029325)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 111 (default : Site)) [⟨25,1914312123561,0,15314496988488,[(111, 8499077071695)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,0,0,0,[(239, 15314496988488),(127, 9713230939080)],[255]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,71,79,87,95,103,111,119,127,239]⟩
def initial : Sparse.Cells := [(26, 124, 433290545552655),(25, 24, -220502333486943),(24, 100, -685078142592114),(23, 24, -428224602887716),(22, 24, -424480183207623),(21, 7, -182680643256826),(20, 24, -198882764740311),(19, 7, -125325367375306),(18, 8, -147329980672955),(17, 3, -76096808429675),(16, 28, -55126441001060),(15, 10, -128284481292080),(14, 2, -20544025241078),(13, 9, -113455651372116),(12, 4, -82474564370306),(11, 1, -16973339850091),(10, 9, -36981950196756),(9, 4, -53796926429546),(8, 1, -11237812261939),(7, 5, -71072636556915),(6, 2, -18267285825460),(5, 3, -61609019807975),(4, 1, -16980748632622),(3, 2, -30276228735664),(2, 1, -14875802863342),(1, 1, -14875802863342),(0, 1, -14880171418075)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,15,[]⟩,⟨5,8,[]⟩,⟨7,6,[]⟩,⟨11,18,[]⟩,⟨15,6,[]⟩,⟨21,8,[]⟩,⟨23,6,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,2,[]⟩,⟨53,1,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def batchB021 : List Choice := [⟨127,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB021)⟩
end NOTTKernel.R08077

namespace NOTTKernel.R08077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08077

namespace NOTTKernel.R08077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08077

namespace NOTTKernel.R08077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08077

namespace NOTTKernel.R08077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08077

namespace NOTTKernel.R08077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB021 : batchB021.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08077

namespace NOTTKernel.R08077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB021)
end NOTTKernel.R08077

namespace NOTTKernel.R08077
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,7,111],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08077
