import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,31,127],7)
def packet : Insertion.Rows.Replay.Packet := ⟨7128000000000,71283212386387848,[1,1,1,2,1,3,3,3,3,6,3,9,3,9,6,24,9,33],[[1571982136013678400000,0,5,6],[328369601745424800000,0,7,8],[21393140347378800000,2,1,2],[545820564219004800000,31],[272476903575808800000000,32,8,10,91,8985,3],[3569318200800000000,1,0],[3569318200800000000,1,1],[3569318200800000000,1,2],[3569318200800000000,1,3],[3569318200800000000,1,4],[3569318200800000000,1,5],[3569318200800000000,1,6],[3569318200800000000,1,7],[3569318200800000000,1,8],[1,34,3,1,24561925389855216000000000],[1,34,5,1,49123850779710432000000000]]⟩
def wire : List Int := (([9,7,-4180596907760,18,0,0,0,382713443061,0,0,1,1,0,382663368451,0,1,0,50074610,2,1,0,322637722134,0,1,0,60075720927,3,2,1,322587647524,-3445836895322,2,2,100149220,1,120151441854,5,2,1,442638940158,-6891673790644,1,1,-119951143414,7,3,1,382563219231] ++ [0,2,5,180227162781,3,-179926715121,15,4,1,382513144621,0,1,7,200298440,31,5,1,382463070011,0,1,15,250373050,47,5,1,382463070011,0,1,15,250373050,63,6,1,382412995401,0,2,47,300447660,31,300447660,95,6,1,382412995401,0,1,31,2205662591338]) ++ ([127,7,1,382362920791,0,2,95,350522270,63,350522270,159,6,1,382412995401,0,1,31,300447660,191,7,1,382362920791,0,2,159,350522270,63,350522270,223,7,1,382362920791,0,2,159,2205712665948,95,350522270,255,8,1,382312846181,0,3,223,400596880,191,400596880] ++ [127,400596880,383,8,1,50074610,0,1,127,3519178417239,511,9,1,0,0,2,383,450671490,255,3440815615629]))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,383,511],18,511,-4180596907760,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,382713443061,0,3322567008955,[],[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,383,511]⟩] [⟨1,382663368451,0,3382542580662,[(0, 50074610)],[1,3,5,7,15,31,47,63,95,127,159,191,223,255,383,511]⟩]) (HAppend.hAppend [⟨2,322637722134,0,3262491288028,[(0, 60075720927)],[2,3,7,15,31,47,63,95,127,159,191,223,255,383,511]⟩] [⟨3,322587647524,-3445836895322,3262391138808,[(2, 100149220),(1, 120151441854)],[3,7,15,31,47,63,95,127,159,191,223,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,442638940158,-6891673790644,3622545016710,[(1, -119951143414)],[5,7,15,31,47,63,95,127,159,191,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,382563219231,0,3442317853929,[(5, 180227162781),(3, -179926715121)],[7,15,31,47,63,95,127,159,191,223,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨6,382513144621,0,3442117555489,[(7, 200298440)],[15,31,47,63,95,127,159,191,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,382463070011,0,3441867182439,[(15, 250373050)],[31,63,95,127,159,191,223,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨8,382463070011,0,3441867182439,[(15, 250373050)],[47,63,127,191,255,383,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨9,382412995401,0,3441566734779,[(47, 300447660),(31, 300447660)],[63,127,191,255,383,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,382412995401,0,3441566734779,[(31, 2205662591338)],[95,127,223,255,383,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨11,382362920791,0,3441216212509,[(95, 350522270),(63, 350522270)],[127,255,383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,382412995401,0,3441566734779,[(31, 300447660)],[159,191,223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,382362920791,0,3441216212509,[(159, 350522270),(63, 350522270)],[191,255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨14,382362920791,0,3441216212509,[(159, 2205712665948),(95, 350522270)],[223,255,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨15,382312846181,0,3440815615629,[(223, 400596880),(191, 400596880),(127, 400596880)],[255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨16,50074610,0,450671490,[(127, 3519178417239)],[383,511]⟩]) (HAppend.hAppend (List.replicate 127 (default : Site)) [⟨17,0,0,0,[(383, 450671490),(255, 3440815615629)],[511]⟩])))))).toArray,[3,5,7,15,31,47,63,95,127,159,191,223,255,383]⟩
def initial : Sparse.Cells := [(17, 33, 1496203387499),(16, 9, 315784940163),(15, 24, -81403212371170),(14, 6, -12083098635280),(13, 9, -37972907246022),(12, 3, -12658687315484),(11, 9, -31356820814988),(10, 3, -6042600884450),(9, 6, -25317374630968),(8, 3, -12659588658464),(7, 3, -12659588658464),(6, 3, -12660339777614),(5, 3, -12660940672934),(4, 1, -11192171767208),(3, 2, -15072490219553),(2, 1, -4120521186833),(1, 1, -4180546833150),(0, 1, -4180596907760)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,66,[]⟩]
def batchB001 : List Choice := [⟨5,113,[]⟩]
def batchB002 : List Choice := [⟨7,7,[]⟩,⟨15,6,[]⟩,⟨31,4,[]⟩,⟨47,4,[]⟩,⟨63,2,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,2,[]⟩,⟨191,1,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨383,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002))⟩
end NOTTKernel.R10629

namespace NOTTKernel.R10629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10629

namespace NOTTKernel.R10629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10629

namespace NOTTKernel.R10629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10629

namespace NOTTKernel.R10629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10629

namespace NOTTKernel.R10629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB001P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(1125899906842624, 14, 12065159416120959824328934723169916783073990394647584616724220875826837412436525159828865827380329062059193470475781145071981875686318386480735872763884972968231067480181964233146835572437807478813857008084681617799422142224434992285887467825584595556603508481443728992383960094606815214196671456089091696143611574546065980573340462981334580478147037198924283305573151833336606958441457131516273825609577012054507066808101990701601445161004754565377139845913620979729)] 10 121109859637066921480421464094725)]
theorem rootB001 : Sparse.beginGate view 5 = some sB001P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB001P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(2251799813685248, 12, 3740405965273190669938839315897537173715924064343823633781626289198675936155725660575448149974107975151672696770743538626172422765746339141299496623493865034748634521343638704292720467036407889596252524358821912650490579405058193138829414470403956587870062094492952579286696619665163160372958256004882019841679417704690613229066123958524496776788322049166771386383253003203294405674000469483219133685084177)] 2 391327),(Sparse.frame 127 [(1125899906842624, 14, 12065159416120959824328934723169916783073990394647584616724220875826837412436525159828865827380329062059193470475781145071981875686318386480735872763884972968231067480181964233146835572437807478813857008084681617799422142224434992285887467825584595556603508481443728992383960094606815214196671456089091696143611574546065980573340462981334580478147037198924283305573151833336606958441457131516273825609577012054507066808101990701601445161004754565377139845913620979729)] 7 14099043286064048470047)]
theorem passB001P00000_1 : Sparse.Segment view sB001P00000_0 0 [] sB001P00000_1 96 :=
  FilterStep.segment view sB001P00000_0 0 [] sB001P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB001P00000_2 : Sparse.Segment view sB001P00000_1 96 [] [] 113 :=
  FilterStep.segment view sB001P00000_1 96 [] [] 17 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R10629

namespace NOTTKernel.R10629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 5 rootB001 (Sparse.join passB001P00000_1 passB001P00000_2)
end NOTTKernel.R10629

namespace NOTTKernel.R10629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10629

namespace NOTTKernel.R10629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB001 passB002))
end NOTTKernel.R10629

namespace NOTTKernel.R10629
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,31,127],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10629
