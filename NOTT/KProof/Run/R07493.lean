import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07493
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,5,7,3,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002541957524,[],[[225038514322900000,0,1,2],[203511638049900000,0,3,4],[305824438821400000,0,4,5],[234747749109600000,0,5,6],[5191842364600000,4,5,6],[12842908665850000000,25,6,20,157],[3631367890000000,1,0],[3631367890000000,1,1],[3631367890000000,1,2],[3631367890000000,1,3],[3631367890000000,1,4],[3631367890000000,1,5],[3631367890000000,1,6]]⟩
def wire : List Int := (([7,1,-5243731737503,19,0,0,0,259400130838,0,0,1,1,1,259036994049,0,1,0,363136789,2,1,1,259036994049,0,1,0,363136789,3,2,1,262453518502,0,2,2,-6833048906,1,-6833048906,5,2,1,258673857260,0,1,1,2251111416807,7,3,1,262090381713] ++ [0,2,5,-10249573359,3,1089410367,13,3,1,258310720471,0,1,5,1089410367,15,4,1,265506906166,0,2,13,-28784742780,7,-13666097812,23,4,1,261727244924,0,1,7,2036568927655,31,5,1,265143769377,0,2,23,-17082622265,15,1815683945,35,3,1,206392296826,0,1]) ++ ([3,3226428053242,39,4,1,206029160037,0,2,35,1452547156,7,3282489274918,47,5,1,209445684490,0,2,39,-17082622265,15,3338550496594,55,5,1,205666023248,0,2,39,2036932064444,23,280306108380,63,6,1,209082547701,0,3,55,-20499146718,47,2178820734,31,336367330056,79,5,1,56424358465] ++ [0,1,15,3392890229601,95,6,1,56061221676,0,2,79,2178820734,31,3601972777302,111,6,1,363136789,0,2,79,3394611718270,47,1254495286206,127,7,1,0,0,3,111,2541957523,95,392428551732,63,1463577833907]))
def view : Image := ⟨[0,1,2,3,5,7,13,15,23,31,35,39,47,55,63,79,95,111,127],19,127,-5243731737503,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,259400130838,0,1782714248346,[],[0,1,2,3,5,7,13,15,23,31,35,39,47,55,63,79,95,111,127]⟩] [⟨1,259036994049,0,1782351111557,[(0, 363136789)],[1,3,5,7,13,15,23,31,35,39,47,55,63,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,259036994049,0,1782351111557,[(0, 363136789)],[2,3,7,15,23,31,35,39,47,55,63,79,95,111,127]⟩] [⟨3,262453518502,0,1789184160463,[(2, -6833048906),(1, -6833048906)],[3,7,15,23,31,35,39,47,55,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,258673857260,0,1774065515495,[(1, 2251111416807)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,262090381713,0,1788094750096,[(5, -10249573359),(3, 1089410367)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨6,258310720471,0,1772976105128,[(5, 1089410367)],[13,15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,265506906166,0,1801760847908,[(13, -28784742780),(7, -13666097812)],[15,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,261727244924,0,1723384795569,[(7, 2036568927655)],[23,31,55,63,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,265143769377,0,1799945163963,[(23, -17082622265),(15, 1815683945)],[31,63,95,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,206392296826,0,1241407168620,[(3, 3226428053242)],[35,39,47,55,63,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,206029160037,0,1239954621464,[(35, 1452547156),(7, 3282489274918)],[39,47,55,63,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,209445684490,0,1257037243729,[(39, -17082622265),(15, 3338550496594)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,205666023248,0,1443078687189,[(39, 2036932064444),(23, 280306108380)],[55,63,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,209082547701,0,1463577833907,[(55, -20499146718),(47, 2178820734),(31, 336367330056)],[63,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,56424358465,0,394607372466,[(15, 3392890229601)],[79,95,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,56061221676,0,392428551732,[(79, 2178820734),(31, 3601972777302)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨17,363136789,0,2541957523,[(79, 3394611718270),(47, 1254495286206)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,0,0,[(111, 2541957523),(95, 392428551732),(63, 1463577833907)],[127]⟩]))))))).toArray,[1,2,3,5,7,13,15,23,31,35,39,47,55,63,79,95,111]⟩
def initial : Sparse.Cells := [(18, 48, 11758670039122),(17, 13, 10887984641871),(16, 11, -1764288032424),(15, 4, -2990121127124),(14, 24, -36840654100944),(13, 8, -4063351314909),(12, 9, -10990798679939),(11, 5, -7697905509462),(10, 2, -4047547192756),(9, 7, -23996691629350),(8, 3, -7391024452807),(7, 4, -16561682045528),(6, 1, -2991167773540),(5, 3, -13500731235772),(4, 1, -2992257183907),(3, 2, -10500403299240),(2, 1, -5243368600714),(1, 1, -5243368600714),(0, 1, -5243731737503)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,86,[]⟩]
def hB001P00000_1 : List Nat := [1,63,67]
def hB001P00000_2 : List Nat := [100,119,124,125]
def batchB001 : List Choice := [⟨2,126,(HAppend.hAppend hB001P00000_1 hB001P00000_2)⟩]
def batchB002 : List Choice := [⟨3,41,[34,38]⟩,⟨5,23,[]⟩,⟨7,13,[]⟩,⟨13,13,[8]⟩]
def batchB006 : List Choice := [⟨15,9,[4]⟩,⟨23,2,[]⟩,⟨31,4,[]⟩,⟨35,2,[]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨79,3,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 batchB006))⟩
end NOTTKernel.R07493

namespace NOTTKernel.R07493
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07493

namespace NOTTKernel.R07493
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07493

namespace NOTTKernel.R07493
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07493

namespace NOTTKernel.R07493
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07493

namespace NOTTKernel.R07493
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 15, 27052664520930212082880012124903007146723735269619348254408962253916330775877876004714960939646095765756520397041043093039444097439986807329307399821315992327082486310813665631837433919591572899510910236621782039447227742213448273708877458475579022364896313289018916841340338129129873701776997289058953854817815713423099842047470075815799766111705120459662733087643725511660618847704482091411660521513781890871794888761457685390640040598723828995773799011008237692136725134177465956998148114)] 9 24455211872918349522566912002)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 14, 15914693413441439537777386026993290767112314490992392176790711176504978780539848105643082364932744657275550224510623729841910768516240869058164559443260976598858262071642578479033463728217498321970422904000562301082722124198644650433904718431520434733038648781299876224868493226268009977506429910611848897025651040682335348298659380171412148765803364270983355631764232510983565347655615850278329465658360437132680366409901004898133794688222105138673748230731063885842)] 4 678768482335),(Sparse.frame 127 [(562949953421312, 15, 27052664520930212082880012124903007146723735269619348254408962253916330775877876004714960939646095765756520397041043093039444097439986807329307399821315992327082486310813665631837433919591572899510910236621782039447227742213448273708877458475579022364896313289018916841340338129129873701776997289058953854817815713423099842047470075815799766111705120459662733087643725511660618847704482091411660521513781890871794888761457685390640040598723828995773799011008237692136725134177465956998148114)] 7 5830576866368853932039)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 hB001P00000_1 sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 hB001P00000_2 [] 126 :=
  FilterStep.segment view sB001P00000_1 96 hB001P00000_2 [] 30 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07493

namespace NOTTKernel.R07493
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R07493

namespace NOTTKernel.R07493
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07493

namespace NOTTKernel.R07493
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07493

namespace NOTTKernel.R07493
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 passB006))
end NOTTKernel.R07493

namespace NOTTKernel.R07493
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,5,7,3,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07493
