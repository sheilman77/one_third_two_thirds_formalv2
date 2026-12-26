import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,39],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002569832816,[],[[239740861921000000,0,3,4],[627986445632200000,0,4,5],[66136346223400000,4,1,2],[33068173111700000000,25,7,20,173],[3212291020000000,1,0],[3212291020000000,1,1],[3212291020000000,1,2],[3212291020000000,1,3],[3212291020000000,1,4],[3212291020000000,1,5],[3212291020000000,1,6],[3212291020000000,1,7]]⟩
def wire : List Int := (([8,4,-8374254953471,23,0,0,0,712080555099,0,0,1,1,1,759906586048,0,1,0,-47826030949,2,1,1,2248603713,0,1,0,709831951386,3,2,1,50074634662,0,2,2,-95652061898,1,1419663902772,5,2,1,1372801559130,0,1,1,-1225789946164,7,3,1,662969607744] ++ [0,2,5,2129495854158,3,-1838684919246,9,2,1,759585356946,0,1,1,642458204,11,3,1,49753405560,0,2,9,2129495854158,3,963687306,13,3,1,1372480330028,0,2,9,-1838684919246,5,963687306,15,4,1,662648378642,0,3,13,2839327805544,11,-2451579892328,7,1284916408,23,4]) ++ ([1,662648378642,0,1,7,2398693535618,31,5,1,662327149540,0,2,23,1606145510,15,1606145510,39,4,1,662648378642,0,1,7,6281149372730,47,5,1,662327149540,0,2,39,1606145510,15,6281470601832,55,5,1,662327149540,0,2,39,2399014764720,23,1606145510,63,6,1,662005920438] ++ ([0,3,55,1927374612,47,1927374612,31,1927374612,95,6,1,662005920438,0,1,31,1927374612,127,7,1,661684691336,0,2,95,2248603714,63,2248603714,167,5,1,963687306,0,1,39,3308423456680,175,6,1,642458204,0,2,167,1927374612,47,3970108148016,183,6,1,642458204] ++ [0,2,167,2399335993822,55,3970108148016,191,7,1,321229102,0,3,183,2248603714,175,2248603714,63,4631792839352,255,8,1,0,0,2,191,2569832816,127,5293477530688])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,167,175,183,191,255],23,255,-8374254953471,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,712080555099,0,2801459876756,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] [⟨1,759906586048,0,3606943890040,[(0, -47826030949)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩]) (HAppend.hAppend [⟨2,2248603713,0,2091627925370,[(0, 709831951386)],[2,3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend [⟨3,50074634662,0,2187279987268,[(2, -95652061898),(1, 1419663902772)],[3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1372801559130,0,6768676962856,[(1, -1225789946164)],[5,7,13,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,662969607744,0,4639181108698,[(5, 2129495854158),(3, -1838684919246)],[7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,759585356946,0,4315812154120,[(1, 642458204)],[9,11,13,15,31,47,63,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,49753405560,0,2186316299962,[(9, 2129495854158),(3, 963687306)],[11,15,31,47,63,95,127,175,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1372480330028,0,7477223997834,[(9, -1838684919246),(5, 963687306)],[13,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,662648378642,0,4637896192290,[(13, 2839327805544),(11, -2451579892328),(7, 1284916408)],[15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,662648378642,0,3976532730056,[(7, 2398693535618)],[23,31,55,63,95,127,183,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,662327149540,0,4636290046780,[(23, 1606145510),(15, 1606145510)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,662648378642,0,3315169267822,[(7, 6281149372730)],[39,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,662327149540,0,3974926584546,[(39, 1606145510),(15, 6281470601832)],[47,63,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,662327149540,0,3974926584546,[(39, 2399014764720),(23, 1606145510)],[55,63,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,662005920438,0,4634362672168,[(55, 1927374612),(47, 1927374612),(31, 1927374612)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨16,662005920438,0,5295726134402,[(31, 1927374612)],[95,127,255]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,661684691336,0,5293477530688,[(95, 2248603714),(63, 2248603714)],[127,255]⟩] (List.replicate 39 (default : Site))) (HAppend.hAppend [⟨18,963687306,0,6745811142,[(39, 3308423456680)],[167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,642458204,0,4818436530,[(167, 1927374612),(47, 3970108148016)],[175,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,642458204,0,4818436530,[(167, 2399335993822),(55, 3970108148016)],[183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,321229102,0,2569832816,[(183, 2248603714),(175, 2248603714),(63, 4631792839352)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨22,0,0,0,[(191, 2569832816),(127, 5293477530688)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,167,175,183,191]⟩
def initial : Sparse.Cells := [(22, 90, 22478664995418),(21, 51, 34531396260077),(20, 9, 15154055631879),(19, 14, 21039242979482),(18, 3, 2810481427681),(17, 39, -218629416435107),(16, 11, -87313292241391),(15, 28, -131403819738562),(14, 6, -18675082665364),(13, 11, -25448210200211),(12, 3, -7114788942359),(11, 11, -87334493362123),(10, 3, -18762156453695),(9, 8, -68590004509038),(8, 2, -19907030688740),(7, 3, -21052507443077),(6, 1, -8421438526216),(5, 3, -25958237060549),(4, 1, -9647870930584),(3, 2, -14762492145631),(2, 1, -7664423002085),(1, 1, -8422080984420),(0, 1, -8374254953471)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,90,[]⟩]
def batchB001 : List Choice := [⟨2,101,[]⟩]
def batchB002 : List Choice := [⟨3,51,[]⟩,⟨5,28,[]⟩]
def batchB004 : List Choice := [⟨7,18,[]⟩,⟨9,26,[]⟩,⟨11,17,[]⟩,⟨13,13,[]⟩,⟨15,8,[]⟩,⟨23,6,[]⟩]
def batchB010 : List Choice := [⟨31,7,[1]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB010)))⟩
end NOTTKernel.R01217

namespace NOTTKernel.R01217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01217

namespace NOTTKernel.R01217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01217

namespace NOTTKernel.R01217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01217

namespace NOTTKernel.R01217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01217

namespace NOTTKernel.R01217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 18, 461225465967535097507053342612551222328658586118228251541827664039184790596007932930086571544162364012931590744293506989681564320855322254412042696958256235389629878108520494403160041907714496623166057009344949572560641779830138830864184951409548717355893705451459580962839681888098895715770668649365033917911856130725311106002301462298218193154768830386371036212155514030777263265597156531950155453651646186411995524861305254999562431304525536240183867419072393104333644497605420790549755555241213836342765372390338499741172933921139245199363212141772806496541241742575404303222034820591508876189583214541856017578582038)] 8 14358282333115170179520514)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 18, 461225465967535097507053342612551222328658586118228251541827664039184790596007932930086571544162364012931590744293506989681564320855322254412042696958256235389629878108520494403160041907714496623166057009344949572560641779830138830864184951409548717355893705451459580962839681888098895715770668649365033917911856130725311106002301462298218193154768830386371036212155514030777263265597156531950155453651646186411995524861305254999562431304525536240183867419072393104333644497605420790549755555241213836342765372390338499741172933921139245199363212141772806496541241742575404303222034820591508876189583214541856017578582038)] 2 194591)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 101 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 5 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01217

namespace NOTTKernel.R01217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R01217

namespace NOTTKernel.R01217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01217

namespace NOTTKernel.R01217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01217

namespace NOTTKernel.R01217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB010 : batchB010.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01217

namespace NOTTKernel.R01217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB010)))
end NOTTKernel.R01217

namespace NOTTKernel.R01217
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,39],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01217
