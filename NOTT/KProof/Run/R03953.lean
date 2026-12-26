import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,23,34],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10043581709840,[],[[138982845031600000,3,3,4,3],[43050857748420000,7,4,5],[26671893990500000000,1,7],[1643344089522000000000,5,5,7],[54477137300000000,1,0],[54477137300000000,1,1],[54477137300000000,1,2],[54477137300000000,1,3],[54477137300000000,1,4],[54477137300000000,1,5],[54477137300000000,1,6]]⟩
def wire : List Int := (([8,2,-23121303434754,32,0,0,0,2705323395158,0,0,1,1,0,2829129727308,0,1,0,-123806332150,2,1,1,5413248840287,0,1,0,-2707925445129,3,2,1,5537055172437,0,2,2,-247612664300,1,-5415850890258,5,2,1,2823682013578,0,1,1,10895427460,7,3,1,5531607458707] ++ ([0,2,5,-8123776335387,3,16343141190,9,2,1,1304599517383,0,1,1,3049060419850,11,3,1,4012524962512,0,2,9,-8123776335387,3,4573590629775,13,3,1,1299151803653,0,2,9,16343141190,5,4573590629775,15,4,1,4007077248782,0,3,13,-10831701780516,11,21790854920,7,6098120839700,23,4] ++ [1,1540873351115,0,1,7,15962936430368,31,5,1,16343141190,0,2,23,7622651049625,15,19953670537960,34,2,1,6426198722355,0,1,2,-2025899764136,35,3,1,6550005054505,0,2,34,-371418996450,3,-3038849646204,39,4,1,6544557340775,0,2,35,21790854920,7,-4051799528272,43,4,1,5025474844580])) ++ (([0,2,35,6098120839700,11,-4051799528272,47,5,1,5020027130850,0,3,43,27238568650,39,7622651049625,15,-5064749410340,55,5,1,2553823233183,0,2,39,19953670537960,23,-5064749410340,63,6,1,1029293023258,0,3,55,9147181259550,47,23944404645552,31,-6077699292408,87,5,1,1535425637385,0,1,23,27238568650] ++ [95,6,1,10895427460,0,2,87,9147181259550,31,32686282380,119,6,1,2548375519453,0,2,87,-6077699292408,55,32686282380,127,7,1,1023845309528,0,3,119,10671711469475,95,-7090649174476,63,38133996110,162,3,1,5402353412827,0,1,34,3071535928584,163,4,1,5526159744977,0,2,162,-495225328600]) ++ ([35,4095381238112,167,5,1,5520712031247,0,2,163,27238568650,39,5119226547640,171,5,1,4001629535052,0,2,163,7622651049625,43,5119226547640,175,6,1,3996181821322,0,3,171,32686282380,167,9147181259550,47,6143071857168,183,6,1,1529977923655,0,2,167,23944404645552,55,6143071857168,191,7,1,5447713730] ++ [0,3,183,10671711469475,175,27935138753144,63,7166917166696,247,7,1,1524530209925,0,2,183,38133996110,119,7166917166696,255,8,1,0,0,3,247,12196241679400,191,43581709840,127,8190762476224])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,162,163,167,171,175,183,191,247,255],32,255,-23121303434754,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2705323395158,0,13196365570462,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,162,163,167,171,175,183,191,247,255]⟩] (HAppend.hAppend [⟨1,2829129727308,0,13320171902612,[(0, -123806332150)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,163,167,171,175,183,191,247,255]⟩] [⟨2,5413248840287,0,24487117541011,[(0, -2707925445129)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,87,95,119,127,162,163,167,171,175,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5537055172437,0,24734730205311,[(2, -247612664300),(1, -5415850890258)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,163,167,171,175,183,191,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2823682013578,0,14828358971347,[(1, 10895427460)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5531607458707,0,24718387064121,[(5, -8123776335387),(3, 16343141190)],[7,15,23,31,39,47,55,63,87,95,119,127,167,175,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,1304599517383,0,10271111482762,[(1, 3049060419850)],[9,11,13,15,31,43,47,63,95,127,171,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4012524962512,0,21108260977008,[(9, -8123776335387),(3, 4573590629775)],[11,15,31,43,47,63,95,127,171,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,1299151803653,0,10254768341572,[(9, 16343141190),(5, 4573590629775)],[13,15,31,47,63,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,4007077248782,0,21086470122088,[(13, -10831701780516),(11, 21790854920),(7, 6098120839700)],[15,31,47,63,95,127,175,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1540873351115,0,8755450633753,[(7, 15962936430368)],[23,31,55,63,87,95,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,16343141190,0,1132799584128,[(23, 7622651049625),(15, 19953670537960)],[31,63,95,127,191,255]⟩] (List.replicate 2 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,6426198722355,0,35961722532516,[(2, -2025899764136)],[34,35,39,43,47,55,63,119,127,162,163,167,171,175,183,191,247,255]⟩] [⟨13,6550005054505,0,36333141528966,[(34, -371418996450),(3, -3038849646204)],[35,39,43,47,55,63,119,127,163,167,171,175,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,6544557340775,0,36311350674046,[(35, 21790854920),(7, -4051799528272)],[39,47,55,63,119,127,167,175,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,5025474844580,0,31182142090738,[(35, 6098120839700),(11, -4051799528272)],[43,47,63,127,171,175,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,5020027130850,0,31154903522088,[(43, 27238568650),(39, 7622651049625),(15, -5064749410340)],[47,63,127,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,2553823233183,0,16357680136086,[(39, 19953670537960),(23, -5064749410340)],[55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨18,1029293023258,0,7210498876536,[(55, 9147181259550),(47, 23944404645552),(31, -6077699292408)],[63,127,191,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨19,1535425637385,0,10247294561298,[(23, 27238568650)],[87,95,119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨20,10895427460,0,1100113301748,[(87, 9147181259550),(31, 32686282380)],[95,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨21,2548375519453,0,18862473945699,[(87, -6077699292408),(55, 32686282380)],[119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,1023845309528,0,8190762476224,[(119, 10671711469475),(95, -7090649174476),(63, 38133996110)],[127,255]⟩]) (HAppend.hAppend (List.replicate 34 (default : Site)) [⟨23,5402353412827,0,34191711064917,[(34, 3071535928584)],[162,163,167,171,175,183,191,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,5526159744977,0,34686936393517,[(162, -495225328600),(35, 4095381238112)],[163,167,171,175,183,191,247,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,5520712031247,0,34659697824867,[(163, 27238568650),(39, 5119226547640)],[167,175,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,4001629535052,0,28011406745364,[(163, 7622651049625),(43, 5119226547640)],[171,175,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨27,3996181821322,0,27978720462984,[(171, 32686282380),(167, 9147181259550),(47, 6143071857168)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,1529977923655,0,10715293179315,[(167, 23944404645552),(55, 6143071857168)],[183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,5447713730,0,43581709840,[(183, 10671711469475),(175, 27935138753144),(63, 7166917166696)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 55 (default : Site)) [⟨30,1524530209925,0,12196241679400,[(183, 38133996110),(119, 7166917166696)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,0,0,0,[(247, 12196241679400),(191, 43581709840),(127, 8190762476224)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,87,95,119,127,162,163,167,171,175,183,191,247]⟩
def initial : Sparse.Cells := [(31, 196, 823834935095208),(30, 31, -174661257595679),(29, 99, 515173332288918),(28, 19, -84515602535549),(27, 40, -782132693648705),(26, 10, -197642291803755),(25, 10, -258405591651555),(24, 4, -102034723463921),(23, 1, -24783592715435),(22, 66, -439665544364375),(21, 12, -176873206986572),(20, 14, -68086020172786),(19, 3, -38092581596742),(18, 40, -225023126240453),(17, 9, -120841704054026),(16, 20, -540744922756055),(15, 6, -156813531824174),(14, 6, -187195181748074),(13, 3, -89042049134222),(12, 1, -27855128644019),(11, 11, -57794531460874),(10, 3, -38174297302692),(9, 8, -202117551610737),(8, 2, -38840329915533),(7, 3, -73910446624236),(6, 1, -20196049347054),(5, 3, -86063106593796),(4, 1, -23234214339444),(3, 2, -54737802201345),(2, 1, -25829228879883),(1, 1, -23245109766904),(0, 1, -23121303434754)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,9,[]⟩,⟨3,10,[]⟩,⟨5,21,[]⟩,⟨7,8,[]⟩,⟨9,25,[]⟩,⟨11,9,[]⟩]
def batchB006 : List Choice := [⟨13,13,[]⟩,⟨15,8,[]⟩,⟨23,12,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,2,[]⟩,⟨95,1,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨162,0,[]⟩,⟨163,0,[]⟩,⟨167,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R03953

namespace NOTTKernel.R03953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03953

namespace NOTTKernel.R03953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03953

namespace NOTTKernel.R03953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03953

namespace NOTTKernel.R03953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03953

namespace NOTTKernel.R03953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03953

namespace NOTTKernel.R03953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R03953

namespace NOTTKernel.R03953
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,23,34],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03953
