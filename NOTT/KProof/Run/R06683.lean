import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R06683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,2,7,7],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10001157890890,[],[[544894645285300000,0,0,1],[191523149968400000,0,3,4],[235460597357900000,0,4,5],[59581159320000000,1,4],[2756439215820000000,1,5],[1929818150000000,1,0],[1929818150000000,1,1],[1929818150000000,1,2],[1929818150000000,1,3]]⟩
def wire : List Int := ([6,1,-5312770725541,15,0,0,0,282373964774,0,0,1,1,1,282180982959,0,1,0,192981815,2,1,1,282180982959,0,1,0,5449139434668,3,2,1,281988001144,0,2,2,385963630,1,385963630,5,2,1,281988001144,0,1,1,385963630,7,3,1,281795019329] ++ ([0,2,5,578945445,3,578945445,10,2,1,281988001144,0,1,2,385963630,11,3,1,281795019329,0,2,10,578945445,3,578945445,15,4,1,281602037514,0,2,11,771927260,7,771927260,23,4,1,275836903397,0,1,7,1939063963412,31,5,1,275643921582,0,2] ++ [23,964909075,15,29790579660,39,4,1,6151097747,0,1,7,3457181659907,47,5,1,5958115932,0,2,39,964909075,15,3732825581489,55,5,1,192981815,0,2,39,1945022079344,23,1378219607910,63,6,1,0,0,3,55,1157890890,47,35748695592,31,1653863529492]))
def view : Image := ⟨[0,1,2,3,5,7,10,11,15,23,31,39,47,55,63],15,63,-5312770725541,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,282373964774,0,1685583927302,[],[0,1,2,3,5,7,10,11,15,23,31,39,47,55,63]⟩] (HAppend.hAppend [⟨1,282180982959,0,1685390945487,[(0, 192981815)],[1,3,5,7,11,15,23,31,39,47,55,63]⟩] [⟨2,282180982959,0,1685390945487,[(0, 5449139434668)],[2,3,7,10,11,15,23,31,39,47,55,63]⟩])) (HAppend.hAppend [⟨3,281988001144,0,1685004981857,[(2, 385963630),(1, 385963630)],[3,7,11,15,23,31,39,47,55,63]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,281988001144,0,1685004981857,[(1, 385963630)],[5,7,15,23,31,39,47,55,63]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,281795019329,0,1684426036412,[(5, 578945445),(3, 578945445)],[7,15,23,31,39,47,55,63]⟩] (List.replicate 2 (default : Site)))) (HAppend.hAppend [⟨6,281988001144,0,1685004981857,[(2, 385963630)],[10,11,15,31,47,63]⟩] (HAppend.hAppend [⟨7,281795019329,0,1684426036412,[(10, 578945445),(3, 578945445)],[11,15,31,47,63]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨8,281602037514,0,1683654109152,[(11, 771927260),(7, 771927260)],[15,31,47,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,275836903397,0,1379377498800,[(7, 1939063963412)],[23,31,55,63]⟩])) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,275643921582,0,1653863529492,[(23, 964909075),(15, 29790579660)],[31,63]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨11,6151097747,0,36713604667,[(7, 3457181659907)],[39,47,55,63]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,5958115932,0,35748695592,[(39, 964909075),(15, 3732825581489)],[47,63]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨13,192981815,0,1157890890,[(39, 1945022079344),(23, 1378219607910)],[55,63]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨14,0,0,0,[(55, 1157890890),(47, 35748695592),(31, 1653863529492)],[63]⟩])))))).toArray,[1,2,3,5,7,10,11,15,23,31,39,47,55]⟩
def initial : Sparse.Cells := [(14, 24, 7162162218142),(13, 6, 5186677829519),(12, 9, 6767295058993),(11, 3, -114347071379),(10, 9, -20005268041466),(9, 3, -4668700160864),(8, 6, -15518206085787),(7, 3, -5036945598247),(6, 1, 136754672757),(5, 3, -10485892051100),(4, 1, -5312191780096),(3, 2, -5175437107339),(2, 1, 136368709127),(1, 1, -5312577743726),(0, 1, -5312770725541)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def hB000P00000_1 : List Nat := [1,2,48,50,51,52,53,54,55,57,74,77,89,91,92,93,94,95,96]
def hB000P00000_2 : List Nat := [103,106,108,110,113,114,116,117,118,119,120,121,122,123,124,128,147,149,150,160,162,163,164,165,166,167,178,180,181,182,183,184,185,186,187,188,190]
def hB000P00000_3 : List Nat := [196,199,202,204,206,209,210,212,213,214,215,216,217,218,219]
def batchB000 : List Choice := [⟨1,222,(HAppend.hAppend hB000P00000_1 (HAppend.hAppend hB000P00000_2 hB000P00000_3))⟩]
def batchB001 : List Choice := [⟨2,6,[]⟩,⟨3,10,[]⟩,⟨5,58,[1,2,12,14,15,16,17,18,29,31,32,33,34,35,36,37,50,52,53,54,55,56,57]⟩,⟨7,7,[6]⟩,⟨10,4,[]⟩,⟨11,4,[3]⟩]
def batchB007 : List Choice := [⟨15,3,[2]⟩,⟨23,2,[]⟩,⟨31,2,[1]⟩,⟨39,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB007))⟩
end NOTTKernel.R06683

