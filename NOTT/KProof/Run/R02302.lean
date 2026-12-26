import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R02302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,3,5,11,47],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10002605035943,[],[[362867794231500000,0,2,3],[286732959582000000,0,3,4],[313787306170700000,0,4,5],[17038612374300000,0,6,7],[1960589059070000000,1,7],[3256294930000000,1,0],[3256294930000000,1,1],[3256294930000000,1,2],[3256294930000000,1,3],[3256294930000000,1,4],[3256294930000000,1,5],[3256294930000000,1,6]]⟩
def wire : List Int := (([8,2,-5119012793530,30,0,0,0,198338312358,0,0,1,1,0,198012682865,0,1,0,325629493,2,1,1,198012682865,0,1,0,325629493,3,2,1,197687053372,0,2,2,651258986,1,651258986,5,2,1,197687053372,0,1,1,651258986,7,3,1,197361423879] ++ ([0,2,5,976888479,3,976888479,9,2,1,197687053372,0,1,1,3629329201301,11,3,1,197361423879,0,2,9,976888479,3,3629654830794,13,3,1,197361423879,0,2,9,976888479,5,976888479,15,4,1,197035794386,0,3,13,1302517972,11,1302517972,7,1302517972,19,3] ++ [1,197361423879,0,1,3,2868306484299,23,4,1,197035794386,0,2,19,1302517972,7,2868632113792,27,4,1,197035794386,0,2,19,3629980460287,11,1302517972,31,5,1,196710164893,0,3,27,1628147465,23,1628147465,15,1628147465,37,3,1,197361423879,0,1,5,3138849950186,39,4])) ++ (([1,197035794386,0,2,37,1302517972,7,3139175579679,45,4,1,197035794386,0,2,37,1302517972,13,3139175579679,47,5,1,196710164893,0,3,45,1628147465,39,1628147465,15,3139501209172,55,5,1,196710164893,0,2,39,2868957743285,23,1628147465,63,6,1,196384535400,0,3,55,1953776958] ++ [47,1953776958,31,1953776958,75,4,1,197035794386,0,1,11,1302517972,79,5,1,196710164893,0,2,75,1628147465,15,1628147465,91,5,1,196710164893,0,2,75,1628147465,27,1628147465,95,6,1,196384535400,0,3,91,1953776958,79,1953776958,31,1953776958,111,6,1,196384535400]) ++ ([0,2,79,3139826838665,47,1953776958,127,7,1,196058905907,0,3,111,2279406451,95,2279406451,63,2279406451,175,6,1,651258986,0,1,47,1346739559185,191,7,1,325629493,0,2,175,2279406451,63,1542798465092,239,7,1,325629493,0,2,175,2279406451,111,1372412341349,255,8] ++ [1,0,0,3,239,2605035944,191,2605035944,127,1568471247256])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,75,79,91,95,111,127,175,191,239,255],30,255,-5119012793530,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,198338312358,0,1552241720389,[],[0,1,2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,75,79,91,95,111,127,175,191,239,255]⟩] (HAppend.hAppend [⟨1,198012682865,0,1551916090896,[(0, 325629493)],[1,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,75,79,91,95,111,127,175,191,239,255]⟩] [⟨2,198012682865,0,1551916090896,[(0, 325629493)],[2,3,7,11,15,19,23,27,31,39,47,55,63,75,79,91,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,197687053372,0,1551264831910,[(2, 651258986),(1, 651258986)],[3,7,11,15,19,23,27,31,39,47,55,63,75,79,91,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,197687053372,0,1551264831910,[(1, 651258986)],[5,7,13,15,23,31,37,39,45,47,55,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,197361423879,0,1550287943431,[(5, 976888479),(3, 976888479)],[7,15,23,31,39,47,55,63,79,95,111,127,175,191,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,197687053372,0,1551264831910,[(1, 3629329201301)],[9,11,13,15,27,31,45,47,63,75,79,91,95,111,127,175,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,197361423879,0,1550287943431,[(9, 976888479),(3, 3629654830794)],[11,15,27,31,47,63,75,79,91,95,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,197361423879,0,1550287943431,[(9, 976888479),(5, 976888479)],[13,15,31,45,47,63,79,95,111,127,175,191,239,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,197035794386,0,1548985425459,[(13, 1302517972),(11, 1302517972),(7, 1302517972)],[15,31,47,63,79,95,111,127,175,191,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,197361423879,0,1550287943431,[(3, 2868306484299)],[19,23,27,31,55,63,91,95,127,191,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,197035794386,0,1548985425459,[(19, 1302517972),(7, 2868632113792)],[23,31,55,63,95,127,191,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,197035794386,0,1548985425459,[(19, 3629980460287),(11, 1302517972)],[27,31,63,91,95,127,191,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,196710164893,0,1547357277994,[(27, 1628147465),(23, 1628147465),(15, 1628147465)],[31,63,95,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨14,197361423879,0,1354554667017,[(5, 3138849950186)],[37,39,45,47,55,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,197035794386,0,1353252149045,[(37, 1302517972),(7, 3139175579679)],[39,47,55,63,111,127,175,191,239,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,197035794386,0,1353252149045,[(37, 1302517972),(13, 3139175579679)],[45,47,63,111,127,175,191,239,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,196710164893,0,1351624001580,[(45, 1628147465),(39, 1628147465),(15, 3139501209172)],[47,63,111,127,175,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,196710164893,0,1547357277994,[(39, 2868957743285),(23, 1628147465)],[55,63,127,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,196384535400,0,1545403501036,[(55, 1953776958),(47, 1953776958),(31, 1953776958)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨20,197035794386,0,1574332578130,[(11, 1302517972)],[75,79,91,95,111,127,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,196710164893,0,1572704430665,[(75, 1628147465),(15, 1628147465)],[79,95,111,127,239,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨22,196710164893,0,1572704430665,[(75, 1628147465),(27, 1628147465)],[91,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,196384535400,0,1570750653707,[(91, 1953776958),(79, 1953776958),(31, 1953776958)],[95,127,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,196384535400,0,1375017377293,[(79, 3139826838665),(47, 1953776958)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,196058905907,0,1568471247256,[(111, 2279406451),(95, 2279406451),(63, 2279406451)],[127,255]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,651258986,0,4884442395,[(47, 1346739559185)],[175,191,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,325629493,0,2605035944,[(175, 2279406451),(63, 1542798465092)],[191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨28,325629493,0,2605035944,[(175, 2279406451),(111, 1372412341349)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 2605035944),(191, 2605035944),(127, 1568471247256)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,19,23,27,31,37,39,45,47,55,63,75,79,91,95,111,127,175,191,239]⟩
def initial : Sparse.Cells := [(29, 203, 74476469545644),(28, 41, 36629861713329),(27, 57, 15119401171088),(26, 15, 8700653757930),(25, 105, -142217567823165),(24, 26, -7787704016440),(23, 37, -76256222266609),(22, 8, -6148944078920),(21, 11, -30854666266280),(20, 3, -4461235668855),(19, 42, -58412979217471),(18, 9, -7669696551007),(17, 15, -11500439629845),(16, 3, -2304972368364),(15, 4, -7911533747572),(14, 1, -1979185954865),(13, 18, -39324901668855),(12, 5, -1700733589785),(11, 5, -11242134513900),(10, 2, -4499458841504),(9, 8, -26411340219540),(8, 2, -6605440090829),(7, 3, -4465143222771),(6, 1, -1489357962736),(5, 3, -15351177049716),(4, 1, -5118035905051),(3, 2, -10236071810102),(2, 1, -5118687164037),(1, 1, -5118687164037),(0, 1, -5119012793530)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,89,[]⟩]
def batchB001 : List Choice := [⟨3,50,[]⟩]
def batchB002 : List Choice := [⟨5,153,[]⟩]
def batchB003 : List Choice := [⟨7,43,[]⟩,⟨9,19,[]⟩,⟨11,12,[]⟩]
def batchB006 : List Choice := [⟨13,27,[]⟩,⟨15,10,[]⟩,⟨19,2,[]⟩,⟨23,3,[]⟩,⟨27,2,[]⟩,⟨31,2,[]⟩,⟨37,2,[]⟩,⟨39,1,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨75,4,[]⟩,⟨79,2,[]⟩,⟨91,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB006)))⟩
end NOTTKernel.R02302

namespace NOTTKernel.R02302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R02302

namespace NOTTKernel.R02302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R02302

namespace NOTTKernel.R02302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R02302

namespace NOTTKernel.R02302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02302

namespace NOTTKernel.R02302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02302

namespace NOTTKernel.R02302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 20, 929579018358351553418203150847817225219406512014999095211513298026276597761924427043566196559977329018909526558546122483686036404341351187813304665528281342095179670093889891546395404845019140049224485228768753215023197346755204892644832049730576080682302537180609170913100234974933856856609757434269853945085920282079163522371270401971808015001896070234111755140634396218647625737448672528643388726502630882150936682500904309211845521761299643478542918338268436967861698694153980687001222323621670993179193284187055872199349665854017825457199119412558534044729044513595479259923092446564045520032329974591386485949738611842597127150076014440306963638628723980937359035527090205)] 10 60237858722861388873205670754309)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(4503599627370496, 12, 9235690228022932055070753071831909567191764239019206463506107705723178851048074054282437994615852075994958761170878729480541643181642900603013794399433869093366385558121127030636838916188494636342660895504180091380712618274362342830981522560888580867654269261218945419295105415542898225339914327509293576720590987937320892808722017888066549414489798208764797140566623560921744714551022271144080032824482317926429)] 2 194639),(Sparse.frame 126 [(2251799813685248, 16, 12824919221117485911273804986534726347696794253552748453784181768046659971543909122747659840705109662562537656240570587390684457378415326153823700380547566374783785205489241187861796946459064140211124361085249069913967843789325845040396883256178781820101093982957758318113190923670822211163303164942977012092645865843437268824862481575056110303711516145012513431834717749912968686347077349705686627809498122826599088299981656416096635982406386506631618256547047971565787875006746255145830799064545160374466116664434739620009206704891238948893)] 4 816375199767),(Sparse.frame 127 [(2251799813685248, 20, 929579018358351553418203150847817225219406512014999095211513298026276597761924427043566196559977329018909526558546122483686036404341351187813304665528281342095179670093889891546395404845019140049224485228768753215023197346755204892644832049730576080682302537180609170913100234974933856856609757434269853945085920282079163522371270401971808015001896070234111755140634396218647625737448672528643388726502630882150936682500904309211845521761299643478542918338268436967861698694153980687001222323621670993179193284187055872199349665854017825457199119412558534044729044513595479259923092446564045520032329974591386485949738611842597127150076014440306963638628723980937359035527090205)] 8 14361824684825274675656717)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  FilterStep.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 153 :=
  FilterStep.segment view sB002P00000_1 96 [] [] 57 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R02302

namespace NOTTKernel.R02302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R02302

namespace NOTTKernel.R02302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02302

namespace NOTTKernel.R02302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R02302

namespace NOTTKernel.R02302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB006)))
end NOTTKernel.R02302

namespace NOTTKernel.R02302
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,3,5,11,47],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R02302
