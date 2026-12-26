import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07357
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,7,11,11],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003632183666,[],[[635148682617200000,0,0,1],[21893458965000000,0,2,3],[91395936987100000,0,4,5],[190076443558000000,0,5,6],[3074273893630000,7,0,1],[15371369468150000000,25,6,20,157],[5188833810000000,1,0],[5188833810000000,1,1],[5188833810000000,1,2],[5188833810000000,1,3],[5188833810000000,1,4],[5188833810000000,1,5],[5188833810000000,1,6]]⟩
def wire : List Int := (([7,1,-5462177046531,19,0,0,0,387470650656,0,0,1,1,1,3113300286,0,1,0,384357350370,2,1,1,694379156638,0,1,0,6044578320190,3,2,1,310021806268,0,2,2,768714700740,1,-613817011964,5,2,1,2594416905,0,1,1,1037766762,7,3,1,309502922887] ++ [0,2,5,-920725517946,3,1556650143,11,3,1,309502922887,0,1,3,220491239793,15,4,1,308984039506,0,2,11,2075533524,7,2075533524,23,4,1,308984039506,0,1,7,2075533524,31,5,1,308465156125,0,2,23,2594416905,15,2594416905,43,4,1,308984039506,0,1]) ++ ([11,916034903395,47,5,1,308465156125,0,2,43,2594416905,15,916553786776,63,6,1,307946272744,0,2,47,3113300286,31,3113300286,75,4,1,1556650143,0,1,11,3132549526556,79,5,1,1037766762,0,2,75,2594416905,15,3440495799300,95,6,1,518883381,0,2,79,3113300286] ++ [31,3748442072044,107,5,1,1037766762,0,2,75,916553786776,43,1539731363720,111,6,1,518883381,0,3,107,3113300286,79,917072670157,47,1847677636464,127,7,1,0,0,3,111,3632183667,95,3632183667,63,2155623909208]))
def view : Image := ⟨[0,1,2,3,5,7,11,15,23,31,43,47,63,75,79,95,107,111,127],19,127,-5462177046531,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,387470650656,0,1628076759109,[],[0,1,2,3,5,7,11,15,23,31,43,47,63,75,79,95,107,111,127]⟩] [⟨1,3113300286,0,1243719408739,[(0, 384357350370)],[1,3,5,7,11,15,23,31,43,47,63,75,79,95,107,111,127]⟩]) (HAppend.hAppend [⟨2,694379156638,0,2933678510806,[(0, 6044578320190)],[2,3,7,11,15,23,31,43,47,63,75,79,95,107,111,127]⟩] [⟨3,310021806268,0,2164963810066,[(2, 768714700740),(1, -613817011964)],[3,7,11,15,23,31,43,47,63,75,79,95,107,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2594416905,0,1242681641977,[(1, 1037766762)],[5,7,15,23,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,309502922887,0,2163407159923,[(5, -920725517946),(3, 1556650143)],[7,15,23,31,47,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨6,309502922887,0,2163407159923,[(3, 220491239793)],[11,15,31,43,47,63,75,79,95,107,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨7,308984039506,0,2161331626399,[(11, 2075533524),(7, 2075533524)],[15,31,47,63,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨8,308984039506,0,2161331626399,[(7, 2075533524)],[23,31,63,95,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨9,308465156125,0,2158737209494,[(23, 2594416905),(15, 2594416905)],[31,63,95,127]⟩] (List.replicate 11 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨10,308984039506,0,1546476847673,[(11, 916034903395)],[43,47,63,107,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨11,308465156125,0,1851309820131,[(43, 2594416905),(15, 916553786776)],[47,63,111,127]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨12,307946272744,0,2155623909208,[(47, 3113300286),(31, 3113300286)],[63,127]⟩] (List.replicate 11 (default : Site))) (HAppend.hAppend [⟨13,1556650143,0,9339900858,[(11, 3132549526556)],[75,79,95,107,111,127]⟩] (List.replicate 3 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,1037766762,0,6745483953,[(75, 2594416905),(15, 3440495799300)],[79,95,111,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨15,518883381,0,3632183667,[(79, 3113300286),(31, 3748442072044)],[95,127]⟩] (List.replicate 11 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1037766762,0,6745483953,[(75, 916553786776),(43, 1539731363720)],[107,111,127]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨17,518883381,0,3632183667,[(107, 3113300286),(79, 917072670157),(47, 1847677636464)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨18,0,0,0,[(111, 3632183667),(95, 3632183667),(63, 2155623909208)],[127]⟩]))))))).toArray,[1,2,3,5,7,11,15,23,31,43,47,63,75,79,95,107,111]⟩
def initial : Sparse.Cells := [(18, 48, 25313735087348),(17, 18, 18221935015117),(16, 4, 5210662652614),(15, 15, 10826474428053),(14, 7, 5349153161977),(13, 2, 2365560798972),(12, 15, -36188895054953),(11, 7, -11703586146965),(10, 2, -2067468447350),(9, 8, -24532008412278),(8, 3, -10328688280213),(7, 5, -14224075467305),(6, 2, -3899538254140),(5, 3, -10334914880785),(4, 1, -5076781929399),(3, 2, -4340520733726),(2, 1, 582401273659),(1, 1, -5077819696161),(0, 1, -5462177046531)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,136,[]⟩]
def batchB001 : List Choice := [⟨2,4,[]⟩,⟨3,6,[]⟩,⟨5,37,[36]⟩,⟨7,10,[]⟩,⟨11,3,[]⟩,⟨15,2,[]⟩,⟨23,3,[]⟩,⟨31,2,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨107,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB001)⟩
end NOTTKernel.R07357

namespace NOTTKernel.R07357
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07357

namespace NOTTKernel.R07357
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07357

namespace NOTTKernel.R07357
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07357

namespace NOTTKernel.R07357
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(562949953421312, 17, 11602540527904112556370180137144672701970895742308554103101638727490852879457202362786760379968587340102997482670775674895657549114667411509789148120700577669035625796886515547799111090070996132553354955232806483386718386553862498594646014756567457357261557509600021155613078597934816220117688335335806637505460582954409269802289371119714698574096835868405211582926928018691875344270894450958219590677550970922480962113142912552556487899663212256727896685530853984525541604391318222314846781461049964655924138047397718052722493573880735972121347636417773586)] 11 81808478623570606050215443688331265)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 125 [(562949953421312, 11, 53087951744228705522232452630491915562246922659886628464478429458900658144267204246182933651599362287370682802313442965947157757541275541182271213780929206074897403887897209443725246935800739507415369877530184301876870530881387005476138563384906988885507881664085435831265433654879975772381512953528103540918199065461819668488210)] 6 2270641311323289607),(Sparse.frame 126 [(1125899906842624, 11, 332831697017270338569791638338251149296031068662406378231188188865975277170350067136004090520420187790635514145058430782877859656532077399214917709725820855481719781112959132095341535048652644497457803448003699823975089710355416344487572035553243640606881132256898723107430969765815151968722467750607939557238380413785204314354536266517239309377126300112283926546)] 6 2270641311323289607),(Sparse.frame 127 [(562949953421312, 17, 11602540527904112556370180137144672701970895742308554103101638727490852879457202362786760379968587340102997482670775674895657549114667411509789148120700577669035625796886515547799111090070996132553354955232806483386718386553862498594646014756567457357261557509600021155613078597934816220117688335335806637505460582954409269802289371119714698574096835868405211582926928018691875344270894450958219590677550970922480962113142912552556487899663212256727896685530853984525541604391318222314846781461049964655924138047397718052722493573880735972121347636417773586)] 8 9523760367134889360775175)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 136 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 40 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R07357

namespace NOTTKernel.R07357
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R07357

namespace NOTTKernel.R07357
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07357

namespace NOTTKernel.R07357
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB001)
end NOTTKernel.R07357

namespace NOTTKernel.R07357
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,7,11,11],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07357
