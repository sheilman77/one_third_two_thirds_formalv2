import NOTT.KProof.FilterStep
import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,11,95],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10003072325518,[],[[259935752728200000,0,5,6],[371908076980400000,0,6,7],[295989366350600000,0,7,8],[36083401970400000000,26,8,20,177],[3413695020000000,1,0],[3413695020000000,1,1],[3413695020000000,1,2],[3413695020000000,1,3],[3413695020000000,1,4],[3413695020000000,1,5],[3413695020000000,1,6],[3413695020000000,1,7],[3413695020000000,1,8]]⟩
def wire : List Int := (([9,4,-9502481524308,31,0,0,0,724740364926,0,0,1,1,1,724398995424,0,1,0,341369502,2,1,1,724398995424,0,1,0,341369502,3,2,1,724057625922,0,2,2,682739004,1,682739004,5,2,1,724057625922,0,1,1,682739004,7,3,1,723716256420] ++ ([0,2,5,1024108506,3,1024108506,9,2,1,724057625922,0,1,1,682739004,11,3,1,723716256420,0,2,9,1024108506,3,1024108506,13,3,1,723716256420,0,2,9,1024108506,5,1024108506,15,4,1,723374886918,0,3,13,1365478008,11,1365478008,7,1365478008,23,4] ++ [1,723374886918,0,1,7,1365478008,31,5,1,723033517416,0,2,23,1706847510,15,1706847510,39,4,1,723374886918,0,1,7,1365478008,47,5,1,723033517416,0,2,39,1706847510,15,1706847510,55,5,1,723033517416,0,2,39,1706847510,23,1706847510,63,6,1,722692147914])) ++ (([0,3,55,2048217012,47,2048217012,31,2048217012,87,5,1,723033517416,0,1,23,2601064374792,95,6,1,722692147914,0,2,87,2048217012,31,2601405744294,119,6,1,722692147914,0,2,87,2048217012,55,2048217012,127,7,1,722350778412,0,3,119,2389586514,95,2389586514,63,2389586514] ++ [139,4,1,723374886918,0,1,11,3720446247812,143,5,1,723033517416,0,2,139,1706847510,15,3720787617314,159,6,1,722692147914,0,2,143,2048217012,31,3721128986816,175,6,1,722692147914,0,2,143,2048217012,47,3721128986816,191,7,1,722350778412,0,3,175,2389586514,159,2389586514]) ++ ([63,3721470356318,223,7,1,722350778412,0,2,159,2601747113796,95,2389586514,255,8,1,722009408910,0,3,223,2730956016,191,2730956016,127,2730956016,351,7,1,682739004,0,1,95,8013959525876,383,8,1,341369502,0,2,351,2730956016,127,8735968934786,479,8,1,341369502,0,2] ++ [351,2730956016,223,5776075271280,511,9,1,0,0,3,479,3072325518,383,3072325518,255,6498084680190])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,351,383,479,511],31,511,-9502481524308,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,724740364926,0,6510373982262,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,351,383,479,511]⟩] (HAppend.hAppend [⟨1,724398995424,0,6510032612760,[(0, 341369502)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,351,383,479,511]⟩] [⟨2,724398995424,0,6510032612760,[(0, 341369502)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend [⟨3,724057625922,0,6509349873756,[(2, 682739004),(1, 682739004)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨4,724057625922,0,6509349873756,[(1, 682739004)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,351,383,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨5,723716256420,0,6508325765250,[(5, 1024108506),(3, 1024108506)],[7,15,23,31,39,47,55,63,87,95,119,127,143,159,175,191,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,724057625922,0,6509349873756,[(1, 682739004)],[9,11,13,15,31,47,63,95,127,139,143,159,175,191,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,723716256420,0,6508325765250,[(9, 1024108506),(3, 1024108506)],[11,15,31,47,63,95,127,139,143,159,175,191,223,255,351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨8,723716256420,0,6508325765250,[(9, 1024108506),(5, 1024108506)],[13,15,31,47,63,95,127,143,159,175,191,223,255,351,383,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨9,723374886918,0,6506960287242,[(13, 1365478008),(11, 1365478008),(7, 1365478008)],[15,31,47,63,95,127,143,159,175,191,223,255,351,383,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨10,723374886918,0,6506960287242,[(7, 1365478008)],[23,31,55,63,87,95,119,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨11,723033517416,0,6505253439732,[(23, 1706847510),(15, 1706847510)],[31,63,95,127,159,191,223,255,351,383,479,511]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨12,723374886918,0,6506960287242,[(7, 1365478008)],[39,47,55,63,119,127,175,191,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨13,723033517416,0,6505253439732,[(39, 1706847510),(15, 1706847510)],[47,63,127,175,191,255,383,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨14,723033517416,0,6505253439732,[(39, 1706847510),(23, 1706847510)],[55,63,119,127,191,255,383,511]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,722692147914,0,6503205222720,[(55, 2048217012),(47, 2048217012),(31, 2048217012)],[63,127,191,255,383,511]⟩] (List.replicate 23 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨16,723033517416,0,5783585400324,[(23, 2601064374792)],[87,95,119,127,223,255,351,383,479,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,722692147914,0,5781537183312,[(87, 2048217012),(31, 2601405744294)],[95,127,223,255,351,383,479,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨18,722692147914,0,6503205222720,[(87, 2048217012),(55, 2048217012)],[119,127,255,383,511]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,722350778412,0,6500815636206,[(119, 2389586514),(95, 2389586514),(63, 2389586514)],[127,255,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) (HAppend.hAppend [⟨20,723374886918,0,6506960287242,[(11, 3720446247812)],[139,143,159,175,191,223,255,479,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨21,723033517416,0,6505253439732,[(139, 1706847510),(15, 3720787617314)],[143,159,175,191,223,255,479,511]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨22,722692147914,0,6503205222720,[(143, 2048217012),(31, 3721128986816)],[159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨23,722692147914,0,6503205222720,[(143, 2048217012),(47, 3721128986816)],[175,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨24,722350778412,0,6500815636206,[(175, 2389586514),(159, 2389586514),(63, 3721470356318)],[191,255,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,722350778412,0,5779147596798,[(159, 2601747113796),(95, 2389586514)],[223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨26,722009408910,0,6498084680190,[(223, 2730956016),(191, 2730956016),(127, 2730956016)],[255,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨27,682739004,0,5803281534,[(95, 8013959525876)],[351,383,479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨28,341369502,0,3072325518,[(351, 2730956016),(127, 8735968934786)],[383,511]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 95 (default : Site)) [⟨29,341369502,0,3072325518,[(351, 2730956016),(223, 5776075271280)],[479,511]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨30,0,0,0,[(479, 3072325518),(383, 3072325518),(255, 6498084680190)],[511]⟩]))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,139,143,159,175,191,223,255,351,383,479]⟩
def initial : Sparse.Cells := [(30, 274, 90522881214078),(29, 50, 57280416688560),(28, 65, 21274704968740),(27, 14, 15652060037488),(26, 159, -1021581022028002),(25, 36, -166348586499232),(24, 72, -415716653408256),(23, 22, -127077103889164),(22, 22, -127077103889164),(21, 11, -63561082331714),(20, 3, -17339961178452),(19, 51, -439950004127058),(18, 9, -77659742301048),(17, 14, -96543373324776),(16, 3, -20694010363488),(15, 28, -265868757413448),(14, 6, -56984165890668),(13, 11, -104470970799558),(12, 3, -28497203487864),(11, 11, -104470970799558),(10, 3, -28497203487864),(9, 8, -75992542634304),(8, 2, -19000866614592),(7, 3, -28501299921888),(6, 1, -9501457415802),(5, 3, -28501299921888),(4, 1, -9501457415802),(3, 2, -19002914831604),(2, 1, -9502140154806),(1, 1, -9502140154806),(0, 1, -9502481524308)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,128,[]⟩]
def batchB001 : List Choice := [⟨2,90,[]⟩]
def batchB002 : List Choice := [⟨3,74,[]⟩]
def batchB003 : List Choice := [⟨5,74,[]⟩]
def batchB004 : List Choice := [⟨7,51,[]⟩,⟨9,43,[]⟩]
def batchB006 : List Choice := [⟨11,23,[]⟩,⟨13,23,[]⟩,⟨15,15,[]⟩,⟨23,16,[]⟩,⟨31,4,[]⟩]
def batchB011 : List Choice := [⟨39,19,[]⟩,⟨47,6,[]⟩,⟨55,8,[]⟩,⟨63,2,[]⟩,⟨87,4,[]⟩,⟨95,2,[]⟩,⟨119,2,[]⟩,⟨127,1,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨159,0,[]⟩,⟨175,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend (HAppend.hAppend batchB000 (HAppend.hAppend batchB001 batchB002)) (HAppend.hAppend (HAppend.hAppend batchB003 batchB004) (HAppend.hAppend batchB006 batchB011)))⟩
end NOTTKernel.R01120

namespace NOTTKernel.R01120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01120

namespace NOTTKernel.R01120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01120

namespace NOTTKernel.R01120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01120

namespace NOTTKernel.R01120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def sB000P00000_0 : Sparse.Jobs := [(Sparse.frame 127 [(18014398509481984, 29, 6971207924937547552017357510442269011648245806612500021282098941011638329333761970058951751496882174031384491592675508788533031359215336142620444102612305230062657850484688788971868932390399264704088760988194699347955412563772983811406894352767084565545996081794654495336721363697101204498805978958294664464699943410710823547719692823690781783030009003875376079870437662104059447785085470143802709285715865620607729176364821155949863459421823034482721668918242135877744651962098852510749726766924696528915228385222629641106089574046738723816137770953716962594692045442744301161266846613450068142867995577173479436851895794219115556158791905130950083503139853597833018688222449670039852658673416128904877034888191340189686190081980735941405336729928728747323147682041328251510492268802173528285958844501556373996873528447393569630596679325252837209585571679951581102794488545597281153148213231174016326557751730797173752393650090454731209758798800580640230378597616591878550169102603439490153444587528735269804302873937578246034211291166)] 18 24923649892853488377096131654213545796410029129865820641281)]
theorem rootB000 : Sparse.beginGate view 1 = some sB000P00000_0 := SharedStart.root initialOK (by decide +kernel)
def sB000P00000_1 : Sparse.Jobs := [(Sparse.frame 126 [(36028797018963968, 16, 2749210236149845019579606074746518927400349572368778820516470637570549298314261012105874593257137064337780818237285347138167507943630805550540309453221362366865067060678345353473173340981486019259084778421648290044507200704901058505065106109806843316327956771493509778730553148713402943357462608096846763946411366982156535057535052114492600788723418535996223785661362132865395633043657858986852173890718929656134938542297964103608567746036445491324514189105934655451775257569851842383893131858262064204501423934098823861623292207361815884910595739860971132380270671143302126440478)] 8 19200481460828102279100439),(Sparse.frame 127 [(18014398509481984, 29, 6971207924937547552017357510442269011648245806612500021282098941011638329333761970058951751496882174031384491592675508788533031359215336142620444102612305230062657850484688788971868932390399264704088760988194699347955412563772983811406894352767084565545996081794654495336721363697101204498805978958294664464699943410710823547719692823690781783030009003875376079870437662104059447785085470143802709285715865620607729176364821155949863459421823034482721668918242135877744651962098852510749726766924696528915228385222629641106089574046738723816137770953716962594692045442744301161266846613450068142867995577173479436851895794219115556158791905130950083503139853597833018688222449670039852658673416128904877034888191340189686190081980735941405336729928728747323147682041328251510492268802173528285958844501556373996873528447393569630596679325252837209585571679951581102794488545597281153148213231174016326557751730797173752393650090454731209758798800580640230378597616591878550169102603439490153444587528735269804302873937578246034211291166)] 9 39322586031775953467664840735)]
theorem passB000P00000_1 : Sparse.Segment view sB000P00000_0 0 [] sB000P00000_1 96 :=
  FilterStep.segment view sB000P00000_0 0 [] sB000P00000_1 96 (by decide +kernel) (by decide +kernel)
theorem passB000P00000_2 : Sparse.Segment view sB000P00000_1 96 [] [] 128 :=
  FilterStep.segment view sB000P00000_1 96 [] [] 32 (by decide +kernel) (by decide +kernel)
end NOTTKernel.R01120

namespace NOTTKernel.R01120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  Sparse.close view 1 rootB000 (Sparse.join passB000P00000_1 passB000P00000_2)
end NOTTKernel.R01120

namespace NOTTKernel.R01120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB001 : batchB001.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01120

namespace NOTTKernel.R01120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01120

namespace NOTTKernel.R01120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01120

namespace NOTTKernel.R01120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01120

namespace NOTTKernel.R01120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB006 : batchB006.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01120

namespace NOTTKernel.R01120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB011 : batchB011.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01120

namespace NOTTKernel.R01120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both (Sparse.both passB000 (Sparse.both passB001 passB002)) (Sparse.both (Sparse.both passB003 passB004) (Sparse.both passB006 passB011)))
end NOTTKernel.R01120

namespace NOTTKernel.R01120
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,11,95],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01120
