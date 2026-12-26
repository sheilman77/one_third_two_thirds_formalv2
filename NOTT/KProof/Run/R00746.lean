import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,2,43],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10035470657391,[],[[26634138429100000,4,1,2],[389003368756500000,4,4,5],[1119754358308000,12,3,5],[236193528491850000000,25,6,20,157],[50672367700000000,1,0],[50672367700000000,1,1],[50672367700000000,1,2],[50672367700000000,1,3],[50672367700000000,1,4],[50672367700000000,1,5],[50672367700000000,1,6]]⟩
def wire : List Int := (([7,4,-34128075644075,24,0,0,0,4778730880000,0,0,1,1,1,4793053296007,0,1,0,-14322416007,2,1,1,4771127058618,0,1,0,7603821382,3,2,1,4785449474625,0,2,2,-28644832014,1,15207642764,5,2,1,5318132243207,0,1,1,-1050157894400,7,3,1,5310528421825] ++ [0,2,5,22811464146,3,-1575236841600,9,2,1,3668231700929,0,1,1,2249643190156,11,3,1,3660627879547,0,2,9,22811464146,3,3374464785234,13,3,1,4193310648129,0,2,9,-1575236841600,5,3374464785234,15,4,1,4185706826747,0,3,13,30415285528,11,-2100315788800,7,4499286380312,21,3]) ++ ([1,1139836866418,0,1,5,12534886130367,23,4,1,1132233045036,0,2,21,30415285528,7,16713181507156,29,4,1,15015271340,0,2,21,4499286380312,13,16713181507156,31,5,1,7411449958,0,3,29,38019106910,23,5624107975390,15,20891476883945,34,2,1,9492653415267,0,1,2,-9443052713298,35,3] ++ ([1,9506975831274,0,2,34,-42967248021,3,-14164579069947,39,4,1,10032054778474,0,2,35,-2100315788800,7,-18886105426596,43,4,1,8382154236196,0,2,35,4499286380312,11,-18886105426596,47,5,1,8907233183396,0,3,43,-2625394736000,39,5624107975390,15,-23607631783245,55,5,1,5853759401685,0,2,39,20891476883945] ++ [23,-23607631783245,63,6,1,4728937806607,0,3,55,6748929570468,47,25069772260734,31,-28329158139894,107,5,1,3653216429589,0,1,43,23644689033035,111,6,1,4178295376789,0,2,107,-3150473683200,47,28373626839642,127,7,1,0,0,2,111,29248067637523,63,33102564646249])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,34,35,39,43,47,55,63,107,111,127],24,127,-34128075644075,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4778730880000,0,20781117813537,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,34,35,39,43,47,55,63,107,111,127]⟩] [⟨1,4793053296007,0,20795440229544,[(0, -14322416007)],[1,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,107,111,127]⟩]) (HAppend.hAppend [⟨2,4771127058618,0,25506814315287,[(0, 7603821382)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,107,111,127]⟩] (HAppend.hAppend [⟨3,4785449474625,0,25535459147301,[(2, -28644832014),(1, 15207642764)],[3,7,11,15,23,31,35,39,43,47,55,63,107,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,5318132243207,0,21845598123944,[(1, -1050157894400)],[5,7,13,15,21,23,29,31,39,47,55,63,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,5310528421825,0,27110695988901,[(5, 22811464146),(3, -1575236841600)],[7,15,23,31,39,47,55,63,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,3668231700929,0,19949370278821,[(1, 2249643190156)],[9,11,13,15,29,31,43,47,63,107,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3660627879547,0,23564567601500,[(9, 22811464146),(3, 3374464785234)],[11,15,31,43,47,63,107,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,4193310648129,0,21524607120421,[(9, -1575236841600),(5, 3374464785234)],[13,15,29,31,47,63,111,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,4185706826747,0,25664883390300,[(13, 30415285528),(11, -2100315788800),(7, 4499286380312)],[15,31,47,63,111,127]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,1139836866418,0,9310711993577,[(5, 12534886130367)],[21,23,29,31,55,63,127]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,1132233045036,0,10397514481745,[(21, 30415285528),(7, 16713181507156)],[23,31,55,63,127]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,15015271340,0,4811425613265,[(21, 4499286380312),(13, 16713181507156)],[29,31,63,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,7411449958,0,4773406506355,[(29, 38019106910),(23, 5624107975390),(15, 20891476883945)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨14,9492653415267,0,54198602119649,[(2, -9443052713298)],[34,35,39,43,47,55,63,107,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨15,9506975831274,0,54241569367670,[(34, -42967248021),(3, -14164579069947)],[35,39,43,47,55,63,107,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,10032054778474,0,60742971100662,[(35, -2100315788800),(7, -18886105426596)],[39,47,55,63,111,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,8382154236196,0,49742282987358,[(35, 4499286380312),(11, -18886105426596)],[43,47,63,107,111,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,8907233183396,0,57621694477165,[(43, -2625394736000),(39, 5624107975390),(15, -23607631783245)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,5853759401685,0,39851494216717,[(39, 20891476883945),(23, -23607631783245)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨20,4728937806607,0,33102564646249,[(55, 6748929570468),(47, 25069772260734),(31, -28329158139894)],[63,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 43 (default : Site)) (HAppend.hAppend [⟨21,3653216429589,0,26097593954323,[(43, 23644689033035)],[107,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨22,4178295376789,0,29248067637523,[(107, -3150473683200),(47, 28373626839642)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,0,0,0,[(111, 29248067637523),(63, 33102564646249)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,21,23,29,31,34,35,39,43,47,55,63,107,111]⟩
def initial : Sparse.Cells := [(23, 71, 221507877485638),(22, 26, -601760348597770),(21, 6, -134901600843910),(20, 45, -1426796941573395),(19, 10, -357933646979670),(18, 20, -1015428442447500),(17, 6, -276769735042120),(16, 6, -309767745887680),(15, 3, -140211956995931),(14, 1, -43563524535991),(13, 15, -197382220967175),(12, 3, -50018103310265),(11, 4, -79084235262680),(10, 1, -22657669824115),(9, 8, -258022186688080),(8, 2, -65286082880774),(7, 3, -93397320907337),(6, 1, -31892754869926),(5, 3, -106596525245561),(4, 1, -35192555954482),(3, 2, -68276307072025),(2, 1, -34120471822693),(1, 1, -34142398060082),(0, 1, -34128075644075)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,76,[]⟩,⟨2,9,[]⟩,⟨3,8,[]⟩]
def batchB003 : List Choice := [⟨5,44,[]⟩,⟨7,6,[]⟩,⟨9,22,[]⟩,⟨11,3,[]⟩,⟨13,12,[]⟩,⟨15,2,[]⟩]
def batchB009 : List Choice := [⟨21,20,[]⟩,⟨23,4,[]⟩,⟨29,4,[]⟩,⟨31,1,[]⟩,⟨34,0,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB009))⟩
end NOTTKernel.R00746

namespace NOTTKernel.R00746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00746

namespace NOTTKernel.R00746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00746

namespace NOTTKernel.R00746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00746

namespace NOTTKernel.R00746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00746

namespace NOTTKernel.R00746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00746

namespace NOTTKernel.R00746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00746

namespace NOTTKernel.R00746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB009))
end NOTTKernel.R00746

namespace NOTTKernel.R00746
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,2,43],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00746
