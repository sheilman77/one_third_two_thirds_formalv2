import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,3,87],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10070815185943,[],[[777256694890000,7,4,5],[41258421003470000,7,5,6],[22118951956020000000,1,7],[1922798802988000000000,5,6,7],[1670590129816000,13,3,5,6],[88518982430000000,1,0],[88518982430000000,1,1],[88518982430000000,1,2],[88518982430000000,1,3],[88518982430000000,1,4],[88518982430000000,1,5],[88518982430000000,1,6]]⟩
def wire : List Int := (([8,2,-17355356369316,30,0,0,0,2273858483301,0,0,1,1,0,2265006585058,0,1,0,8851898243,2,1,1,2265006585058,0,1,0,8851898243,3,2,1,5204431543845,0,2,2,-5878849917574,1,-5878849917574,5,2,1,2256154686815,0,1,1,17703796486,7,3,1,5214898360754] ++ ([0,2,5,-8876231021817,3,-31400450727,9,2,1,585564556999,0,1,1,3358884056118,11,3,1,3524989515786,0,2,9,-8818274876361,3,5038326084177,13,3,1,576712658756,0,2,9,26555694729,5,5038326084177,15,4,1,3535456332695,0,3,13,-11834974695756,11,-41867267636,7,6717768112236,23,4] ++ [1,5109002077871,0,1,7,423585131532,31,5,1,3429560049812,0,2,23,8397210140295,15,529481414415,39,4,1,1803042107428,0,1,7,13647425013304,47,5,1,123600079369,0,2,39,8397210140295,15,17059281266630,55,5,1,1697145824545,0,2,39,529481414415,23,17059281266630,63,6,1,17703796486])) ++ (([0,3,55,10076652168354,47,635377697298,31,20471137519956,67,3,1,5475824139973,0,1,3,-814177788384,71,4,1,5486290956882,0,2,67,-41867267636,7,-1085570384512,75,4,1,3796382111914,0,2,67,6717768112236,11,-1085570384512,79,5,1,3806848928823,0,3,75,-52334084545,71,8397210140295,15,-1356962980640] ++ [87,5,1,5380394673999,0,2,71,529481414415,23,-1356962980640,95,6,1,3700952645940,0,3,87,10076652168354,79,635377697298,31,-1628355576768,103,5,1,2074434703556,0,2,71,17059281266630,39,-1356962980640,111,6,1,394992675497,0,3,103,10076652168354,79,20471137519956,47,-1628355576768,119,6,1,1968538420673]) ++ ([0,3,103,635377697298,87,20471137519956,55,-1628355576768,127,7,1,289096392614,0,4,119,11756094196413,111,741273980181,95,23882993773282,63,-1899748172896,215,6,1,5091298281385,0,1,87,1734578355684,223,7,1,3411856253326,0,2,215,11756094196413,95,2023674748298,247,7,1,1679442028059,0,2,215,23882993773282] ++ [119,2023674748298,255,8,1,0,0,3,247,13435536224472,223,27294850026608,127,2312771140912])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,215,223,247,255],30,255,-17355356369316,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2273858483301,0,9666998885278,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend [⟨1,2265006585058,0,9658146987035,[(0, 8851898243)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,215,223,247,255]⟩] [⟨2,2265006585058,0,17182785450612,[(0, 8851898243)],[2,3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,5204431543845,0,23061635368186,[(2, -5878849917574),(1, -5878849917574)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,2256154686815,0,11311033320365,[(1, 17703796486)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,5214898360754,0,23093035818913,[(5, -8876231021817),(3, -31400450727)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,585564556999,0,6299262930917,[(1, 3358884056118)],[9,11,13,15,31,47,63,75,79,95,111,127,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3524989515786,0,18065814664308,[(9, -8818274876361),(3, 5038326084177)],[11,15,31,47,63,75,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,576712658756,0,6272707236188,[(9, 26555694729),(5, 5038326084177)],[13,15,31,47,63,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3535456332695,0,18107681931944,[(13, -11834974695756),(11, -41867267636),(7, 6717768112236)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,5109002077871,0,27548956403000,[(7, 423585131532)],[23,31,55,63,87,95,119,127,215,223,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,3429560049812,0,20884160487972,[(23, 8397210140295),(15, 529481414415)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,1803042107428,0,9445610805609,[(7, 13647425013304)],[39,47,55,63,103,111,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,123600079369,0,1048400665314,[(39, 8397210140295),(15, 17059281266630)],[47,63,111,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,1697145824545,0,10489675136370,[(39, 529481414415),(23, 17059281266630)],[55,63,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,17703796486,0,413022968016,[(55, 10076652168354),(47, 635377697298),(31, 20471137519956)],[63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,5475824139973,0,30148111288441,[(3, -814177788384)],[67,71,75,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,5486290956882,0,30189978556077,[(67, -41867267636),(7, -1085570384512)],[71,79,87,95,103,111,119,127,215,223,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨18,3796382111914,0,23472848556504,[(67, 6717768112236),(11, -1085570384512)],[75,79,95,111,127,223,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3806848928823,0,23525182641049,[(75, -52334084545),(71, 8397210140295),(15, -1356962980640)],[79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,5380394673999,0,34540002857281,[(71, 529481414415),(23, -1356962980640)],[87,95,119,127,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,3700952645940,0,26195764914194,[(87, 10076652168354),(79, 635377697298),(31, -1628355576768)],[95,127,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,2074434703556,0,13130697289447,[(71, 17059281266630),(39, -1356962980640)],[103,111,119,127,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,394992675497,0,3054045121093,[(103, 10076652168354),(79, 20471137519956),(47, -1628355576768)],[111,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1968538420673,0,14068865337325,[(103, 635377697298),(87, 20471137519956),(55, -1628355576768)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨25,289096392614,0,2312771140912,[(119, 11756094196413),(111, 741273980181),(95, 23882993773282),(63, -1899748172896)],[127,255]⟩] (List.replicate 87 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,5091298281385,0,37318529997754,[(87, 1734578355684)],[215,223,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,3411856253326,0,27294850026608,[(215, 11756094196413),(95, 2023674748298)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨28,1679442028059,0,13435536224472,[(215, 23882993773282),(119, 2023674748298)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨29,0,0,0,[(247, 13435536224472),(223, 27294850026608),(127, 2312771140912)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127,215,223,247]⟩
def initial : Sparse.Cells := [(29, 199, 1368009076921007),(28, 30, -110621793399831),(27, 45, -693033617178933),(26, 8, -183132692422951),(25, 124, 253546528095163),(24, 22, -163073895625692),(23, 37, -27551529837041),(22, 8, -74688800362032),(21, 37, -678825644014312),(20, 8, -197009319268423),(19, 18, -352141845611530),(18, 5, -97080191183382),(17, 5, -124138051418022),(16, 2, -48079064354062),(15, 28, 6458567214079),(14, 6, -50457764272661),(13, 11, -31902665225071),(12, 3, -31776266335240),(11, 11, -203812583688107),(10, 3, -71447785980556),(9, 8, -161792279443756),(8, 2, -26251539310636),(7, 3, -59179951900256),(6, 1, -13987620414955),(5, 3, -72718541375152),(4, 1, -17328800674587),(3, 2, -46450708777294),(2, 1, -17346504471073),(1, 1, -17346504471073),(0, 1, -17355356369316)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,2,[]⟩,⟨7,0,[]⟩,⟨9,9,[]⟩,⟨11,3,[]⟩,⟨13,5,[]⟩,⟨15,4,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,4,[]⟩,⟨47,4,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨67,0,[]⟩,⟨71,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R05616

namespace NOTTKernel.R05616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05616

namespace NOTTKernel.R05616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05616

namespace NOTTKernel.R05616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05616

namespace NOTTKernel.R05616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05616

namespace NOTTKernel.R05616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R05616

namespace NOTTKernel.R05616
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,3,87],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05616
