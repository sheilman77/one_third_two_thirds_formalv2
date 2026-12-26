import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,2,31,31,255],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004492327662,[],[[800050507491600000,0,1,2],[9997474625420000,7,6,7],[5835021323520000000,1,8],[416744477708000000000,5,7,8],[4991475180000000,1,0],[4991475180000000,1,1],[4991475180000000,1,2],[4991475180000000,1,3],[4991475180000000,1,4],[4991475180000000,1,5],[4991475180000000,1,6],[4991475180000000,1,7]]⟩
def wire : List Int := (([9,2,-8405184813169,28,0,0,0,587495312495,0,0,1,1,0,586996164977,0,1,0,499147518,2,1,1,586996164977,0,1,0,499147518,3,2,1,586497017459,0,2,2,998295036,1,998295036,5,2,1,586497017459,0,1,1,8001503369952,7,3,1,585997869941] ++ ([0,2,5,1497442554,3,1497442554,9,2,1,586497017459,0,1,1,998295036,11,3,1,585997869941,0,2,9,1497442554,3,1497442554,13,3,1,585997869941,0,2,9,8002002517470,5,1497442554,15,4,1,585498722423,0,3,13,1996590072,11,1996590072,7,1996590072,21,3] ++ [1,585997869941,0,1,5,1497442554,23,4,1,585498722423,0,2,21,1996590072,7,1996590072,29,4,1,585498722423,0,2,21,1996590072,13,1996590072,31,5,1,1250231284428,0,3,29,-3323662810025,23,-3323662810025,15,-3323662810025,34,2,1,586497017459,0,1,2,998295036,35,3])) ++ ([1,585997869941,0,2,34,1497442554,3,1497442554,39,4,1,585498722423,0,2,35,1996590072,7,1996590072,43,4,1,585498722423,0,2,35,1996590072,11,1996590072,47,5,1,584999574905,0,3,43,2495737590,39,2495737590,15,2495737590,55,5,1,584999574905,0,2,39,2495737590] ++ ([23,2495737590,63,6,1,1249732136910,0,3,55,-3988395372030,47,-3988395372030,31,2994885108,95,6,1,1497442554,0,1,31,7492403051244,127,7,1,998295036,0,2,95,3494032626,63,8741136893118,159,6,1,1415990644036,0,1,31,-994556157648,191,7,1,1415491496518,0,2,159,3494032626] ++ [63,-1160315517256,223,7,1,167256802162,0,2,159,8741136893118,95,-1160315517256,255,8,1,166757654644,0,3,223,3993180144,191,9989870734992,127,-1326074876864,511,9,1,0,0,1,255,1500818891796])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,34,35,39,43,47,55,63,95,127,159,191,223,255,511],28,511,-8405184813169,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,587495312495,0,4351969763957,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,34,35,39,43,47,55,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend [⟨1,586996164977,0,4351470616439,[(0, 499147518)],[1,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,95,127,159,191,223,255,511]⟩] [⟨2,586996164977,0,4351470616439,[(0, 499147518)],[2,3,7,11,15,23,31,34,35,39,43,47,55,63,95,127,159,191,223,255,511]⟩])) (HAppend.hAppend [⟨3,586497017459,0,4350472321403,[(2, 998295036),(1, 998295036)],[3,7,11,15,23,31,35,39,43,47,55,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,586497017459,0,4350472321403,[(1, 8001503369952)],[5,7,13,15,21,23,29,31,39,47,55,63,95,127,159,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,585997869941,0,4348974878849,[(5, 1497442554),(3, 1497442554)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,586497017459,0,4350472321403,[(1, 998295036)],[9,11,13,15,29,31,43,47,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,585997869941,0,4348974878849,[(9, 1497442554),(3, 1497442554)],[11,15,31,43,47,63,95,127,159,191,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,585997869941,0,4348974878849,[(9, 8002002517470),(5, 1497442554)],[13,15,29,31,47,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,585498722423,0,4346978288777,[(13, 1996590072),(11, 1996590072),(7, 1996590072)],[15,31,47,63,95,127,159,191,223,255,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨10,585997869941,0,4348974878849,[(5, 1497442554)],[21,23,29,31,55,63,95,127,159,191,223,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨11,585498722423,0,4346978288777,[(21, 1996590072),(7, 1996590072)],[23,31,55,63,95,127,159,191,223,255,511]⟩] (List.replicate 5 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,585498722423,0,4346978288777,[(21, 1996590072),(13, 1996590072)],[29,31,63,95,127,159,191,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨13,1250231284428,0,7670641098802,[(29, -3323662810025),(23, -3323662810025),(15, -3323662810025)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 2 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,586497017459,0,4933475306236,[(2, 998295036)],[34,35,39,43,47,55,63,127,191,255,511]⟩] (HAppend.hAppend [⟨15,585997869941,0,4931977863682,[(34, 1497442554),(3, 1497442554)],[35,39,43,47,55,63,127,191,255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨16,585498722423,0,4929981273610,[(35, 1996590072),(7, 1996590072)],[39,47,55,63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,585498722423,0,4929981273610,[(35, 1996590072),(11, 1996590072)],[43,47,63,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨18,584999574905,0,4927485536020,[(43, 2495737590),(39, 2495737590),(15, 2495737590)],[47,63,127,191,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨19,584999574905,0,4927485536020,[(39, 2495737590),(23, 2495737590)],[55,63,127,191,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨20,1249732136910,0,8915880908050,[(55, -3988395372030),(47, -3988395372030),(31, 2994885108)],[63,127,191,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨21,1497442554,0,178238047558,[(31, 7492403051244)],[95,127,223,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,998295036,0,174744014932,[(95, 3494032626),(63, 8741136893118)],[127,255,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,1415990644036,0,10245948965058,[(31, -994556157648)],[159,191,223,255,511]⟩] (List.replicate 31 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨24,1415491496518,0,11490689626788,[(159, 3494032626),(63, -1160315517256)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,167256802162,0,1504812071940,[(159, 8741136893118),(95, -1160315517256)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,166757654644,0,1500818891796,[(223, 3993180144),(191, 9989870734992),(127, -1326074876864)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨27,0,0,0,[(255, 1500818891796)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,34,35,39,43,47,55,63,95,127,159,191,223,255]⟩
def initial : Sparse.Cells := [(27, 150, 92768420530812),(26, 150, -132354413238588),(25, 30, -12527579199894),(24, 60, -606322063765452),(23, 15, -126772143985602),(22, 60, -33452317165242),(21, 15, 532244147778),(20, 45, -427388131992720),(19, 10, -59975460779242),(18, 20, -135951931708316),(17, 6, -50401160027934),(16, 6, -42400654953018),(15, 3, -25206569784183),(14, 1, -8403687370615),(13, 15, -111853801620882),(12, 3, -1199064789219),(11, 4, -17599763202124),(10, 1, -401684853145),(9, 8, -43200031479164),(8, 2, -803369706290),(7, 3, -25206569784183),(6, 1, -8403687370615),(5, 3, -17206064709267),(4, 1, -403182295699),(3, 2, -16807374741230),(2, 1, -8404685665651),(1, 1, -8404685665651),(0, 1, -8405184813169)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,143,[]⟩]
def batchB001 : List Choice := [⟨3,49,[]⟩,⟨5,6,[]⟩,⟨7,6,[]⟩,⟨9,13,[]⟩,⟨11,12,[]⟩,⟨13,3,[]⟩]
def batchB007 : List Choice := [⟨15,2,[]⟩,⟨21,0,[]⟩,⟨23,2,[]⟩,⟨29,0,[]⟩,⟨31,0,[]⟩,⟨34,34,[]⟩,⟨35,25,[]⟩,⟨39,5,[]⟩,⟨43,4,[]⟩,⟨47,3,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩]
def batchB024 : List Choice := [⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB007 batchB024))⟩
end NOTTKernel.R03143

namespace NOTTKernel.R03143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03143

namespace NOTTKernel.R03143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03143

namespace NOTTKernel.R03143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03143

namespace NOTTKernel.R03143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(9007199254740992, 21, 74168242700125547960861671079395886385416369539856850071482296910448268124313474477081411159857875989536110077156346022447306942156947413476258001725255729478786910344903851780375317097587141615647278524442718139797202971198903656803456204412642241032856309078478705285246538181940742096057909010156724377446024615886015592204402233997569239632048659244988326346814410722336761881918174893644548149866462306755705492775108363996802031234237701198153204901861083939343035680379354801727883353559684976313411419189647937272856985820672834358188138803601176009063063949954040960287639973479484427534292655998032941457792256296358158265766694961265608644050535875538832084782678130486312052243692632467355236300038626304095225804312346451995)] 16 5941712773378749758477563596216899810979070787721218)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(18014398509481984, 13, 1926907245526373101602339919861195739074910551704520470585301300722556569330773671620484956873375865485686112049316226301542582198513390685095717283416320717227846782423895389038382204941868529395577214399535669274089272072188791542352462075373422274001600022131211155718736965304804695409376190944212216266236733795349067720977971574832814602403687770799922005695796088261065423291257087852908163271231668330007228053258296847029335387333529442957352638666178587)] 5 2235023935764523),(Sparse.frame 127 [(9007199254740992, 21, 74168242700125547960861671079395886385416369539856850071482296910448268124313474477081411159857875989536110077156346022447306942156947413476258001725255729478786910344903851780375317097587141615647278524442718139797202971198903656803456204412642241032856309078478705285246538181940742096057909010156724377446024615886015592204402233997569239632048659244988326346814410722336761881918174893644548149866462306755705492775108363996802031234237701198153204901861083939343035680379354801727883353559684976313411419189647937272856985820672834358188138803601176009063063949954040960287639973479484427534292655998032941457792256296358158265766694961265608644050535875538832084782678130486312052243692632467355236300038626304095225804312346451995)] 12 337747267927781522216580674251923699727)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 143 :=
  Sparse.segment view sB000P00000_1 96 [] [] 47 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03143

namespace NOTTKernel.R03143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03143

namespace NOTTKernel.R03143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03143

namespace NOTTKernel.R03143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03143

namespace NOTTKernel.R03143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB024 : batchB024.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03143

namespace NOTTKernel.R03143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB007 passB024))
end NOTTKernel.R03143

namespace NOTTKernel.R03143
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,2,31,31,255],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03143
