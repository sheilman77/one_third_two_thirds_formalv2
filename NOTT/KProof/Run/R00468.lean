import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,2,3,51],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10055733067670,[],[[3195238095238000,12,2,5],[1804761904762000,12,3,5],[250000000000000000000,25,6,20,157],[79618668100000000,1,0],[79618668100000000,1,1],[79618668100000000,1,2],[79618668100000000,1,3],[79618668100000000,1,4],[79618668100000000,1,5],[79618668100000000,1,6]]⟩
def wire : List Int := (([7,4,-29879730681339,27,0,0,0,5055733067670,0,0,1,1,1,5047771200860,0,1,0,7961866810,2,1,1,5047771200860,0,1,0,7961866810,3,2,1,5039809334050,0,2,2,15923733620,1,15923733620,5,2,1,1844571238812,0,1,1,6406399924096,7,3,1,1836609372002] ++ ([0,2,5,23885600430,3,9609599886144,9,2,1,3235047429288,0,1,1,3625447543144,11,3,1,3227085562478,0,2,9,23885600430,3,5438171314716,13,3,1,31847467240,0,2,9,9609599886144,5,5438171314716,15,4,1,23885600430,0,3,13,31847467240,11,12812799848192,7,7250895086288,18,2] ++ [1,5039809334050,0,1,2,15923733620,19,3,1,5031847467240,0,2,18,23885600430,3,23885600430,23,4,1,1828647505192,0,2,19,12812799848192,7,31847467240,27,4,1,3219123695668,0,2,19,7250895086288,11,31847467240,31,5,1,15923733620,0,3,27,16015999810240,23,9063618857860,15,39809334050])) ++ ([35,3,1,10031847467240,0,1,3,-14976114399570,39,4,1,6828647505192,0,2,35,12812799848192,7,-19968152532760,43,4,1,8219123695668,0,2,35,7250895086288,11,-19968152532760,47,5,1,5015923733620,0,3,43,16015999810240,39,9063618857860,15,-24960190665950,51,4,1,10023885600430,0,2,35,31847467240] ++ ([19,-19968152532760,55,5,1,6820685638382,0,3,51,16015999810240,39,39809334050,23,-24960190665950,59,5,1,8211161828858,0,3,51,9063618857860,43,39809334050,27,-24960190665950,63,6,1,5007961866810,0,4,59,19219199772288,55,10876342629432,47,47771200860,31,-29952228799140,115,5,1,5015923733620,0,1,51,25039809334050] ++ [119,6,1,1812723771572,0,2,115,19219199772288,55,30047771200860,123,6,1,3203199962048,0,2,115,10876342629432,59,30047771200860,127,7,1,0,0,3,123,22422399734336,119,12689066401004,63,35055733067670])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127],27,127,-29879730681339,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5055733067670,0,17027694175442,[],[0,1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127]⟩] (HAppend.hAppend [⟨1,5047771200860,0,17019732308632,[(0, 7961866810)],[1,3,5,7,9,11,13,15,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127]⟩] [⟨2,5047771200860,0,22019732308632,[(0, 7961866810)],[2,3,7,11,15,18,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127]⟩])) (HAppend.hAppend [⟨3,5039809334050,0,22003808575012,[(2, 15923733620),(1, 15923733620)],[3,7,11,15,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1844571238812,0,10613332384536,[(1, 6406399924096)],[5,7,13,15,23,31,39,47,55,63,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1836609372002,0,12394208688868,[(5, 23885600430),(3, 9609599886144)],[7,15,23,31,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨6,3235047429288,0,14784760955964,[(1, 3625447543144)],[9,11,13,15,27,31,43,47,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,3227085562478,0,17956113450772,[(9, 23885600430),(3, 5438171314716)],[11,15,27,31,43,47,59,63,123,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,31847467240,0,5175161069820,[(9, 9609599886144),(5, 5438171314716)],[13,15,31,47,63,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨9,23885600430,0,5143313602580,[(13, 31847467240),(11, 12812799848192),(7, 7250895086288)],[15,31,47,63,127]⟩] (HAppend.hAppend (List.replicate 2 (default : Site)) [⟨10,5039809334050,0,27003808575012,[(2, 15923733620)],[18,19,23,27,31,51,55,59,63,115,119,123,127]⟩]))) (HAppend.hAppend (HAppend.hAppend [⟨11,5031847467240,0,26979922974582,[(18, 23885600430),(3, 23885600430)],[19,23,27,31,51,55,59,63,115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1828647505192,0,14167123126390,[(19, 12812799848192),(7, 31847467240)],[23,31,55,63,119,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨13,3219123695668,0,21119504078770,[(19, 7250895086288),(11, 31847467240)],[27,31,59,63,123,127]⟩] (List.replicate 3 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,15923733620,0,5103504268530,[(27, 16015999810240),(23, 9063618857860),(15, 39809334050)],[31,63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨15,10031847467240,0,55589446784106,[(3, -14976114399570)],[35,39,43,47,51,55,59,63,115,119,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨16,6828647505192,0,42776646935914,[(35, 12812799848192),(7, -19968152532760)],[39,47,55,63,119,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨17,8219123695668,0,51119504078770,[(35, 7250895086288),(11, -19968152532760)],[43,47,59,63,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨18,5015923733620,0,35103504268530,[(43, 16015999810240),(39, 9063618857860),(15, -24960190665950)],[47,63,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,10023885600430,0,56948075507342,[(35, 31847467240),(19, -19968152532760)],[51,55,59,63,115,119,123,127]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨20,6820685638382,0,42736837601864,[(51, 16015999810240),(39, 39809334050),(23, -24960190665950)],[55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨21,8211161828858,0,52470170935196,[(51, 9063618857860),(43, 39809334050),(27, -24960190665950)],[59,63,123,127]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨22,5007961866810,0,35055733067670,[(59, 19219199772288),(55, 10876342629432),(47, 47771200860),(31, -29952228799140)],[63,127]⟩] (List.replicate 51 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨23,5015923733620,0,31908266173292,[(51, 25039809334050)],[115,119,123,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨24,1812723771572,0,12689066401004,[(115, 19219199772288),(55, 30047771200860)],[119,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨25,3203199962048,0,22422399734336,[(115, 10876342629432),(59, 30047771200860)],[123,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨26,0,0,0,[(123, 22422399734336),(119, 12689066401004),(63, 35055733067670)],[127]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,18,19,23,27,31,35,39,43,47,51,55,59,63,115,119,123]⟩
def initial : Sparse.Cells := [(26, 112, 538438578006192),(25, 21, -274729827711567),(24, 21, -148196494378251),(23, 5, -113801513395945),(22, 70, -2229877203483030),(21, 16, -696074366676542),(20, 16, -611255319057506),(19, 5, -239000560066195),(18, 18, -585685448225402),(17, 5, -210124369590003),(16, 5, -187876750542387),(15, 2, -89663918960958),(14, 20, -220206053583780),(13, 6, -142705433984194),(12, 6, -114895910174674),(11, 3, -89495878441437),(10, 1, -29855845080909),(9, 8, -113400896105912),(8, 2, -34663918960958),(7, 3, -75057783203341),(6, 1, -26246321271385),(5, 3, -63933973679533),(4, 1, -23465368890433),(3, 2, -59711690161818),(2, 1, -29871768814529),(1, 1, -29871768814529),(0, 1, -29879730681339)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,98,[]⟩]
def batchB001 : List Choice := [⟨2,18,[]⟩,⟨3,26,[]⟩]
def batchB003 : List Choice := [⟨5,55,[]⟩,⟨7,14,[]⟩]
def batchB005 : List Choice := [⟨9,38,[]⟩,⟨11,12,[]⟩,⟨13,13,[]⟩,⟨15,4,[]⟩,⟨18,5,[]⟩,⟨19,4,[]⟩,⟨23,4,[]⟩,⟨27,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩]
def batchB018 : List Choice := [⟨51,0,[]⟩,⟨55,0,[]⟩,⟨59,0,[]⟩,⟨63,0,[]⟩,⟨115,0,[]⟩,⟨119,0,[]⟩,⟨123,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 batchB001) (HAppend.hAppend batchB003 (HAppend.hAppend batchB005 batchB018)))⟩
end NOTTKernel.R00468

namespace NOTTKernel.R00468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00468

namespace NOTTKernel.R00468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00468

namespace NOTTKernel.R00468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00468

namespace NOTTKernel.R00468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 24, 21397319089082636822671457716911402300651487294670664231274101645905323196457673657099398546975159065812930399526126662995469781615537945154031036290558313609369968965419387059271921910091648309840622627562790786824674485770616787273028474737556939515332965132948303061521596860567299407699287437719189566376438594475381551349038313502381434713701505720259336215480542026143702786199149352642735889553086821186190434034135509475705910363999141352113590164238917127723512813128549140285217390436504919760435681500415362266403248488123189277060213409164315371633020346162342448320294127010240533838650703149345369842352269279368538145036895554921242170292173111644260573188386548739137773226631278556251781397439943703849340867941032733999797454556037766799923521001621946024369016335832829508764626307376320359407447766532725756199089057541545321329630914232154164000784410)] 12 82447198326324279713311236525094082561)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 127 [(36028797018963968, 24, 21397319089082636822671457716911402300651487294670664231274101645905323196457673657099398546975159065812930399526126662995469781615537945154031036290558313609369968965419387059271921910091648309840622627562790786824674485770616787273028474737556939515332965132948303061521596860567299407699287437719189566376438594475381551349038313502381434713701505720259336215480542026143702786199149352642735889553086821186190434034135509475705910363999141352113590164238917127723512813128549140285217390436504919760435681500415362266403248488123189277060213409164315371633020346162342448320294127010240533838650703149345369842352269279368538145036895554921242170292173111644260573188386548739137773226631278556251781397439943703849340867941032733999797454556037766799923521001621946024369016335832829508764626307376320359407447766532725756199089057541545321329630914232154164000784410)] 2 63515)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 98 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 2 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R00468

namespace NOTTKernel.R00468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R00468

namespace NOTTKernel.R00468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00468

namespace NOTTKernel.R00468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00468

namespace NOTTKernel.R00468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB005 : batchB005.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00468

namespace NOTTKernel.R00468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB018 : batchB018.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00468

namespace NOTTKernel.R00468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 passB001) (Sparse.both passB003 (Sparse.both passB005 passB018)))
end NOTTKernel.R00468

namespace NOTTKernel.R00468
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,2,3,51],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00468
