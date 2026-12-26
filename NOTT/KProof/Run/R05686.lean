import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,9,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10034706741449,[],[[71448900937900000,4,5,6],[1182905714804000000000,5,3,6],[2313296487418000000000,5,6,7],[3128862746912000,12,4,6],[2660446041488000000,27,8688],[43383426810000000,1,0],[43383426810000000,1,1],[43383426810000000,1,2],[43383426810000000,1,3],[43383426810000000,1,4],[43383426810000000,1,5],[43383426810000000,1,6],[43383426810000000,1,7]]⟩
def wire : List Int := (([8,6,-18769825843185,25,0,0,0,2695152782934,-15962676248928,0,1,1,0,3873720155057,-15962676248928,1,0,-1178567372123,2,1,1,2690814440253,0,1,0,4338342681,3,2,1,3869381812376,0,2,2,-2357134744246,1,8676685362,5,2,1,3869381812376,-15962676248928,1,1,8676685362,7,3,1,3917058269578] ++ ([0,2,5,-143029371606,3,-143029371606,9,2,1,3868881670069,-15962676248928,1,1,9676969976,11,3,1,3864543327388,0,2,9,13015028043,3,14515454964,13,3,1,3864543327388,-15962676248928,2,9,13015028043,5,14515454964,15,4,1,3912219784590,0,3,13,-190705828808,11,-190705828808,7,19353939952,23,4] ++ [1,783857179985,0,1,7,12532804358372,31,5,1,779018694997,0,2,23,24192424940,15,15666005447965,39,4,1,3146216117636,0,1,7,3083368607768,47,5,1,3141377632648,0,2,39,24192424940,15,3854210759710,55,5,1,13015028043,0,2,39,15666005447965,23,3854210759710,63,6,1,8176543055])) ++ ([0,3,55,29030909928,47,18799206537558,31,4625052911652,73,3,1,4212193023765,-15962676248928,1,9,-1029934061088,75,4,1,4207854681084,0,2,73,17353370724,11,-1373245414784,77,4,1,4207854681084,-15962676248928,2,73,17353370724,13,-1373245414784,79,5,1,4255531138286,0,3,77,-238382286010,75,-238382286010,15,-1716556768480] ++ ([95,6,1,1122330048693,0,2,79,18799206537558,31,-2059868122176,111,6,1,3484688986344,0,2,79,4625052911652,47,-2059868122176,127,7,1,351487896751,0,3,111,21932407627151,95,5395895063594,63,-2403179475872,223,7,1,770842151942,0,1,95,2460415277257,255,8,1,0,0,2,223,6166737215536] ++ [127,2811903174008])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,223,255],25,255,-18769825843185,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2695152782934,-15962676248928,14328943952975,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,223,255]⟩] [⟨1,3873720155057,-15962676248928,16690417039902,[(0, -1178567372123)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,2690814440253,0,14324605610294,[(0, 4338342681)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,3869381812376,0,16681740354540,[(2, -2357134744246),(1, 8676685362)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3869381812376,-15962676248928,16681740354540,[(1, 8676685362)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3917058269578,0,16824769726146,[(5, -143029371606),(3, -143029371606)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3868881670069,-15962676248928,20522091256988,[(1, 9676969976)],[9,11,13,15,31,47,63,73,75,77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3864543327388,0,20509076228945,[(9, 13015028043),(3, 14515454964)],[11,15,31,47,63,75,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,3864543327388,-15962676248928,20509076228945,[(9, 13015028043),(5, 14515454964)],[13,15,31,47,63,77,79,95,111,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,3912219784590,0,20699782057753,[(13, -190705828808),(11, -190705828808),(7, 19353939952)],[15,31,47,63,79,95,111,127,223,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,783857179985,0,4291965367774,[(7, 12532804358372)],[23,31,55,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,779018694997,0,5033776609788,[(23, 24192424940),(15, 15666005447965)],[31,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,3146216117636,0,16103760056029,[(7, 3083368607768)],[39,47,55,63,111,127,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3141377632648,0,19207930235694,[(39, 24192424940),(15, 3854210759710)],[47,63,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,13015028043,0,437754608064,[(39, 15666005447965),(23, 3854210759710)],[55,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,8176543055,0,408723698136,[(55, 29030909928),(47, 18799206537558),(31, 4625052911652)],[63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨16,4212193023765,-15962676248928,26785975859874,[(9, -1029934061088)],[73,75,77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨17,4207854681084,0,26768622489150,[(73, 17353370724),(11, -1373245414784)],[75,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,4207854681084,-15962676248928,26768622489150,[(73, 17353370724),(13, -1373245414784)],[77,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨19,4255531138286,0,27007004775160,[(77, -238382286010),(75, -238382286010),(15, -1716556768480)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,1122330048693,0,8207798237602,[(79, 18799206537558),(31, -2059868122176)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,3484688986344,0,24744310801159,[(79, 4625052911652),(47, -2059868122176)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨22,351487896751,0,2811903174008,[(111, 21932407627151),(95, 5395895063594),(63, -2403179475872)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨23,770842151942,0,6166737215536,[(95, 2460415277257)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨24,0,0,0,[(223, 6166737215536),(127, 2811903174008)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,73,75,77,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(24, 106, 360391683924177),(23, 26, -66384670263182),(22, 80, 41488932662783),(21, 26, -465810436618306),(20, 26, -130355467471864),(19, 15, -328116384587522),(18, 3, -111436718804319),(17, 4, -86030042262105),(16, 1, -36931326555348),(15, 28, -5592007882001),(14, 6, -17453119317475),(13, 11, -184411296361628),(12, 3, -52181037596156),(11, 11, -61568631603776),(10, 3, -23832730344344),(9, 8, -163136522117972),(8, 2, -71776254790127),(7, 3, -60959009082057),(6, 1, -35901392494260),(5, 3, -61431143419460),(4, 1, -35902392778874),(3, 2, -41062338774696),(2, 1, -18765487500504),(1, 1, -35911069464236),(0, 1, -34732502092113)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,12,[]⟩,⟨3,11,[]⟩,⟨5,28,[]⟩,⟨7,10,[]⟩,⟨9,6,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,17,[]⟩,⟨31,0,[]⟩]
def batchB010 : List Choice := [⟨39,4,[]⟩,⟨47,0,[]⟩,⟨55,9,[]⟩,⟨63,0,[]⟩,⟨73,2,[]⟩,⟨75,0,[]⟩,⟨77,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB010)⟩
end NOTTKernel.R05686

namespace NOTTKernel.R05686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05686

namespace NOTTKernel.R05686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05686

namespace NOTTKernel.R05686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05686

namespace NOTTKernel.R05686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05686

namespace NOTTKernel.R05686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05686

namespace NOTTKernel.R05686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB010)
end NOTTKernel.R05686

namespace NOTTKernel.R05686
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,9,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05686
