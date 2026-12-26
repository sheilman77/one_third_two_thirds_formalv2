import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07139
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024909599560,[],[[17892598485190000,7,0,1],[15708049903420000,7,5,6],[27795390275970000,7,6,7],[1035568142511000,13,4,6,7],[141241399551550000000,25,7,20,173],[31136999450000000,1,0],[31136999450000000,1,1],[31136999450000000,1,2],[31136999450000000,1,3],[31136999450000000,1,4],[31136999450000000,1,5],[31136999450000000,1,6],[31136999450000000,1,7]]⟩
def wire : List Int := (([8,1,-20543209091036,30,0,0,0,3294458125938,0,0,1,1,1,1057364042125,0,1,0,2237094083813,2,1,1,5771458699822,0,1,0,-2477000573884,3,2,1,3534364616009,0,2,2,4474188167626,1,-4954001147768,5,2,1,1054250342180,0,1,1,6227399890,7,3,1,3531250916064] ++ ([0,2,5,-7431001721652,3,9341099835,11,3,1,3531250916064,0,1,3,9341099835,15,4,1,3918560796469,0,2,11,-1549239521620,7,-1549239521620,21,3,1,15568499724,0,1,5,3116045527368,23,4,1,2492569073608,0,2,21,-9908002295536,7,4154727369824,31,5,1,2879878954013,0,2] ++ [23,-1936549402025,15,5193409212280,47,5,1,1954218525833,0,1,15,9821711353180,63,6,1,915536683377,0,2,47,6232091054736,31,11786053623816,79,5,1,3051426776471,0,1,15,4335670099990,95,6,1,2012744934015,0,2,79,6232091054736,31,5202804119988,111,6,1,1087084505835,0,2,79,11786053623816])) ++ (([47,5202804119988,127,7,1,48402663379,0,3,111,7270772897192,95,13750395894452,63,6069938139986,130,2,1,5723056036443,0,1,2,96805326758,131,3,1,3485961952630,0,2,130,6711282251439,3,145207990137,135,4,1,3482848252685,0,2,131,12454799780,7,193610653516,139,4,1,3482848252685,0,2] ++ [131,12454799780,11,193610653516,143,5,1,3870158133090,0,3,139,-1936549402025,135,-1936549402025,15,242013316895,151,5,1,2444166410229,0,2,135,5193409212280,23,242013316895,159,6,1,2831476290634,0,3,151,-2323859282430,143,6232091054736,31,290415980274,175,6,1,1905815862454,0,2,143,11786053623816,47,290415980274]) ++ ([191,7,1,867134019998,0,3,175,7270772897192,159,13750395894452,63,338818643653,207,6,1,3003024113092,0,2,143,5202804119988,79,290415980274,223,7,1,1964342270636,0,3,207,7270772897192,159,6069938139986,95,338818643653,239,7,1,1038681842456,0,3,207,13750395894452,175,6069938139986,111,338818643653,255,8] ++ [1,0,0,4,239,8309454739648,223,15714738165088,191,6937072159984,127,387221307032])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,130,131,135,139,143,151,159,175,191,207,223,239,255],30,255,-20543209091036,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3294458125938,0,11758028384344,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,130,131,135,139,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend [⟨1,1057364042125,0,9520934300531,[(0, 2237094083813)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,131,135,139,143,151,159,175,191,207,223,239,255]⟩] [⟨2,5771458699822,0,24944920306094,[(0, -2477000573884)],[2,3,7,11,15,23,31,47,63,79,95,111,127,130,131,135,139,143,151,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend [⟨3,3534364616009,0,20470732138468,[(2, 4474188167626),(1, -4954001147768)],[3,7,11,15,23,31,47,63,79,95,111,127,131,135,139,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1054250342180,0,9514706900641,[(1, 6227399890)],[5,7,15,21,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3531250916064,0,20461391038633,[(5, -7431001721652),(3, 9341099835)],[7,15,23,31,47,63,79,95,111,127,135,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨6,3531250916064,0,20961722333314,[(3, 9341099835)],[11,15,31,47,63,79,95,111,127,139,143,159,175,191,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨7,3918560796469,0,22510961854934,[(11, -1549239521620),(7, -1549239521620)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩] (List.replicate 5 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,15568499724,0,6398661373273,[(5, 3116045527368)],[21,23,31,63,95,127,151,159,191,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,2492569073608,0,16306663668809,[(21, -9908002295536),(7, 4154727369824)],[23,31,63,95,127,151,159,191,223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2879878954013,0,18243213070834,[(23, -1936549402025),(15, 5193409212280)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨11,1954218525833,0,12689250501754,[(15, 9821711353180)],[47,63,111,127,175,191,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨12,915536683377,0,6457159447018,[(47, 6232091054736),(31, 11786053623816)],[63,127,191,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,3051426776471,0,19444047828040,[(15, 4335670099990)],[79,95,111,127,207,223,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,2012744934015,0,14137617201484,[(79, 6232091054736),(31, 5202804119988)],[95,127,223,255]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1087084505835,0,7657994204224,[(79, 11786053623816),(47, 5202804119988)],[111,127,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,48402663379,0,387221307032,[(111, 7270772897192),(95, 13750395894452),(63, 6069938139986)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨17,5723056036443,0,30280755035505,[(2, 96805326758)],[130,131,135,139,143,151,159,175,191,207,223,239,255]⟩]) (HAppend.hAppend [⟨18,3485961952630,0,23569472784066,[(130, 6711282251439),(3, 145207990137)],[131,135,139,143,151,159,175,191,207,223,239,255]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3482848252685,0,23557017984286,[(131, 12454799780),(7, 193610653516)],[135,143,151,159,175,191,207,223,239,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨20,3482848252685,0,24057349278967,[(131, 12454799780),(11, 193610653516)],[139,143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,3870158133090,0,25993898680992,[(139, -1936549402025),(135, -1936549402025),(15, 242013316895)],[143,159,175,191,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,2444166410229,0,18363608772006,[(135, 5193409212280),(23, 242013316895)],[151,159,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,2831476290634,0,20687468054436,[(151, -2323859282430),(143, 6232091054736),(31, 290415980274)],[159,191,223,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,1905815862454,0,14207845057176,[(143, 11786053623816),(47, 290415980274)],[175,191,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨25,867134019998,0,6937072159984,[(175, 7270772897192),(159, 13750395894452),(63, 338818643653)],[191,255]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,3003024113092,0,22059850634100,[(143, 5202804119988),(79, 290415980274)],[207,223,239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨27,1964342270636,0,15714738165088,[(207, 7270772897192),(159, 6069938139986),(95, 338818643653)],[223,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨28,1038681842456,0,8309454739648,[(207, 13750395894452),(175, 6069938139986),(111, 338818643653)],[239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨29,0,0,0,[(239, 8309454739648),(223, 15714738165088),(191, 6937072159984),(127, 387221307032)],[255]⟩]))))))).toArray,[1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,130,131,135,139,143,151,159,175,191,207,223,239]⟩
def initial : Sparse.Cells := [(29, 230, 554537748784332),(28, 52, -269074163986284),(27, 70, -831423686175533),(26, 21, -371539381886725),(25, 70, -343166014641623),(24, 21, -238777183559527),(23, 35, -633396719615055),(22, 10, -172645490686815),(21, 16, -360862680365538),(20, 5, -99090713504977),(19, 6, -124627992180446),(18, 3, -57727843758734),(17, 1, -22923404338162),(16, 38, -34231165296180),(15, 10, -78372799699760),(14, 14, -196365111425437),(13, 5, -95373647342365),(12, 14, -109685659625035),(11, 5, -67943441076415),(10, 9, -178977156436644),(9, 4, -80146007047629),(8, 1, -15183842079965),(7, 5, -117051997842315),(6, 2, -41787455452615),(5, 3, -67518344781600),(4, 1, -18299887607333),(3, 2, -41806137652285),(2, 1, -23020209664920),(1, 1, -18306115007223),(0, 1, -20543209091036)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,16,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,6,[]⟩,⟨7,2,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩,⟨21,4,[]⟩,⟨23,3,[]⟩,⟨31,0,[]⟩,⟨47,5,[4]⟩,⟨63,11,[2,3,4,5,6,7,8,9,10]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,5,[2,3,4]⟩,⟨127,10,[1,2,3,4,5,6,7,8,9]⟩,⟨130,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07139

namespace NOTTKernel.R07139
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07139

namespace NOTTKernel.R07139
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07139

namespace NOTTKernel.R07139
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07139

namespace NOTTKernel.R07139
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07139

namespace NOTTKernel.R07139
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07139

namespace NOTTKernel.R07139
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07139
