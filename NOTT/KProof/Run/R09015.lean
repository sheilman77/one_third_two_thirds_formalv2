import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,5,21,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10065341689084,[],[[50000000000000000,7,5,6],[41143987117620000000,1,8],[892861475914000000000,5,6,8],[72601876760000000,1,0],[72601876760000000,1,1],[72601876760000000,1,2],[72601876760000000,1,3],[72601876760000000,1,4],[72601876760000000,1,5],[72601876760000000,1,6],[72601876760000000,1,7]]⟩
def wire : List Int := (([9,7,-41299778262171,30,0,0,0,4172480213170,0,0,1,1,0,4165220025494,0,1,0,7260187676,2,1,0,4165220025494,0,1,0,7260187676,3,2,1,4157959837818,0,2,2,14520375352,1,14520375352,5,2,1,6293571313732,0,1,1,-4256702576476,7,3,1,6286311126056] ++ ([0,2,5,21780563028,3,-6385053864714,11,3,1,4150699650142,0,1,3,21780563028,15,4,1,6279050938380,0,2,11,-8513405152952,7,29040750704,21,3,1,6286311126056,0,1,5,21780563028,23,4,1,6279050938380,0,2,21,29040750704,7,29040750704,31,5,1,6271790750704,0,2] ++ [23,36300938380,15,36300938380,47,5,1,29040750704,0,1,15,31250050938380,63,6,1,21780563028,0,2,47,43561126056,31,37500061126056,69,3,1,9500588174228,0,1,5,-9621050581488,71,4,1,9493327986552,0,2,69,29040750704,7,-12828067441984,79,5,1,9486067798876,0,2,71,36300938380])) ++ (([15,-16035084302480,85,4,1,9493327986552,0,2,69,29040750704,21,-12828067441984,87,5,1,9486067798876,0,3,85,36300938380,71,36300938380,23,-16035084302480,95,6,1,9478807611200,0,3,87,43561126056,79,43561126056,31,-19242101162976,111,6,1,3236057611200,0,2,79,37500061126056,47,-19242101162976,127,7] ++ [1,3228797423524,0,3,111,50821313732,95,43750071313732,63,-22449118023472,149,4,1,6279050938380,0,1,21,29040750704,151,5,1,6271790750704,0,2,149,36300938380,23,36300938380,159,6,1,6264530563028,0,2,151,43561126056,31,43561126056,191,7,1,14520375352,0,2,159,43750071313732,63,50821313732]) ++ ([213,5,1,9486067798876,0,2,149,-16035084302480,85,36300938380,215,6,1,9478807611200,0,3,213,43561126056,151,-19242101162976,87,43561126056,223,7,1,9471547423524,0,3,215,50821313732,159,-22449118023472,95,50821313732,255,8,1,3221537235848,0,3,223,50000081501408,191,-25656134883968,127,58081501408,511,9] ++ [1,0,0,1,255,28993835122632])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,511],30,511,-41299778262171,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4172480213170,0,26212289589936,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,511]⟩] (HAppend.hAppend [⟨1,4165220025494,0,26205029402260,[(0, 7260187676)],[1,3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,511]⟩] [⟨2,4165220025494,0,26205029402260,[(0, 7260187676)],[2,3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,4157959837818,0,26190509026908,[(2, 14520375352),(1, 14520375352)],[3,7,11,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,6293571313732,0,34732954930564,[(1, -4256702576476)],[5,7,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,6286311126056,0,34711174367536,[(5, 21780563028),(3, -6385053864714)],[7,15,23,31,47,63,71,79,87,95,111,127,151,159,191,215,223,255,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,4150699650142,0,26168728463880,[(3, 21780563028)],[11,15,31,47,63,79,95,111,127,159,191,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,6279050938380,0,34682133616832,[(11, -8513405152952),(7, 29040750704)],[15,31,47,63,79,95,111,127,159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨8,6286311126056,0,40953924367536,[(5, 21780563028)],[21,23,31,63,85,87,95,127,149,151,159,191,213,215,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,6279050938380,0,40924883616832,[(21, 29040750704),(7, 29040750704)],[23,31,63,87,95,127,151,159,191,215,223,255,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,6271790750704,0,40888582678452,[(23, 36300938380),(15, 36300938380)],[31,63,95,127,159,191,223,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨11,29040750704,0,3432082678452,[(15, 31250050938380)],[47,63,111,127,191,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨12,21780563028,0,3388521552396,[(47, 43561126056),(31, 37500061126056)],[63,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨13,9500588174228,0,66668140752912,[(5, -9621050581488)],[69,71,79,85,87,95,111,127,213,215,223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨14,9493327986552,0,66639100002208,[(69, 29040750704),(7, -12828067441984)],[71,79,87,95,111,127,215,223,255,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨15,9486067798876,0,66602799063828,[(71, 36300938380),(15, -16035084302480)],[79,95,111,127,223,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨16,9493327986552,0,72881850002208,[(69, 29040750704),(21, -12828067441984)],[85,87,95,127,213,215,223,255,511]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,9486067798876,0,72845549063828,[(85, 36300938380),(71, 36300938380),(23, -16035084302480)],[87,95,127,215,223,255,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨18,9478807611200,0,72801987937772,[(87, 43561126056),(79, 43561126056),(31, -19242101162976)],[95,127,223,255,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,3236057611200,0,29102737937772,[(79, 37500061126056),(47, -19242101162976)],[111,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨20,3228797423524,0,29051916624040,[(111, 50821313732),(95, 43750071313732),(63, -22449118023472)],[127,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 21 (default : Site)) [⟨21,6279050938380,0,47167633616832,[(21, 29040750704)],[149,151,159,191,213,215,223,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨22,6271790750704,0,47131332678452,[(149, 36300938380),(23, 36300938380)],[151,159,191,215,223,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,6264530563028,0,47087771552396,[(151, 43561126056),(31, 43561126056)],[159,191,223,255,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨24,14520375352,0,3337700238664,[(159, 43750071313732),(63, 50821313732)],[191,255,511]⟩] (List.replicate 21 (default : Site))) (HAppend.hAppend [⟨25,9486067798876,0,79088299063828,[(149, -16035084302480),(85, 36300938380)],[213,215,223,255,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨26,9478807611200,0,79044737937772,[(213, 43561126056),(151, -19242101162976),(87, 43561126056)],[215,223,255,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨27,9471547423524,0,78993916624040,[(215, 50821313732),(159, -22449118023472),(95, 50821313732)],[223,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,3221537235848,0,28993835122632,[(223, 50000081501408),(191, -25656134883968),(127, 58081501408)],[255,511]⟩]) (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨29,0,0,0,[(255, 28993835122632)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,69,71,79,85,87,95,111,127,149,151,159,191,213,215,223,255]⟩
def initial : Sparse.Cells := [(29, 144, 1012020723603312),(28, 144, -3163091534055696),(27, 60, -3821085071995860),(26, 18, -1100346611812386),(25, 3, -174957619774641),(24, 28, -216583972275924),(23, 14, -657215636578382),(22, 5, -231581714946123),(21, 1, -45498399337239),(20, 56, -1410308167196136),(19, 14, -397580225854078),(18, 28, -1751572951708156),(17, 10, -598163065915470),(16, 2, -113496738011682),(15, 9, -554814859323923),(14, 4, -234478976023364),(13, 1, -55170271232459),(12, 14, -172580832482038),(11, 5, -84055410849779),(10, 9, -426243777397043),(9, 4, -186264820300784),(8, 1, -45527440087943),(7, 5, -240305665541679),(6, 2, -82512434272230),(5, 3, -140853543215657),(4, 1, -45549220650971),(3, 2, -82555995398286),(2, 1, -41292518074495),(1, 1, -41292518074495),(0, 1, -41299778262171)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,65,[]⟩,⟨5,20,[]⟩]
def batchB002 : List Choice := [⟨7,31,[]⟩,⟨11,46,[]⟩]
def batchB004 : List Choice := [⟨15,25,[]⟩,⟨21,6,[]⟩,⟨23,8,[]⟩,⟨31,6,[]⟩,⟨47,13,[]⟩,⟨63,4,[]⟩,⟨69,0,[]⟩,⟨71,0,[]⟩,⟨79,0,[]⟩,⟨85,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨149,0,[]⟩,⟨151,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨213,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB002 batchB004))⟩
end NOTTKernel.R09015

namespace NOTTKernel.R09015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09015

namespace NOTTKernel.R09015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09015

namespace NOTTKernel.R09015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09015

namespace NOTTKernel.R09015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09015

namespace NOTTKernel.R09015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09015

namespace NOTTKernel.R09015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09015

namespace NOTTKernel.R09015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB002 passB004))
end NOTTKernel.R09015

namespace NOTTKernel.R09015
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,5,21,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09015
