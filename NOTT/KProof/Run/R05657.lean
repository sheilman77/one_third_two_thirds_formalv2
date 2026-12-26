import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,7,47],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10006353320224,[],[[332535896681800000,0,6,7],[74989140013600000,4,3,4],[29623748165230000,7,4,5],[512053637060000000000,5,5,7],[2450321179463000000,27,8688],[7941650280000000,1,0],[7941650280000000,1,1],[7941650280000000,1,2],[7941650280000000,1,3],[7941650280000000,1,4],[7941650280000000,1,5],[7941650280000000,1,6],[7941650280000000,1,7]]⟩
def wire : List Int := (([8,6,-21156745225284,28,0,0,0,2456674499685,-14701927076778,0,1,1,0,2510472428587,-14701927076778,1,0,-53797928902,2,1,1,2455880334657,0,1,0,794165028,3,2,1,2509678263559,0,2,2,-107595857804,1,1588330056,5,2,1,2509678263559,-14701927076778,1,1,1588330056,7,3,1,3811828090168] ++ ([0,2,5,-3906449479827,3,-3906449479827,9,2,1,1705194769494,-14701927076778,1,1,1610555318186,11,3,1,1704400604466,0,2,9,2382495084,3,2415832977279,13,3,1,1704400604466,-14701927076778,2,9,2382495084,5,2415832977279,15,4,1,3006550431075,0,3,13,-5208599306436,11,-5208599306436,7,3221110636372,23,4] ++ [1,807660154177,0,1,7,12016671743964,31,5,1,2382495084,0,2,23,4026388295465,15,15020839679955,39,4,1,5749301467543,0,1,7,-7749893509500,47,5,1,4944023808450,0,2,39,4026388295465,15,-9687366886875,55,5,1,2745133531552,0,2,39,15020839679955,23,-9687366886875,63,6,1,1939855872459])) ++ ([0,3,55,4831665954558,47,18025007615946,31,-11624840264250,71,4,1,3811033925140,0,1,7,3176660112,79,5,1,3005756266047,0,2,71,4026388295465,15,3970825140,87,5,1,806865989149,0,2,71,15020839679955,23,3970825140,95,6,1,1588330056,0,3,87,4831665954558,79,18025007615946,31,4764990168] ++ ([103,5,1,5748507302515,0,2,71,-9687366886875,39,3970825140,111,6,1,4943229643422,0,3,103,4831665954558,79,-11624840264250,47,4764990168,119,6,1,2744339366524,0,3,103,18025007615946,87,-11624840264250,55,4764990168,127,7,1,1939061707431,0,4,119,5636943613651,111,21029175551937,95,-13562313641625,63,5559155196] ++ [175,6,1,3004962101019,0,1,47,14959729211404,191,7,1,794165028,0,2,175,21029175551937,63,16898790918835,239,7,1,3004167935991,0,2,175,5559155196,111,13573431952017,255,8,1,0,0,3,239,24033343487928,191,6353320224,127,15512493659448])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255],28,255,-21156745225284,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2456674499685,-14701927076778,13326325265878,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (HAppend.hAppend [⟨1,2510472428587,-14701927076778,13380123194780,[(0, -53797928902)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] [⟨2,2455880334657,0,13983959709789,[(0, 794165028)],[2,3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩])) (HAppend.hAppend [⟨3,2509678263559,0,14091555567593,[(2, -107595857804),(1, 1588330056)],[3,7,11,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2509678263559,-14701927076778,14091555567593,[(1, 1588330056)],[5,7,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3811828090168,0,17998005047420,[(5, -3906449479827),(3, -3906449479827)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,1705194769494,-14701927076778,11769567876594,[(1, 1610555318186)],[9,11,13,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1704400604466,0,11767185381510,[(9, 2382495084),(3, 2415832977279)],[11,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,1704400604466,-14701927076778,11767185381510,[(9, 2382495084),(5, 2415832977279)],[13,15,31,47,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3006550431075,0,16975784687946,[(13, -5208599306436),(11, -5208599306436),(7, 3221110636372)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,807660154177,0,5981333303456,[(7, 12016671743964)],[23,31,55,63,87,95,119,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,2382495084,0,1954945007991,[(23, 4026388295465),(15, 15020839679955)],[31,63,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,5749301467543,0,35370558449157,[(7, -7749893509500)],[39,47,55,63,103,111,119,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,4944023808450,0,33543060430590,[(39, 4026388295465),(15, -9687366886875)],[47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,2745133531552,0,20349718769202,[(39, 15020839679955),(23, -9687366886875)],[55,63,119,127,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨15,1939855872459,0,15518052814644,[(55, 4831665954558),(47, 18025007615946),(31, -11624840264250)],[63,127,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨16,3811033925140,0,21802685652336,[(7, 3176660112)],[71,79,87,95,103,111,119,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,3005756266047,0,19975187633769,[(71, 4026388295465),(15, 3970825140)],[79,95,111,127,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,806865989149,0,6781845972381,[(71, 15020839679955),(23, 3970825140)],[87,95,119,127,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,1588330056,0,1950180017823,[(87, 4831665954558),(79, 18025007615946),(31, 4764990168)],[95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,5748507302515,0,39174444889045,[(71, -9687366886875),(39, 3970825140)],[103,111,119,127,239,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,4943229643422,0,36541669211385,[(103, 4831665954558),(79, -11624840264250),(47, 4764990168)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,2744339366524,0,21149437273099,[(103, 18025007615946),(87, -11624840264250),(55, 4764990168)],[119,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,1939061707431,0,15512493659448,[(119, 5636943613651),(111, 21029175551937),(95, -13562313641625),(63, 5559155196)],[127,255]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,3004962101019,0,21035528872161,[(47, 14959729211404)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,794165028,0,6353320224,[(175, 21029175551937),(63, 16898790918835)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨26,3004167935991,0,24033343487928,[(175, 5559155196),(111, 13573431952017)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,0,0,0,[(239, 24033343487928),(191, 6353320224),(127, 15512493659448)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127,175,191,239]⟩
def initial : Sparse.Cells := [(27, 180, 251996139190390),(26, 39, -710898283202751),(25, 39, 48960745021939),(24, 11, -186922872362642),(23, 102, -1605888851410422),(22, 18, -356330844906846),(21, 28, -904092656203741),(20, 6, -203091948744971),(19, 28, -187554665765671),(18, 6, -69667633284089),(17, 11, -250689981483130),(16, 3, -75391275025465),(15, 28, -468603459414106),(14, 6, -122000856928970),(13, 11, -351479893688086),(12, 3, -98650485534301),(11, 11, -94514545393054),(10, 3, -39350789773909),(9, 8, -187409637945180),(8, 2, -67794581341323),(7, 3, -57238441128548),(6, 1, -34301914912778),(5, 3, -75400805005801),(4, 1, -35910881900908),(3, 2, -42472501742190),(2, 1, -21155951060256),(1, 1, -35912470230964),(0, 1, -35858672302062)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,63,[]⟩]
def batchB001 : List Choice := [⟨3,53,[]⟩]
def batchB002 : List Choice := [⟨5,125,[]⟩]
def batchB003 : List Choice := [⟨7,28,[]⟩]
def batchB004 : List Choice := [⟨9,86,[]⟩]
def batchB005 : List Choice := [⟨11,20,[]⟩,⟨13,33,[]⟩,⟨15,12,[]⟩,⟨23,24,[]⟩]
def batchB009 : List Choice := [⟨31,6,[]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨71,6,[]⟩,⟨79,2,[]⟩,⟨87,4,[]⟩,⟨95,1,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB004) (HAppend.hAppend batchB005 batchB009)))⟩
end NOTTKernel.R05657

namespace NOTTKernel.R05657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05657

namespace NOTTKernel.R05657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05657

namespace NOTTKernel.R05657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05657

namespace NOTTKernel.R05657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05657

namespace NOTTKernel.R05657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05657

namespace NOTTKernel.R05657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 22, 463127953903960135487550173827514737952115575706899920631819113411517769736183524954811456411639534826999838556728087637413036964366942118521383223672917491674252282321137308726468274399405119921182812727396803101332722325937020610287987170290390888872250406764835993579666817024271906002055243238169591309910881593153782476745876601316937534008928356354159862219211453522692606048111227885707327381888821798318352942977793656986320261162333030816911616648384699810666367191110892293504389487781738931249529791297868130773377759647798374448044940812200289329976823826528185026213972913147813952011398055389108964499680175018640694656528641236117041172868921393547116983915198740693823357640067914978253915920701680008363791997000646072704323715401146786221794232911724899219060528807963)] 10 60240340650077814900925841553413)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 22, 463127953903960135487550173827514737952115575706899920631819113411517769736183524954811456411639534826999838556728087637413036964366942118521383223672917491674252282321137308726468274399405119921182812727396803101332722325937020610287987170290390888872250406764835993579666817024271906002055243238169591309910881593153782476745876601316937534008928356354159862219211453522692606048111227885707327381888821798318352942977793656986320261162333030816911616648384699810666367191110892293504389487781738931249529791297868130773377759647798374448044940812200289329976823826528185026213972913147813952011398055389108964499680175018640694656528641236117041172868921393547116983915198740693823357640067914978253915920701680008363791997000646072704323715401146786221794232911724899219060528807963)] 7 7012898643742992414735)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 125 :=
  FilterStep.segment view sB002P00000_1 96 [] [] 29 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05657

namespace NOTTKernel.R05657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R05657

namespace NOTTKernel.R05657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05657

namespace NOTTKernel.R05657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05657

namespace NOTTKernel.R05657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05657

namespace NOTTKernel.R05657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05657

namespace NOTTKernel.R05657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB004) (Sparse.both passB005 passB009)))
end NOTTKernel.R05657

namespace NOTTKernel.R05657
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,7,47],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05657
