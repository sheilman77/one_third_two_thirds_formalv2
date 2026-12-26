import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07121
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,11,1],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003392381425,[],[[533735410898000000,0,4,5],[131725018990600000,0,6,7],[11261599037370000,7,5,6],[10591332774980000,7,6,7],[116010251988000000,6,7],[4240476780000000,1,0],[4240476780000000,1,1],[4240476780000000,1,2],[4240476780000000,1,3],[4240476780000000,1,4],[4240476780000000,1,5],[4240476780000000,1,6],[4240476780000000,1,7]]⟩
def wire : List Int := ((([8,3,-12798233767833,34,0,0,0,1163494901302,0,0,1,1,1,1534207964095,0,1,0,-370713062793,2,1,1,1163070853624,0,1,0,424047678,3,2,1,1533783916417,0,2,2,-741426125586,1,848095356,5,2,1,1533783916417,0,1,1,848095356,7,3,1,1533359868739] ++ [0,2,5,1272143034,3,1272143034,11,3,1,1813266912813,0,1,3,-838448989188,15,4,1,1812842865135,0,2,11,1696190712,7,-1117931985584,21,3,1,1533359868739,0,1,5,1272143034,23,4,1,1532935821061,0,2,21,1696190712,7,1696190712,31,5,1,1812418817457,0,2]) ++ ([23,-1397414981980,15,2120238390,47,5,1,406351869647,0,1,15,12369809086420,63,6,1,405927821969,0,2,47,2544286068,31,8438945972928,75,4,1,1616621915252,0,1,11,786579990244,79,5,1,1616197867574,0,2,75,2120238390,15,983224987805,95,6,1,1615773819896,0,2,79,2544286068] ++ [31,1179869985366,111,6,1,209706872086,0,2,79,13776300081908,47,1179869985366,127,7,1,209282824408,0,3,111,2968333746,95,9845436968416,63,1376514982927,129,2,1,1324925139687,0,1,1,1735815838722,131,3,1,1324501092009,0,2,129,1272143034,3,1945098663130,133,3,1,1324501092009,0,2])) ++ (([129,1272143034,5,1945098663130,135,4,1,1324077044331,0,3,133,1696190712,131,1696190712,7,2154381487538,139,4,1,1603984088405,0,2,131,-1117931985584,11,2154381487538,143,5,1,1603560040727,0,3,139,2120238390,135,-1397414981980,15,2363664311946,149,4,1,1324077044331,0,2,133,1696190712,21,2154381487538] ++ [151,5,1,1323652996653,0,3,149,2120238390,135,2120238390,23,2363664311946,159,6,1,1603135993049,0,3,151,-1676897978376,143,2544286068,31,2572947136354,175,6,1,197069045239,0,2,143,13776300081908,47,2572947136354,191,7,1,196644997561,0,3,175,2968333746,159,9845436968416,63,2782229960762,203,5]) ++ ([1,1407339090844,0,2,139,983224987805,75,1046414122040,207,6,1,1406915043166,0,3,203,2544286068,143,1179869985366,79,1255696946448,223,7,1,1406490995488,0,3,207,2968333746,159,1376514982927,95,1464979770856,239,7,1,424047678,0,3,207,15182791077396,175,1376514982927,111,1464979770856,255,8,1,0] ++ [0,4,239,3392381424,223,11251927963904,191,1573159980488,127,1674262595264])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,129,131,133,135,139,143,149,151,159,175,191,203,207,223,239,255],34,255,-12798233767833,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1163494901302,0,9354274824977,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,129,131,133,135,139,143,149,151,159,175,191,203,207,223,239,255]⟩] [⟨1,1534207964095,0,10096124998241,[(0, -370713062793)],[1,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,129,131,133,135,139,143,149,151,159,175,191,203,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,1163070853624,0,9353850777299,[(0, 424047678)],[2,3,7,11,15,23,31,47,63,75,79,95,111,127,131,135,139,143,151,159,175,191,203,207,223,239,255]⟩] [⟨3,1533783916417,0,10095276902885,[(2, -741426125586),(1, 848095356)],[3,7,11,15,23,31,47,63,75,79,95,111,127,131,135,139,143,151,159,175,191,203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1533783916417,0,10095276902885,[(1, 848095356)],[5,7,15,21,23,31,47,63,79,95,111,127,133,135,143,149,151,159,175,191,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1533359868739,0,10094004759851,[(5, 1272143034),(3, 1272143034)],[7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1813266912813,0,11493539980221,[(3, -838448989188)],[11,15,31,47,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,1812842865135,0,11491843789509,[(11, 1696190712),(7, -1117931985584)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1533359868739,0,10094004759851,[(5, 1272143034)],[21,23,31,63,95,127,149,151,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1532935821061,0,10092308569139,[(21, 1696190712),(7, 1696190712)],[23,31,63,95,127,151,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,1812418817457,0,11489723551119,[(23, -1397414981980),(15, 2120238390)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,406351869647,0,2648242137646,[(15, 12369809086420)],[47,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,405927821969,0,3050777578191,[(47, 2544286068),(31, 8438945972928)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨13,1616621915252,0,11524364088138,[(11, 786579990244)],[75,79,95,111,127,203,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,1616197867574,0,11522243849748,[(75, 2120238390),(15, 983224987805)],[79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,1615773819896,0,11519699563680,[(79, 2544286068),(31, 1179869985366)],[95,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,209706872086,0,1468372152280,[(79, 13776300081908),(47, 1179869985366)],[111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨17,209282824408,0,1674262595264,[(111, 2968333746),(95, 9845436968416),(63, 1376514982927)],[127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,1324925139687,0,9746787542664,[(1, 1735815838722)],[129,131,133,135,139,143,149,151,159,175,191,203,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,1324501092009,0,9745515399630,[(129, 1272143034),(3, 1945098663130)],[131,135,139,143,151,159,175,191,203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,1324501092009,0,9745515399630,[(129, 1272143034),(5, 1945098663130)],[133,135,143,149,151,159,175,191,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,1324077044331,0,9743819208918,[(133, 1696190712),(131, 1696190712),(7, 2154381487538)],[135,143,151,159,175,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,1603984088405,0,11423261473362,[(131, -1117931985584),(11, 2154381487538)],[139,143,159,175,191,203,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,1603560040727,0,11421141234972,[(139, 2120238390),(135, -1397414981980),(15, 2363664311946)],[143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨24,1324077044331,0,9743819208918,[(133, 1696190712),(21, 2154381487538)],[149,151,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,1323652996653,0,9741698970528,[(149, 2120238390),(135, 2120238390),(23, 2363664311946)],[151,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,1603135993049,0,11418596948904,[(151, -1676897978376),(143, 2544286068),(31, 2572947136354)],[159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,197069045239,0,1379907364351,[(143, 13776300081908),(47, 2572947136354)],[175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,196644997561,0,1573159980488,[(175, 2968333746),(159, 9845436968416),(63, 2782229960762)],[191,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨29,1407339090844,0,11257440583718,[(139, 983224987805),(75, 1046414122040)],[203,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨30,1406915043166,0,11254896297650,[(203, 2544286068),(143, 1179869985366),(79, 1255696946448)],[207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨31,1406490995488,0,11251927963904,[(207, 2968333746),(159, 1376514982927),(95, 1464979770856)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨32,424047678,0,3392381424,[(207, 15182791077396),(175, 1376514982927),(111, 1464979770856)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨33,0,0,0,[(239, 3392381424),(223, 11251927963904),(191, 1573159980488),(127, 1674262595264)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,75,79,95,111,127,129,131,133,135,139,143,149,151,159,175,191,203,207,223,239]⟩
def initial : Sparse.Cells := [(33, 278, 172566657868219),(32, 67, 194439619231975),(31, 90, -1022228063646235),(30, 32, -367870751127640),(29, 7, -81480381040478),(28, 79, -105969241803737),(27, 23, 28142171299946),(26, 42, -522628314026448),(25, 15, -167521436986413),(24, 3, -33663911644284),(23, 18, -222938758266374),(22, 5, -61678261644684),(21, 8, -90303846495636),(20, 2, -22654858921010),(19, 3, -34248996103621),(18, 1, -11433130991904),(17, 42, -101175129680192),(16, 12, -920717274596),(15, 16, -213077290788649),(14, 7, -93496960184988),(13, 2, -26811072578899),(12, 14, -64010942877533),(11, 5, -9757207589794),(10, 9, -130216970474431),(9, 4, -53031658716567),(8, 1, -13166826592236),(7, 5, -71606253021894),(6, 2, -28384232559387),(5, 3, -39871616887179),(4, 1, -13168098735270),(3, 2, -26707334581011),(2, 1, -12797809720155),(1, 1, -13168946830626),(0, 1, -12798233767833)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,19,[]⟩,⟨2,15,[]⟩,⟨3,14,[]⟩,⟨5,13,[]⟩,⟨7,10,[]⟩,⟨11,8,[]⟩,⟨15,6,[]⟩]
def batchB007 : List Choice := [⟨21,11,[8,9]⟩,⟨23,10,[7,8]⟩,⟨31,6,[4,5]⟩,⟨47,4,[]⟩,⟨63,5,[2,3,4]⟩,⟨75,3,[]⟩,⟨79,2,[]⟩,⟨95,4,[2,3]⟩,⟨111,2,[]⟩,⟨127,3,[1,2]⟩,⟨129,6,[]⟩,⟨131,3,[]⟩,⟨133,4,[]⟩,⟨135,2,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨149,2,[]⟩,⟨151,1,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R07121

namespace NOTTKernel.R07121
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07121

namespace NOTTKernel.R07121
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07121

namespace NOTTKernel.R07121
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07121

namespace NOTTKernel.R07121
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07121

namespace NOTTKernel.R07121
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07121

namespace NOTTKernel.R07121
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R07121

namespace NOTTKernel.R07121
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,11,1],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07121
