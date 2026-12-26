import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,2,15,39],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10091156831945,[],[[48708398437040000,7,4,5],[2697149165860000000,1,6],[27661340202390000000,1,7],[2116100427458000000000,5,5,7],[113946039930000000,1,0],[113946039930000000,1,1],[113946039930000000,1,2],[113946039930000000,1,3],[113946039930000000,1,4],[113946039930000000,1,5]]⟩
def wire : List Int := (([8,2,-26855377500694,29,0,0,0,3104216560782,0,0,1,1,0,3092821956789,0,1,0,11394603993,2,1,1,6419569627400,0,1,0,-3315353066618,3,2,1,6408175023407,0,2,2,22789207986,1,-6630706133236,5,2,1,3081427352796,0,1,1,22789207986,7,3,1,6396780419414] ++ ([0,2,5,-9946059199854,3,34183811979,9,2,1,3081427352796,0,1,1,22789207986,11,3,1,6396780419414,0,2,9,-9946059199854,3,34183811979,13,3,1,3070032748803,0,2,9,34183811979,5,34183811979,15,4,1,6385385815421,0,3,13,-13261412266472,11,45578415972,7,45578415972,23,4] ++ [1,303898728565,0,1,7,24371526763396,31,5,1,292504124572,0,2,23,56973019965,15,30464408454245,34,2,1,7046814012195,0,1,2,-1254488769590,35,3,1,7035419408202,0,2,34,34183811979,3,-1881733154385,39,4,1,7024024804209,0,2,35,45578415972,7,-2508977539180,43,4,1,7024024804209])) ++ ([0,2,35,45578415972,11,-2508977539180,47,5,1,7012630200216,0,3,43,56973019965,39,56973019965,15,-3136221923975,55,5,1,931143113360,0,2,39,30464408454245,23,-3136221923975,63,6,1,919748509367,0,3,55,68367623958,47,36557290145094,31,-3763466308770,79,5,1,6115670898835,0,1,15,1348574582930] ++ ([95,6,1,22789207986,0,2,79,36557290145094,31,1618289499516,111,6,1,6742915283630,0,2,79,-3763466308770,47,1618289499516,127,7,1,650033592781,0,3,111,42650171835943,95,-4390710693565,63,1888004416102,167,5,1,6373991211428,0,1,39,3250167963905,175,6,1,6362596607435,0,2,167,68367623958] ++ [47,3900201556686,183,6,1,281109520579,0,2,167,36557290145094,55,3900201556686,191,7,1,269714916586,0,3,183,79762227951,175,42650171835943,63,4550235149467,239,7,1,6092881690849,0,2,175,1888004416102,111,4550235149467,255,8,1,0,0,3,239,48743053526792,191,2157719332688,127,5200268742248])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,167,175,183,191,239,255],29,255,-26855377500694,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3104216560782,0,16944471943685,[],[0,1,2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend [⟨1,3092821956789,0,16933077339692,[(0, 11394603993)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] [⟨2,6419569627400,0,26913320351525,[(0, -3315353066618)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend [⟨3,6408175023407,0,26890531143539,[(2, 22789207986),(1, -6630706133236)],[3,7,11,15,23,31,35,39,43,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3081427352796,0,16910288131706,[(1, 22789207986)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,6396780419414,0,26856347331560,[(5, -9946059199854),(3, 34183811979)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3081427352796,0,19665027547951,[(1, 22789207986)],[9,11,13,15,31,43,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,6396780419414,0,32937834418416,[(9, -9946059199854),(3, 34183811979)],[11,15,31,43,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,3070032748803,0,19630843735972,[(9, 34183811979),(5, 34183811979)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,6385385815421,0,32892256002444,[(13, -13261412266472),(11, 45578415972),(7, 45578415972)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,303898728565,0,2484820568164,[(7, 24371526763396)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,292504124572,0,2427847548199,[(23, 56973019965),(15, 30464408454245)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨12,7046814012195,0,36681853799521,[(2, -1254488769590)],[34,35,39,43,47,55,63,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨13,7035419408202,0,36647669987542,[(34, 34183811979),(3, -1881733154385)],[35,39,43,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,7024024804209,0,36602091571570,[(35, 45578415972),(7, -2508977539180)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,7024024804209,0,43322217647214,[(35, 45578415972),(11, -2508977539180)],[43,47,63,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,7012630200216,0,43265244627249,[(43, 56973019965),(39, 56973019965),(15, -3136221923975)],[47,63,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,931143113360,0,6137683117325,[(39, 30464408454245),(23, -3136221923975)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,919748509367,0,6707954482155,[(55, 68367623958),(47, 36557290145094),(31, -3763466308770)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,6115670898835,0,37366848193777,[(15, 1348574582930)],[79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,22789207986,0,809558048683,[(79, 36557290145094),(31, 1618289499516)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6742915283630,0,47850440578191,[(79, -3763466308770),(47, 1618289499516)],[111,127,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,650033592781,0,5200268742248,[(111, 42650171835943),(95, -4390710693565),(63, 1888004416102)],[127,255]⟩] (List.replicate 39 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,6373991211428,0,38794771705733,[(39, 3250167963905)],[167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨24,6362596607435,0,44807891168631,[(167, 68367623958),(47, 3900201556686)],[175,191,239,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨25,281109520579,0,2237481560639,[(167, 36557290145094),(55, 3900201556686)],[183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,269714916586,0,2157719332688,[(183, 79762227951),(175, 42650171835943),(63, 4550235149467)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨27,6092881690849,0,48743053526792,[(175, 1888004416102),(111, 4550235149467)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,0,0,0,[(239, 48743053526792),(191, 2157719332688),(127, 5200268742248)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,34,35,39,43,47,55,63,79,95,111,127,167,175,183,191,239]⟩
def initial : Sparse.Cells := [(28, 222, 1971592091123716),(27, 54, -1635199039983480),(26, 81, 321233871517380),(25, 15, 7139721761119),(24, 26, -826423795329016),(23, 6, -186987837463024),(22, 87, 26233722619744),(21, 28, -985269943658192),(20, 19, -23205456547627),(19, 8, -269677808434892),(18, 40, -151592362047186),(17, 9, -60317995656595),(16, 20, -717850194743460),(15, 6, -206488845246454),(14, 6, -206488845246454),(13, 3, -98777132222956),(12, 1, -31425219336902),(11, 11, -63787153768163),(10, 3, -27206935363686),(9, 8, -280466405098332),(8, 2, -53574019753472),(7, 3, -100321515653874),(6, 1, -26821193688715),(5, 3, -100321515653874),(4, 1, -26821193688715),(3, 2, -63622630389263),(2, 1, -30170730567312),(1, 1, -26843982896701),(0, 1, -26855377500694)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,4,[]⟩,⟨3,5,[]⟩,⟨5,16,[]⟩,⟨7,12,[]⟩,⟨9,2,[]⟩,⟨11,0,[]⟩,⟨13,5,[]⟩,⟨15,2,[]⟩,⟨23,17,[]⟩,⟨31,4,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,0,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R03797

namespace NOTTKernel.R03797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03797

namespace NOTTKernel.R03797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03797

namespace NOTTKernel.R03797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03797

namespace NOTTKernel.R03797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03797

namespace NOTTKernel.R03797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R03797

namespace NOTTKernel.R03797
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,2,15,39],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03797
