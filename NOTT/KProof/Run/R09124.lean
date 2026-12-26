import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09124
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,63,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030661147907,[],[[48697774873020000,7,5,6],[2638518196070000000,1,7],[26389095948400000000,1,8],[2234274686674000000000,5,6,8],[34067942120000000,1,0],[34067942120000000,1,1],[34067942120000000,1,2],[34067942120000000,1,3],[34067942120000000,1,4],[34067942120000000,1,5],[34067942120000000,1,6]]⟩
def wire : List Int := (([9,7,-28314212993035,25,0,0,0,2926608973930,0,0,1,1,0,2923202179718,0,1,0,3406794212,2,1,0,2923202179718,0,1,0,3406794212,3,2,1,2919795385506,0,2,2,6813588424,1,6813588424,5,2,1,6364453266649,0,1,1,-6882502173862,7,3,1,6361046472437] ++ [0,2,5,10220382636,3,-10323753260793,11,3,1,2916388591294,0,1,3,10220382636,15,4,1,6357639678225,0,2,11,-13765004347724,7,13627176848,21,3,1,6361046472437,0,1,5,10220382636,23,4,1,6357639678225,0,2,21,13627176848,7,13627176848,31,5,1,6354232884013,0,2]) ++ ([23,17033971060,15,17033971060,47,5,1,274072202243,0,1,15,30417837379910,63,6,1,270665408031,0,2,47,20440765272,31,36501404855892,69,3,1,6762274586391,0,1,5,-1193463959226,71,4,1,6758867792179,0,2,69,13627176848,7,-1591285278968,79,5,1,6755460997967,0,2,71,17033971060] ++ ([15,-1989106598710,85,4,1,6758867792179,0,2,69,13627176848,21,-1591285278968,87,5,1,6755460997967,0,3,85,17033971060,71,17033971060,23,-1989106598710,95,6,1,6752054203755,0,3,87,20440765272,79,20440765272,31,-2386927918452,111,6,1,671893521985,0,2,79,36501404855892,47,-2386927918452,127,7] ++ [1,668486727773,0,3,111,23847559484,95,42584972331874,63,-2784749238194,191,7,1,6813588424,0,1,63,1846962737249,255,8,1,404634908166,0,2,191,-3182570557936,127,2110814556856,383,8,1,263851819607,0,1,127,3237079265328,511,9,1,0,0,2,383,2374666376463,255,3641714173494])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,383,511],25,511,-28314212993035,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2926608973930,0,18999820915537,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,383,511]⟩] [⟨1,2923202179718,0,18996414121325,[(0, 3406794212)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,383,511]⟩]) (HAppend.hAppend [⟨2,2923202179718,0,18996414121325,[(0, 3406794212)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,191,255,383,511]⟩] (HAppend.hAppend [⟨3,2919795385506,0,18989600532901,[(2, 6813588424),(1, 6813588424)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,191,255,383,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,6364453266649,0,32768232057473,[(1, -6882502173862)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,6361046472437,0,32758011674837,[(5, 10220382636),(3, -10323753260793)],[7,15,23,31,47,63,71,79,87,95,111,127,191,255,383,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,2916388591294,0,18979380150265,[(3, 10220382636)],[11,15,31,47,63,79,95,111,127,191,255,383,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6357639678225,0,32744384497989,[(11, -13765004347724),(7, 13627176848)],[15,31,47,63,79,95,111,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,6361046472437,0,38838172356607,[(5, 10220382636)],[21,23,31,63,85,87,95,127,191,255,383,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6357639678225,0,38824545179759,[(21, 13627176848),(7, 13627176848)],[23,31,63,87,95,127,191,255,383,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨10,6354232884013,0,38807511208699,[(23, 17033971060),(15, 17033971060)],[31,63,95,127,191,255,383,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,274072202243,0,2326547118079,[(15, 30417837379910)],[47,63,111,127,191,255,383,511]⟩])) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,270665408031,0,2306106352807,[(47, 20440765272),(31, 36501404855892)],[63,127,191,255,383,511]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,6762274586391,0,42167659205075,[(5, -1193463959226)],[69,71,79,85,87,95,111,127,255,383,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨14,6758867792179,0,42154032028227,[(69, 13627176848),(7, -1591285278968)],[71,79,87,95,111,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,6755460997967,0,42136998057167,[(71, 17033971060),(15, -1989106598710)],[79,95,111,127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,6758867792179,0,48234192709997,[(69, 13627176848),(21, -1591285278968)],[85,87,95,127,255,383,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨17,6755460997967,0,48217158738937,[(85, 17033971060),(71, 17033971060),(23, -1989106598710)],[87,95,127,255,383,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨18,6752054203755,0,48196717973665,[(87, 20440765272),(79, 20440765272),(31, -2386927918452)],[95,127,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨19,671893521985,0,5635593201275,[(79, 36501404855892),(47, -2386927918452)],[111,127,255,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨20,668486727773,0,5611745641791,[(111, 23847559484),(95, 42584972331874),(63, -2784749238194)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨21,6813588424,0,459143615558,[(63, 1846962737249)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨22,404634908166,0,3641714173494,[(191, -3182570557936),(127, 2110814556856)],[255,511]⟩] (List.replicate 127 (default : Site)))) (HAppend.hAppend [⟨23,263851819607,0,2374666376463,[(127, 3237079265328)],[383,511]⟩] (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨24,0,0,0,[(383, 2374666376463),(255, 3641714173494)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,191,255,383]⟩
def initial : Sparse.Cells := [(24, 126, 406952931099136),(23, 56, 80280638294508),(22, 70, -61229016421880),(21, 14, -33882843230852),(20, 56, -100995800563860),(19, 14, -87826289529118),(18, 28, -1107155791272936),(17, 10, -382154480732050),(16, 2, -73147518424080),(15, 9, -359978229186573),(14, 4, -153585580724400),(13, 1, -36386772331911),(12, 14, -59740321552338),(11, 5, -44426064453313),(10, 9, -343929104628413),(9, 4, -147567159015090),(8, 1, -35183087990049),(7, 5, -196515251352863),(6, 2, -56587544455526),(5, 3, -112438579732433),(4, 1, -35193308372685),(3, 2, -56607985220798),(2, 1, -28310806198823),(1, 1, -28310806198823),(0, 1, -28314212993035)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,12,[]⟩,⟨5,8,[]⟩,⟨7,10,[]⟩,⟨11,15,[]⟩,⟨15,9,[]⟩,⟨21,0,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨47,31,[1]⟩]
def batchB009 : List Choice := [⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,1,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R09124

namespace NOTTKernel.R09124
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09124

namespace NOTTKernel.R09124
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09124

namespace NOTTKernel.R09124
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09124

namespace NOTTKernel.R09124
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09124

namespace NOTTKernel.R09124
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09124

namespace NOTTKernel.R09124
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R09124

namespace NOTTKernel.R09124
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,63,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09124
