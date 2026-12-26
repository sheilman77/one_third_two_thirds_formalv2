import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,3,7,13],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001335504422,[],[[345627453369800000,0,1,2],[287618723170600000,0,3,4],[244918174940500000,0,4,5],[100436475432200000,0,5,6],[1080381058680000000,1,5],[1063351976930000000,1,6],[1907863460000000,1,0],[1907863460000000,1,1],[1907863460000000,1,2],[1907863460000000,1,3],[1907863460000000,1,4]]⟩
def wire : List Int := (([7,7,-4953872823656,20,0,0,0,215327235291,0,0,1,1,0,215136448945,0,1,0,190786346,2,1,0,215136448945,0,1,0,190786346,3,2,1,214945662599,0,2,2,381572692,1,381572692,5,2,1,214945662599,0,1,1,3456656106390,7,3,1,214754876253] ++ [0,2,5,572359038,3,572359038,13,3,1,214754876253,0,1,5,572359038,15,4,1,214564089907,0,2,13,763145384,7,763145384,19,3,1,214754876253,0,1,3,2876759590744,23,4,1,214564089907,0,2,19,763145384,7,2876950377090,31,5,1,214373303561,0,2]) ++ ([23,953931730,15,953931730,39,4,1,106716770385,0,1,7,2881334172877,47,5,1,106525984039,0,2,39,953931730,15,2989372278745,55,5,1,106525984039,0,2,39,2877141163436,23,540190529340,63,6,1,106335197693,0,3,55,1144718076,47,1144718076,31,648228635208,77,4,1,108419678560] ++ [0,1,13,1429705545094,79,5,1,108228892214,0,2,77,953931730,15,1536040742787,95,6,1,108038105868,0,2,79,1144718076,31,1642375940480,111,6,1,190786346,0,2,79,3097410384613,47,638011186158,127,7,1,0,0,3,111,1335504422,95,756266741076,63,744346383851]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,19,23,31,39,47,55,63,77,79,95,111,127],20,127,-4953872823656,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,215327235291,0,1395436814249,[],[0,1,2,3,5,7,13,15,19,23,31,39,47,55,63,77,79,95,111,127]⟩] [⟨1,215136448945,0,1395246027903,[(0, 190786346)],[1,3,5,7,13,15,19,23,31,39,47,55,63,77,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,215136448945,0,1395246027903,[(0, 190786346)],[2,3,7,15,19,23,31,39,47,55,63,79,95,111,127]⟩] [⟨3,214945662599,0,1394864455211,[(2, 381572692),(1, 381572692)],[3,7,15,19,23,31,39,47,55,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,214945662599,0,1394864455211,[(1, 3456656106390)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,214754876253,0,1394292096173,[(5, 572359038),(3, 572359038)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,214754876253,0,1394292096173,[(5, 572359038)],[13,15,31,47,63,77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,214564089907,0,1393528950789,[(13, 763145384),(7, 763145384)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,214754876253,0,1286444776651,[(3, 2876759590744)],[19,23,31,55,63,95,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨9,214564089907,0,1285681631267,[(19, 763145384),(7, 2876950377090)],[23,31,55,63,95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,214373303561,0,1392575019059,[(23, 953931730),(15, 953931730)],[31,63,95,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,106716770385,0,640300622310,[(7, 2881334172877)],[39,47,55,63,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,106525984039,0,639346690580,[(39, 953931730),(15, 2989372278745)],[47,63,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,106525984039,0,745491101927,[(39, 2877141163436),(23, 540190529340)],[55,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,106335197693,0,744346383851,[(55, 1144718076),(47, 1144718076),(31, 648228635208)],[63,127]⟩] (List.replicate 13 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,108419678560,0,758365390882,[(13, 1429705545094)],[77,79,95,111,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨16,108228892214,0,757411459152,[(77, 953931730),(15, 1536040742787)],[79,95,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,108038105868,0,756266741076,[(79, 1144718076),(31, 1642375940480)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,190786346,0,1335504422,[(79, 3097410384613),(47, 638011186158)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,0,0,0,[(111, 1335504422),(95, 756266741076),(63, 744346383851)],[127]⟩]))))))).toArray,[3,5,7,13,15,19,23,31,39,47,55,63,77,79,95,111]⟩
def initial : Sparse.Cells := [(19, 50, 10073097130286),(18, 12, 9443321201244),(17, 14, -11839174339168),(16, 5, -6816941897298),(15, 1, -66748026788),(14, 24, -15999123372342),(13, 8, 1651854763845),(12, 7, -3692867127629),(11, 3, -2757907264411),(10, 9, -19809339496570),(9, 5, -6922614108752),(8, 2, -4153081747748),(7, 4, -12895310773388),(6, 1, -1496453571882),(5, 3, -11401909783042),(4, 1, -1497025930920),(3, 2, -9906600929236),(2, 1, -4953682037310),(1, 1, -4953682037310),(0, 1, -4953872823656)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,36,40,41,45,60,65,71,82,86,87,91,93,96]
def hB000P00000_2 : List Nat := [116,117,122,130,135,139,141,145,147,151,152,156,158]
def batchB000 : List Choice := [⟨3,160,(HAppend.hAppend hB000P00000_1 hB000P00000_2)⟩]
def batchB001 : List Choice := [⟨5,20,[]⟩,⟨7,21,[18]⟩,⟨13,12,[8]⟩,⟨15,14,[6]⟩,⟨19,3,[]⟩,⟨23,2,[]⟩,⟨31,2,[]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨77,3,[]⟩,⟨79,3,[2]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R09805

namespace NOTTKernel.R09805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09805

namespace NOTTKernel.R09805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09805

namespace NOTTKernel.R09805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09805

namespace NOTTKernel.R09805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 14, 590447490509974072802797756304650030593752647541322035751241114800052303036765342215117083788457775453447809704328296421447979751793667209057667657660148503539202866487400041713388613720719969814374251721123308369617870595810431821633644511012943030684114108069735961064875159786428724012517166953652835236740598444082908200035884928964611456880195664842170110228736853789132617385364637887455323959916143271632854552988748894763114459075189320769555)] 10 60237859931934782440458890000387)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(562949953421312, 12, 380344595387828549762830146430071251771319757307777719718176045677986194642893909975088871546438923323928909107628252759696500351515962662283408211680974232641005420977954546602202706434616761879111932162611996783722185673607202440088156136418722223690367198697049491501910967754896943291721436239427360794799603191560348670005513117515490587864079826205151875080421211553640682980444040626195)] 8 14361824973090835199457287),(Sparse.frame 127 [(281474976710656, 14, 590447490509974072802797756304650030593752647541322035751241114800052303036765342215117083788457775453447809704328296421447979751793667209057667657660148503539202866487400041713388613720719969814374251721123308369617870595810431821633644511012943030684114108069735961064875159786428724012517166953652835236740598444082908200035884928964611456880195664842170110228736853789132617385364637887455323959916143271632854552988748894763114459075189320769555)] 8 14361824973090835199465487)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 [] 160 :=
  Sparse.segment view sB000P00000_1 96 hB000P00000_2 [] 64 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R09805

namespace NOTTKernel.R09805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R09805

namespace NOTTKernel.R09805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09805

namespace NOTTKernel.R09805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R09805

namespace NOTTKernel.R09805
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,3,7,13],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09805
