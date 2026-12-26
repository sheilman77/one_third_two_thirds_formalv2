import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R07929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,15,15,31,31,15],1)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10037088757585,[],[[26629170240520000,7,6,7],[30519513125340000,7,7,8],[123318035088000000,26,5,10000,65947],[152597565626700000000,26,8,20,177],[41209730650000000,1,0],[41209730650000000,1,1],[41209730650000000,1,2],[41209730650000000,1,3],[41209730650000000,1,4],[41209730650000000,1,5],[41209730650000000,1,6],[41209730650000000,1,7],[41209730650000000,1,8]]⟩
def wire : List Int := (([9,1,-32838478239418,26,0,0,0,4322220420997,0,0,1,1,1,4318099447932,0,1,0,4120973065,2,1,1,4318099447932,0,1,0,4120973065,3,2,1,4313978474867,0,2,2,8241946130,1,8241946130,5,2,1,4313978474867,0,1,1,8241946130,7,3,1,4309857501802] ++ ([0,2,5,12362919195,3,12362919195,15,4,1,5064299027468,0,1,7,-3017766102664,31,5,1,5722046080732,0,1,15,-3288735266320,47,5,1,3826997703523,0,1,15,6186506619725,63,6,1,4484744756787,0,2,47,-3946482319584,31,7423807943670,95,6,1,2393140057287,0,1,31,19973436140670] ++ [127,7,1,1155838733342,0,2,95,8661109267615,63,23302342164115,159,6,1,4570328320455,0,1,31,6910306561662,191,7,1,3333026996510,0,2,159,8661109267615,63,8062024321939,223,7,1,1241422297010,0,2,159,23302342164115,95,8062024321939,255,8,1,4120973065,0,3,223,9898410591560,191,26631248187560])) ++ ([127,9213742082216,271,5,1,5060178054403,0,1,15,20604865325,287,6,1,5717925107667,0,2,271,-3946482319584,31,24725838390,303,6,1,3822876730458,0,2,271,7423807943670,47,24725838390,319,7,1,4480623783722,0,3,303,-4604229372848,287,8661109267615,63,28846811455,351,7,1,2389019084222,0,2] ++ ([287,23302342164115,95,28846811455,383,8,1,1151717760277,0,3,351,9898410591560,319,26631248187560,127,32967784520,415,7,1,4566207347390,0,2,287,8062024321939,159,28846811455,447,8,1,3328906023445,0,3,415,9898410591560,319,9213742082216,191,32967784520,479,8,1,1237301323945,0,3,415,26631248187560,351,9213742082216] ++ [223,32967784520,511,9,1,0,0,4,479,11135711915505,447,29960154211005,383,10365459842493,255,37088757585])))
def view : Image := ⟨[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511],26,511,-32838478239418,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,4322220420997,0,31603600717492,[],[0,1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend [⟨1,4318099447932,0,31599479744427,[(0, 4120973065)],[1,3,5,7,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] [⟨2,4318099447932,0,31599479744427,[(0, 4120973065)],[2,3,7,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩])) (HAppend.hAppend [⟨3,4313978474867,0,31591237798297,[(2, 8241946130),(1, 8241946130)],[3,7,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,4313978474867,0,31591237798297,[(1, 8241946130)],[5,7,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,4309857501802,0,31578874879102,[(5, 12362919195),(3, 12362919195)],[7,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,5064299027468,0,34596640981766,[(7, -3017766102664)],[15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨7,5722046080732,0,37885376248086,[(15, -3288735266320)],[31,63,95,127,159,191,223,255,287,319,351,383,415,447,479,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨8,3826997703523,0,28606690684332,[(15, 6186506619725)],[47,63,127,191,255,303,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,4484744756787,0,32553173003916,[(47, -3946482319584),(31, 7423807943670)],[63,127,191,255,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨10,2393140057287,0,17911940107416,[(31, 19973436140670)],[95,127,223,255,351,383,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨11,1155838733342,0,9250830839801,[(95, 8661109267615),(63, 23302342164115)],[127,255,383,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨12,4570328320455,0,33237841513260,[(31, 6910306561662)],[159,191,223,255,415,447,479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨13,3333026996510,0,26668336945145,[(159, 8661109267615),(63, 8062024321939)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨14,1241422297010,0,9935499349145,[(159, 23302342164115),(95, 8062024321939)],[223,255,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨15,4120973065,0,37088757585,[(223, 9898410591560),(191, 26631248187560),(127, 9213742082216)],[255,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨16,5060178054403,0,39619730278584,[(15, 20604865325)],[271,287,303,319,351,383,415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨17,5717925107667,0,43566212598168,[(271, -3946482319584),(31, 24725838390)],[287,319,351,383,415,447,479,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨18,3822876730458,0,32392478657205,[(271, 7423807943670),(47, 24725838390)],[303,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨19,4480623783722,0,36996708030053,[(303, -4604229372848),(287, 8661109267615),(63, 28846811455)],[319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨20,2389019084222,0,20263870434053,[(287, 23302342164115),(95, 28846811455)],[351,383,479,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨21,1151717760277,0,10365459842493,[(351, 9898410591560),(319, 26631248187560),(127, 32967784520)],[383,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨22,4566207347390,0,37766960103065,[(287, 8062024321939),(159, 28846811455)],[415,447,479,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨23,3328906023445,0,29960154211005,[(415, 9898410591560),(319, 9213742082216),(191, 32967784520)],[447,511]⟩] (List.replicate 31 (default : Site)))) (HAppend.hAppend [⟨24,1237301323945,0,11135711915505,[(415, 26631248187560),(351, 9213742082216),(223, 32967784520)],[479,511]⟩] (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨25,0,0,0,[(479, 11135711915505),(447, 29960154211005),(383, 10365459842493),(255, 37088757585)],[511]⟩]))))))).toArray,[1,2,3,5,7,15,31,47,63,95,127,159,191,223,255,271,287,303,319,351,383,415,447,479]⟩
def initial : Sparse.Cells := [(25, 120, 475879572752580),(24, 24, -176003033985270),(23, 36, -829568758785300),(22, 9, -284729926927770),(21, 36, -254791057308948),(20, 9, -154098631137690),(19, 18, -581930406741888),(18, 6, -174022175220822),(17, 6, -236558771668719),(16, 3, -107432740915101),(15, 24, 16373100752010),(14, 6, -59977195054914),(13, 9, -218138187980250),(12, 3, -96629841625050),(11, 9, -87506892190170),(10, 3, -57440452888026),(9, 6, -195863820089679),(8, 3, -88935035651901),(7, 3, -117360761310036),(6, 3, -107494555511076),(5, 3, -98441257203084),(4, 1, -32826115320223),(3, 2, -65652230640446),(2, 1, -32834357266353),(1, 1, -32834357266353),(0, 1, -32838478239418)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,0,[]⟩,⟨2,0,[]⟩,⟨3,0,[]⟩,⟨5,0,[]⟩,⟨7,0,[]⟩,⟨15,0,[]⟩,⟨31,0,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨95,0,[]⟩,⟨127,0,[]⟩,⟨159,0,[]⟩,⟨191,0,[]⟩,⟨223,0,[]⟩,⟨255,0,[]⟩,⟨271,0,[]⟩,⟨287,0,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨351,0,[]⟩,⟨383,0,[]⟩,⟨415,0,[]⟩,⟨447,0,[]⟩,⟨479,0,[]⟩]
def row : Evidence := ⟨key,packet,batchB000⟩
end NOTTKernel.R07929

namespace NOTTKernel.R07929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R07929

namespace NOTTKernel.R07929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R07929

namespace NOTTKernel.R07929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R07929

namespace NOTTKernel.R07929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R07929

namespace NOTTKernel.R07929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader passB000
end NOTTKernel.R07929

namespace NOTTKernel.R07929
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,15,15,31,31,15],1) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R07929
