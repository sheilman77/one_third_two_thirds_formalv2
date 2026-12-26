import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R09281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,3,5,15,15,23,223],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10011290691465,[],[[29141430354370000,7,5,6],[307210335285300000,4,6,7],[40137536117090000000,32,8,100,997,9970,5],[12545212740000000,1,0],[12545212740000000,1,1],[12545212740000000,1,2],[12545212740000000,1,3],[12545212740000000,1,4],[12545212740000000,1,5],[12545212740000000,1,6],[12545212740000000,1,7],[12545212740000000,1,8]]⟩
def wire : List Int := (([9,7,-37923344570294,24,0,0,0,4025044303172,0,0,1,1,0,4023789781898,0,1,0,1254521274,2,1,0,4023789781898,0,1,0,1254521274,3,2,1,4022535260624,0,2,2,2509042548,1,2509042548,5,2,1,4022535260624,0,1,1,2509042548,7,3,1,4021280739350] ++ [0,2,5,3763563822,3,3763563822,11,3,1,4021280739350,0,1,3,3763563822,15,4,1,4967985593622,0,2,11,-3786819417088,7,-3786819417088,21,3,1,4021280739350,0,1,5,3763563822,23,4,1,4243675342164,0,2,21,-889578411256,7,-889578411256,31,5,1,5190380196436,0,2]) ++ ([23,-4733524271360,15,-1111973014070,47,5,1,1328277785454,0,1,15,18198539040840,63,6,1,1550672388268,0,2,47,-1334367616884,31,21838246849008,79,5,1,4585121630845,0,1,15,1914319813885,95,6,1,4807516233659,0,2,79,-1334367616884,31,2297183776662,111,6,1,945413822677,0,2,79,21838246849008] ++ ([47,2297183776662,127,7,1,1167808425491,0,3,111,-1556762219698,95,25477954657176,63,2680047739439,151,5,1,7090875049656,0,1,23,-14235998537460,159,6,1,8037579903928,0,2,151,-5680229125632,31,-17083198244952,191,7,1,4397872095760,0,2,159,25477954657176,63,-19930397952444,223,7,1,7654715941151,0,2] ++ [159,2680047739439,95,-19930397952444,255,8,1,4015008132983,0,3,223,29117662465344,191,3062911702216,127,-22777597659936,479,8,1,3639707808168,0,1,223,32120065063864,511,9,1,0,0,2,479,32757370273512,255,36135073196847])))
def view : Image := ⟨[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511],24,511,-37923344570294,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4025044303172,0,28517143845271,[],[0,1,2,3,5,7,11,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511]⟩] [⟨1,4023789781898,0,28515889323997,[(0, 1254521274)],[1,3,5,7,11,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511]⟩]) (HAppend.hAppend [⟨2,4023789781898,0,28515889323997,[(0, 1254521274)],[2,3,7,11,15,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511]⟩] (HAppend.hAppend [⟨3,4022535260624,0,28513380281449,[(2, 2509042548),(1, 2509042548)],[3,7,11,15,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,4022535260624,0,28513380281449,[(1, 2509042548)],[5,7,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨5,4021280739350,0,28509616717627,[(5, 3763563822),(3, 3763563822)],[7,15,23,31,47,63,79,95,111,127,151,159,191,223,255,479,511]⟩])) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨6,4021280739350,0,28509616717627,[(3, 3763563822)],[11,15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,4967985593622,0,32296436134715,[(11, -3786819417088),(7, -3786819417088)],[15,31,47,63,79,95,111,127,159,191,223,255,479,511]⟩] (List.replicate 5 (default : Site))) (HAppend.hAppend [⟨8,4021280739350,0,32252667442742,[(5, 3763563822)],[21,23,31,63,95,127,151,159,191,223,255,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨9,4243675342164,0,33142245853998,[(21, -889578411256),(7, -889578411256)],[23,31,63,95,127,151,159,191,223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨10,5190380196436,0,37875770125358,[(23, -4733524271360),(15, -1111973014070)],[31,63,95,127,159,191,223,255,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨11,1328277785454,0,14097897093875,[(15, 18198539040840)],[47,63,111,127,191,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨12,1550672388268,0,16037523276350,[(47, -1334367616884),(31, 21838246849008)],[63,127,191,255,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨13,4585121630845,0,33638960166221,[(15, 1914319813885)],[79,95,111,127,223,255,479,511]⟩]) (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨14,4807516233659,0,38835430194087,[(79, -1334367616884),(31, 2297183776662)],[95,127,223,255,479,511]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨15,945413822677,0,11800713317213,[(79, 21838246849008),(47, 2297183776662)],[111,127,255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,1167808425491,0,13357475536911,[(111, -1556762219698),(95, 25477954657176),(63, 2680047739439)],[127,255,511]⟩])) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨17,7090875049656,0,58995710430607,[(23, -14235998537460)],[151,159,191,223,255,479,511]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨18,8037579903928,0,64675939556239,[(151, -5680229125632),(31, -17083198244952)],[159,191,223,255,479,511]⟩] (List.replicate 31 (default : Site))) (HAppend.hAppend [⟨19,4397872095760,0,39197984899063,[(159, 25477954657176),(63, -19930397952444)],[191,255,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨20,7654715941151,0,64877435337376,[(159, 2680047739439),(95, -19930397952444)],[223,255,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨21,4015008132983,0,36135073196847,[(223, 29117662465344),(191, 3062911702216),(127, -22777597659936)],[255,511]⟩] (List.replicate 223 (default : Site)))) (HAppend.hAppend [⟨22,3639707808168,0,32757370273512,[(223, 32120065063864)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨23,0,0,0,[(479, 32757370273512),(255, 36135073196847)],[511]⟩]))))))).toArray,[3,5,7,11,15,21,23,31,47,63,79,95,111,127,151,159,191,223,255,479]⟩
def initial : Sparse.Cells := [(23, 119, 144273514766538),(22, 27, -726974701333676),(21, 92, -3337627515394534),(20, 27, -1594216458058004),(19, 27, -1040553004341534),(18, 13, -776864008142664),(17, 4, -212165577565464),(16, 38, -706184844441548),(15, 10, -195784921195405),(14, 14, -573167499193831),(13, 5, -198941585229265),(12, 14, -315876835407942),(11, 5, -117520489094490),(10, 9, -388228729870104),(9, 4, -155221583415624),(8, 1, -37915817442650),(7, 5, -208513184298690),(6, 2, -75831634885300),(5, 3, -113747452327950),(4, 1, -37919581006472),(3, 2, -75839162012944),(2, 1, -37922090049020),(1, 1, -37922090049020),(0, 1, -37923344570294)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,16,[]⟩,⟨5,16,[]⟩,⟨7,14,[]⟩,⟨11,13,[]⟩,⟨15,12,[]⟩,⟨21,6,[]⟩,⟨23,5,[]⟩,⟨31,4,[]⟩]
def batchB008 : List Choice := [⟨47,10,[]⟩,⟨63,2,[]⟩,⟨79,4,[]⟩,⟨95,2,[]⟩,⟨111,4,[]⟩,⟨127,1,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB008)⟩
end NOTTKernel.R09281

namespace NOTTKernel.R09281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R09281

namespace NOTTKernel.R09281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R09281

namespace NOTTKernel.R09281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R09281

namespace NOTTKernel.R09281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09281

namespace NOTTKernel.R09281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB008 : batchB008.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R09281

namespace NOTTKernel.R09281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB008)
end NOTTKernel.R09281

namespace NOTTKernel.R09281
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,3,5,15,15,23,223],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R09281
