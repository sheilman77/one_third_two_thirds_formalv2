import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06912
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,7,11,2],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005791190286,[],[[423047653051900000,0,4,5],[15245547532840000,7,0,1],[130997900947400000,4,5,6],[14104349534370000,7,6,7],[76227737664200000000,25,7,20,173],[7238987860000000,1,0],[7238987860000000,1,1],[7238987860000000,1,2],[7238987860000000,1,3],[7238987860000000,1,4],[7238987860000000,1,5],[7238987860000000,1,6],[7238987860000000,1,7]]⟩
def wire : List Int := ((([8,1,-12852008760855,36,0,0,0,1909274027498,0,0,1,1,1,5067291500,0,1,0,1904206735998,2,1,1,3783668489673,0,1,0,-1874394462175,3,2,1,1879461753675,0,2,2,3808413471996,1,-3748788924350,5,2,1,4343392714,0,1,1,1447797572,7,3,1,1974104326779] ++ [0,2,5,-5909282802195,3,-283927719312,11,3,1,1974104326779,0,1,3,-283927719312,15,4,1,2068746899883,0,2,11,-378570292416,7,-378570292416,21,3,1,3619493928,0,1,5,2171696358,23,4,1,1973380427993,0,2,21,-7879043736260,7,2895595144,31,5,1,2068023001097,0,2]) ++ ([23,-473212865520,15,3619493930,39,4,1,568034946630,0,1,7,9854754051115,47,5,1,662677519734,0,2,39,-473212865520,15,11260823431264,55,5,1,567311047844,0,2,39,3619493930,23,7030346900745,63,6,1,661953620948,0,3,55,-567855438624,47,4343392716,31,8436416280894,75,4,1,1426994404464] ++ [0,1,11,2188439689260,79,5,1,1521636977568,0,2,75,-473212865520,15,2735549611575,95,6,1,1520913078782,0,2,79,4343392716,31,3282659533890,111,6,1,115567597419,0,2,79,12666892811413,47,3282659533890,127,7,1,114843698633,0,3,111,5067291502,95,9842485661043,63,3829769456205,130,2])) ++ (([1,3668824791040,0,1,2,229687397266,131,3,1,1764618055042,0,2,130,5712620207994,3,344531095899,135,4,1,1859260628146,0,2,131,-378570292416,7,459374794532,139,4,1,1859260628146,0,2,131,-378570292416,11,459374794532,143,5,1,1953903201250,0,3,139,-473212865520,135,-473212865520,15,574218493165] ++ [151,5,1,1858536729360,0,2,135,3619493930,23,574218493165,159,6,1,1953179302464,0,3,151,-567855438624,143,4343392716,31,689062191798,167,5,1,453191247997,0,2,135,11260823431264,39,574218493165,175,6,1,547833821101,0,3,167,-567855438624,143,12666892811413,47,689062191798,183,6,1,452467349211]) ++ ([0,3,167,4343392716,151,8436416280894,55,689062191798,191,7,1,547109922315,0,4,183,-662498011728,175,5067291502,159,9842485661043,63,803905890431,203,5,1,1312150705831,0,2,139,2735549611575,75,574218493165,207,6,1,1406793278935,0,3,203,-567855438624,143,3282659533890,79,689062191798,223,7,1,1406069380149] ++ [0,3,207,5067291502,159,3829769456205,95,803905890431,239,7,1,723898786,0,3,207,14072962191562,175,3829769456205,111,803905890431,255,8,1,0,0,4,239,5791190288,223,11248555041192,191,4376879378520,127,918749589064])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,130,131,135,139,143,151,159,167,175,183,191,203,207,223,239,255],36,255,-12852008760855,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1909274027498,0,5239793001058,[],[0,1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,130,131,135,139,143,151,159,167,175,183,191,203,207,223,239,255]⟩] [⟨1,5067291500,0,3335586265060,[(0, 1904206735998)],[1,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,131,135,139,143,151,159,167,175,183,191,203,207,223,239,255]⟩]) (HAppend.hAppend [⟨2,3783668489673,0,14738391855218,[(0, -1874394462175)],[2,3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,130,131,135,139,143,151,159,167,175,183,191,203,207,223,239,255]⟩] [⟨3,1879461753675,0,10929978383222,[(2, 3808413471996),(1, -3748788924350)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127,131,135,139,143,151,159,167,175,183,191,203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4343392714,0,3334138467488,[(1, 1447797572)],[5,7,15,21,23,31,39,47,55,63,79,95,111,127,135,143,151,159,167,175,183,191,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,1974104326779,0,11213906102534,[(5, -5909282802195),(3, -283927719312)],[7,15,23,31,39,47,55,63,79,95,111,127,135,143,151,159,167,175,183,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,1974104326779,0,12480805466563,[(3, -283927719312)],[11,15,31,47,63,75,79,95,111,127,139,143,159,175,191,203,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,2068746899883,0,13188554820093,[(11, -378570292416),(7, -378570292416)],[15,31,47,63,79,95,111,127,143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,3619493928,0,3331966771130,[(5, 2171696358)],[21,23,31,55,63,95,127,151,159,183,191,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,1973380427993,0,11211010507390,[(21, -7879043736260),(7, 2895595144)],[23,31,55,63,95,127,151,159,183,191,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,2068023001097,0,13184935326163,[(23, -473212865520),(15, 3619493930)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,568034946630,0,3619143749089,[(7, 9854754051115)],[39,47,55,63,111,127,167,175,183,191,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,662677519734,0,4092356614609,[(39, -473212865520),(15, 11260823431264)],[47,63,111,127,175,191,239,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,567311047844,0,4180663606645,[(39, 3619493930),(23, 7030346900745)],[55,63,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,661953620948,0,4748519045269,[(55, -567855438624),(47, 4343392716),(31, 8436416280894)],[63,127,191,255]⟩]) (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨15,1426994404464,0,10292365777303,[(11, 2188439689260)],[75,79,95,111,127,203,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,1521636977568,0,10765578642823,[(75, -473212865520),(15, 2735549611575)],[79,95,111,127,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,1520913078782,0,10761235250107,[(79, 4343392716),(31, 3282659533890)],[95,127,223,255]⟩] (List.replicate 15 (default : Site)))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,115567597419,0,809697080719,[(79, 12666892811413),(47, 3282659533890)],[111,127,239,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,114843698633,0,918749589064,[(111, 5067291502),(95, 9842485661043),(63, 3829769456205)],[127,255]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨20,3668824791040,0,17488467057194,[(2, 229687397266)],[130,131,135,139,143,151,159,167,175,183,191,203,207,223,239,255]⟩] [⟨21,1764618055042,0,11775846849200,[(130, 5712620207994),(3, 344531095899)],[131,135,139,143,151,159,167,175,183,191,203,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,1859260628146,0,12154417141616,[(131, -378570292416),(7, 459374794532)],[135,143,151,159,167,175,183,191,207,223,239,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨23,1859260628146,0,13421316505645,[(131, -378570292416),(11, 459374794532)],[139,143,159,175,191,203,207,223,239,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,1953903201250,0,14223708432279,[(139, -473212865520),(135, -473212865520),(15, 574218493165)],[143,159,175,191,207,223,239,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,1858536729360,0,12150797647686,[(135, 3619493930),(23, 574218493165)],[151,159,183,191,223,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨26,1953179302464,0,14219365039563,[(151, -567855438624),(143, 4343392716),(31, 689062191798)],[159,191,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨27,453191247997,0,3267705207869,[(135, 11260823431264),(39, 574218493165)],[167,175,183,191,239,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨28,547833821101,0,3835560646493,[(167, -567855438624),(143, 12666892811413),(47, 689062191798)],[175,191,239,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨29,452467349211,0,3714381366792,[(167, 4343392716),(151, 8436416280894),(55, 689062191798)],[183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨30,547109922315,0,4376879378520,[(183, -662498011728),(175, 5067291502),(159, 9842485661043),(63, 803905890431)],[191,255]⟩] (List.replicate 11 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨31,1312150705831,0,10685766894070,[(139, 2735549611575),(75, 574218493165)],[203,207,223,239,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨32,1406793278935,0,11253622332694,[(203, -567855438624),(143, 3282659533890),(79, 689062191798)],[207,223,239,255]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨33,1406069380149,0,11248555041192,[(207, 5067291502),(159, 3829769456205),(95, 803905890431)],[223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨34,723898786,0,5791190288,[(207, 14072962191562),(175, 3829769456205),(111, 803905890431)],[239,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨35,0,0,0,[(239, 5791190288),(223, 11248555041192),(191, 4376879378520),(127, 918749589064)],[255]⟩])))))))).toArray,[1,2,3,5,7,11,15,21,23,31,39,47,55,63,75,79,95,111,127,130,131,135,139,143,151,159,167,175,183,191,203,207,223,239]⟩
def initial : Sparse.Cells := [(35, 332, 344038692965815),(34, 78, 204318216301428),(33, 81, -822713831381017),(32, 30, -303966873823401),(31, 7, -67088383269402),(30, 118, -445458765941439),(29, 26, -114698273132561),(28, 33, -57383993556942),(27, 9, -20691488736131),(26, 35, -480349418456149),(25, 10, -136039295502070),(24, 16, -210061895165657),(23, 5, -60109011553262),(22, 6, -76505273788210),(21, 3, -33709614126213),(20, 1, -14496715825764),(19, 55, -70694591256053),(18, 15, 5039237523681),(17, 16, -185453983060598),(16, 7, -80187595202800),(15, 2, -21805556760345),(14, 24, -139750092617274),(13, 7, -47194177580330),(12, 8, -29702693224530),(11, 3, -13473811015000),(10, 9, -134840727411820),(9, 4, -61852612650100),(8, 1, -10944182530927),(7, 5, -71113360769290),(6, 2, -26182436138865),(5, 3, -43038073168345),(4, 1, -10946354227285),(3, 2, -25614580700241),(2, 1, -14726403223030),(1, 1, -10947802024857),(0, 1, -12852008760855)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,40,[]⟩,⟨2,6,[]⟩,⟨3,5,[]⟩,⟨5,25,[]⟩,⟨7,4,[]⟩,⟨11,0,[]⟩,⟨15,0,[]⟩]
def batchB007 : List Choice := [⟨21,22,[9,12,13,18,19]⟩,⟨23,12,[9]⟩,⟨31,4,[]⟩,⟨39,4,[]⟩,⟨47,0,[]⟩,⟨55,10,[6,7,8]⟩,⟨63,4,[2,3]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,2,[]⟩,⟨111,0,[]⟩,⟨127,3,[1,2]⟩,⟨130,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,2,[]⟩,⟨159,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,1,[]⟩,⟨191,0,[]⟩,⟨203,0,[]⟩,⟨207,0,[]⟩,⟨223,0,[]⟩,⟨239,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB007)⟩
end NOTTKernel.R06912

namespace NOTTKernel.R06912
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06912

namespace NOTTKernel.R06912
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06912

namespace NOTTKernel.R06912
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06912

namespace NOTTKernel.R06912
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06912

namespace NOTTKernel.R06912
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06912

namespace NOTTKernel.R06912
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB007)
end NOTTKernel.R06912

namespace NOTTKernel.R06912
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,7,11,2],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06912
