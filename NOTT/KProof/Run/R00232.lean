import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1218979077904979558969393,[],[[2889062220844800524468280000,7,4,5],[3781433852918276478917460000,7,5,6],[138706507288977743098145000,13,3,5,6],[336668883009300000,24,6,1214711769170000,8602688867880647],[6096155335685084241990000000,1,0],[6096155335685084241990000000,1,1],[6096155335685084241990000000,1,2],[6096155335685084241990000000,1,3],[6096155335685084241990000000,1,4],[6096155335685084241990000000,1,5],[6096155335685084241990000000,1,6]]⟩
def wire : List Int := (([7,0,-19995333428142,30,0,0,1,3401819046520,0,0,1,1,1,4170543983997,0,1,0,-768724937477,2,1,1,3396800444173,0,1,0,5018602347,3,2,1,4165525381650,0,2,2,-1537449874954,1,10037204694,5,2,1,4165525381650,0,1,1,10037204694,7,3,1,4751656411024] ++ ([0,2,5,-1758393088122,3,-1758393088122,9,2,1,3023637150965,0,1,1,2293813666064,11,3,1,3018618548618,0,2,9,15055807041,3,3440720499096,13,3,1,3018618548618,0,2,9,15055807041,5,3440720499096,15,4,1,3604749577992,0,3,13,-2344524117496,11,-2344524117496,7,4587627332128,23,4] ++ [1,1777094969473,0,1,7,11898245766204,31,5,1,630188136441,0,2,23,5734534165160,15,14872807207755,39,4,1,4380145975285,0,1,7,1486041742956,47,5,1,3233239142253,0,2,39,5734534165160,15,1857552178695,55,5,1,1405584533734,0,2,39,14872807207755,23,1857552178695,63,6,1,258677700702])) ++ (([0,3,55,6881440998192,47,17847368649306,31,2229062614434,65,2,1,3911866283295,0,1,1,517355401404,67,3,1,3906847680948,0,2,65,15055807041,3,776033102106,69,3,1,3906847680948,0,2,65,15055807041,5,776033102106,71,4,1,4492978710322,0,3,69,-2344524117496,67,-2344524117496,7,1034710802808] ++ [73,3,1,2764959450263,0,2,65,3440720499096,9,776033102106,75,4,1,2759940847916,0,3,73,20074409388,67,4587627332128,11,1034710802808,77,4,1,2759940847916,0,3,73,20074409388,69,4587627332128,13,1034710802808,79,5,1,3346071877290,0,4,77,-2930655146870,75,-2930655146870,71,5734534165160,15,1293388503510]) ++ ([87,5,1,1518417268771,0,2,71,14872807207755,23,1293388503510,95,6,1,371510435739,0,3,87,6881440998192,79,17847368649306,31,1552066204212,103,5,1,4121468274583,0,2,71,1857552178695,39,1293388503510,111,6,1,2974561441551,0,3,103,6881440998192,79,2229062614434,47,1552066204212,119,6,1,1146906833032] ++ [0,3,103,17847368649306,87,2229062614434,55,1552066204212,127,7,1,0,0,4,119,8028347831224,111,20821930090857,95,2600573050173,63,1810743904914])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,65,67,69,71,73,75,77,79,87,95,103,111,119,127],30,127,-19995333428142,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3401819046520,0,18108234145235,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,65,67,69,71,73,75,77,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨1,4170543983997,0,18876959082712,[(0, -768724937477)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,65,67,69,71,73,75,77,79,87,95,103,111,119,127]⟩] [⟨2,3396800444173,0,18376743487636,[(0, 5018602347)],[2,3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4165525381650,0,19914193362590,[(2, -1537449874954),(1, 10037204694)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4165525381650,0,19914193362590,[(1, 10037204694)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,4751656411024,0,21672586450712,[(5, -1758393088122),(3, -1758393088122)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3023637150965,0,16583145416648,[(1, 2293813666064)],[9,11,13,15,31,47,63,73,75,77,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3018618548618,0,16568089609607,[(9, 15055807041),(3, 3440720499096)],[11,15,31,47,63,75,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3018618548618,0,16568089609607,[(9, 15055807041),(5, 3440720499096)],[13,15,31,47,63,77,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3604749577992,0,18912613727103,[(13, -2344524117496),(11, -2344524117496),(7, 4587627332128)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,1777094969473,0,9774340684508,[(7, 11898245766204)],[23,31,55,63,87,95,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,630188136441,0,4039806519348,[(23, 5734534165160),(15, 14872807207755)],[31,63,95,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,4380145975285,0,23564992110861,[(7, 1486041742956)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,3233239142253,0,19658112554220,[(39, 5734534165160),(15, 1857552178695)],[47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1405584533734,0,8692184903106,[(39, 14872807207755),(23, 1857552178695)],[55,63,119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,258677700702,0,1810743904914,[(55, 6881440998192),(47, 17847368649306),(31, 2229062614434)],[63,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,3911866283295,0,20978081461093,[(1, 517355401404)],[65,67,69,71,73,75,77,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,3906847680948,0,22010297138624,[(65, 15055807041),(3, 776033102106)],[67,71,75,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨18,3906847680948,0,22010297138624,[(65, 15055807041),(5, 776033102106)],[69,71,77,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,4492978710322,0,24354821256120,[(69, -2344524117496),(67, -2344524117496),(7, 1034710802808)],[71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,2764959450263,0,17537360961997,[(65, 3440720499096),(9, 776033102106)],[73,75,77,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,2759940847916,0,17517286552609,[(73, 20074409388),(67, 4587627332128),(11, 1034710802808)],[75,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,2759940847916,0,17517286552609,[(73, 20074409388),(69, 4587627332128),(13, 1034710802808)],[77,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,3346071877290,0,20447941699479,[(77, -2930655146870),(75, -2930655146870),(71, 5734534165160),(15, 1293388503510)],[79,95,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1518417268771,0,9482014048365,[(71, 14872807207755),(23, 1293388503510)],[87,95,119,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,371510435739,0,2600573050173,[(87, 6881440998192),(79, 17847368649306),(31, 1552066204212)],[95,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,4121468274583,0,25875716480530,[(71, 1857552178695),(39, 1293388503510)],[103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,2974561441551,0,20821930090857,[(103, 6881440998192),(79, 2229062614434),(47, 1552066204212)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,1146906833032,0,8028347831224,[(103, 17847368649306),(87, 2229062614434),(55, 1552066204212)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,0,0,0,[(119, 8028347831224),(111, 20821930090857),(95, 2600573050173),(63, 1810743904914)],[127]⟩]))))))).toArray,[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,65,67,69,71,73,75,77,79,87,95,103,111,119]⟩
def initial : Sparse.Cells := [(29, 160, 478061647925972),(28, 28, -127191747687778),(27, 52, -801660326822392),(26, 11, -223212754614657),(25, 52, -62393841171784),(24, 11, -87854102312433),(23, 30, -550404440545742),(22, 6, -99193493744256),(21, 8, -132409931409616),(20, 2, -34500194062568),(19, 8, -178100476496650),(18, 2, -40209635215993),(17, 3, -60961366814636),(16, 1, -20246702964215),(15, 28, -24157168337498),(14, 6, -46278031887100),(13, 11, -187683589321457),(12, 3, -63852861058097),(11, 11, -52324937019233),(10, 3, -32616248988353),(9, 8, -155894748188400),(8, 2, -35768489554343),(7, 3, -53855533755996),(6, 1, -18470244699555),(5, 3, -68310986286965),(4, 1, -20754021160925),(3, 2, -42281785861674),(2, 1, -19990314825795),(1, 1, -20764058365619),(0, 1, -19995333428142)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,0,[]⟩,⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,0,[]⟩,⟨31,1,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨65,0,[]⟩,⟨67,0,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨73,0,[]⟩,⟨75,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00232

namespace NOTTKernel.R00232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00232

namespace NOTTKernel.R00232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00232

namespace NOTTKernel.R00232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00232

namespace NOTTKernel.R00232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00232

namespace NOTTKernel.R00232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00232

namespace NOTTKernel.R00232
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00232
