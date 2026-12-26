import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,5,19],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004007482465,[],[[185640825302800000,0,1,2],[316136609327300000,0,2,3],[430238082063000000,0,3,4],[32149743984100000,0,4,5],[1331917648900000,4,3,4],[17251410836950000000,25,6,20,157],[5724974950000000,1,0],[5724974950000000,1,1],[5724974950000000,1,2],[5724974950000000,1,3],[5724974950000000,1,4],[5724974950000000,1,5],[5724974950000000,1,6]]⟩
def wire : List Int := (([7,4,-5942191264561,27,0,0,0,349035699202,0,0,1,1,1,349432837756,0,1,0,-397138554,2,1,1,349432837756,0,1,0,-397138554,3,2,1,349829976310,0,2,2,-794277108,1,-794277108,5,2,1,348860340261,0,1,1,1857553248018,7,3,1,349257478815] ++ ([0,2,5,-1191415662,3,1717492485,9,2,1,334571527724,0,1,1,3191088713337,11,3,1,334968666278,0,2,9,-1191415662,3,3205950023369,13,3,1,333999030229,0,2,9,1858125745513,5,44583930096,15,4,1,334396168783,0,3,13,-1588554216,11,2289989980,7,59445240128,18,2] ++ [1,361209880702,0,1,2,4278826734738,19,3,1,361607019256,0,2,18,-1191415662,3,4267049691792,23,4,1,361034521761,0,2,19,2289989980,7,4255272648846,27,4,1,346745709224,0,2,19,3220811333401,11,-47108171784,31,5,1,346173211729,0,3,27,2862487475,23,74306550160,15,-58885214730])) ++ ([37,3,1,348287842766,0,1,5,323214932326,39,4,1,348684981320,0,2,37,-1588554216,7,323787429821,45,4,1,333426532734,0,2,37,59445240128,13,323787429821,47,5,1,333823671288,0,3,45,-1985692770,39,74306550160,15,324359927316,55,5,1,360462024266,0,2,39,4243495605900] ++ ([23,2862487475,63,6,1,345600714234,0,3,55,89167860192,47,-70662257676,31,3434984970,83,4,1,16006305022,0,1,19,1382402856936,87,5,1,15433807527,0,2,83,2862487475,23,1728003571170,91,5,1,1144994990,0,2,83,3235672643433,27,1728003571170,95,6,1,572497495,0,3] ++ [91,3434984970,87,89167860192,31,2073604285404,119,6,1,14861310032,0,2,87,3434984970,55,2073604285404,127,7,1,0,0,3,119,104029170224,95,4007482465,63,2419204999638])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,83,87,91,95,119,127],27,127,-5942191264561,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,349035699202,0,2078697870090,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,83,87,91,95,119,127]⟩] (HAppend.hAppend [⟨1,349432837756,0,2079095008644,[(0, -397138554)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,83,87,91,95,119,127]⟩] [⟨2,349432837756,0,2079095008644,[(0, -397138554)],[2,3,7,11,15,18,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩])) (HAppend.hAppend [⟨3,349829976310,0,2079889285752,[(2, -794277108),(1, -794277108)],[3,7,11,15,19,23,27,31,39,47,55,63,83,87,91,95,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,348860340261,0,2061721929019,[(1, 1857553248018)],[5,7,13,15,23,31,37,39,45,47,55,63,87,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,349257478815,0,2078171793267,[(5, -1191415662),(3, 1717492485)],[7,15,23,31,39,47,55,63,87,95,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,334571527724,0,1687146451159,[(1, 3191088713337)],[9,11,13,15,27,31,45,47,63,91,95,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,334968666278,0,1688337866821,[(9, -1191415662),(3, 3205950023369)],[11,15,27,31,47,63,91,95,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,333999030229,0,2017137998923,[(9, 1858125745513),(5, 44583930096)],[13,15,31,45,47,63,95,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,334396168783,0,2018726553139,[(13, -1588554216),(11, 2289989980),(7, 59445240128)],[15,31,47,63,95,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,361209880702,0,1477249271406,[(2, 4278826734738)],[18,19,23,27,31,55,63,83,87,91,95,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨11,361607019256,0,1478440687068,[(18, -1191415662),(3, 4267049691792)],[19,23,27,31,55,63,83,87,91,95,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,361034521761,0,1821178913827,[(19, 2289989980),(7, 4255272648846)],[23,31,55,63,87,95,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,346745709224,0,1735446038605,[(19, 3220811333401),(11, -47108171784)],[27,31,63,91,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,346173211729,0,2077611767869,[(27, 2862487475),(23, 74306550160),(15, -58885214730)],[31,63,95,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨15,348287842766,0,2406002289320,[(5, 323214932326)],[37,39,45,47,55,63,119,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨16,348684981320,0,2422849292122,[(37, -1588554216),(7, 323787429821)],[39,47,55,63,119,127]⟩] (List.replicate 5 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,333426532734,0,2346557049192,[(37, 59445240128),(13, 323787429821)],[45,47,63,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨18,333823671288,0,2348542741962,[(45, -1985692770),(39, 74306550160),(15, 324359927316)],[47,63,127]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨19,360462024266,0,2177633455628,[(39, 4243495605900),(23, 2862487475)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,345600714234,0,2419204999638,[(55, 89167860192),(47, -70662257676),(31, 3434984970)],[63,127]⟩] (HAppend.hAppend (List.replicate 19 (default : Site)) [⟨21,16006305022,0,96037830132,[(19, 1382402856936)],[83,87,91,95,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,15433807527,0,93175342657,[(83, 2862487475),(23, 1728003571170)],[87,95,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,1144994990,0,7442467435,[(83, 3235672643433),(27, 1728003571170)],[91,95,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,572497495,0,4007482465,[(91, 3434984970),(87, 89167860192),(31, 2073604285404)],[95,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨25,14861310032,0,104029170224,[(87, 3434984970),(55, 2073604285404)],[119,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨26,0,0,0,[(119, 104029170224),(95, 4007482465),(63, 2419204999638)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,37,39,45,47,55,63,83,87,91,95,119]⟩
def initial : Sparse.Cells := [(26, 102, 37456038959395),(25, 19, 12073733851497),(24, 38, 18182252964617),(23, 9, 15480562872028),(22, 9, 1291710308694),(21, 3, -870410490093),(20, 45, -103793011408355),(19, 10, -9984934175967),(18, 15, -52812990137925),(17, 3, -7988625292267),(16, 4, -18761603433759),(15, 1, -3761820222771),(14, 20, -40895531530643),(13, 6, -3724065995198),(12, 6, -8214488090658),(11, 3, -5017619060901),(10, 1, -1663761668377),(9, 8, -28948909952757),(8, 2, -4933825169266),(7, 3, -8227556419148),(6, 1, -2751499689778),(5, 3, -15969556946235),(4, 1, -4085035155097),(3, 2, -11886765360446),(2, 1, -5942588403115),(1, 1, -5942588403115),(0, 1, -5942191264561)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,45,[]⟩]
def batchB001 : List Choice := [⟨2,50,[]⟩,⟨3,20,[]⟩]
def batchB003 : List Choice := [⟨5,30,[15,21]⟩,⟨7,15,[6]⟩,⟨9,6,[]⟩,⟨11,3,[]⟩,⟨13,5,[]⟩,⟨15,6,[1]⟩,⟨18,0,[]⟩,⟨19,2,[]⟩,⟨23,0,[]⟩,⟨27,0,[]⟩,⟨31,0,[]⟩,⟨37,4,[]⟩,⟨39,2,[]⟩,⟨45,2,[]⟩,⟨47,1,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def batchB020 : List Choice := [⟨83,6,[1,2,3]⟩,⟨87,0,[]⟩,⟨91,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB020))⟩
end NOTTKernel.R00482

namespace NOTTKernel.R00482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00482

namespace NOTTKernel.R00482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00482

namespace NOTTKernel.R00482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00482

namespace NOTTKernel.R00482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00482

namespace NOTTKernel.R00482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00482

namespace NOTTKernel.R00482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00482

namespace NOTTKernel.R00482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB020 : batchB020.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00482

namespace NOTTKernel.R00482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB020))
end NOTTKernel.R00482

namespace NOTTKernel.R00482
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,5,19],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00482