namespace NOTTKernel.R06683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R06683

namespace NOTTKernel.R06683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R06683

namespace NOTTKernel.R06683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R06683

namespace NOTTKernel.R06683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(281474976710656, 12, 11904382608535607336369586264089635029423555171650862095057751966896039294842044232995812381180919764220841623375296713978348492916225821430756556737536073516152526972120381549006711788329484414186748300422323861201453041939057405925248548972259605482550220221166960824215811294390418022051797279710708381143482402630515398416192978439753210427729642450108379788497467107392025371623438)] 9 12074601668224544679078664193)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 119 [(9007199254740992, 4, 803047058885085679842722434834671788047558887940386259266034344863884282497972741786821716565060637924748395850257091436172975165374013454)] 1 39),(Sparse.frame 126 [(562949953421312, 12, 94259467813598900200296867244824142039232115114697844881354410346182189807196447044365737820109254282258099144281415339134477478835783332944281733316211993278608748139437887606036297778876732519403168106647938984244178085032594603020670499020930889121203684500974848154034704163694831002204957711951112042045600023611889580789255806883389434877726937960402803249237955917418665021679133728782)] 6 1405668639138404359),(Sparse.frame 127 [(281474976710656, 12, 11904382608535607336369586264089635029423555171650862095057751966896039294842044232995812381180919764220841623375296713978348492916225821430756556737536073516152526972120381549006711788329484414186748300422323861201453041939057405925248548972259605482550220221166960824215811294390418022051797279710708381143482402630515398416192978439753210427729642450108379788497467107392025371623438)] 8 5895801595812765956581379)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 hB000P00000_1 sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
def sB000P00000_2 : Sparse.Jobs := [(Sparse.frame 125 [(562949953421312, 8, 252196890102125797900053635587763493425013589792333059016539968016366907156969677789789127987352583881695742017464358608708632413315869890898800888201726105727876878495331134296744558507905270286282745694115035107544436392649029660568953839417718823875560226830)] 1 15),(Sparse.frame 126 [(562949953421312, 8, 3030011538685218762079797482539237173977337216659301003490860548004793191872961396134893232222031208832406288392268704455222911429647128289196747201262450413518842671524310724426381274261711302296885857334229576034114519792237211180744463609305964036073645883406)] 4 335137519631),(Sparse.frame 127 [(281474976710656, 12, 11904382608535607336369586264089635029423555171650862095057751966896039294842044232995812381180919764220841623375296713978348492916225821430756556737536073516152526972120381549006711788329484414186748300422323861201453041939057405925248548972259605482550220221166960824215811294390418022051797279710708381143482402630515398416192978439753210427729642450108379788497467107392025371623438)] 5 686361640204299)]
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 192 :=
  FilterStep.segment view sB000P00000_1 96 hB000P00000_2 sB000P00000_2 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_3 : Sparse.Segment view sB000P00000_2 192 hB000P00000_3 [] 222 :=
  FilterStep.segment view sB000P00000_2 192 hB000P00000_3 [] 30 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R06683

namespace NOTTKernel.R06683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 (Sparse.join passB000P00000_2 passB000P00000_3))
end NOTTKernel.R06683

namespace NOTTKernel.R06683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06683

namespace NOTTKernel.R06683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB007 : batchB007.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R06683

namespace NOTTKernel.R06683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB007))
end NOTTKernel.R06683

namespace NOTTKernel.R06683
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,2,7,7],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R06683
