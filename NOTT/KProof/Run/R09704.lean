import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,7,5,15,39],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006091985912,[],[[849342182753400000,0,4,5],[39575206103000000,4,3,4],[2933548960270000,7,4,5],[386365158650000000,1,6],[7803576960220000000,1,7],[7614982390000000,1,0],[7614982390000000,1,1],[7614982390000000,1,2],[7614982390000000,1,3],[7614982390000000,1,4],[7614982390000000,1,5]]⟩
def wire : List Int := (([8,7,-10231970309755,25,0,0,0,823563201319,0,0,1,1,0,822801703080,0,1,0,761498239,2,1,0,822801703080,0,1,0,761498239,3,2,1,850850954884,0,2,2,-56098503608,1,-56098503608,5,2,1,894953564249,0,1,1,-144303722338,7,3,1,951813566096] ++ ([0,2,5,-170580005541,3,-302887833636,11,3,1,425526645573,0,1,3,1275972927933,15,4,1,526489256785,0,2,11,-403850444848,7,1701297237244,23,4,1,951725123410,0,1,7,353770744,31,5,1,526400814099,0,2,23,2126621546555,15,442213430,37,3,1,1187546962037,0,1] ++ [5,7615641634170,39,4,1,1244406963884,0,2,37,-227440007388,7,7323048236382,47,5,1,819082654573,0,2,39,2126621546555,15,7030454838594,55,5,1,1244318521198,0,2,39,442213430,23,-1462966988940,63,6,1,818994211887,0,3,55,2551945855866,47,530656116,31,-1755560386728,79,5,1,487852740920])) ++ ([0,1,15,193182579325,95,6,1,487764298234,0,2,79,530656116,31,231819095190,111,6,1,780446138708,0,2,79,6737861440806,47,231819095190,127,7,1,780357696022,0,3,111,619098802,95,-2048153784516,63,270455611055,167,5,1,464049267862,0,1,39,3901788480110,175,6,1,38724958551] ++ ([0,2,167,2551945855866,47,4682146176132,183,6,1,463960825176,0,2,167,530656116,55,4682146176132,191,7,1,38636515865,0,3,183,2977270165177,175,619098802,63,5462503872154,239,7,1,88442686,0,2,175,270455611055,111,5462503872154,255,8,1,0,0,3,239,707541488,191,309092126920] ++ [127,6242861568176])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,37,39,47,55,63,79,95,111,127,167,175,183,191,239,255],25,255,-10231970309755,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,823563201319,0,4833263303492,[],[0,1,2,3,5,7,11,15,23,31,37,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] [⟨1,822801703080,0,4832501805253,[(0, 761498239)],[1,3,5,7,11,15,23,31,37,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩]) (HAppend.hAppend [⟨2,822801703080,0,4832501805253,[(0, 761498239)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend [⟨3,850850954884,0,4888600308861,[(2, -56098503608),(1, -56098503608)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,894953564249,0,5547195057479,[(1, -144303722338)],[5,7,15,23,31,37,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,951813566096,0,5717775063020,[(5, -170580005541),(3, -302887833636)],[7,15,23,31,39,47,55,63,79,95,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,425526645573,0,3612627380928,[(3, 1275972927933)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,526489256785,0,4016477825776,[(11, -403850444848),(7, 1701297237244)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,951725123410,0,6142657158901,[(7, 353770744)],[23,31,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,526400814099,0,4016035612346,[(23, 2126621546555),(15, 442213430)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,1187546962037,0,6497457481131,[(5, 7615641634170)],[37,39,47,55,63,111,127,167,175,183,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,1244406963884,0,6724897488519,[(37, -227440007388),(7, 7323048236382)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,819082654573,0,4953309328675,[(39, 2126621546555),(15, 7030454838594)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,1244318521198,0,7968508468229,[(39, 442213430),(23, -1462966988940)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,818994211887,0,5771595999074,[(55, 2551945855866),(47, 530656116),(31, -1755560386728)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,487852740920,0,4195238439776,[(15, 193182579325)],[79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨16,487764298234,0,4194707783660,[(79, 530656116),(31, 231819095190)],[95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨17,780446138708,0,5463211413642,[(79, 6737861440806),(47, 231819095190)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,780357696022,0,6242861568176,[(111, 619098802),(95, -2048153784516),(63, 270455611055)],[127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 39 (default : Site)) (HAppend.hAppend [⟨19,464049267862,0,2823109008409,[(39, 3901788480110)],[167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨20,38724958551,0,271163152543,[(167, 2551945855866),(47, 4682146176132)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,463960825176,0,3286362292097,[(167, 530656116),(55, 4682146176132)],[183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨22,38636515865,0,309092126920,[(183, 2977270165177),(175, 619098802),(63, 5462503872154)],[191,255]⟩] (List.replicate 47 (default : Site)))) (HAppend.hAppend [⟨23,88442686,0,707541488,[(175, 270455611055),(111, 5462503872154)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,0,0,0,[(239, 707541488),(191, 309092126920),(127, 6242861568176)],[255]⟩]))))))).toArray,[3,5,7,11,15,23,31,37,39,47,55,63,79,95,111,127,167,175,183,191,239]⟩
def initial : Sparse.Cells := [(24, 126, 204424640839086),(23, 27, 97411513326402),(22, 48, 60942870630388),(21, 11, -13217551929637),(20, 13, 40670754449339),(19, 4, 2862504885599),(18, 51, -287171208807016),(17, 14, -23250218276808),(16, 13, -113426148457665),(15, 5, -44487047892636),(14, 24, -130368444922383),(13, 7, -48857202672624),(12, 9, -14538849444912),(11, 4, -12744649034841),(10, 1, -2759870899684),(9, 8, -70796306607129),(8, 3, -31725421524683),(7, 5, -45452960789261),(6, 2, -18022668774382),(5, 3, -31726482836915),(4, 1, -10375512533854),(3, 2, -20574614630248),(2, 1, -10231208811516),(1, 1, -10231208811516),(0, 1, -10231970309755)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,99,[]⟩]
def batchB001 : List Choice := [⟨5,66,[]⟩]
def batchB002 : List Choice := [⟨7,34,[]⟩,⟨11,34,[]⟩,⟨15,13,[]⟩]
def batchB005 : List Choice := [⟨23,13,[5]⟩,⟨31,8,[1]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,4,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB005))⟩
end NOTTKernel.R09704

namespace NOTTKernel.R09704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09704

namespace NOTTKernel.R09704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09704

namespace NOTTKernel.R09704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09704

namespace NOTTKernel.R09704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 20, 1960194560797182104208093451332178819726820600642434583017884243110906087008722358687515957091031692179872993225074430474701022591644531495865026231223333265725296743398385334448464625169084287896170997105224862464720911056404386826332999122083626343323778157339836141732343677102999416643133425740431365383443137674321971427406265682889076722468822911428932810988733089582199977204986043590464069483162182674869718265792760106198385838107255211549185215507855349342687202587244034314650742228215861396063133727614002332941868949788597459628182102628144017323951151565183786256072462416824634542321085914230244659362451497377799892163668915992604286450957852137366954302150831682953495691288)] 8 14361824396348470430021635)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(4503599627370496, 6, 21145092025621393109193435335111025315570420701236584420298124906427143749621553050727852603635121533314401714488638244625388371235977822800194141076029525599346780857104939594923588682986300678279860514840)] 2 194639),(Sparse.frame 127 [(4503599627370496, 20, 1960194560797182104208093451332178819726820600642434583017884243110906087008722358687515957091031692179872993225074430474701022591644531495865026231223333265725296743398385334448464625169084287896170997105224862464720911056404386826332999122083626343323778157339836141732343677102999416643133425740431365383443137674321971427406265682889076722468822911428932810988733089582199977204986043590464069483162182674869718265792760106198385838107255211549185215507855349342687202587244034314650742228215861396063133727614002332941868949788597459628182102628144017323951151565183786256072462416824634542321085914230244659362451497377799892163668915992604286450957852137366954302150831682953495691288)] 1 95)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 99 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 3 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09704

namespace NOTTKernel.R09704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09704

namespace NOTTKernel.R09704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09704

namespace NOTTKernel.R09704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09704

namespace NOTTKernel.R09704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09704

namespace NOTTKernel.R09704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB005))
end NOTTKernel.R09704

namespace NOTTKernel.R09704
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,7,5,15,39],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09704
