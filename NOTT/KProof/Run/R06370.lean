import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,23,9,75],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10067144361104,[],[[398045377173000000,4,5,6],[1166026927070000000000,5,3,6],[2039092456540000000000,5,6,7],[2814426844660000000,27,8688],[83930451380000000,1,0],[83930451380000000,1,1],[83930451380000000,1,2],[83930451380000000,1,3],[83930451380000000,1,4],[83930451380000000,1,5],[83930451380000000,1,6],[83930451380000000,1,7]]⟩
def wire : List Int := (([8,6,-23297207920717,24,0,0,0,2881571205762,-16886561067960,0,1,1,0,4039205087694,-16886561067960,1,0,-1157633881932,2,1,1,2873178160624,0,1,0,8393045138,3,2,1,4030812042556,0,2,2,-2315267763864,1,16786090276,5,2,1,4030812042556,-16886561067960,1,1,16786090276,7,3,1,4022418997418] ++ [0,2,5,25179135414,3,25179135414,9,2,1,4027627679538,-16886561067960,1,1,23154816312,11,3,1,4019234634400,0,2,9,25179135414,3,34732224468,13,3,1,4019234634400,-16886561067960,2,9,25179135414,5,34732224468,15,4,1,4010841589262,0,3,13,33572180552,11,33572180552,7,46309632624,23,4]) ++ ([1,4303802986862,0,1,7,-1125535957776,31,5,1,4292225578706,0,2,23,57887040780,15,-1406919947220,55,5,1,25179135413,0,1,23,21393119257245,63,6,1,13601727257,0,2,55,69464448936,31,25671743108694,73,3,1,4797753385539,-16886561067960,1,9,-2310377118003,75,4,1,4789360340401,0,2] ++ ([73,33572180552,11,-3080502824004,77,4,1,4789360340401,-16886561067960,2,73,33572180552,13,-3080502824004,79,5,1,4780967295263,0,3,77,41965225690,75,41965225690,15,-3850628530005,95,6,1,5062351284707,0,2,79,-1688303936664,31,-4620754236006,127,7,1,783727433258,0,2,95,29950366960143,63,-5390879942007,203,5] ++ [1,4005632907143,0,1,75,3918637166290,207,6,1,3997239862005,0,2,203,50358270828,79,4702364599548,223,7,1,4278623851449,0,2,207,-1969687926108,95,5486092032806,255,8,1,0,0,2,223,34228990811592,127,6269819466064])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,203,207,223,255],24,255,-23297207920717,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2881571205762,-16886561067960,18934291689150,[],[0,1,2,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,203,207,223,255]⟩] [⟨1,4039205087694,-16886561067960,21257952498152,[(0, -1157633881932)],[1,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,203,207,223,255]⟩]) (HAppend.hAppend [⟨2,2873178160624,0,18925898644012,[(0, 8393045138)],[2,3,7,11,15,23,31,55,63,75,79,95,127,203,207,223,255]⟩] (HAppend.hAppend [⟨3,4030812042556,0,21241166407876,[(2, -2315267763864),(1, 16786090276)],[3,7,11,15,23,31,55,63,75,79,95,127,203,207,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4030812042556,-16886561067960,21241166407876,[(1, 16786090276)],[5,7,13,15,23,31,55,63,77,79,95,127,207,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4022418997418,0,21215987272462,[(5, 25179135414),(3, 25179135414)],[7,15,23,31,55,63,79,95,127,207,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,4027627679538,-16886561067960,25202514001497,[(1, 23154816312)],[9,11,13,15,31,63,73,75,77,79,95,127,203,207,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4019234634400,0,25177334866083,[(9, 25179135414),(3, 34732224468)],[11,15,31,63,75,79,95,127,203,207,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,4019234634400,-16886561067960,25177334866083,[(9, 25179135414),(5, 34732224468)],[13,15,31,63,77,79,95,127,207,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4010841589262,0,25143762685531,[(13, 33572180552),(11, 33572180552),(7, 46309632624)],[15,31,63,79,95,127,207,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,4303802986862,0,22341523230238,[(7, -1125535957776)],[23,31,55,63,95,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,4292225578706,0,26550682632751,[(23, 57887040780),(15, -1406919947220)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨12,25179135413,0,948403972993,[(23, 21393119257245)],[55,63,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,13601727257,0,878939524057,[(55, 69464448936),(31, 25671743108694)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 9 (default : Site)) (HAppend.hAppend [⟨14,4797753385539,-16886561067960,34607419895785,[(9, -2310377118003)],[73,75,77,79,95,127,203,207,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,4789360340401,0,34573847715233,[(73, 33572180552),(11, -3080502824004)],[75,79,95,127,203,207,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨16,4789360340401,-16886561067960,34573847715233,[(73, 33572180552),(13, -3080502824004)],[77,79,95,127,207,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨17,4780967295263,0,34531882489543,[(77, 41965225690),(75, 41965225690),(15, -3850628530005)],[79,95,127,207,223,255]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,5062351284707,0,36220186426207,[(79, -1688303936664),(31, -4620754236006)],[95,127,223,255]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,783727433258,0,6269819466064,[(95, 29950366960143),(63, -5390879942007)],[127,255]⟩] (HAppend.hAppend (List.replicate 75 (default : Site)) [⟨20,4005632907143,0,32309661156312,[(75, 3918637166290)],[203,207,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨21,3997239862005,0,32259302885484,[(203, 50358270828),(79, 4702364599548)],[207,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨22,4278623851449,0,34228990811592,[(207, -1969687926108),(95, 5486092032806)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 34228990811592),(127, 6269819466064)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,55,63,73,75,77,79,95,127,203,207,223]⟩
def initial : Sparse.Cells := [(23, 85, 574451610458591),(22, 45, -1120619433074440),(21, 19, -443724394078294),(20, 4, -94654633484443),(19, 40, -96026321631169),(18, 26, -782109361253050),(17, 15, -419806662670383),(16, 3, -132339012114504),(15, 4, -110329182149603),(14, 1, -43628625172300),(13, 14, -17154182153739),(12, 3, -13601906759540),(11, 11, -286149842936641),(10, 3, -77781264531275),(9, 8, -197286879949946),(8, 2, -82582953474748),(7, 3, -74379181753803),(6, 1, -41318248054297),(5, 3, -74404656657947),(4, 1, -41324616780333),(3, 2, -50042138351816),(2, 1, -23288814875579),(1, 1, -41341402870609),(0, 1, -40183768988677)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,8,[]⟩,⟨7,5,[]⟩,⟨9,4,[]⟩,⟨11,0,[]⟩,⟨13,2,[]⟩,⟨15,0,[]⟩,⟨23,4,[]⟩,⟨31,0,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨73,2,[]⟩,⟨75,0,[]⟩,⟨77,1,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R06370

namespace NOTTKernel.R06370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06370

namespace NOTTKernel.R06370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06370

namespace NOTTKernel.R06370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06370

namespace NOTTKernel.R06370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06370

namespace NOTTKernel.R06370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R06370

namespace NOTTKernel.R06370
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,23,9,75],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06370
