import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00211
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,1],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1218870361125962300750102,[],[[23018443806993971098933800000,4,1,2],[15094200696405363125117400000,4,3,4],[4094569383190095559968450000,7,4,5],[349159690867900000,24,5,1214711769170000,7714446721778647],[6930986593270501250170000000,1,0],[6930986593270501250170000000,1,1],[6930986593270501250170000000,1,2],[6930986593270501250170000000,1,3],[6930986593270501250170000000,1,4],[6930986593270501250170000000,1,5]]⟩
def wire : List Int := (([6,0,-19295639644564,26,0,0,1,3663786061512,0,0,1,1,1,4724312779275,0,1,0,-1060526717763,2,1,1,1625154592666,0,1,0,2038631468846,3,2,1,2685681310429,0,2,2,-2121053435526,1,4077262937692,5,2,1,6566087067665,0,1,1,-3683548576780,7,3,1,4527455598819] ++ ([0,2,5,6115894406538,3,-5525322865170,9,2,1,3385528650745,0,1,1,2677568257060,11,3,1,1346897181899,0,2,9,6115894406538,3,4016352385590,13,3,1,5227302939135,0,2,9,-5525322865170,5,4016352385590,15,4,1,3188671470289,0,3,13,8154525875384,11,-7367097153560,7,5355136514120,21,3] ++ [1,3503902773571,0,1,5,9186552882282,23,4,1,1465271304725,0,2,21,8154525875384,7,12248737176376,29,4,1,2165118645041,0,2,21,5355136514120,13,12248737176376,31,5,1,126487176195,0,3,29,10193157344230,23,6693920642650,15,15310921470470,33,2,1,4597825603080,0,1,1,252974352390,35,3])) ++ ([1,2559194134234,0,2,33,6115894406538,3,379461528585,37,3,1,6439599891470,0,2,33,-5525322865170,5,379461528585,39,4,1,4400968422624,0,3,37,8154525875384,35,-7367097153560,7,505948704780,41,3,1,3259041474550,0,2,33,4016352385590,9,379461528585,43,4,1,1220410005704,0,3,41,8154525875384] ++ ([35,5355136514120,11,505948704780,45,4,1,5100815762940,0,3,41,-7367097153560,37,5355136514120,13,505948704780,47,5,1,3062184294094,0,4,45,10193157344230,43,-9208871441950,39,6693920642650,15,632435880975,53,4,1,3377415597376,0,2,37,12248737176376,21,505948704780,55,5,1,1338784128530,0,3,53,10193157344230] ++ [39,15310921470470,23,632435880975,61,5,1,2038631468846,0,3,53,6693920642650,45,15310921470470,29,632435880975,63,6,1,0,0,4,61,12231788813076,55,8032704771180,47,18373105764564,31,758923057170])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,33,35,37,39,41,43,45,47,53,55,61,63],26,63,-19295639644564,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3663786061512,0,12636677792990,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,33,35,37,39,41,43,45,47,53,55,61,63]⟩] (HAppend.hAppend [⟨1,4724312779275,0,16796362697362,[(0, -1060526717763)],[1,3,5,7,9,11,13,15,21,23,29,31,33,35,37,39,41,43,45,47,53,55,61,63]⟩] [⟨2,1625154592666,0,10598046324144,[(0, 2038631468846)],[2,3,7,11,15,23,31,35,39,43,47,55,63]⟩])) (HAppend.hAppend [⟨3,2685681310429,0,12719099759670,[(2, -2121053435526),(1, 4077262937692)],[3,7,11,15,23,31,35,39,43,47,55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,6566087067665,0,24793922457486,[(1, -3683548576780)],[5,7,13,15,21,23,29,31,37,39,45,47,53,55,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4527455598819,0,19701580876196,[(5, 6115894406538),(3, -5525322865170)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3385528650745,0,14818641780618,[(1, 2677568257060)],[9,11,13,15,29,31,41,43,45,47,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,1346897181899,0,8702747374080,[(9, 6115894406538),(3, 4016352385590)],[11,15,31,43,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,5227302939135,0,23200817577776,[(9, -5525322865170),(5, 4016352385590)],[13,15,29,31,45,47,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,3188671470289,0,16069844527640,[(13, 8154525875384),(11, -7367097153560),(7, 5355136514120)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,3503902773571,0,15607369575204,[(5, 9186552882282)],[21,23,29,31,53,55,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,1465271304725,0,7452843699820,[(21, 8154525875384),(7, 12248737176376)],[23,31,55,63]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨12,2165118645041,0,10952080401400,[(21, 5355136514120),(13, 12248737176376)],[29,31,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,126487176195,0,758923057170,[(29, 10193157344230),(23, 6693920642650),(15, 15310921470470)],[31,63]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨14,4597825603080,0,20635265243272,[(1, 252974352390)],[33,35,37,39,41,43,45,47,53,55,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨15,2559194134234,0,14519370836734,[(33, 6115894406538),(3, 379461528585)],[35,39,43,47,55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,6439599891470,0,30474599291786,[(33, -5525322865170),(5, 379461528585)],[37,39,45,47,53,55,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,4400968422624,0,23343626241650,[(37, 8154525875384),(35, -7367097153560),(7, 505948704780)],[39,47,55,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨18,3259041474550,0,17318760197998,[(33, 4016352385590),(9, 379461528585)],[41,43,45,47,61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨19,1220410005704,0,9164234322614,[(41, 8154525875384),(35, 5355136514120),(11, 505948704780)],[43,47,63]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨20,5100815762940,0,27542710283546,[(41, -7367097153560),(37, 5355136514120),(13, 505948704780)],[45,47,61,63]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨21,3062184294094,0,18373105764564,[(45, 10193157344230),(43, -9208871441950),(39, 6693920642650),(15, 632435880975)],[47,63]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨22,3377415597376,0,18225862115410,[(37, 12248737176376),(21, 505948704780)],[53,55,61,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨23,1338784128530,0,8032704771180,[(53, 10193157344230),(39, 15310921470470),(23, 632435880975)],[55,63]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend [⟨24,2038631468846,0,12231788813076,[(53, 6693920642650),(45, 15310921470470),(29, 632435880975)],[61,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨25,0,0,0,[(61, 12231788813076),(55, 8032704771180),(47, 18373105764564),(31, 758923057170)],[63]⟩]))))))).toArray,[0,1,2,3,5,7,9,11,13,15,21,23,29,31,33,35,37,39,41,43,45,47,53,55,61]⟩
def initial : Sparse.Cells := [(25, 72, 168232237488498),(24, 12, -82435795485066),(23, 15, -85205708677770),(22, 3, -39138507284922),(21, 30, -474233641216068),(20, 6, -128914051879932),(19, 8, -87565972339097),(18, 2, -33385976201029),(17, 8, -167079932762097),(16, 2, -49288768285629),(15, 3, -48885339582108),(14, 1, -20103192009937),(13, 15, -19741673251680),(12, 3, -28227834713907),(11, 4, -34583855951101),(10, 1, -14853162056825),(9, 8, -136772508953722),(8, 2, -43227283523954),(7, 3, -39186963963428),(6, 1, -17678598105267),(5, 3, -64631431298788),(4, 1, -24039714939107),(3, 2, -35656965035879),(2, 1, -17257008175718),(1, 1, -20356166362327),(0, 1, -19295639644564)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,6,[]⟩,⟨1,4,[]⟩,⟨2,5,[]⟩,⟨3,4,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨9,2,[]⟩,⟨11,2,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨21,0,[]⟩,⟨23,4,[2,3]⟩,⟨29,0,[]⟩,⟨31,4,[1,2,3]⟩,⟨33,0,[]⟩,⟨35,2,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨41,0,[]⟩,⟨43,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨53,0,[]⟩,⟨55,0,[]⟩,⟨61,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R00211

namespace NOTTKernel.R00211
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00211

namespace NOTTKernel.R00211
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00211

namespace NOTTKernel.R00211
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00211

namespace NOTTKernel.R00211
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00211

namespace NOTTKernel.R00211
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R00211

namespace NOTTKernel.R00211
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,1],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00211
