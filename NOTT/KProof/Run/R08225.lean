import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R08225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,5,15,15,175],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10021907332854,[],[[14503517873250000,7,4,5],[213322346252200000,4,5,6],[32082123750760000,7,6,7],[25153563994900000000,1,8],[695290123681000000000,5,7,8],[24341480950000000,1,0],[24341480950000000,1,1],[24341480950000000,1,2],[24341480950000000,1,3],[24341480950000000,1,4],[24341480950000000,1,5],[24341480950000000,1,6],[24341480950000000,1,7]]⟩
def wire : List Int := (([9,7,-23791593916154,33,0,0,0,2534829584246,0,0,1,1,0,2532395436151,0,1,0,2434148095,2,1,0,2532395436151,0,1,0,2434148095,3,2,1,2529961288056,0,2,2,4868296190,1,4868296190,5,2,1,3045744892868,0,1,1,-1026698913434,7,3,1,3043310744773] ++ ([0,2,5,7302444285,3,-1540048370151,11,3,1,2527527139961,0,1,3,7302444285,15,4,1,4688866574257,0,2,11,-8645357737184,7,-6582223317936,21,3,1,1232474020709,0,1,5,5439812616477,23,4,1,1230039872614,0,2,21,9736592380,7,7253083488636,31,5,1,2875595702098,0,2] ++ [23,-8227779147420,15,9066354360795,37,3,1,2205140401505,0,1,5,2521813474089,39,4,1,2202706253410,0,2,37,9736592380,7,3362417965452,47,5,1,3848262082894,0,2,39,-8227779147420,15,4203022456815,53,4,1,391869529346,0,2,37,7253083488636,21,3362417965452,55,5,1,389435381251,0,3])) ++ (([53,12170740475,39,9066354360795,23,4203022456815,63,6,1,2034991210735,0,3,55,-9873334976904,47,10879625232954,31,5043626948178,79,5,1,2658743659712,0,1,15,10150614572725,95,6,1,845472787553,0,2,79,10879625232954,31,12180737487270,111,6,1,1818139168349,0,2,79,5043626948178,47,12180737487270,127,7] ++ [1,4868296190,0,3,111,12692896105113,95,5884231439541,63,14210860401815,143,5,1,6504064553876,0,1,15,-9075989898095,159,6,1,4690793681717,0,2,143,10879625232954,31,-10891187877714,175,6,1,5663460062513,0,2,143,5043626948178,47,-10891187877714,191,7,1,3850189190354,0,3,175,12692896105113,159,5884231439541]) ++ ([63,-12706385857333,207,6,1,4473941639331,0,2,143,12180737487270,79,-10891187877714,223,7,1,2660670767172,0,3,207,12692896105113,159,14210860401815,95,-12706385857333,239,7,1,3633337147968,0,3,207,5884231439541,175,14210860401815,111,-12706385857333,255,8,1,1820066275809,0,4,239,14506166977272,223,6724835930904,191,16240983316360] ++ [127,-14521583836952,431,7,1,3843393786704,0,1,175,12740463930663,447,8,1,2030122914545,0,2,431,14506166977272,191,14560530206472,495,8,1,1813270872159,0,2,431,16240983316360,239,14560530206472,511,9,1,0,0,3,495,16319437849431,447,18271106230905,255,16380596482281])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511],33,511,-23791593916154,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2534829584246,0,13986674627305,[],[0,1,2,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511]⟩] (HAppend.hAppend [⟨1,2532395436151,0,13984240479210,[(0, 2434148095)],[1,3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511]⟩] [⟨2,2532395436151,0,16117463941730,[(0, 2434148095)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,2529961288056,0,16112595645540,[(2, 4868296190),(1, 4868296190)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,3045744892868,0,15010939392644,[(1, -1026698913434)],[5,7,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,3043310744773,0,17652644015691,[(5, 7302444285),(3, -1540048370151)],[7,15,23,31,39,47,55,63,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨6,2527527139961,0,20128126153365,[(3, 7302444285)],[11,15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,4688866574257,0,28773483890549,[(11, -8645357737184),(7, -6582223317936)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,1232474020709,0,9571126776167,[(5, 5439812616477)],[21,23,31,53,55,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨9,1230039872614,0,10399560527055,[(21, 9736592380),(7, 7253083488636)],[23,31,55,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,2875595702098,0,19923981572140,[(23, -8227779147420),(15, 9066354360795)],[31,63,95,127,159,191,223,255,447,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨11,2205140401505,0,13461792299351,[(5, 2521813474089)],[37,39,47,53,55,63,111,127,175,191,239,255,431,447,495,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨12,2202706253410,0,15262892431035,[(37, 9736592380),(7, 3362417965452)],[39,47,55,63,111,127,175,191,239,255,431,447,495,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,3848262082894,0,26732646237712,[(39, -8227779147420),(15, 4203022456815)],[47,63,111,127,175,191,239,255,431,447,495,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨14,391869529346,0,6208708810715,[(37, 7253083488636),(21, 3362417965452)],[53,55,63,127,191,255,447,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,389435381251,0,6196538070240,[(53, 12170740475),(39, 9066354360795),(23, 4203022456815)],[55,63,127,191,255,447,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,2034991210735,0,16069873047144,[(55, -9873334976904),(47, 10879625232954),(31, 5043626948178)],[63,127,191,255,447,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,2658743659712,0,18622869317824,[(15, 10150614572725)],[79,95,111,127,207,223,239,255,495,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,845472787553,0,7743244084870,[(79, 10879625232954),(31, 12180737487270)],[95,127,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,1818139168349,0,14551908750442,[(79, 5043626948178),(47, 12180737487270)],[111,127,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,4868296190,0,1859012645329,[(111, 12692896105113),(95, 5884231439541),(63, 14210860401815)],[127,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨21,6504064553876,0,47979066005568,[(15, -9075989898095)],[143,159,175,191,207,223,239,255,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,4690793681717,0,37316292815000,[(143, 10879625232954),(31, -10891187877714)],[159,191,223,255,447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨23,5663460062513,0,45090828457718,[(143, 5043626948178),(47, -10891187877714)],[175,191,239,255,431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,3850189190354,0,32621579798641,[(175, 12692896105113),(159, 5884231439541),(63, -12706385857333)],[191,255,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨25,4473941639331,0,35798328518298,[(143, 12180737487270),(79, -10891187877714)],[207,223,239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨26,2660670767172,0,23105432413185,[(207, 12692896105113),(159, 14210860401815),(95, -12706385857333)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,3633337147968,0,30879968055903,[(207, 5884231439541),(175, 14210860401815),(111, -12706385857333)],[239,255,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,1820066275809,0,16380596482281,[(239, 14506166977272),(223, 6724835930904),(191, 16240983316360),(127, -14521583836952)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 175 (default : Site)) [⟨29,3843393786704,0,32560421165791,[(175, 12740463930663)],[431,447,495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨30,2030122914545,0,18271106230905,[(431, 14506166977272),(191, 14560530206472)],[447,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨31,1813270872159,0,16319437849431,[(431, 16240983316360),(239, 14560530206472)],[495,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨32,0,0,0,[(495, 16319437849431),(447, 18271106230905),(255, 16380596482281)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,37,39,47,53,55,63,79,95,111,127,143,159,175,191,207,223,239,255,431,447,495]⟩
def initial : Sparse.Cells := [(32, 310, 722201510694118),(31, 52, -579040607638030),(30, 70, -1018646385904146),(29, 14, -359463504374434),(28, 188, -2887251838766296),(27, 38, -1000251017538572),(26, 38, -795991077571412),(25, 10, -308276327388254),(24, 56, -1677658910773952),(23, 14, -537829999403716),(22, 14, -469743352747996),(21, 5, -205428548895067),(20, 56, -316415314239896),(19, 14, -234049648764760),(18, 14, -165963002109040),(17, 5, -109295526540967),(16, 28, -574386540242072),(15, 10, -138671326634834),(14, 2, -31054589818332),(13, 9, -259598894350113),(12, 4, -87654290639916),(11, 1, -22294045207404),(10, 9, -220692239118273),(9, 4, -73064294927976),(8, 1, -19376046065016),(7, 5, -160048599404592),(6, 2, -47553978055168),(5, 3, -75457235921248),(4, 1, -24815858681493),(3, 2, -47568582943738),(2, 1, -23789159768059),(1, 1, -23789159768059),(0, 1, -23791593916154)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,36,[]⟩]
def batchB001 : List Choice := [⟨5,67,[]⟩]
def batchB002 : List Choice := [⟨7,29,[]⟩,⟨11,11,[]⟩,⟨15,10,[]⟩]
def batchB005 : List Choice := [⟨21,51,[]⟩,⟨23,23,[]⟩,⟨31,10,[]⟩]
def batchB008 : List Choice := [⟨37,27,[]⟩,⟨39,13,[]⟩,⟨47,4,[]⟩,⟨53,20,[]⟩,⟨55,8,[]⟩,⟨63,4,[]⟩,⟨79,6,[]⟩,⟨95,4,[]⟩]
def batchB016 : List Choice := [⟨111,2,[]⟩,⟨127,1,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩,⟨431,0,[]⟩,⟨447,0,[]⟩,⟨495,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB005 (HAppend.hAppend batchB008 batchB016)))⟩
end NOTTKernel.R08225

namespace NOTTKernel.R08225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R08225

namespace NOTTKernel.R08225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R08225

namespace NOTTKernel.R08225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R08225

namespace NOTTKernel.R08225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08225

namespace NOTTKernel.R08225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08225

namespace NOTTKernel.R08225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08225

namespace NOTTKernel.R08225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08225

namespace NOTTKernel.R08225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08225

namespace NOTTKernel.R08225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R08225

namespace NOTTKernel.R08225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB005 (Sparse.both passB008 passB016)))
end NOTTKernel.R08225

namespace NOTTKernel.R08225
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,5,15,15,175],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R08225
