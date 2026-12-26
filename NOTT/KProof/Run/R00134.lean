import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00134
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,0,7,7,11],3)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10012829209183,[],[[143242751634600000,4,1,2],[42837862418270000,7,2,3],[23632473717090000000,1,6],[1922371614287000000000,5,3,6],[18327441690000000,1,0],[18327441690000000,1,1],[18327441690000000,1,2],[18327441690000000,1,3],[18327441690000000,1,4],[18327441690000000,1,5]]⟩
def wire : List Int := (([7,3,-16933663735724,23,0,0,0,5465631244605,0,0,1,1,1,5568079223626,0,1,0,-102447979021,2,1,1,3927090260901,0,1,0,1538540983704,3,2,1,4029538239922,0,2,2,-204895958042,1,3077081967408,5,2,1,1545871960380,0,1,1,8044414526492,7,3,1,7330976676] ++ [0,2,5,4615622951112,3,12066621789738,8,1,1,5902841513689,0,1,0,-437210269084,9,2,1,6005289492710,0,2,8,-204895958042,1,-874420538168,10,2,1,4364300529985,0,2,8,3077081967408,2,-874420538168,11,3,1,4466748509006,0,3,10,-307343937063,9,4615622951112,3,-1311630807252,13,3]) ++ ([1,1983082229464,0,2,9,12066621789738,5,-1311630807252,15,4,1,444541245760,0,3,13,6154163934816,11,16088829052984,7,-1748841076336,23,4,1,5498232507,0,1,7,7330976676,31,5,1,442708501591,0,2,23,-2186051345420,15,9163720845,39,4,1,5498232507,0,1,7,7330976676,47,5] ++ ([1,442708501591,0,2,39,-2186051345420,15,9163720845,55,5,1,3665488338,0,2,39,9163720845,23,9163720845,63,6,1,440875757422,0,3,55,-2623261614504,47,10996465014,31,10996465014,75,4,1,4025872751584,0,1,11,1763503029688,79,5,1,3665488338,0,2,75,20111036316230,15,2204378787110] ++ [95,6,1,1832744169,0,2,79,10996465014,31,2645254544532,111,6,1,1832744169,0,2,79,10996465014,47,2645254544532,127,7,1,0,0,3,111,12829209183,95,12829209183,63,3086130301954])))
def view : Image := ⟨[0,1,2,3,5,7,8,9,10,11,13,15,23,31,39,47,55,63,75,79,95,111,127],23,127,-16933663735724,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,5465631244605,0,13036952883554,[],[0,1,2,3,5,7,8,9,10,11,13,15,23,31,39,47,55,63,75,79,95,111,127]⟩] [⟨1,5568079223626,0,13139400862575,[(0, -102447979021)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,75,79,95,111,127]⟩]) (HAppend.hAppend [⟨2,3927090260901,0,12341089216667,[(0, 1538540983704)],[2,3,7,10,11,15,23,31,39,47,55,63,75,79,95,111,127]⟩] [⟨3,4029538239922,0,12545985174709,[(2, -204895958042),(1, 3077081967408)],[3,7,11,15,23,31,39,47,55,63,75,79,95,111,127]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1545871960380,0,5094986336083,[(1, 8044414526492)],[5,7,13,15,23,31,39,47,55,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,7330976676,0,479363384971,[(5, 4615622951112),(3, 12066621789738)],[7,15,23,31,39,47,55,63,79,95,111,127]⟩] [⟨6,5902841513689,0,20244094227819,[(0, -437210269084)],[8,9,10,11,13,15,31,47,63,75,79,95,111,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨7,6005289492710,0,20448990185861,[(8, -204895958042),(1, -874420538168)],[9,11,13,15,31,47,63,75,79,95,111,127]⟩] [⟨8,4364300529985,0,18009689577228,[(8, 3077081967408),(2, -874420538168)],[10,11,15,31,47,63,75,79,95,111,127]⟩]) (HAppend.hAppend [⟨9,4466748509006,0,18317033514291,[(10, -307343937063),(9, 4615622951112),(3, -1311630807252)],[11,15,31,47,63,75,79,95,111,127]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨10,1983082229464,0,8382368396123,[(9, 12066621789738),(5, -1311630807252)],[13,15,31,47,63,79,95,111,127]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨11,444541245760,0,2228204461307,[(13, 6154163934816),(11, 16088829052984),(7, -1748841076336)],[15,31,47,63,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨12,5498232507,0,472032408295,[(7, 7330976676)],[23,31,55,63,95,127]⟩] (List.replicate 7 (default : Site))))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨13,442708501591,0,2658083753715,[(23, -2186051345420),(15, 9163720845)],[31,63,95,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨14,5498232507,0,472032408295,[(7, 7330976676)],[39,47,55,63,111,127]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨15,442708501591,0,2658083753715,[(39, -2186051345420),(15, 9163720845)],[47,63,111,127]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,3665488338,0,462868687450,[(39, 9163720845),(23, 9163720845)],[55,63,127]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,440875757422,0,3086130301954,[(55, -2623261614504),(47, 10996465014),(31, 10996465014)],[63,127]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 11 (default : Site)) [⟨18,4025872751584,0,20134861990427,[(11, 1763503029688)],[75,79,95,111,127]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨19,3665488338,0,23825674197,[(75, 20111036316230),(15, 2204378787110)],[79,95,111,127]⟩] (List.replicate 15 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨20,1832744169,0,12829209183,[(79, 10996465014),(31, 2645254544532)],[95,127]⟩] (List.replicate 15 (default : Site))) (HAppend.hAppend [⟨21,1832744169,0,12829209183,[(79, 10996465014),(47, 2645254544532)],[111,127]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨22,0,0,0,[(111, 12829209183),(95, 12829209183),(63, 3086130301954)],[127]⟩]))))))).toArray,[1,2,3,5,7,8,9,10,11,13,15,23,31,39,47,55,63,75,79,95,111]⟩
def initial : Sparse.Cells := [(22, 102, 160094668909992),(21, 33, 69083646019412),(20, 33, 69083646019412),(19, 18, 56759679493004),(18, 6, -79034371409028),(17, 36, -90020041805254),(16, 6, -19504790045002),(15, 15, -27552788011824),(14, 3, -9779886185036),(13, 15, -27552788011824),(12, 3, -9779886185036),(11, 12, -11324712440668),(10, 3, -21656386631792),(9, 6, -89615389587156),(8, 2, -30563335327588),(7, 2, -35486302215763),(6, 1, -17370874004808),(5, 3, -9801879115064),(4, 1, -8991697188253),(3, 2, -29559048457399),(2, 1, -15395122752020),(1, 1, -17036111714745),(0, 1, -16933663735724)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,28,[]⟩,⟨2,22,[]⟩,⟨3,26,[]⟩]
def batchB003 : List Choice := [⟨5,50,[]⟩,⟨7,31,[1]⟩,⟨8,0,[]⟩,⟨9,0,[]⟩,⟨10,0,[]⟩,⟨11,0,[]⟩,⟨13,0,[]⟩,⟨15,0,[]⟩,⟨23,5,[]⟩,⟨31,0,[]⟩]
def batchB013 : List Choice := [⟨39,5,[]⟩,⟨47,0,[]⟩,⟨55,1,[]⟩,⟨63,0,[]⟩,⟨75,0,[]⟩,⟨79,0,[]⟩,⟨95,0,[]⟩,⟨111,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 (HAppend.hAppend batchB003 batchB013))⟩
end NOTTKernel.R00134

namespace NOTTKernel.R00134
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00134

namespace NOTTKernel.R00134
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00134

namespace NOTTKernel.R00134
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00134

namespace NOTTKernel.R00134
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00134

namespace NOTTKernel.R00134
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB003 : batchB003.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00134

namespace NOTTKernel.R00134
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB013 : batchB013.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00134

namespace NOTTKernel.R00134
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 (Sparse.both passB003 passB013))
end NOTTKernel.R00134

namespace NOTTKernel.R00134
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,0,7,7,11],3) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00134
