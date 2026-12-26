import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,31,47,23],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002821580865,[],[[255453248953900000,0,6,7],[604710175996500000,0,7,8],[11894369997500000,4,7,8],[63971102526050000000,26,8,20,177],[3135089850000000,1,0],[3135089850000000,1,1],[3135089850000000,1,2],[3135089850000000,1,3],[3135089850000000,1,4],[3135089850000000,1,5],[3135089850000000,1,6],[3135089850000000,1,7],[3135089850000000,1,8]]⟩
def wire : List Int := (([9,1,-14164938555555,25,0,0,0,1282243631384,0,0,1,1,1,1281930122399,0,1,0,313508985,2,1,1,1281930122399,0,1,0,313508985,3,2,1,1281616613414,0,2,2,627017970,1,627017970,5,2,1,1281616613414,0,1,1,627017970,7,3,1,1281303104429] ++ [0,2,5,940526955,3,940526955,11,3,1,1281303104429,0,1,3,940526955,15,4,1,1280989595444,0,2,11,1254035940,7,1254035940,21,3,1,1281303104429,0,1,5,940526955,23,4,1,1289648696803,0,2,21,-33382369496,7,-33382369496,31,5,1,1289335187818,0,2]) ++ ([23,1567544925,15,-41727961870,47,5,1,1289335187818,0,1,15,-41727961870,63,6,1,1297680780192,0,2,47,-50073554244,31,-50073554244,95,6,1,1289021678833,0,1,31,1881053910,127,7,1,1297367271207,0,2,95,-58419146618,63,2194562895,175,6,1,1161418877500,0,1,47,3322030351447] ++ ([191,7,1,1169764469874,0,2,175,-58419146618,63,3449946661765,255,8,1,1169450960889,0,2,191,2508071880,127,1023330482544,279,5,1,120197735914,0,1,23,11894356564410,287,6,1,119884226929,0,2,279,1881053910,31,13063807525299,319,7,1,128229819303,0,2,287,-58419146618,63,14233258486188] ++ [351,7,1,119570717944,0,2,287,2194562895,95,14233258486188,383,8,1,127916310318,0,3,351,-66764738992,319,2508071880,127,15402709447077,447,8,1,313508985,0,2,319,3577862972083,191,9355607687112,511,9,1,0,0,3,447,2821580865,383,1151246792862,255,10525058648001])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,279,287,319,351,383,447,511],25,511,-14164938555555,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1282243631384,0,11453258165817,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,279,287,319,351,383,447,511]⟩] [⟨1,1281930122399,0,11452944656832,[(0, 313508985)],[1,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,279,287,319,351,383,447,511]⟩]) (HAppend.hAppend [⟨2,1281930122399,0,11452944656832,[(0, 313508985)],[2,3,7,11,15,23,31,47,63,95,127,175,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend [⟨3,1281616613414,0,11452317638862,[(2, 627017970),(1, 627017970)],[3,7,11,15,23,31,47,63,95,127,175,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1281616613414,0,11452317638862,[(1, 627017970)],[5,7,15,21,23,31,47,63,95,127,175,191,255,279,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1281303104429,0,11451377111907,[(5, 940526955),(3, 940526955)],[7,15,23,31,47,63,95,127,175,191,255,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,1281303104429,0,11451377111907,[(3, 940526955)],[11,15,31,47,63,95,127,175,191,255,287,319,351,383,447,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,1280989595444,0,11450123075967,[(11, 1254035940),(7, 1254035940)],[15,31,47,63,95,127,175,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,1281303104429,0,11460036213266,[(5, 940526955)],[21,23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,1289648696803,0,11493418582762,[(21, -33382369496),(7, -33382369496)],[23,31,63,95,127,191,255,279,287,319,351,383,447,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,1289335187818,0,11491851037837,[(23, 1567544925),(15, -41727961870)],[31,63,95,127,191,255,287,319,351,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1289335187818,0,11500510139196,[(15, -41727961870)],[47,63,127,175,191,255,319,383,447,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,1297680780192,0,11550583693440,[(47, -50073554244),(31, -50073554244)],[63,127,191,255,319,383,447,511]⟩] (List.replicate 31 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,1289021678833,0,11489969983927,[(31, 1881053910)],[95,127,255,351,383,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨14,1297367271207,0,11548389130545,[(95, -58419146618),(63, 2194562895)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨15,1161418877500,0,9300010121359,[(47, 3322030351447)],[175,191,255,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,1169764469874,0,9358429267977,[(175, -58419146618),(63, 3449946661765)],[191,255,447,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨17,1169450960889,0,10525058648001,[(191, 2508071880),(127, 1023330482544)],[255,511]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,120197735914,0,1088557670675,[(23, 11894356564410)],[279,287,319,351,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,119884226929,0,1086676616765,[(279, 1881053910),(31, 13063807525299)],[287,319,351,383,447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨20,128229819303,0,1153754864742,[(287, -58419146618),(63, 14233258486188)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨21,119570717944,0,1084482053870,[(287, 2194562895),(95, 14233258486188)],[351,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨22,127916310318,0,1151246792862,[(351, -66764738992),(319, 2508071880),(127, 15402709447077)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨23,313508985,0,2821580865,[(319, 3577862972083),(191, 9355607687112)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨24,0,0,0,[(447, 2821580865),(383, 1151246792862),(255, 10525058648001)],[511]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,95,127,175,191,255,279,287,319,351,383,447]⟩
def initial : Sparse.Cells := [(24, 160, 48519025579800),(23, 46, 48009313946555),(22, 72, -14439287927222),(21, 22, -19076048990554),(20, 27, -20433351165764),(19, 13, -19423687726332),(18, 4, -9208333226924),(17, 42, -510123025461429),(16, 19, -205916181189050),(15, 5, -54407505380640),(14, 23, -327791098736611),(13, 9, -127780216957549),(12, 14, -199515833340030),(11, 5, -71017657137875),(10, 9, -127797146442739),(9, 4, -56785759484564),(8, 1, -14163057501645),(7, 5, -70809017328525),(6, 2, -28326115003290),(5, 3, -42489172504935),(4, 1, -14163998028600),(3, 2, -28327996057200),(2, 1, -14164625046570),(1, 1, -14164625046570),(0, 1, -14164938555555)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,17,[]⟩,⟨2,15,[]⟩,⟨3,14,[]⟩,⟨5,14,[]⟩,⟨7,12,[]⟩,⟨11,10,[]⟩]
def batchB006 : List Choice := [⟨15,9,[]⟩,⟨21,9,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨47,6,[]⟩,⟨63,4,[]⟩,⟨95,3,[]⟩,⟨127,2,[]⟩,⟨175,2,[]⟩,⟨191,2,[]⟩,⟨255,1,[]⟩,⟨279,10,[]⟩,⟨287,1,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB006)⟩
end NOTTKernel.R07255

namespace NOTTKernel.R07255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07255

namespace NOTTKernel.R07255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07255

namespace NOTTKernel.R07255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07255

namespace NOTTKernel.R07255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07255

namespace NOTTKernel.R07255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07255

namespace NOTTKernel.R07255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB006)
end NOTTKernel.R07255

namespace NOTTKernel.R07255
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,31,47,23],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07255
