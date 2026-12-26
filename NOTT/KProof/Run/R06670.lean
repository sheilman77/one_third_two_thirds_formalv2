import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06670
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,2,7,5,3],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10004876210472,[],[[563920615362800000,0,0,1],[116199506621000000,0,3,4],[125385344631400000,0,4,5],[146025801900700000,0,5,6],[1125581520040000,7,4,5],[10484179583000000,4,5,6],[13364368350350000000,25,6,20,157],[6966014960000000,1,0],[6966014960000000,1,1],[6966014960000000,1,2],[6966014960000000,1,3],[6966014960000000,1,4],[6966014960000000,1,5],[6966014960000000,1,6]]⟩
def wire : List Int := (([7,1,-5221330449439,26,0,0,0,272163577476,0,0,1,1,1,271466975980,0,1,0,696601496,2,1,1,271466975980,0,1,0,5639902755124,3,2,1,278402857221,0,2,2,-13871762482,1,-13871762482,5,2,1,306379185902,0,1,1,-69824419844,7,3,1,313315067143] ++ ([0,2,5,-20807643723,3,-104736629766,10,2,1,270770374484,0,1,2,1393202992,11,3,1,277706255725,0,2,10,-20807643723,3,2089804488,15,4,1,312618465647,0,2,11,-139648839688,7,2786405984,23,4,1,172083984963,0,1,7,1726919394930,31,5,1,171387383467,0,2] ++ [23,3483007480,15,706155410900,37,3,1,305766457844,0,1,5,1255691630488,39,4,1,312702339085,0,2,37,-27743524964,7,1256304358546,47,5,1,312005737589,0,2,39,3483007480,15,1256917086604,55,5,1,171471256905,0,2,39,1868150477110,23,3063640290,63,6,1,170774655409,0,3])) ++ ([55,4179608976,47,847386493080,31,3676368348,67,3,1,107628201812,0,1,3,1972581985234,71,4,1,142540411734,0,2,67,-139648839688,7,2143356640643,75,4,1,106931600316,0,2,67,2786405984,11,2143356640643,79,5,1,141843810238,0,3,75,-174561049610,71,3483007480,15,2314131296052,87,5] ++ ([1,1309329554,0,2,71,1868150477110,23,2314131296052,95,6,1,612728058,0,3,87,4179608976,79,847386493080,31,2484905951461,103,5,1,141927683676,0,2,71,1256917086604,39,853873277045,111,6,1,141231082180,0,3,103,4179608976,79,1257529814662,47,1024647932454,119,6,1,696601496,0,3] ++ [103,2009381559290,87,3676368348,55,1024647932454,127,7,1,0,0,4,119,4876210472,111,988617575260,95,4289096406,63,1195422587863])))
def view : Image := ⟨[0,1,2,3,5,7,10,11,15,23,31,37,39,47,55,63,67,71,75,79,87,95,103,111,119,127],26,127,-5221330449439,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,272163577476,0,1754520170925,[],[0,1,2,3,5,7,10,11,15,23,31,37,39,47,55,63,67,71,75,79,87,95,103,111,119,127]⟩] [⟨1,271466975980,0,1753823569429,[(0, 696601496)],[1,3,5,7,11,15,23,31,37,39,47,55,63,67,71,75,79,87,95,103,111,119,127]⟩]) (HAppend.hAppend [⟨2,271466975980,0,1746191086692,[(0, 5639902755124)],[2,3,7,10,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127]⟩] (HAppend.hAppend [⟨3,278402857221,0,1767695331911,[(2, -13871762482),(1, -13871762482)],[3,7,11,15,23,31,39,47,55,63,67,71,75,79,87,95,103,111,119,127]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,306379185902,0,1887233129372,[(1, -69824419844)],[5,7,15,23,31,37,39,47,55,63,71,79,87,95,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,313315067143,0,1908040773095,[(5, -20807643723),(3, -104736629766)],[7,15,23,31,39,47,55,63,71,79,87,95,103,111,119,127]⟩])) (HAppend.hAppend (List.replicate 2 (default : Site)) (HAppend.hAppend [⟨6,270770374484,0,1744797883700,[(2, 1393202992)],[10,11,15,31,47,63,75,79,95,111,127]⟩] [⟨7,277706255725,0,1765605527423,[(10, -20807643723),(3, 2089804488)],[11,15,31,47,63,75,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨8,312618465647,0,1905254367111,[(11, -139648839688),(7, 2786405984)],[15,31,47,63,79,95,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨9,172083984963,0,1032587783216,[(7, 1726919394930)],[23,31,55,63,87,95,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,171387383467,0,1199098956211,[(23, 3483007480),(15, 706155410900)],[31,63,95,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 5 (default : Site)) (HAppend.hAppend [⟨11,305766457844,0,1818926936317,[(5, 1255691630488)],[37,39,47,55,63,103,111,119,127]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend [⟨12,312702339085,0,1846670461281,[(37, -27743524964),(7, 1256304358546)],[39,47,55,63,103,111,119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,312005737589,0,2013265507714,[(39, 3483007480),(15, 1256917086604)],[47,63,111,127]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨14,171471256905,0,1029524142926,[(39, 1868150477110),(23, 3063640290)],[55,63,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨15,170774655409,0,1195422587863,[(55, 4179608976),(47, 847386493080),(31, 3676368348)],[63,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,107628201812,0,679900945860,[(3, 1972581985234)],[67,71,75,79,87,95,103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨17,142540411734,0,855158596966,[(67, -139648839688),(7, 2143356640643)],[71,79,87,95,103,111,119,127]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨18,106931600316,0,677114539876,[(67, 2786405984),(11, 2143356640643)],[75,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨19,141843810238,0,851675589486,[(75, -174561049610),(71, 3483007480),(15, 2314131296052)],[79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨20,1309329554,0,8468705382,[(71, 1868150477110),(23, 2314131296052)],[87,95,119,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨21,612728058,0,4289096406,[(87, 4179608976),(79, 847386493080),(31, 2484905951461)],[95,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨22,141927683676,0,992797184236,[(71, 1256917086604),(39, 853873277045)],[103,111,119,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨23,141231082180,0,988617575260,[(103, 4179608976),(79, 1257529814662),(47, 1024647932454)],[111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨24,696601496,0,4876210472,[(103, 2009381559290),(87, 3676368348),(55, 1024647932454)],[119,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨25,0,0,0,[(119, 4876210472),(111, 988617575260),(95, 4289096406),(63, 1195422587863)],[127]⟩]))))))).toArray,[1,2,3,5,7,10,11,15,23,31,37,39,47,55,63,67,71,75,79,87,95,103,111,119]⟩
def initial : Sparse.Cells := [(25, 118, 68452001793003),(24, 24, 16954717210132),(23, 35, -18289559871),(22, 9, -6028475876154),(21, 33, 19756637138082),(20, 8, 6028947127767),(19, 16, -6118080615620),(18, 5, 1124534043851),(17, 5, -5084413092465),(16, 2, -884641096754),(15, 26, -34182234646604),(14, 7, -8332134549053),(13, 10, -18276305908013),(12, 4, -10644141324889),(11, 1, -4034766637299),(10, 9, -16110003698302),(9, 3, -5169786053474),(8, 6, -15187599132668),(7, 3, -4426467593292),(6, 1, 419965508677),(5, 3, -10350544238264),(4, 1, -5290458267787),(3, 2, -4829805067222),(2, 1, 418572305685),(1, 1, -5220633847943),(0, 1, -5221330449439)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,105,[]⟩]
def batchB001 : List Choice := [⟨2,3,[]⟩,⟨3,7,[]⟩,⟨5,39,[]⟩,⟨7,10,[]⟩,⟨10,4,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨23,4,[]⟩,⟨31,2,[]⟩,⟨37,7,[]⟩,⟨39,1,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩]
def batchB015 : List Choice := [⟨67,0,[]⟩,⟨71,1,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨103,0,[]⟩,⟨111,0,[]⟩,⟨119,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB015))⟩
end NOTTKernel.R06670

namespace NOTTKernel.R06670
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06670

namespace NOTTKernel.R06670
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06670

namespace NOTTKernel.R06670
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06670

namespace NOTTKernel.R06670
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 23, 29760569651802360891773865867898858458651880824917197389357421853811236305986330368043370823767167296776303697484311210326418535674903036243060766773944647759014865860461310425569610647307713566388914861678353214772707561705177676069075703450117066838706844704077304195281490264088344436837843979902514737986413388565364768880023156914359285238448173701164572972726906956991270989045273547259077852234516271964104815168670454561602120017391699558314378891512004371855676668938552964976145622219617504245045962101345465582609334714351599764837140374254800642569703324844624069939371804663788893496797704363209500130663281683411813146198256056288616375514867677308257109882688445377930650056797383206360160099370650623425352912087265394965022558810210788229879415447577)] 15 1622100797029023170818496345281473679953655502849)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(1125899906842624, 9, 8729853942900235412767122845310955870375273976801663071094985701145193225015631919969116751098477764491888402086040077043897834613080139816331717312536127626989375186827383107646782118669572281430819248873234945811325129857833510445422235665644809151592933353452936545856769338067915619685117411353)] 1 103),(Sparse.frame 127 [(1125899906842624, 23, 29760569651802360891773865867898858458651880824917197389357421853811236305986330368043370823767167296776303697484311210326418535674903036243060766773944647759014865860461310425569610647307713566388914861678353214772707561705177676069075703450117066838706844704077304195281490264088344436837843979902514737986413388565364768880023156914359285238448173701164572972726906956991270989045273547259077852234516271964104815168670454561602120017391699558314378891512004371855676668938552964976145622219617504245045962101345465582609334714351599764837140374254800642569703324844624069939371804663788893496797704363209500130663281683411813146198256056288616375514867677308257109882688445377930650056797383206360160099370650623425352912087265394965022558810210788229879415447577)] 6 2559223806208079911)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 105 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 9 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06670

namespace NOTTKernel.R06670
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R06670

namespace NOTTKernel.R06670
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06670

namespace NOTTKernel.R06670
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB015 : batchB015.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06670

namespace NOTTKernel.R06670
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB015))
end NOTTKernel.R06670

namespace NOTTKernel.R06670
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,2,7,5,3],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06670
