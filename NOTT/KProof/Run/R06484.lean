import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,31,63,255],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001558348839,[],[[589950491856000000,0,1,2],[224931457128400000,0,3,4],[153806885271500000,0,6,7],[313111657441000000,27,9418],[1731498710000000,1,0],[1731498710000000,1,1],[1731498710000000,1,2],[1731498710000000,1,3],[1731498710000000,1,4],[1731498710000000,1,5],[1731498710000000,1,6],[1731498710000000,1,7],[1731498710000000,1,8]]⟩
def wire : List Int := (([9,6,-6191311338309,19,0,0,0,314670006280,-1878669944646,0,1,1,0,314496856409,-1878669944646,1,0,173149871,2,1,1,314496856409,0,1,0,173149871,3,2,1,314323706538,0,2,2,346299742,1,346299742,5,2,1,314323706538,-1878669944646,1,1,5899851218302,7,3,1,314150556667] ++ [0,2,5,519449613,3,519449613,9,2,1,314323706538,-1878669944646,1,1,346299742,11,3,1,314150556667,0,2,9,519449613,3,519449613,13,3,1,314150556667,-1878669944646,2,9,5900024368173,5,519449613,15,4,1,313977406796,0,3,13,692599484,11,692599484,7,692599484,23,4]) ++ ([1,313977406796,0,1,7,2250007170768,31,5,1,313804256925,0,2,23,865749355,15,865749355,55,5,1,313804256925,0,1,23,865749355,63,6,1,313631107054,0,2,55,1038899226,31,1038899226,95,6,1,313631107054,0,1,31,1038899226,127,7,1,313457957183,0,2] ++ [95,1212049097,63,1212049097,191,7,1,313457957183,0,1,63,1539280901812,255,8,1,313284807312,0,2,191,1385198968,127,1385198968,511,9,1,0,0,1,255,2819563265808]))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,511],19,511,-6191311338309,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,314670006280,-1878669944646,2825796661164,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,511]⟩] [⟨1,314496856409,-1878669944646,2825623511293,[(0, 173149871)],[1,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255,511]⟩]) (HAppend.hAppend [⟨2,314496856409,0,2825623511293,[(0, 173149871)],[2,3,7,11,15,23,31,55,63,95,127,191,255,511]⟩] [⟨3,314323706538,0,2825277211551,[(2, 346299742),(1, 346299742)],[3,7,11,15,23,31,55,63,95,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,314323706538,-1878669944646,2825277211551,[(1, 5899851218302)],[5,7,13,15,23,31,55,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,314150556667,0,2824757761938,[(5, 519449613),(3, 519449613)],[7,15,23,31,55,63,95,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,314323706538,-1878669944646,2825277211551,[(1, 346299742)],[9,11,13,15,31,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,314150556667,0,2824757761938,[(9, 519449613),(3, 519449613)],[11,15,31,63,95,127,191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,314150556667,-1878669944646,2824757761938,[(9, 5900024368173),(5, 519449613)],[13,15,31,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,313977406796,0,2824065162454,[(13, 692599484),(11, 692599484),(7, 692599484)],[15,31,63,95,127,191,255,511]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,313977406796,0,2824065162454,[(7, 2250007170768)],[23,31,55,63,95,127,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,313804256925,0,2823199413099,[(23, 865749355),(15, 865749355)],[31,63,95,127,191,255,511]⟩] (List.replicate 23 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,313804256925,0,2823199413099,[(23, 865749355)],[55,63,127,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,313631107054,0,2822160513873,[(55, 1038899226),(31, 1038899226)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,313631107054,0,2822160513873,[(31, 1038899226)],[95,127,255,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨15,313457957183,0,2820948464776,[(95, 1212049097),(63, 1212049097)],[127,255,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,313457957183,0,2820948464776,[(63, 1539280901812)],[191,255,511]⟩] (List.replicate 63 (default : Site))) (HAppend.hAppend [⟨17,313284807312,0,2819563265808,[(191, 1385198968),(127, 1385198968)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨18,0,0,0,[(255, 2819563265808)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,95,127,191,255]⟩
def initial : Sparse.Cells := [(18, 39, 6610678958455),(17, 39, -103352288408057),(16, 14, -22084108028380),(15, 25, -81322203139429),(14, 11, -37718463713106),(13, 14, -43634040653748),(12, 3, -5918693638320),(11, 11, -37729891604592),(10, 3, -5921290886385),(9, 8, -31818123961112),(8, 2, -4338874930338),(7, 3, -18570817317249),(6, 1, -8069461833342),(5, 3, -12671312398689),(4, 1, -2169956914782),(3, 2, -12381583777392),(2, 1, -6191138188438),(1, 1, -8069808133084),(0, 1, -8069981282955)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,153,[]⟩]
def batchB001 : List Choice := [⟨3,81,[]⟩,⟨5,7,[]⟩]
def batchB003 : List Choice := [⟨7,8,[]⟩,⟨9,54,[]⟩]
def batchB005 : List Choice := [⟨11,32,[]⟩,⟨13,6,[]⟩,⟨15,5,[]⟩,⟨23,3,[]⟩,⟨31,4,[]⟩,⟨55,0,[]⟩,⟨63,2,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 batchB005))⟩
end NOTTKernel.R06484

namespace NOTTKernel.R06484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06484

namespace NOTTKernel.R06484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06484

namespace NOTTKernel.R06484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06484

namespace NOTTKernel.R06484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 14, 885283851946628969646007116888187805479592520281498801890477523373439394298717794787904210958748286333437000803595854412163988347596427220947917644317255213895832585094833821157766867997198232858733840340281018359002169804465503573031954052724799021636562588687911290163642487132437146873806544696504771055856272974271745171403639535238941006872915611742934050715072046571421547238385760710157559775361060887861400663041622726771744979236786530189291505879200481438185209874)] 11 164915658167860890082195705822189570)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(9007199254740992, 7, 13641230016877190869263738631373414467639762197446609437105279639809301896208128759307444024806683330371197766732534827928664707011784398853603403466994484031495921546627248408980386532088349290605868522408994125590079890687993968362243541205010)] 3 532871231),(Sparse.frame 126 [(4503599627370496, 13, 458999413482357310608370573673881253126724398217418591904978346729626878128948345256593373600097220757385078498087485225835486056739547054651114745906428213773177473993742758487219588504873035526120429350545699321166096719529365045863904364725059572110180942955552970626110748788956106080482875037418262935010099951060871642762773768033457162720692964009534728118841829433040715037308771198089126646226252514322984103695269660486845712400247644178)] 4 1091320281143),(Sparse.frame 127 [(2251799813685248, 14, 885283851946628969646007116888187805479592520281498801890477523373439394298717794787904210958748286333437000803595854412163988347596427220947917644317255213895832585094833821157766867997198232858733840340281018359002169804465503573031954052724799021636562588687911290163642487132437146873806544696504771055856272974271745171403639535238941006872915611742934050715072046571421547238385760710157559775361060887861400663041622726771744979236786530189291505879200481438185209874)] 9 39318956891980383415745665031)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 153 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 57 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06484

namespace NOTTKernel.R06484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06484

namespace NOTTKernel.R06484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06484

namespace NOTTKernel.R06484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06484

namespace NOTTKernel.R06484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06484

namespace NOTTKernel.R06484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 passB005))
end NOTTKernel.R06484

namespace NOTTKernel.R06484
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,31,63,255],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06484
