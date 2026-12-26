import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02458
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,27,2],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004862335640,[],[[682905795727000000,0,3,4],[9867862224880000,7,2,3],[915390020000000,4,5,6],[11033411333130000,7,6,7],[107166078672900000,6,7],[6077919550000000,1,0],[6077919550000000,1,1],[6077919550000000,1,2],[6077919550000000,1,3],[6077919550000000,1,4],[6077919550000000,1,5],[6077919550000000,1,6],[6077919550000000,1,7]]⟩
def wire : List Int := ((([8,2,-12006798445848,39,0,0,0,1076523122365,0,0,1,1,0,1321181046010,0,1,0,-244657923645,2,1,1,1449815222261,0,1,0,-373292099896,3,2,1,1694473145906,0,2,2,-489315847290,1,-746584199792,5,2,1,89187719903,0,1,1,2463986652214,7,3,1,462479819799] ++ [0,2,5,-1119876299688,3,3695979978321,9,2,1,2307359476543,0,1,1,-1972356861066,11,3,1,2680651576439,0,2,9,-1119876299688,3,-2958535291599,13,3,1,1075366150436,0,2,9,3695979978321,5,-2958535291599,15,4,1,1448658250332,0,3,13,-1493168399584,11,4927973304428,7,-3944713722132,19,3]) ++ ([1,1693865353951,0,1,3,6830881333135,23,4,1,461872027844,0,2,19,4927973304428,7,6831489125090,27,4,1,2680710188419,0,2,19,-3947379337872,11,-234447920,31,5,1,1448716862312,0,3,27,6159966630535,23,-4934224172340,15,-293059900,37,3,1,78759623814,0,1,5,31284288267,39,4] ++ [1,452051723710,0,2,37,-1493168399584,7,41712384356,45,4,1,1064938054347,0,2,37,-3944713722132,13,41712384356,47,5,1,1438230154243,0,3,45,-1866460499480,39,-4930892152665,15,52140480445,55,5,1,451443931755,0,2,39,6832096917045,23,52140480445,63,6,1,1438288766223,0,3,55,-5921069006808])) ++ (([47,-351671880,31,62568576534,91,5,1,1311013320732,0,1,27,6848484338435,95,6,1,79019994625,0,2,91,7391959956642,31,8218181206122,127,7,1,68591898536,0,2,95,72996672623,63,9587878073809,130,2,1,1381223323725,0,1,2,137183797072,131,3,1,1625881247370,0,2,130,-733973770935] ++ [3,205775695608,135,4,1,393887921263,0,2,131,4927973304428,7,274367594144,139,4,1,2612059677903,0,2,131,-3944713722132,11,274367594144,143,5,1,1380066351796,0,3,139,6159966630535,135,-4930892152665,15,342959492680,147,4,1,1625273455415,0,2,131,6831489125090,19,274367594144,151,5,1,393280129308]) ++ ([0,3,147,6159966630535,135,6832096917045,23,342959492680,155,5,1,2612118289883,0,3,147,-4934224172340,139,-293059900,27,342959492680,159,6,1,1380124963776,0,4,155,7391959956642,151,-5921069006808,143,-351671880,31,411551391216,167,5,1,383459825174,0,2,135,52140480445,39,342959492680,175,6,1,1369638255707] ++ ([0,3,167,-5917070583198,143,62568576534,47,411551391216,183,6,1,382852033219,0,3,167,6832704709000,151,62568576534,55,411551391216,191,7,1,1369696867687,0,4,183,-6907913841276,175,-410283860,159,72996672623,63,480143289752,219,6,1,1242421422196,0,2,155,8218181206122,91,411551391216,223,7,1,10428096089] ++ [0,3,219,8623953282749,159,9587878073809,95,480143289752,255,8,1,0,0,3,223,83424768712,191,10957574941496,127,548735188288]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,91,95,127,130,131,135,139,143,147,151,155,159,167,175,183,191,219,223,255],39,255,-12006798445848,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1076523122365,0,5936194911435,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,91,95,127,130,131,135,139,143,147,151,155,159,167,175,183,191,219,223,255]⟩] [⟨1,1321181046010,0,6180852835080,[(0, -244657923645)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,91,95,127,131,135,139,143,147,151,155,159,167,175,183,191,219,223,255]⟩]) (HAppend.hAppend [⟨2,1449815222261,0,8043406613585,[(0, -373292099896)],[2,3,7,11,15,19,23,27,31,39,47,55,63,91,95,127,130,131,135,139,143,147,151,155,159,167,175,183,191,219,223,255]⟩] [⟨3,1694473145906,0,8532722460875,[(2, -489315847290),(1, -746584199792)],[3,7,11,15,19,23,27,31,39,47,55,63,91,95,127,131,135,139,143,147,151,155,159,167,175,183,191,219,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,89187719903,0,3716866182866,[(1, 2463986652214)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,462479819799,0,4836742482554,[(5, -1119876299688),(3, 3695979978321)],[7,15,23,31,39,47,55,63,95,127,135,143,151,159,167,175,183,191,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,2307359476543,0,10984267783423,[(1, -1972356861066)],[9,11,13,15,27,31,45,47,63,91,95,127,139,143,155,159,175,191,219,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,2680651576439,0,13709429509114,[(9, -1119876299688),(3, -2958535291599)],[11,15,27,31,47,63,91,95,127,139,143,155,159,175,191,219,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,1075366150436,0,7288287805102,[(9, 3695979978321),(5, -2958535291599)],[13,15,31,45,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,1448658250332,0,8781456204686,[(13, -1493168399584),(11, 4927973304428),(7, -3944713722132)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨10,1693865353951,0,8775498396674,[(3, 6830881333135)],[19,23,27,31,55,63,91,95,127,147,151,155,159,183,191,219,223,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨11,461872027844,0,3847525092246,[(19, 4927973304428),(7, 6831489125090)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,2680710188419,0,14804012353541,[(19, -3947379337872),(11, -234447920)],[27,31,63,91,95,127,155,159,191,219,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1448716862312,0,8781749264586,[(27, 6159966630535),(23, -4934224172340),(15, -293059900)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,78759623814,0,3712201037968,[(5, 31284288267)],[37,39,45,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,452051723710,0,5205369437552,[(37, -1493168399584),(7, 41712384356)],[39,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨16,1064938054347,0,8269801090737,[(37, -3944713722132),(13, 41712384356)],[45,47,63,127,175,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,1438230154243,0,10136261590217,[(45, -1866460499480),(39, -4930892152665),(15, 52140480445)],[47,63,127,175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,451443931755,0,4215544255289,[(39, 6832096917045),(23, 52140480445)],[55,63,127,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,1438288766223,0,10136613262097,[(55, -5921069006808),(47, -351671880),(31, 62568576534)],[63,127,191,255]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 27 (default : Site)) [⟨20,1311013320732,0,7955528015106,[(27, 6848484338435)],[91,95,127,219,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,79019994625,0,563568058464,[(91, 7391959956642),(31, 8218181206122)],[95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,68591898536,0,548735188288,[(95, 72996672623),(63, 9587878073809)],[127,255]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨23,1381223323725,0,8934058551469,[(2, 137183797072)],[130,131,135,139,143,147,151,155,159,167,175,183,191,219,223,255]⟩] [⟨24,1625881247370,0,9668032322404,[(130, -733973770935),(3, 205775695608)],[131,135,139,143,147,151,155,159,167,175,183,191,219,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,393887921263,0,4740059017976,[(131, 4927973304428),(7, 274367594144)],[135,143,151,159,167,175,183,191,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,2612059677903,0,15830917801176,[(131, -3944713722132),(11, 274367594144)],[139,143,155,159,175,191,219,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,1380066351796,0,9670951170641,[(139, 6159966630535),(135, -4930892152665),(15, 342959492680)],[143,159,175,191,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨28,1625273455415,0,9910200466248,[(131, 6831489125090),(19, 274367594144)],[147,151,155,159,183,191,219,223,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨29,393280129308,0,3750233835713,[(147, 6159966630535),(135, 6832096917045),(23, 342959492680)],[151,159,183,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨30,2612118289883,0,16925559257583,[(147, -4934224172340),(139, -293059900),(27, 342959492680)],[155,159,191,219,223,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨31,1380124963776,0,9671302842521,[(155, 7391959956642),(151, -5921069006808),(143, -351671880),(31, 411551391216)],[159,191,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨32,383459825174,0,5040094074438,[(135, 52140480445),(39, 342959492680)],[167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨33,1369638255707,0,10957164657636,[(167, -5917070583198),(143, 62568576534),(47, 411551391216)],[175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨34,382852033219,0,4049661100220,[(167, 6832704709000),(151, 62568576534),(55, 411551391216)],[183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨35,1369696867687,0,10957574941496,[(183, -6907913841276),(175, -410283860),(159, 72996672623),(63, 480143289752)],[191,255]⟩] (List.replicate 27 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨36,1242421422196,0,8707378051461,[(155, 8218181206122),(91, 411551391216)],[219,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨37,10428096089,0,83424768712,[(219, 8623953282749),(159, 9587878073809),(95, 480143289752)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨38,0,0,0,[(223, 83424768712),(191, 10957574941496),(127, 548735188288)],[255]⟩])))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,91,95,127,130,131,135,139,143,147,151,155,159,167,175,183,191,219,223]⟩
def initial : Sparse.Cells := [(38, 371, 266359276560983),(37, 114, 111641644194022),(36, 21, -115792989967766),(35, 192, -1927809499241646),(34, 35, -61689646846327),(33, 45, -583386565285764),(32, 10, -91030955262420),(31, 70, -615600750075218),(30, 16, -216354714522656),(29, 16, -19534735457061),(28, 5, -29595257823201),(27, 20, -238483921571220),(26, 6, -96572021550438),(25, 6, -52208586417638),(24, 3, -38432776090710),(23, 1, -12242906748672),(22, 65, -66505468030513),(21, 23, -20262395531649),(20, 5, -32986931699142),(19, 42, -450612875069171),(18, 9, -24156062962334),(17, 15, -202125625019064),(16, 3, -36891312643548),(15, 4, -40507049698172),(14, 1, -9756185429012),(13, 18, -172162525325913),(12, 5, -67229353391317),(11, 5, -11238103334567),(10, 2, -12205684296049),(9, 8, -99821436411804),(8, 2, -23273838261116),(7, 3, -47128207075764),(6, 1, -14223813230559),(5, 3, -29382833022644),(4, 1, -9787469717279),(3, 2, -25867446962319),(2, 1, -12380090545744),(1, 1, -12251456369493),(0, 1, -12006798445848)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,43,[]⟩,⟨3,29,[]⟩]
def batchB002 : List Choice := [⟨5,88,[66,67,68,69,72,74,76,77,79,80,81]⟩]
def batchB003 : List Choice := [⟨7,24,[17]⟩,⟨9,6,[]⟩,⟨11,3,[]⟩,⟨13,18,[7,8,9,12,14,15]⟩,⟨15,11,[5]⟩,⟨19,0,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,24,[19,20,21]⟩]
def batchB013 : List Choice := [⟨39,10,[7]⟩,⟨45,8,[4,5,6]⟩,⟨47,6,[3,4]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨91,5,[3,4]⟩,⟨95,14,[1,5,6,7,9,10,11,12,13]⟩,⟨127,6,[1,2,3,4,5]⟩,⟨130,16,[]⟩,⟨131,11,[]⟩,⟨135,6,[]⟩,⟨139,2,[]⟩]
def batchB025 : List Choice := [⟨143,2,[]⟩,⟨147,0,[]⟩,⟨151,0,[]⟩,⟨155,0,[]⟩,⟨159,0,[]⟩,⟨167,2,[]⟩,⟨175,1,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨219,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB002) (HAppend.hAppend batchB003 (HAppend.hAppend batchB013 batchB025)))⟩
end NOTTKernel.R02458

namespace NOTTKernel.R02458
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02458

namespace NOTTKernel.R02458
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02458

namespace NOTTKernel.R02458
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02458

namespace NOTTKernel.R02458
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02458

namespace NOTTKernel.R02458
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02458

namespace NOTTKernel.R02458
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02458

namespace NOTTKernel.R02458
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02458

namespace NOTTKernel.R02458
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB025 : batchB025.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02458

namespace NOTTKernel.R02458
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB002) (Sparse.both passB003 (Sparse.both passB013 passB025)))
end NOTTKernel.R02458

namespace NOTTKernel.R02458
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,27,2],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02458
