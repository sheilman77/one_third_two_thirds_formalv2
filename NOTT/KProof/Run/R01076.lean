import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,13,95],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020041042760,[],[[171952544031400000,0,5,6],[196239884357100000,4,1,2],[19711704531190000,7,4,5],[210663515857300000,4,5,6],[144236315002000000000,5,3,6],[133634945850000000000,5,6,7],[98119942178550000000,25,7,20,173],[25051303450000000,1,0],[25051303450000000,1,1],[25051303450000000,1,2],[25051303450000000,1,3],[25051303450000000,1,4],[25051303450000000,1,5],[25051303450000000,1,6],[25051303450000000,1,7]]⟩
def wire : List Int := (([8,4,-15426853397026,23,0,0,0,2125302522139,0,0,1,1,1,2409896342608,0,1,0,-284593820469,2,1,1,17535912412,0,1,0,2107766609727,3,2,1,302129732881,0,2,2,-569187640938,1,4215533219454,5,2,1,4226927420023,0,1,1,-3634062154830,7,3,1,2762458265963] ++ [0,2,5,4393407462180,3,-7380985599246,9,2,1,2118918582259,0,1,1,581955520698,11,3,1,11151972532,0,2,9,6323299829181,3,872933281047,13,3,1,4222947645069,0,2,9,-6312087188430,5,11939324862,15,4,1,2758478491009,0,3,13,5857876616240,11,-10989306073908,7,15919099816,23,4]) ++ ([1,298848266377,0,1,7,9854439998344,31,5,1,294868491423,0,2,23,19898874770,15,12318049997930,39,4,1,2471125390620,0,1,7,1165331501372,47,5,1,2467145615666,0,2,39,19898874770,15,1456664376715,55,5,1,7515391034,0,2,39,12318049997930,23,1456664376715,63,6,1,3535616080] ++ ([0,3,55,23878649724,47,14781659997516,31,1747997252058,77,4,1,6050681057055,0,1,13,-5591408207630,79,5,1,4586211902995,0,2,77,7322345770300,15,-7419141619616,95,6,1,2122601903409,0,2,79,14781659997516,31,-9246875031602,111,6,1,4294879027652,0,2,79,1747997252058,47,-10966400471916,127,7] ++ [1,1831269028066,0,3,111,17245269997102,95,2039330127401,63,-12794133883902,223,7,1,291332875343,0,1,95,12818883196462,255,8,1,0,0,2,223,2330663002744,127,14650152224528])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,223,255],23,255,-15426853397026,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2125302522139,0,7344271766542,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,223,255]⟩] [⟨1,2409896342608,0,10021226017207,[(0, -284593820469)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,223,255]⟩]) (HAppend.hAppend [⟨2,17535912412,0,5236505156815,[(0, 2107766609727)],[2,3,7,11,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend [⟨3,302129732881,0,5805692797753,[(2, -569187640938),(1, 4215533219454)],[3,7,11,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4226927420023,0,17584408827589,[(1, -3634062154830)],[5,7,13,15,23,31,39,47,55,63,77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,2762458265963,0,13191001365409,[(5, 4393407462180),(3, -7380985599246)],[7,15,23,31,39,47,55,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,2118918582259,0,11256059345887,[(1, 581955520698)],[9,11,13,15,31,47,63,77,79,95,111,127,223,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,11151972532,0,4932759516706,[(9, 6323299829181),(3, 872933281047)],[11,15,31,47,63,79,95,111,127,223,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,4222947645069,0,21779942206854,[(9, -6312087188430),(5, 11939324862)],[13,15,31,47,63,77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,2758478491009,0,15922065590614,[(13, 5857876616240),(11, -10989306073908),(7, 15919099816)],[15,31,47,63,79,95,111,127,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,298848266377,0,3336561367065,[(7, 9854439998344)],[23,31,55,63,95,127,223,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨11,294868491423,0,3604015592684,[(23, 19898874770),(15, 12318049997930)],[31,63,95,127,223,255]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,2471125390620,0,14197946988280,[(7, 1165331501372)],[39,47,55,63,111,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,2467145615666,0,16637678338142,[(39, 19898874770),(15, 1456664376715)],[47,63,111,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,7515391034,0,1879896990350,[(39, 12318049997930),(23, 1456664376715)],[55,63,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,3535616080,0,1856018340626,[(55, 23878649724),(47, 14781659997516),(31, 1747997252058)],[63,127,255]⟩]) (HAppend.hAppend (List.replicate 13 (default : Site)) (HAppend.hAppend [⟨16,6050681057055,0,37253551967022,[(13, -5591408207630)],[77,79,95,111,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨17,4586211902995,0,29931206196722,[(77, 7322345770300),(15, -7419141619616)],[79,95,111,127,223,255]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨18,2122601903409,0,15149546199206,[(79, 14781659997516),(31, -9246875031602)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,4294879027652,0,31895422221630,[(79, 1747997252058),(47, -10966400471916)],[111,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,1831269028066,0,14650152224528,[(111, 17245269997102),(95, 2039330127401),(63, -12794133883902)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨21,291332875343,0,2330663002744,[(95, 12818883196462)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,0,0,0,[(223, 2330663002744),(127, 14650152224528)],[255]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,77,79,95,111,127,223]⟩
def initial : Sparse.Cells := [(22, 91, 178851011558705),(21, 21, -7344393721573),(20, 70, -888259173494306),(19, 21, -538750758605945),(18, 21, -276540940847275),(17, 10, -246188738653479),(16, 2, -51957965347950),(15, 28, -119708327906393),(14, 6, -35813065446747),(13, 11, -189411587281970),(12, 3, -51602267030799),(11, 11, -76453176821334),(10, 3, -25534941539883),(9, 8, -149522331889201),(8, 2, -40775148932690),(7, 3, -32444513731800),(6, 1, -15129491696797),(5, 3, -55098261534915),(4, 1, -19345509372325),(3, 2, -25384188426278),(2, 1, -13319086787299),(1, 1, -15711447217495),(0, 1, -15426853397026)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,46,[]⟩]
def batchB001 : List Choice := [⟨2,142,[]⟩]
def batchB002 : List Choice := [⟨3,69,[]⟩]
def batchB003 : List Choice := [⟨5,26,[]⟩,⟨7,24,[]⟩,⟨9,9,[]⟩,⟨11,7,[]⟩,⟨13,7,[]⟩,⟨15,6,[]⟩]
def batchB009 : List Choice := [⟨23,20,[]⟩,⟨31,4,[]⟩,⟨39,6,[]⟩,⟨47,2,[]⟩,⟨55,4,[]⟩,⟨63,1,[]⟩,⟨77,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB002 (HAppend.hAppend batchB003 batchB009)))⟩
end NOTTKernel.R01076

namespace NOTTKernel.R01076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01076

namespace NOTTKernel.R01076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01076

namespace NOTTKernel.R01076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01076

namespace NOTTKernel.R01076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01076

namespace NOTTKernel.R01076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 17, 1422308278662087935755804486797879030954391765389023024527977218143050325195294238807599520577619897360996291535747289789673882583560763171766534720500144628311282670314345492165106286449322403884750140012495747311627766049362873074608353877973929335631648317093441746961595380126718289906488682245099922423497091870506500435551930652066811377829211330441407191829502002874578393794207183694472900315371873538501382932754953449250828629668011760861680647360719943534780251004352813778407998565660048894834583673630414633860432758614001758491693618377332504049587977667058786229103519556478481498320761303062)] 11 81813550465121074656927472544651266)]
theorem rootB001 : Sparse.beginGate view 2 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(18014398509481984, 8, 7578235428784493177616257646717982868340024440722565098893119028663858052794307914400248526484812389284453226032765835256804342645651216070331169285288981687607660864961895989235273667201938724479780621860784030944679435273263866423816992707748482080574027111995077493555331859099670)] 4 541396629527),(Sparse.frame 126 [(18014398509481984, 14, 6037122412798178122643167514951682738464697309355782640780947783613005445332747115941705079664117584433549733223603919753095550958688174145991178303723818294631485876950492085108482313952593711122160318016623037622378119277748275620123314606476744482237237818578273906306844043748291475698603853381184171550212871843210986320050165357896578863269677543089774834944560404971723956891982825467539732433756464141521975735052025025366741595820977941928478194957766153335293457550984737554780822888742934)] 5 1108780364412959),(Sparse.frame 127 [(18014398509481984, 17, 1422308278662087935755804486797879030954391765389023024527977218143050325195294238807599520577619897360996291535747289789673882583560763171766534720500144628311282670314345492165106286449322403884750140012495747311627766049362873074608353877973929335631648317093441746961595380126718289906488682245099922423497091870506500435551930652066811377829211330441407191829502002874578393794207183694472900315371873538501382932754953449250828629668011760861680647360719943534780251004352813778407998565660048894834583673630414633860432758614001758491693618377332504049587977667058786229103519556478481498320761303062)] 8 9524350807201242383677451)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 142 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 46 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01076

namespace NOTTKernel.R01076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R01076

namespace NOTTKernel.R01076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01076

namespace NOTTKernel.R01076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01076

namespace NOTTKernel.R01076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01076

namespace NOTTKernel.R01076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB002 (Sparse.both passB003 passB009)))
end NOTTKernel.R01076

namespace NOTTKernel.R01076
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,13,95],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01076
