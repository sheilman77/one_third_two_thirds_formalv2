import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,31,37],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10030173396896,[],[[304490646666200000,4,1,2],[31460013077690000,7,4,5],[562483673846000000000,5,5,7],[33154545890000000,25,6,20000,159707],[129175881696150000000,25,7,20,173],[37716746120000000,1,0],[37716746120000000,1,1],[37716746120000000,1,2],[37716746120000000,1,3],[37716746120000000,1,4],[37716746120000000,1,5],[37716746120000000,1,6],[37716746120000000,1,7]]⟩
def wire : List Int := (([8,4,-25587002249161,27,0,0,0,3498451139389,0,0,1,1,1,3716348655550,0,1,0,-217897516161,2,1,1,228103807343,0,1,0,3270347332046,3,2,1,446001323504,0,2,2,-435795032322,1,6540694664092,5,2,1,7880236555720,0,1,1,-8327775800340,7,3,1,4609889223674] ++ ([0,2,5,9811041996138,3,-12491663700510,9,2,1,3712576980938,0,1,1,7543349224,11,3,1,442229648892,0,2,9,9811041996138,3,11315023836,13,3,1,7876464881108,0,2,9,-12491663700510,5,11315023836,15,4,1,4606117549062,0,3,13,13081389328184,11,-16655551600680,7,15086698448,23,4] ++ [1,678177616248,0,1,7,15726846429704,31,5,1,674405941636,0,2,23,18858373060,15,19658558037130,37,3,1,9897498841185,0,1,5,-6051786856395,39,4,1,6627151509139,0,2,37,13081389328184,7,-8069049141860,45,4,1,9893727166573,0,2,37,15086698448,13,-8069049141860,47,5,1,6623379834527])) ++ ([0,3,45,16351736660230,39,18858373060,15,-10086311427325,55,5,1,2695439901713,0,2,39,19658558037130,23,-10086311427325,63,6,1,2691668227101,0,3,55,22630047672,47,23590269644556,31,-12103573712790,95,6,1,7543349224,0,1,31,4001175554472,127,7,1,2024805634689,0,2,95,-14120835998255,63,4668038146884] ++ ([165,4,1,7872693206496,0,1,37,8099222538756,167,5,1,4602345874450,0,2,165,16351736660230,39,10124028173445,173,5,1,7868921531884,0,2,165,18858373060,45,10124028173445,175,6,1,4598574199838,0,3,173,19622083992276,167,22630047672,47,12148833808134,183,6,1,670634267024,0,2,167,23590269644556] ++ [55,12148833808134,191,7,1,666862592412,0,3,183,26401722284,175,27521981251982,63,14173639442823,255,8,1,0,0,2,191,5334900739296,127,16198445077512])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,165,167,173,175,183,191,255],27,255,-25587002249161,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3498451139389,0,11927658393739,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,165,167,173,175,183,191,255]⟩] (HAppend.hAppend [⟨1,3716348655550,0,15633800758107,[(0, -217897516161)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,165,167,173,175,183,191,255]⟩] [⟨2,228103807343,0,8657311061693,[(0, 3270347332046)],[2,3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩])) (HAppend.hAppend [⟨3,446001323504,0,9093106094015,[(2, -435795032322),(1, 6540694664092)],[3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,7880236555720,0,31635531432631,[(1, -8327775800340)],[5,7,13,15,23,31,37,39,45,47,55,63,95,127,165,167,173,175,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4609889223674,0,21824489436493,[(5, 9811041996138),(3, -12491663700510)],[7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3712576980938,0,18892833066317,[(1, 7543349224)],[9,11,13,15,31,45,47,63,95,127,173,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,442229648892,0,9081791070179,[(9, 9811041996138),(3, 11315023836)],[11,15,31,47,63,95,127,175,191,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,7876464881108,0,38818731999043,[(9, -12491663700510),(5, 11315023836)],[13,15,31,45,47,63,95,127,173,175,191,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,4606117549062,0,25737342670859,[(13, 13081389328184),(11, -16655551600680),(7, 15086698448)],[15,31,47,63,95,127,175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,678177616248,0,6097643006789,[(7, 15726846429704)],[23,31,55,63,95,127,183,191,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,674405941636,0,6078784633729,[(23, 18858373060),(15, 19658558037130)],[31,63,95,127,191,255]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,9897498841185,0,50250083635028,[(5, -6051786856395)],[37,39,45,47,55,63,127,165,167,173,175,183,191,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,6627151509139,0,37168694306844,[(37, 13081389328184),(7, -8069049141860)],[39,47,55,63,127,167,175,183,191,255]⟩] (List.replicate 5 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,9893727166573,0,59450546486905,[(37, 15086698448),(13, -8069049141860)],[45,47,63,127,173,175,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨15,6623379834527,0,43098809826675,[(45, 16351736660230),(39, 18858373060),(15, -10086311427325)],[47,63,127,175,191,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨16,2695439901713,0,17510136269714,[(39, 19658558037130),(23, -10086311427325)],[55,63,127,183,191,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,2691668227101,0,19508540182119,[(55, 22630047672),(47, 23590269644556),(31, -12103573712790)],[63,127,191,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨18,7543349224,0,2077609079257,[(31, 4001175554472)],[95,127,255]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨19,2024805634689,0,16198445077512,[(95, -14120835998255),(63, 4668038146884)],[127,255]⟩] (List.replicate 37 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,7872693206496,0,45303308766366,[(37, 8099222538756)],[165,167,173,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨21,4602345874450,0,28951572106136,[(165, 16351736660230),(39, 10124028173445)],[167,175,183,191,255]⟩])) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨22,7868921531884,0,52478965983554,[(165, 18858373060),(45, 10124028173445)],[173,175,191,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,4598574199838,0,32856881991278,[(173, 19622083992276),(167, 22630047672),(47, 12148833808134)],[175,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨24,670634267024,0,5361302461580,[(167, 23590269644556),(55, 12148833808134)],[183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,666862592412,0,5334900739296,[(183, 26401722284),(175, 27521981251982),(63, 14173639442823)],[191,255]⟩]) (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨26,0,0,0,[(191, 5334900739296),(127, 16198445077512)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,95,127,165,167,173,175,183,191]⟩
def initial : Sparse.Cells := [(26, 113, 334370772911817),(25, 69, -58719013988191),(24, 12, -53273657596455),(23, 24, -535827876701175),(22, 4, -130412151655669),(21, 5, -117869227069955),(20, 1, -32085239883301),(19, 44, -687749947521944),(18, 11, -88274058369615),(17, 33, -598191952018696),(16, 7, -138397615406218),(15, 15, -548380491305025),(14, 3, -128717854665763),(13, 4, -142631836540664),(12, 1, -40184462422057),(11, 11, -132286989468807),(10, 3, -44141076732099),(9, 8, -245470952152928),(8, 2, -72410380658434),(7, 3, -57980339422955),(6, 1, -25797356416098),(5, 3, -91321616021211),(4, 1, -34132675565662),(3, 2, -42016655050667),(2, 1, -22316654917115),(1, 1, -25804899765322),(0, 1, -25587002249161)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,36,[]⟩]
def batchB001 : List Choice := [⟨2,121,[]⟩]
def batchB002 : List Choice := [⟨3,62,[]⟩,⟨5,12,[]⟩]
def batchB004 : List Choice := [⟨7,23,[]⟩,⟨9,12,[]⟩,⟨11,13,[]⟩,⟨13,6,[]⟩,⟨15,8,[]⟩,⟨23,14,[]⟩,⟨31,4,[]⟩,⟨37,0,[]⟩,⟨39,0,[]⟩,⟨45,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩]
def batchB019 : List Choice := [⟨165,0,[]⟩,⟨167,0,[]⟩,⟨173,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB004 batchB019)))⟩
end NOTTKernel.R00998

namespace NOTTKernel.R00998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00998

namespace NOTTKernel.R00998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00998

namespace NOTTKernel.R00998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00998

namespace NOTTKernel.R00998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00998

namespace NOTTKernel.R00998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 18, 45685493780540739429128264199066247371973286344186903700505922989146302944195561119363656507469048828092720822035279479678184285747082990136642467593586141634804206715098227907551894289693736676181372042248346889159887616222727366687775802930490573011880182684005981264631818884969540164264032923677370979688442594477591757060200205161349889272101364917489344501342401736865839003625398148702004207349179286872434236974613186259301341186455126433931437430085691173538130157926555708535980448056770989590915530588844202234156270838341385571159394688498075902096425606842681754164321664186403391727532139293809532601192869154211487770)] 10 60230431082182666362639221790722)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(18014398509481984, 10, 4953408857861608552380618399919852979901054436526044445186873753551108558449959659889730752523109992831102879522369785167663354456063223649020980495431589300341251870620352531328560732808381033781698581134293244440915679258021375518350319564527318597872605062033350798646121462495313853270243519386250318008095329472345319346923878484221964418587362390042)] 4 816173840395),(Sparse.frame 127 [(9007199254740992, 18, 45685493780540739429128264199066247371973286344186903700505922989146302944195561119363656507469048828092720822035279479678184285747082990136642467593586141634804206715098227907551894289693736676181372042248346889159887616222727366687775802930490573011880182684005981264631818884969540164264032923677370979688442594477591757060200205161349889272101364917489344501342401736865839003625398148702004207349179286872434236974613186259301341186455126433931437430085691173538130157926555708535980448056770989590915530588844202234156270838341385571159394688498075902096425606842681754164321664186403391727532139293809532601192869154211487770)] 6 3423703622171539471)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 121 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 25 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00998

namespace NOTTKernel.R00998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R00998

namespace NOTTKernel.R00998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00998

namespace NOTTKernel.R00998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00998

namespace NOTTKernel.R00998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB019 : batchB019.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00998

namespace NOTTKernel.R00998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB004 passB019)))
end NOTTKernel.R00998

namespace NOTTKernel.R00998
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,31,37],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00998
