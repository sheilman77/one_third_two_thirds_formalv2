import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R05546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,5,23,95],6)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004478965312,[],[[391542364434000000,0,1,2],[197559248383100000,0,3,4],[287906031021300000,0,5,6],[61496178080800000,4,1,2],[614961780808000000,27,8688],[5598706640000000,1,0],[5598706640000000,1,1],[5598706640000000,1,2],[5598706640000000,1,3],[5598706640000000,1,4],[5598706640000000,1,5],[5598706640000000,1,6],[5598706640000000,1,7]]⟩
def wire : List Int := (([8,6,-8056450569326,24,0,0,0,664209963761,-3689770684848,0,1,1,0,708419310740,-3689770684848,1,0,-44209346979,2,1,1,3919094647,0,1,0,660290869114,3,2,1,48128441626,0,2,2,-88418693958,1,1320581738228,5,2,1,1278052003242,-3689770684848,1,1,2776158259336,7,3,1,617761134128] ++ [0,2,5,1980872607342,3,-1708898077506,9,2,1,707859440076,-3689770684848,1,1,1119741328,11,3,1,47568570962,0,2,9,1980872607342,3,1679611992,13,3,1,1277492132578,-3689770684848,2,9,2206525566834,5,1679611992,15,4,1,617201263464,0,3,13,2641163476456,11,-2278530770008,7,2239482656,23,4]) ++ ([1,617201263464,0,1,7,1977831966487,31,5,1,616641392800,0,2,23,2799353320,15,2799353320,37,3,1,1277492132578,-3689770684848,1,5,1679611992,39,4,1,617201263464,0,2,37,2641163476456,7,2239482656,45,4,1,1276932261914,-3689770684848,2,37,2239482656,13,2239482656,47,5,1,616641392800] ++ ([0,3,45,3301454345570,39,2799353320,15,2799353320,55,5,1,616641392800,0,2,39,1978391837151,23,2799353320,63,6,1,616081522136,0,3,55,3359223984,47,3359223984,31,3359223984,87,5,1,616641392800,0,1,23,2881859663533,95,6,1,616081522136,0,2,87,3359223984,31,2882419534197] ++ [119,6,1,616081522136,0,2,87,3359223984,55,3359223984,127,7,1,615521651472,0,3,119,3919094648,95,3919094648,63,3919094648,223,7,1,559870664,0,1,95,4308651560304,255,8,1,0,0,2,223,4478965312,127,4924173211776])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,87,95,119,127,223,255],24,255,-8056450569326,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,664209963761,-3689770684848,3229271900868,[],[0,1,2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,87,95,119,127,223,255]⟩] [⟨1,708419310740,-3689770684848,3977981463940,[(0, -44209346979)],[1,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,87,95,119,127,223,255]⟩]) (HAppend.hAppend [⟨2,3919094647,0,2568981031754,[(0, 660290869114)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend [⟨3,48128441626,0,2657399725712,[(2, -88418693958),(1, 1320581738228)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,1278052003242,-3689770684848,6917362973726,[(1, 2776158259336)],[5,7,13,15,23,31,37,39,45,47,55,63,87,95,119,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,617761134128,0,4936490366384,[(5, 1980872607342),(3, -1708898077506)],[7,15,23,31,39,47,55,63,87,95,119,127,223,255]⟩])) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨6,707859440076,-3689770684848,4636592721062,[(1, 1119741328)],[9,11,13,15,31,45,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,47568570962,0,2655720113720,[(9, 1980872607342),(3, 1679611992)],[11,15,31,47,63,95,127,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨8,1277492132578,-3689770684848,7575414360184,[(9, 2206525566834),(5, 1679611992)],[13,15,31,45,47,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,617201263464,0,4934250883728,[(13, 2641163476456),(11, -2278530770008),(7, 2239482656)],[15,31,47,63,95,127,223,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,617201263464,0,4934250883728,[(7, 1977831966487)],[23,31,55,63,87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨11,616641392800,0,4931451530408,[(23, 2799353320),(15, 2799353320)],[31,63,95,127,223,255]⟩] (HAppend.hAppend (List.replicate 5 (default : Site)) [⟨12,1277492132578,-3689770684848,7575414360184,[(5, 1679611992)],[37,39,45,47,55,63,119,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨13,617201263464,0,4934250883728,[(37, 2641163476456),(7, 2239482656)],[39,47,55,63,119,127,255]⟩]) (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨14,1276932261914,-3689770684848,8232905875978,[(37, 2239482656),(13, 2239482656)],[45,47,63,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,616641392800,0,4931451530408,[(45, 3301454345570),(39, 2799353320),(15, 2799353320)],[47,63,127,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨16,616641392800,0,4931451530408,[(39, 1978391837151),(23, 2799353320)],[55,63,119,127,255]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,616081522136,0,4928092306424,[(55, 3359223984),(47, 3359223984),(31, 3359223984)],[63,127,255]⟩] (List.replicate 23 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,616641392800,0,4316489749600,[(23, 2881859663533)],[87,95,119,127,223,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨19,616081522136,0,4313130525616,[(87, 3359223984),(31, 2882419534197)],[95,127,223,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,616081522136,0,4928092306424,[(87, 3359223984),(55, 3359223984)],[119,127,255]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨21,615521651472,0,4924173211776,[(119, 3919094648),(95, 3919094648),(63, 3919094648)],[127,255]⟩] (List.replicate 95 (default : Site)))) (HAppend.hAppend [⟨22,559870664,0,4478965312,[(95, 4308651560304)],[223,255]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(223, 4478965312),(127, 4924173211776)],[255]⟩]))))))).toArray,[2,3,5,7,9,11,13,15,23,31,37,39,45,47,55,63,87,95,119,127,223]⟩
def initial : Sparse.Cells := [(23, 71, 31624508295339),(22, 14, 16360584259596),(21, 57, -265476654549857),(20, 10, -37285057013286),(19, 14, -43960537584660),(18, 3, -6447006886826),(17, 33, -184454448346847),(16, 7, -30871642366300),(15, 15, -84463437126066),(14, 3, -27601252304673),(13, 4, -23701021897439),(12, 1, -9012592729825),(11, 11, -69230223245953),(10, 3, -15092585877425),(9, 8, -54168430255048),(8, 2, -18595378022816),(7, 3, -20379964915898),(6, 1, -11789310859825),(5, 3, -21026081776886),(4, 1, -9014272341817),(3, 2, -14264656572247),(2, 1, -7396159700212),(1, 1, -11790430601153),(0, 1, -11746221254174)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨2,133,[]⟩]
def batchB001 : List Choice := [⟨3,54,[]⟩,⟨5,12,[]⟩,⟨7,8,[]⟩]
def batchB004 : List Choice := [⟨9,31,[]⟩,⟨11,14,[]⟩,⟨13,6,[]⟩,⟨15,4,[]⟩,⟨23,2,[]⟩,⟨31,2,[]⟩,⟨37,4,[]⟩,⟨39,2,[]⟩,⟨45,3,[]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,1,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨223,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB004))⟩
end NOTTKernel.R05546

namespace NOTTKernel.R05546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R05546

namespace NOTTKernel.R05546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R05546

namespace NOTTKernel.R05546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R05546

namespace NOTTKernel.R05546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 17, 10712426082800152107164864591385225850389614789391399699173723028322505026168829730774843924014994831195706230558974289304557280631784212286105542089723671493469157649651693068878673591696575809772699438838079995959845150575190962212020658933972804142239096091153163469819215539543231081580519159526071562942229240374849169554989071596496754321468825200466038049855700476810349616084834657595891854875627094023870137586871487435668838731873987387792416122083335778250024519175597863915266072936671613921834803747546721356381680858191162192354536809563037805611476713786332387161203875863)] 11 81813550465121074656927472544651266)]
theorem rootB000 : Sparse.beginGate view 2 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(9007199254740992, 16, 10817207555847912208542845386033816943446952617987783252584409135983628229442505728179425572608740924195965990672309071283875495235842076204073408776382177440144278398718301617920850947960857313997653519317008704355700201810063562262477624760333060289445818441187309504057654067785107818490495599374027958625602115340129261041291920736157572364934485914269763421985563106477473410476132428901520466148494372458072690705306906354383528455049007974583982559331398973687458574826323818952295323151409789637298084346096217733211878442963821736006337900030020734999)] 7 4650561917578731632655),(Sparse.frame 127 [(4503599627370496, 17, 10712426082800152107164864591385225850389614789391399699173723028322505026168829730774843924014994831195706230558974289304557280631784212286105542089723671493469157649651693068878673591696575809772699438838079995959845150575190962212020658933972804142239096091153163469819215539543231081580519159526071562942229240374849169554989071596496754321468825200466038049855700476810349616084834657595891854875627094023870137586871487435668838731873987387792416122083335778250024519175597863915266072936671613921834803747546721356381680858191162192354536809563037805611476713786332387161203875863)] 9 19505870453148144401771419655)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 133 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 37 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R05546

namespace NOTTKernel.R05546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 2 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R05546

namespace NOTTKernel.R05546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05546

namespace NOTTKernel.R05546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R05546

namespace NOTTKernel.R05546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB004))
end NOTTKernel.R05546

namespace NOTTKernel.R05546
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,5,23,95],6) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R05546
