import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,31,31,223],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10024096555963,[],[[14742310637470000,7,6,7],[1474231063747000000000,5,7,8],[3525768936253000,12,5,7],[3525768936253000000,27,9418],[26773951070000000,1,0],[26773951070000000,1,1],[26773951070000000,1,2],[26773951070000000,1,3],[26773951070000000,1,4],[26773951070000000,1,5],[26773951070000000,1,6],[26773951070000000,1,7],[26773951070000000,1,8]]⟩
def wire : List Int := (([9,6,-28056541578282,24,0,0,0,3549865492215,-21154613617518,0,1,1,0,3547188097108,-21154613617518,1,0,2677395107,2,1,1,3547188097108,0,1,0,2677395107,3,2,1,3544510702001,0,2,2,5354790214,1,5354790214,5,2,1,3544510702001,-21154613617518,1,1,5354790214,7,3,1,3541833306894] ++ [0,2,5,8032185321,3,8032185321,9,2,1,3544510702001,-21154613617518,1,1,5354790214,11,3,1,3541833306894,0,2,9,8032185321,3,8032185321,13,3,1,3541833306894,-21154613617518,2,9,8032185321,5,8032185321,15,4,1,3539155911787,0,3,13,10709580428,11,10709580428,7,10709580428,23,4]) ++ ([1,3539155911787,0,1,7,10709580428,31,5,1,5377129711322,0,2,23,-9189868997675,15,-9189868997675,39,4,1,13386975534,0,1,7,14113785325440,47,5,1,10709580427,0,2,39,13386975535,15,17642231656800,55,5,1,10709580427,0,2,39,13386975535,23,17642231656800,63,6,1,1848683379962] ++ ([0,3,55,-11027842797210,47,-11027842797210,31,21170677988160,95,6,1,3533801121574,0,1,31,11059971538488,127,7,1,5354790214,0,2,95,24699124319520,63,12903300128236,159,6,1,7425990188721,0,1,31,-12293162864394,191,7,1,3897543857361,0,2,159,24699124319520,63,-14342023341793,223,7,1,5582661598973] ++ [0,2,159,12903300128236,95,-14342023341793,255,8,1,2054215267613,0,3,223,28227570650880,191,14746628717984,127,-16390883819192,479,8,1,3528446331360,0,1,223,16433722140904,511,9,1,0,0,2,479,31756016982240,255,18487937408517])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,479,511],24,511,-28056541578282,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3549865492215,-21154613617518,18115747591968,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,479,511]⟩] [⟨1,3547188097108,-21154613617518,18113070196861,[(0, 2677395107)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,479,511]⟩]) (HAppend.hAppend [⟨2,3547188097108,0,18113070196861,[(0, 2677395107)],[2,3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend [⟨3,3544510702001,0,18107715406647,[(2, 5354790214),(1, 5354790214)],[3,7,11,15,23,31,39,47,55,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,3544510702001,-21154613617518,18107715406647,[(1, 5354790214)],[5,7,13,15,23,31,39,47,55,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,3541833306894,0,18099683221326,[(5, 8032185321),(3, 8032185321)],[7,15,23,31,39,47,55,63,95,127,159,191,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,3544510702001,-21154613617518,21633484342900,[(1, 5354790214)],[9,11,13,15,31,47,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,3541833306894,0,21625452157579,[(9, 8032185321),(3, 8032185321)],[11,15,31,47,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,3541833306894,-21154613617518,21625452157579,[(9, 8032185321),(5, 8032185321)],[13,15,31,47,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,3539155911787,0,21614742577151,[(13, 10709580428),(11, 10709580428),(7, 10709580428)],[15,31,47,63,95,127,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,3539155911787,0,21614742577151,[(7, 10709580428)],[23,31,55,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,5377129711322,0,36171031705721,[(23, -9189868997675),(15, -9189868997675)],[31,63,95,127,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,13386975534,0,3985897895886,[(7, 14113785325440)],[39,47,55,63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,10709580427,0,3972510920351,[(39, 13386975535),(15, 17642231656800)],[47,63,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,10709580427,0,3972510920351,[(39, 13386975535),(23, 17642231656800)],[55,63,127,191,255,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,1848683379962,0,15000353717561,[(55, -11027842797210),(47, -11027842797210),(31, 21170677988160)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨16,3533801121574,0,26796177908845,[(31, 11059971538488)],[95,127,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨17,5354790214,0,2097053589325,[(95, 24699124319520),(63, 12903300128236)],[127,255,511]⟩] (List.replicate 31 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,7425990188721,0,57933690446021,[(31, -12293162864394)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,3897543857361,0,33234566126501,[(159, 24699124319520),(63, -14342023341793)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,5582661598973,0,46715508059397,[(159, 12903300128236),(95, -14342023341793)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,2054215267613,0,18487937408517,[(223, 28227570650880),(191, 14746628717984),(127, -16390883819192)],[255,511]⟩] (List.replicate 223 (default : Site)))) (HAppend.hAppend [⟨22,3528446331360,0,31756016982240,[(223, 16433722140904)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(479, 31756016982240),(255, 18487937408517)],[511]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,39,47,55,63,95,127,159,191,223,255,479]⟩
def initial : Sparse.Cells := [(23, 122, 316592654945088),(22, 22, -486681178581719),(21, 100, -1744152280934173),(20, 22, -848223065681607),(19, 39, -1236281678108664),(18, 11, -544640794382091),(17, 39, -216528142516150),(16, 11, -287756315950389),(15, 28, -561754597671089),(14, 6, -72902522631231),(13, 11, -124840202483291),(12, 3, -41780075646600),(11, 11, -409416002873757),(10, 3, -84089302881636),(9, 8, -224238141017696),(8, 2, -98390181650316),(7, 3, -84121431622920),(6, 1, -49203123010479),(5, 3, -84121431622920),(4, 1, -49203123010479),(3, 2, -56097018785922),(2, 1, -28053864183175),(1, 1, -49208477800693),(0, 1, -49211155195800)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,71,[]⟩]
def batchB001 : List Choice := [⟨3,58,[]⟩]
def batchB002 : List Choice := [⟨5,167,[]⟩]
def batchB003 : List Choice := [⟨7,45,[]⟩]
def batchB004 : List Choice := [⟨9,59,[]⟩,⟨11,10,[]⟩,⟨13,17,[]⟩]
def batchB007 : List Choice := [⟨15,11,[]⟩,⟨23,9,[]⟩,⟨31,4,[]⟩,⟨39,31,[]⟩,⟨47,8,[]⟩,⟨55,8,[]⟩,⟨63,4,[]⟩,⟨95,2,[]⟩,⟨127,1,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend batchB003 (HAppend.hAppend batchB004 batchB007)))⟩
end NOTTKernel.R06240

namespace NOTTKernel.R06240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06240

namespace NOTTKernel.R06240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06240

namespace NOTTKernel.R06240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06240

namespace NOTTKernel.R06240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06240

namespace NOTTKernel.R06240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06240

namespace NOTTKernel.R06240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB002P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 18, 111489379464731961197093948418542430287588144897398319958746476257153092640382256872898636507105251780744619035904016752375620587664339008958507038783671171384445756716692508195176483688909421460386516087474190051728070750685410900432009029180899379790968058969092144064997779012957848046876316292370766730445582102016638734011902195537118115630575441520405153961902950283020961462687332705628641791505013974624794460826165417922319819467026812139907824148045280532882425070298401255392287361571960508862749562731210139866031990820996512109664104204908185614699803438096716077501473176630870882041439348452740709571790356723535717140618313475062802784279)] 12 337747267927781521921144327426902341637)]
theorem rootB002 : Sparse.beginGate view 5 = some sB002P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB002P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(36028797018963968, 5, 2289282716230345628535903932576010900229200277571179447153196250914887977611061539173293078136217456236335838444469008429214909839598069944356776886040822862463352691619962992926743)] 1 127),(Sparse.frame 126 [(72057594037927936, 16, 10511623912349518005770697069808003198005553805674219362479841851615712822005555452503887179288675276956751690694780078998316258489198060196644483312982159428465410774135971125186281330569112430314084283091767429622198681976642996993230913870770520212042716806803314272661489300069164484505122426536976435533554294853758249757462060828884190328235073302838653805884759618186005552901275467720761845469170101296171762421284708305875115480652864213160855655850028134118391534773337942249207799910886994215691336253929552435617513777262266599943586111221583860389220364121221361464098559082519)] 2 260191),(Sparse.frame 127 [(36028797018963968, 18, 111489379464731961197093948418542430287588144897398319958746476257153092640382256872898636507105251780744619035904016752375620587664339008958507038783671171384445756716692508195176483688909421460386516087474190051728070750685410900432009029180899379790968058969092144064997779012957848046876316292370766730445582102016638734011902195537118115630575441520405153961902950283020961462687332705628641791505013974624794460826165417922319819467026812139907824148045280532882425070298401255392287361571960508862749562731210139866031990820996512109664104204908185614699803438096716077501473176630870882041439348452740709571790356723535717140618313475062802784279)] 10 80525223714776401977811891419149)]
theorem passB002P00000_1 : Sparse.Segment view sB002P00000_0 0 [] sB002P00000_1 96 :=
  Sparse.segment view sB002P00000_0 0 [] sB002P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB002P00000_2 : Sparse.Segment view sB002P00000_1 96 [] [] 167 :=
  Sparse.segment view sB002P00000_1 96 [] [] 71 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06240

namespace NOTTKernel.R06240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB002 (Sparse.join passB002P00000_1 passB002P00000_2)
end NOTTKernel.R06240

namespace NOTTKernel.R06240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06240

namespace NOTTKernel.R06240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06240

namespace NOTTKernel.R06240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06240

namespace NOTTKernel.R06240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both passB003 (Sparse.both passB004 passB007)))
end NOTTKernel.R06240

namespace NOTTKernel.R06240
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,31,31,223],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06240
