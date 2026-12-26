import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,7,5,103],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10031890661191,[],[[58272448353500000,4,4,5],[39406698188080000,7,5,6],[21226466950320000000,1,7],[1822009456425000000000,5,6,7],[1535935878848000,13,3,5,6],[39863326490000000,1,0],[39863326490000000,1,1],[39863326490000000,1,2],[39863326490000000,1,3],[39863326490000000,1,4],[39863326490000000,1,5],[39863326490000000,1,6]]⟩
def wire : List Int := (([8,2,-16382146474464,33,0,0,0,2150551023573,0,0,1,1,0,2146564690924,0,1,0,3986332649,2,1,1,2188987033326,0,1,0,-38436009753,3,2,1,2185000700677,0,2,2,7972665298,1,-76872019506,5,2,1,4944041298165,0,1,1,-5594953214482,7,3,1,5024899650320] ++ ([0,2,5,-242575056465,3,-8519696848929,9,2,1,606642479427,0,1,1,3079844422994,11,3,1,645078489180,0,2,9,-115308029259,3,4619766634491,13,3,1,3404119086668,0,2,9,-8392429821723,5,4619766634491,15,4,1,3484977438823,0,3,13,-323433408620,11,-11359595798572,7,6159688845988,18,2] ++ [1,1559853874741,0,1,2,1258266317170,19,3,1,1555867542092,0,2,18,11958997947,3,1887399475755,23,4,1,4395766491735,0,2,19,-11359595798572,7,2516532634340,27,4,1,15945330595,0,2,19,6159688845988,11,2516532634340,31,5,1,2855844280238,0,3,27,-14199494748215,23,7699611057485,15,3145665792925])) ++ (([39,4,1,2177028035380,0,1,7,11391486459760,47,5,1,637105823883,0,2,39,7699611057485,15,14239358074700,55,5,1,1547894876795,0,2,39,3145665792925,23,14239358074700,63,6,1,7972665298,0,3,55,9239533268982,47,3774798951510,31,17087229689640,69,3,1,5236705871474,0,1,5,-877993719927] ++ [71,4,1,5317564223629,0,2,69,-323433408620,7,-1170658293236,77,4,1,3696783659977,0,2,69,6159688845988,13,-1170658293236,79,5,1,3777642012132,0,3,77,-404291760775,71,7699611057485,15,-1463322866545,87,5,1,4688431065044,0,2,71,3145665792925,23,-1463322866545,95,6,1,3148508853547,0,3]) ++ ([87,9239533268982,79,3774798951510,31,-1755987439854,103,5,1,2469692608689,0,2,71,14239358074700,39,-1463322866545,111,6,1,929770397192,0,3,103,9239533268982,79,17087229689640,47,-1755987439854,119,6,1,1840559450104,0,3,103,3774798951510,87,17087229689640,55,-1755987439854,127,7,1,300637238607,0,4,119,10779455480479] ++ [111,4403932110095,95,19935101304580,63,-2048652013163,231,6,1,2169055370082,0,1,103,1803823431642,239,7,1,629133158585,0,2,231,10779455480479,111,2104460670249,247,7,1,1539922211497,0,2,231,4403932110095,119,2104460670249,255,8,1,0,0,3,247,12319377691976,239,5033065268680,127,2405097908856])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,231,239,247,255],33,255,-16382146474464,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2150551023573,0,8729236197842,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,231,239,247,255]⟩] (HAppend.hAppend [⟨1,2146564690924,0,8725249865193,[(0, 3986332649)],[1,3,5,7,9,11,13,15,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,231,239,247,255]⟩] [⟨2,2188987033326,0,10388452771247,[(0, -38436009753)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2185000700677,0,10380480105949,[(2, 7972665298),(1, -76872019506)],[3,7,11,15,19,23,27,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,4944041298165,0,22666936147774,[(1, -5594953214482)],[5,7,13,15,23,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,5024899650320,0,23222342364448,[(5, -242575056465),(3, -8519696848929)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,231,239,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨6,606642479427,0,5645405442199,[(1, 3079844422994)],[9,11,13,15,27,31,47,63,77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,645078489180,0,5760713471458,[(9, -115308029259),(3, 4619766634491)],[11,15,27,31,47,63,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3404119086668,0,18047169513283,[(9, -8392429821723),(5, 4619766634491)],[13,15,31,47,63,77,79,95,111,127,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,3484977438823,0,18370602921903,[(13, -323433408620),(11, -11359595798572),(7, 6159688845988)],[15,31,47,63,79,95,111,127,239,255]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,1559853874741,0,9415828681053,[(2, 1258266317170)],[18,19,23,27,31,55,63,87,95,119,127,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨11,1555867542092,0,9403869683106,[(18, 11958997947),(3, 1887399475755)],[19,23,27,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨12,4395766491735,0,23835337239375,[(19, -11359595798572),(7, 2516532634340)],[23,31,55,63,87,95,119,127,247,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,15945330595,0,3244180837118,[(19, 6159688845988),(11, 2516532634340)],[27,31,63,95,127,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨14,2855844280238,0,17443675585333,[(27, -14199494748215),(23, 7699611057485),(15, 3145665792925)],[31,63,95,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,2177028035380,0,11830855904688,[(7, 11391486459760)],[39,47,55,63,103,111,119,127,231,239,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,637105823883,0,4131244847203,[(39, 7699611057485),(15, 14239358074700)],[47,63,111,127,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,1547894876795,0,9595979164675,[(39, 3145665792925),(23, 14239358074700)],[55,63,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,7972665298,0,356445895693,[(55, 9239533268982),(47, 3774798951510),(31, 17087229689640)],[63,127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨19,5236705871474,0,29651656793804,[(5, -877993719927)],[69,71,77,79,87,95,103,111,119,127,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨20,5317564223629,0,30287921362633,[(69, -323433408620),(7, -1170658293236)],[71,79,87,95,103,111,119,127,231,239,247,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨21,3696783659977,0,23491967947816,[(69, 6159688845988),(13, -1170658293236)],[77,79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,3777642012132,0,23896259708591,[(77, -404291760775),(71, 7699611057485),(15, -1463322866545)],[79,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨23,4688431065044,0,30271783078975,[(71, 3145665792925),(23, -1463322866545)],[87,95,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,3148508853547,0,22340199213436,[(87, 9239533268982),(79, 3774798951510),(31, -1755987439854)],[95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,2469692608689,0,16048563287933,[(71, 14239358074700),(39, -1463322866545)],[103,111,119,127,231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,929770397192,0,6809030018951,[(103, 9239533268982),(79, 17087229689640),(47, -1755987439854)],[111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,1840559450104,0,13184553389335,[(103, 3774798951510),(87, 17087229689640),(55, -1755987439854)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨28,300637238607,0,2405097908856,[(119, 10779455480479),(111, 4403932110095),(95, 19935101304580),(63, -2048652013163)],[127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 103 (default : Site)) [⟨29,2169055370082,0,15812520749159,[(103, 1803823431642)],[231,239,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨30,629133158585,0,5033065268680,[(231, 10779455480479),(111, 2104460670249)],[239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨31,1539922211497,0,12319377691976,[(231, 4403932110095),(119, 2104460670249)],[247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨32,0,0,0,[(247, 12319377691976),(239, 5033065268680),(127, 2405097908856)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,18,19,23,27,31,39,47,55,63,69,71,77,79,87,95,103,111,119,127,231,239,247]⟩
def initial : Sparse.Cells := [(32, 217, 661076489827225),(31, 33, -212589672049096),(30, 40, -78032530479330),(29, 7, -71563276446333),(28, 144, -2497481102021),(27, 26, -226569897799902),(26, 33, -151372644514567),(25, 7, -84190040467827),(24, 45, -803906770391823),(23, 10, -237901627264368),(22, 15, -303462217006755),(21, 3, -58076827079058),(20, 4, -98809239455412),(19, 1, -22851107076224),(18, 40, -61377248700898),(17, 9, -85970232665991),(16, 11, -65389703429065),(15, 3, -37948264711580),(14, 20, -376440494286090),(13, 6, -55256268216184),(12, 6, -142895113781386),(11, 3, -44243200197830),(10, 1, -15162316167047),(9, 8, -164455136487540),(8, 2, -39044092262350),(7, 3, -37041732459338),(6, 1, -13298315718821),(5, 3, -72122724090860),(4, 1, -21973113356297),(3, 2, -32867641980240),(2, 1, -16420582484217),(1, 1, -16378160141815),(0, 1, -16382146474464)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,23,[]⟩,⟨3,12,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,20,[]⟩,⟨11,10,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨18,8,[]⟩,⟨19,4,[]⟩,⟨23,0,[]⟩,⟨27,3,[]⟩]
def batchB012 : List Choice := [⟨31,2,[]⟩,⟨39,4,[]⟩,⟨47,4,[]⟩,⟨55,2,[]⟩,⟨63,1,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨231,0,[]⟩,⟨239,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB012)⟩
end NOTTKernel.R01995

namespace NOTTKernel.R01995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01995

namespace NOTTKernel.R01995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01995

namespace NOTTKernel.R01995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01995

namespace NOTTKernel.R01995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01995

namespace NOTTKernel.R01995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB012 : batchB012.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01995

namespace NOTTKernel.R01995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB012)
end NOTTKernel.R01995

namespace NOTTKernel.R01995
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,7,5,103],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01995
