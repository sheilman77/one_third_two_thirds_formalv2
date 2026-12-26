import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10101
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,5,15,15,47,255],7)
def packet : Insertion.Rows.Replay.Packet := ⟨196560000000000,1966412050593354000,[1,1,1,2,1,3,3,1,4,7,3,10,3,10,6,26,3,13,9,48,48],[[90366017577105816000000,0,4,5],[26548495605718632000000,2,1,2],[13116581078753880000000,20],[1374724797517562400000000,32,8,100,997,9970,3],[902278437278400000000,1,0],[902278437278400000000,1,1],[902278437278400000000,1,2],[902278437278400000000,1,3],[902278437278400000000,1,4],[902278437278400000000,1,5],[902278437278400000000,1,6],[902278437278400000000,1,7],[902278437278400000000,1,8],[1,33,3,0,1573989729450465600000000000],[1,34,3,1,786994864725232800000000000]]⟩
def wire : List Int := (([9,7,-12091064558263,21,0,0,0,2705443440720,0,0,1,1,0,2704984406106,0,1,0,459034614,2,1,0,3672276912,0,1,0,2701771163808,3,2,1,3213242298,-4003840378130,2,2,918069228,1,5403542327616,5,2,1,3403917311621,0,1,1,-1397865811030,7,3,1,702146147813] ++ [0,2,5,8105313491424,3,-2096798716545,15,4,1,701687113199,0,1,7,1836138456,21,3,1,3403458277007,0,1,5,1377103842,23,4,1,701687113199,0,2,21,10807084655232,7,1836138456,31,5,1,701228078585,0,2,23,2295173070,15,2295173070,47,5,1,701228078585,0,1]) ++ ([15,4599670914681,63,6,1,700769043971,0,2,47,2754207684,31,2754207684,79,5,1,701228078585,0,1,15,2295173070,95,6,1,700769043971,0,2,79,2754207684,31,2754207684,111,6,1,700769043971,0,2,79,4600129949295,47,2754207684,127,7,1,700310009357,0,3,111,3213242298] ++ ([95,3213242298,63,3213242298,175,6,1,700769043971,0,1,47,2754207684,191,7,1,700310009357,0,2,175,3213242298,63,3213242298,239,7,1,700310009357,0,2,175,3213242298,111,3213242298,255,8,1,699850974743,0,3,239,3672276912,191,3672276912,127,3672276912,511,9,1,0] ++ [0,1,255,6298658772687])))
def view : Image := ⟨[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,511],21,511,-12091064558263,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2705443440720,0,6918320327598,[],[0,1,2,3,5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩] [⟨1,2704984406106,0,9619173422178,[(0, 459034614)],[1,3,5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩]) (HAppend.hAppend [⟨2,3672276912,0,4216549163790,[(0, 2701771163808)],[2,3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩] [⟨3,3213242298,-4003840378130,4215631094562,[(2, 918069228),(1, 5403542327616)],[3,7,15,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,3403917311621,0,14417743302531,[(1, -1397865811030)],[5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,702146147813,0,6312429811107,[(5, 8105313491424),(3, -2096798716545)],[7,15,23,31,47,63,79,95,111,127,175,191,239,255,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,701687113199,0,6310593672651,[(7, 1836138456)],[15,31,47,63,79,95,111,127,175,191,239,255,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨7,3403458277007,0,17117678327883,[(5, 1377103842)],[21,23,31,63,95,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,701687113199,0,6310593672651,[(21, 10807084655232),(7, 1836138456)],[23,31,63,95,127,191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,701228078585,0,6308298499581,[(23, 2295173070),(15, 2295173070)],[31,63,95,127,191,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨10,701228078585,0,6308298499581,[(15, 4599670914681)],[47,63,111,127,175,191,239,255,511]⟩] (List.replicate 15 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨11,700769043971,0,6305544291897,[(47, 2754207684),(31, 2754207684)],[63,127,191,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨12,701228078585,0,6308298499581,[(15, 2295173070)],[79,95,111,127,239,255,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨13,700769043971,0,6305544291897,[(79, 2754207684),(31, 2754207684)],[95,127,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨14,700769043971,0,6305544291897,[(79, 4600129949295),(47, 2754207684)],[111,127,239,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨15,700310009357,0,6302331049599,[(111, 3213242298),(95, 3213242298),(63, 3213242298)],[127,255,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨16,700769043971,0,6305544291897,[(47, 2754207684)],[175,191,239,255,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,700310009357,0,6302331049599,[(175, 3213242298),(63, 3213242298)],[191,255,511]⟩] (List.replicate 47 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨18,700310009357,0,6302331049599,[(175, 3213242298),(111, 3213242298)],[239,255,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨19,699850974743,0,6298658772687,[(239, 3672276912),(191, 3672276912),(127, 3672276912)],[255,511]⟩] (HAppend.hAppend (List.replicate 255 (default : Site)) [⟨20,0,0,0,[(255, 6298658772687)],[511]⟩]))))))).toArray,[3,5,7,15,21,23,31,47,63,79,95,111,127,175,191,239,255]⟩
def initial : Sparse.Cells := [(20, 48, 20505204625542),(19, 48, -281830416463434),(18, 9, -35489310864744),(17, 13, -77575082555211),(16, 3, -11839410015142),(15, 26, -168942292335255),(14, 6, -23678820030284),(13, 10, -79569571914776),(12, 3, -25639799863027),(11, 10, -65777444689943),(10, 3, -11847672638194),(9, 7, -53957314128589),(8, 4, -28326694957842),(7, 1, -13487094230837),(6, 3, -25646685382237),(5, 3, -25652193797605),(4, 1, -13488471334679),(3, 2, -24083119277520),(2, 1, -9389293394455),(1, 1, -12090605523649),(0, 1, -12091064558263)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,110,[]⟩]
def batchB001 : List Choice := [⟨5,8,[]⟩,⟨7,12,[]⟩,⟨15,4,[]⟩,⟨21,4,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨79,2,[]⟩,⟨95,1,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨239,0,[]⟩,⟨255,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R10101

namespace NOTTKernel.R10101
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10101

namespace NOTTKernel.R10101
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10101

namespace NOTTKernel.R10101
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10101

namespace NOTTKernel.R10101
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(4503599627370496, 16, 839960907833811629135827086909232105482342275535928434587786066856276764023167698405383438517654154887429788544201203281494562653384900357547976564018553571627487591103647010105875612836565901441333471639032654143370913275506482532257884462127430835735420374158691354090483700165074027308427373934717827758868954871796228661901875331073724633700604771773351640167531828224557452244922047651909431947507150297620773777141414881684065931551215687142071605150540393957708880669860823631191817607999941295780035082631298168003271148175724728027734372429844)] 11 164925809279812169707507907532175363)]
theorem rootB000 : Sparse.beginGate view 3 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(9007199254740992, 8, 814520795957675177658847709100380526224030115442276625830462462351737366613434466672412337991232329756506733228404670268486782781392789081822406088060165980841208959016058956260134868272307869686390868984136297697747823967976232218940098906328544085709759113442722531677794455572)] 3 532871231),(Sparse.frame 127 [(4503599627370496, 16, 839960907833811629135827086909232105482342275535928434587786066856276764023167698405383438517654154887429788544201203281494562653384900357547976564018553571627487591103647010105875612836565901441333471639032654143370913275506482532257884462127430835735420374158691354090483700165074027308427373934717827758868954871796228661901875331073724633700604771773351640167531828224557452244922047651909431947507150297620773777141414881684065931551215687142071605150540393957708880669860823631191817607999941295780035082631298168003271148175724728027734372429844)] 7 9374946857850100611103)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 110 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 14 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10101

namespace NOTTKernel.R10101
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 3 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R10101

namespace NOTTKernel.R10101
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10101

namespace NOTTKernel.R10101
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R10101

namespace NOTTKernel.R10101
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,5,15,15,47,255],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10101
