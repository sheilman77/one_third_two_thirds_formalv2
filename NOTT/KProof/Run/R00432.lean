import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,2,11],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004015763800,[],[[312660254164600000,0,2,3],[170243017980600000,0,3,4],[272998700720800000,0,4,5],[207989527476600000,0,5,6],[2418027791500000,4,5,6],[16845235932900000000,25,6,20,157],[5736805430000000,1,0],[5736805430000000,1,1],[5736805430000000,1,2],[5736805430000000,1,3],[5736805430000000,1,4],[5736805430000000,1,5],[5736805430000000,1,6]]⟩
def wire : List Int := ((([7,4,-5873328772005,33,0,0,0,340920482457,0,0,1,1,1,340346801914,0,1,0,573680543,2,1,1,342107126147,0,1,0,-1186643690,3,2,1,341533445604,0,2,2,1147361086,1,-2373287380,5,2,1,339773121371,0,1,1,1147361086,7,3,1,340959765061] ++ [0,2,5,-3559931070,3,1721041629,9,2,1,339773121371,0,1,1,3127749902732,11,3,1,342720089294,0,2,9,-8840903769,3,3123042610576,13,3,1,339199440828,0,2,9,1721041629,5,1721041629,15,4,1,342146408751,0,3,13,-11787871692,11,2294722172,7,-4746574760,18,2]) ++ ([1,341533445604,0,1,2,1703577540892,19,3,1,340959765061,0,2,18,1721041629,3,1704151221435,23,4,1,340386084518,0,2,19,2294722172,7,1704724901978,27,4,1,342146408751,0,2,19,3121855966886,11,2294722172,31,5,1,341572728208,0,3,27,2868402715,23,-5933218450,15,2868402715] ++ [34,2,1,315592843457,0,1,2,2783015572588,35,3,1,315019162914,0,2,34,1721041629,3,2809529855278,39,4,1,314445482371,0,2,35,2294722172,7,2836044137968,43,4,1,316205806604,0,2,35,3121855966886,11,2836044137968,47,5,1,315632126061,0,3,43,2868402715,39,-5933218450])) ++ (([15,2862558420658,50,3,1,315019162914,0,2,34,1704151221435,18,79542848070,51,4,1,314445482371,0,3,50,2294722172,35,1704724901978,19,106057130760,55,5,1,313871801828,0,3,51,2868402715,39,1705298582521,23,132571413450,59,5,1,315632126061,0,3,51,3120669323196,43,2868402715,27,132571413450] ++ [63,6,1,315058445518,0,4,59,3442083258,55,-7119862140,47,3442083258,31,159085696140,75,4,1,27661643776,0,1,11,3340129056838,79,5,1,27087963233,0,2,75,2868402715,15,3655187502356,91,5,1,27087963233,0,2,75,2868402715,27,3655187502356,95,6,1,26514282690,0,3]) ++ ([91,3442083258,79,3442083258,31,3970245947874,107,5,1,1147361086,0,2,75,2862558420658,43,1575292227590,111,6,1,573680543,0,3,107,3442083258,79,2889072703348,47,1890350673108,123,6,1,573680543,0,3,107,3442083258,91,159085696140,59,1890350673108,127,7,1,0,0,4,123,4015763801] ++ [111,4015763801,95,185599978830,63,2205409118626])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,75,79,91,95,107,111,123,127],33,127,-5873328772005,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,340920482457,0,2359017429047,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,75,79,91,95,107,111,123,127]⟩] (HAppend.hAppend [⟨1,340346801914,0,2358443748504,[(0, 573680543)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,75,79,91,95,107,111,123,127]⟩] [⟨2,342107126147,0,2365485045436,[(0, -1186643690)],[2,3,7,11,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,75,79,91,95,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,341533445604,0,2364337684350,[(2, 1147361086),(1, -2373287380)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,75,79,91,95,107,111,123,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,339773121371,0,2357296387418,[(1, 1147361086)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,340959765061,0,2362616642721,[(5, -3559931070),(3, 1721041629)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,339773121371,0,2020391668762,[(1, 3127749902732)],[9,11,13,15,27,31,43,47,59,63,75,79,91,95,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,342720089294,0,2029232572531,[(9, -8840903769),(3, 3123042610576)],[11,15,27,31,43,47,59,63,75,79,91,95,107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,339199440828,0,2355575345789,[(9, 1721041629),(5, 1721041629)],[13,15,31,47,63,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,342146408751,0,2367363217481,[(13, -11787871692),(11, 2294722172),(7, -4746574760)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,341533445604,0,2282995229443,[(2, 1703577540892)],[18,19,23,27,31,50,51,55,59,63,91,95,123,127]⟩] [⟨11,340959765061,0,2307214789961,[(18, 1721041629),(3, 1704151221435)],[19,23,27,31,51,55,59,63,91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,340386084518,0,2330860669936,[(19, 2294722172),(7, 1704724901978)],[23,31,55,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,342146408751,0,2026937850359,[(19, 3121855966886),(11, 2294722172)],[27,31,59,63,91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨14,341572728208,0,2364494814766,[(27, 2868402715),(23, -5933218450),(15, 2868402715)],[31,63,95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨15,315592843457,0,1892448982260,[(2, 2783015572588)],[34,35,39,43,47,50,51,55,59,63,107,111,123,127]⟩]) (HAppend.hAppend [⟨16,315019162914,0,1890727940631,[(34, 1721041629),(3, 2809529855278)],[35,39,43,47,51,55,59,63,107,111,123,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,314445482371,0,1888433218459,[(35, 2294722172),(7, 2836044137968)],[39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,316205806604,0,1582750074649,[(35, 3121855966886),(11, 2836044137968)],[43,47,59,63,107,111,123,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,315632126061,0,1894366436909,[(43, 2868402715),(39, -5933218450),(15, 2862558420658)],[47,63,111,127]⟩]) (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨20,315019162914,0,2203452381373,[(34, 1704151221435),(18, 79542848070)],[50,51,55,59,63,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,314445482371,0,2201157659201,[(50, 2294722172),(35, 1704724901978),(19, 106057130760)],[51,55,59,63,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨22,313871801828,0,2198289256486,[(51, 2868402715),(39, 1705298582521),(23, 132571413450)],[55,63,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨23,315632126061,0,1894366436909,[(51, 3120669323196),(43, 2868402715),(27, 132571413450)],[59,63,123,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨24,315058445518,0,2205409118626,[(59, 3442083258),(55, -7119862140),(47, 3442083258),(31, 159085696140)],[63,127]⟩] (List.replicate 11 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨25,27661643776,0,165969862656,[(11, 3340129056838)],[75,79,91,95,107,111,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,27087963233,0,189042062088,[(75, 2868402715),(15, 3655187502356)],[79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨27,27087963233,0,163101459941,[(75, 2868402715),(27, 3655187502356)],[91,95,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,26514282690,0,185599978830,[(91, 3442083258),(79, 3442083258),(31, 3970245947874)],[95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨29,1147361086,0,7457847059,[(75, 2862558420658),(43, 1575292227590)],[107,111,123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨30,573680543,0,4015763801,[(107, 3442083258),(79, 2889072703348),(47, 1890350673108)],[111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨31,573680543,0,4015763801,[(107, 3442083258),(91, 159085696140),(59, 1890350673108)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨32,0,0,0,[(123, 4015763801),(111, 4015763801),(95, 185599978830),(63, 2205409118626)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,34,35,39,43,47,50,51,55,59,63,75,79,91,95,107,111,123]⟩
def initial : Sparse.Cells := [(32, 198, 164727301090573),(31, 38, 64794763934576),(30, 40, 56748535113427),(29, 9, 20201785978621),(28, 40, 17360245138088),(27, 9, 12310644026618),(26, 11, -3506346360724),(25, 3, 1764129865716),(24, 80, -158346201315276),(23, 20, -6987429547405),(22, 20, -54053262174965),(21, 8, -21770434453975),(20, 2, -5478743648405),(19, 20, -29564696452780),(18, 6, 398227485391),(17, 6, -18324420955592),(16, 3, -9219215524373),(15, 1, -3091499843107),(14, 20, -70917813150446),(13, 6, -11393216061379),(12, 6, -25008573962944),(11, 3, -12509410823755),(10, 1, -4170937874803),(9, 8, -34520581453433),(8, 2, -8613170835848),(7, 3, -8256257304798),(6, 1, -2745005188730),(5, 3, -17620222011639),(4, 1, -5871607730376),(3, 2, -11748496433451),(2, 1, -5874515415695),(1, 1, -5872755091462),(0, 1, -5873328772005)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,88,[]⟩]
def batchB001 : List Choice := [⟨2,58,[]⟩,⟨3,31,[]⟩]
def hB003P00000_1 : List Nat := [1,2,27,28,29,30,31,33,44,45,46,47,63,64,65,66,67,68,73,74,85,86,87,88]
def hB003P00000_2 : List Nat := [97,98,99,100,101,105,114,115,116,117,119,124,125,126,127,135,136,137,138,139]
def batchB003 : List Choice := [⟨5,142,(HAppend.hAppend hB003P00000_1 hB003P00000_2)⟩]
def batchB004 : List Choice := [⟨7,33,[1,14,15,16,28,29,30]⟩,⟨9,6,[]⟩,⟨11,4,[]⟩,⟨13,9,[]⟩,⟨15,5,[]⟩,⟨18,18,[]⟩,⟨19,10,[]⟩,⟨23,3,[]⟩]
def batchB012 : List Choice := [⟨27,2,[]⟩,⟨31,1,[]⟩,⟨34,3,[]⟩,⟨35,2,[]⟩,⟨39,1,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨50,3,[]⟩,⟨51,2,[]⟩,⟨55,1,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,1,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB012)))⟩
end NOTTKernel.R00432

namespace NOTTKernel.R00432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00432

namespace NOTTKernel.R00432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00432

namespace NOTTKernel.R00432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00432

namespace NOTTKernel.R00432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00432

namespace NOTTKernel.R00432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00432

namespace NOTTKernel.R00432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB003P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 14, 6208871352372410609128648349677471077071402000762325173322850333469200622395508485159459724284797229055029127651784085259134167596919666952869127918209161368594883554432110906237668724981298130725514212392754628985114723512087008879195404599529355320925410041198597410782645295280717868541996139961456267396335571564147729738745926708050162789971172920195787844020365830712855683872351414768180040220348484686350110347416724999146712045754366773922018433042576007200)] 11 102587810978750893063212130377938949)]
theorem rootB003 : Sparse.beginGate view 5 = some sB003P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB003P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 12, 29012676444851238947729644077299753003603709040646841397316338734931398496633504176195755210064625892539033915421182407948209928913986612260647749271073963929156660714232131547890082973250921358296147097774413486967193114558371733771554806660043715808892218944938835566043298262367133769476972628967079140716297007227852099027719579741035060063502556964269176860765990507807994250719013142978383553924939808)] 1 79),(Sparse.frame 127 [(1125899906842624, 14, 6208871352372410609128648349677471077071402000762325173322850333469200622395508485159459724284797229055029127651784085259134167596919666952869127918209161368594883554432110906237668724981298130725514212392754628985114723512087008879195404599529355320925410041198597410782645295280717868541996139961456267396335571564147729738745926708050162789971172920195787844020365830712855683872351414768180040220348484686350110347416724999146712045754366773922018433042576007200)] 9 24458840126693461671641380877)]
theorem passB003P00000_1 : Sparse.Segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 :=
  FilterStep.segment view sB003P00000_0 0 hB003P00000_1 sB003P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB003P00000_2 : Sparse.Segment view sB003P00000_1 96 hB003P00000_2 [] 142 :=
  FilterStep.segment view sB003P00000_1 96 hB003P00000_2 [] 46 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00432

namespace NOTTKernel.R00432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB003 (Sparse.join passB003P00000_1 passB003P00000_2)
end NOTTKernel.R00432

namespace NOTTKernel.R00432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00432

namespace NOTTKernel.R00432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00432

namespace NOTTKernel.R00432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB004 passB012)))
end NOTTKernel.R00432

namespace NOTTKernel.R00432
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,2,11],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00432
