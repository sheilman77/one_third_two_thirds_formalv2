import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R03354
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,5,3,55],2)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10009148044135,[],[[630962818217000000,0,4,5],[94637841094900000,4,1,2],[57506554331700000,4,3,4],[434821442621000000000,5,2,4],[77392630599300000,4,4,5],[9476852743970000000,1,6],[13801704000000000000,5,5,6],[13068634480000000,1,0],[13068634480000000,1,1],[13068634480000000,1,2],[13068634480000000,1,3],[13068634480000000,1,4],[13068634480000000,1,5]]⟩
def wire : List Int := (([7,2,-9173610472288,22,0,0,0,1024422803398,0,0,1,1,0,1568698502443,0,1,0,-544275699045,2,1,1,7841180684,0,1,0,1016581622714,3,2,1,622260418806,0,2,2,-1228838476244,1,1892876167274,5,2,1,1673437423015,0,1,1,-209477841144,7,3,1,726999339378] ++ [0,2,5,2839314250911,3,-314216761716,9,2,1,950461324125,0,1,1,1236474356636,11,3,1,4023240488,0,2,9,2839314250911,3,1854711534954,13,3,1,1055200244697,0,2,9,-314216761716,5,1854711534954,15,4,1,108762161060,0,3,13,3785752334548,11,-418955682288,7,2472948713272,21,3]) ++ ([1,1809884632883,0,1,5,-409341629604,23,4,1,863446549246,0,2,21,3785752334548,7,-545788839472,29,4,1,1191647454565,0,2,21,2472948713272,13,-545788839472,31,5,1,245209370928,0,3,29,4732190418185,23,3091185891590,15,-682236049340,35,3,1,1310934618275,0,1,3,4243605583763,39,4] ++ ([1,1415673538847,0,2,35,-418955682288,7,3554931384294,43,4,1,692697439957,0,2,35,2472948713272,11,3554931384294,47,5,1,797436360529,0,3,43,-523694602860,39,3091185891590,15,2866257184825,55,5,1,1552120748715,0,2,39,-682236049340,23,-3443370997345,63,6,1,933883570397,0,3,55,3709423069908] ++ [47,-818683259208,31,-4132045196814,119,6,1,618237178318,0,1,55,5603301422382,127,7,1,0,0,2,119,4327660248226,63,6537184992779])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,119,127],22,127,-9173610472288,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1024422803398,0,2946402745761,[],[0,1,2,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,119,127]⟩] [⟨1,1568698502443,0,5051535766565,[(0, -544275699045)],[1,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,119,127]⟩]) (HAppend.hAppend [⟨2,7841180684,0,1929821123047,[(0, 1016581622714)],[2,3,7,11,15,23,31,35,39,43,47,55,63,119,127]⟩] (HAppend.hAppend [⟨3,622260418806,0,3158659599291,[(2, -1228838476244),(1, 1892876167274)],[3,7,11,15,23,31,35,39,43,47,55,63,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1673437423015,0,7035166710808,[(1, -209477841144)],[5,7,13,15,21,23,29,31,39,47,55,63,119,127]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,726999339378,0,4195852459897,[(5, 2839314250911),(3, -314216761716)],[7,15,23,31,39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,950461324125,0,4143262315248,[(1, 1236474356636)],[9,11,13,15,29,31,43,47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,4023240488,0,1303948064337,[(9, 2839314250911),(3, 1854711534954)],[11,15,31,43,47,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,1055200244697,0,5508656081173,[(9, -314216761716),(5, 1854711534954)],[13,15,29,31,47,63,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,108762161060,0,1722903746625,[(13, 3785752334548),(11, -418955682288),(7, 2472948713272)],[15,31,47,63,127]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨10,1809884632883,0,9282078022103,[(5, -409341629604)],[21,23,29,31,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,863446549246,0,5496325687555,[(21, 3785752334548),(7, -545788839472)],[23,31,55,63,119,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,1191647454565,0,7137330214150,[(21, 2472948713272),(13, -545788839472)],[29,31,63,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨13,245209370928,0,2405139795965,[(29, 4732190418185),(23, 3091185891590),(15, -682236049340)],[31,63,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,1310934618275,0,7667755843983,[(3, 4243605583763)],[35,39,43,47,55,63,119,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨15,1415673538847,0,8809687625161,[(35, -418955682288),(7, 3554931384294)],[39,47,55,63,119,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,692697439957,0,5194807130711,[(35, 2472948713272),(11, 3554931384294)],[43,47,63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨17,797436360529,0,5718501733571,[(43, -523694602860),(39, 3091185891590),(15, 2866257184825)],[47,63,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨18,1552120748715,0,9930961670608,[(39, -682236049340),(23, -3443370997345)],[55,63,119,127]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,933883570397,0,6537184992779,[(55, 3709423069908),(47, -818683259208),(31, -4132045196814)],[63,127]⟩] (List.replicate 55 (default : Site))) (HAppend.hAppend [⟨20,618237178318,0,4327660248226,[(55, 5603301422382)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,0,0,0,[(119, 4327660248226),(63, 6537184992779)],[127]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,21,23,29,31,35,39,43,47,55,63,119]⟩
def initial : Sparse.Cells := [(21, 51, 39798832801056),(20, 9, -23694775864386),(19, 42, -250017103265310),(18, 9, -74124488665824),(17, 18, -47518866203868),(16, 5, -12256526406680),(15, 5, -23824143988920),(14, 2, -8723666162351),(13, 15, -85041579406836),(12, 3, -25823615661689),(11, 4, -33115680440824),(10, 1, -10336705642081),(9, 8, -47205709730518),(8, 2, -16868281053936),(7, 3, -19143551823755),(6, 1, -8481411814697),(5, 3, -24927360614875),(4, 1, -9927364012477),(3, 2, -17210877329877),(2, 1, -8157028849574),(1, 1, -9717886171333),(0, 1, -9173610472288)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,127,[]⟩]
def batchB001 : List Choice := [⟨3,50,[]⟩,⟨5,26,[]⟩,⟨7,14,[]⟩]
def batchB004 : List Choice := [⟨9,31,[]⟩,⟨11,13,[]⟩,⟨13,10,[]⟩,⟨15,4,[]⟩,⟨21,4,[]⟩,⟨23,2,[]⟩,⟨29,2,[]⟩,⟨31,1,[]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R03354

namespace NOTTKernel.R03354
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R03354

namespace NOTTKernel.R03354
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R03354

namespace NOTTKernel.R03354
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R03354

namespace NOTTKernel.R03354
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(2251799813685248, 15, 12748444176850260836682698501639744184721245612064640800698023615224246514680925169997729798093204181882744891608758531606731552291759496919512841294924788704926662907330859596105582542149538560551885491000713581416010961592952459143857475232699266093286613100785811521045409327243055078972305749873590730100382768641413027886934477580644263139589684297839170385546819393874062580077713073072825575941177849860280129313941283376878477176490073206993393329143899219174353957663595935390053509728095181384839189)] 7 2288225191448729884674)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 124 [(4503599627370496, 5, 17919125490130476346964692552698008897874984156664230826730331643055383859828281165276237675660992302961668379446926798742692554212058965737554777622908167076596080062485)] 2 63503),(Sparse.frame 125 [(4503599627370496, 7, 1143704891472790513731947129527672402850239661013139406583982512891469352654941738166084726085242690183654284286053540819441428035675502689386427057222906902719923798870576804714290392680564335523342022174349193194961567986405740132999189)] 1 31),(Sparse.frame 126 [(4503599627370496, 14, 37744760308892185063678126222621018466358199251073850871090284831640670677130197296466911634482225533912662599740668659621961320909287844668367866722343001040336380732300069301778761149263940953098087608042625939100802577481215152363375964694396911311214705751304066549240281524737523171056254453500718139068286998697685518243069915574561159173769048836980659784855224330393808260418433450403828090845783387554966695384409143760177135131268844317656577372399541561417544889608626197)] 3 130070543),(Sparse.frame 127 [(2251799813685248, 15, 12748444176850260836682698501639744184721245612064640800698023615224246514680925169997729798093204181882744891608758531606731552291759496919512841294924788704926662907330859596105582542149538560551885491000713581416010961592952459143857475232699266093286613100785811521045409327243055078972305749873590730100382768641413027886934477580644263139589684297839170385546819393874062580077713073072825575941177849860280129313941283376878477176490073206993393329143899219174353957663595935390053509728095181384839189)] 5 545555398809607)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  Sparse.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 127 :=
  Sparse.segment view sB000P00000_1 96 [] [] 31 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R03354

namespace NOTTKernel.R03354
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R03354

namespace NOTTKernel.R03354
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03354

namespace NOTTKernel.R03354
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R03354

namespace NOTTKernel.R03354
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R03354

namespace NOTTKernel.R03354
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,5,3,55],2) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R03354
