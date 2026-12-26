import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R01767
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,7,23,119],5)
def packet : Insertion.Rows.Replay.Packet := ⟨471240000000000,4712492421191016000,[1,1,1,2,1,3,1,3,2,8,3,11,3,11,6,28,3,14,9,51,9,60],[[149550901018260588000000,0,3,4],[8200294693637508000000,0,4,5],[608161430010657600000000,1,7],[252210500698416876000000,22],[55197844554466152000000,23],[115526488770000000000,1,0],[115526488770000000000,1,1],[115526488770000000000,1,2],[115526488770000000000,1,3],[115526488770000000000,1,4],[115526488770000000000,1,5],[115526488770000000000,1,6],[1,33,7,0,2522105006984168760000000000],[1,34,7,1,840701668994722920000000000],[1,33,11,0,1655935336633984560000000000],[1,34,11,1,551978445544661520000000000],[1,33,13,1,9774228803131152360000000000],[1,34,13,0,4887114401565576180000000000],[1,33,15,1,5596188459512999040000000000],[1,34,15,0,699523557439124880000000000],[1,33,23,0,2522105006984168760000000000],[1,34,23,1,840701668994722920000000000],[1,33,31,1,3074083452528830280000000000],[1,34,31,0,279462132048075480000000000],[1,33,39,0,2522105006984168760000000000],[1,34,39,1,840701668994722920000000000],[1,33,47,1,3074083452528830280000000000],[1,34,47,0,279462132048075480000000000],[1,33,55,0,5044210013968337520000000000],[1,34,55,1,840701668994722920000000000],[1,33,63,1,1103956891089323040000000000],[1,34,63,0,39427031824618680000000000],[1,33,87,0,2522105006984168760000000000],[1,34,87,1,840701668994722920000000000],[1,33,95,1,551978445544661520000000000],[1,34,95,0,39427031824618680000000000],[1,33,119,0,7566315020952506280000000000],[1,34,119,1,840701668994722920000000000],[1,33,127,0,5910379684318521720000000000],[1,34,127,1,115889797731735720000000000],[1,33,247,0,7566315020952506280000000000],[1,34,247,1,840701668994722920000000000],[1,33,255,0,13476694705271028000000000000],[1,34,255,1,224611578421183800000000000]]⟩
def wire : List Int := (([8,5,-2333141903228,22,0,0,0,129227169899,0,0,1,1,0,129202654474,0,1,0,24515425,2,1,0,129202654474,0,1,0,24515425,3,2,0,129178139049,0,2,2,49030850,1,49030850,5,2,1,129178139049,0,1,1,49030850,7,3,1,129153623624] ++ [-1784020178667,2,5,73546275,3,73546275,9,2,1,129178139049,0,1,1,49030850,11,3,1,129153623624,-1171331902098,2,9,73546275,3,73546275,13,3,1,129153623624,10370754608194,2,9,73546275,5,73546275,15,4,1,129129108199,1484431621762,3,13,98061700,11,98061700,7,98061700,23,4]) ++ ([1,129129108199,-1784020178667,1,7,3173659325987,31,5,1,129104592774,593035676190,2,23,122577125,15,122577125,39,4,1,129129108199,-1784020178667,1,7,174113312817,47,5,1,129104592774,593035676190,2,39,122577125,15,174137828242,55,5,1,129104592774,-1784020178667,2,39,3173683841412,23,122577125,63,6,1,129080077349] ++ ([83666564435,3,55,147092550,47,147092550,31,147092550,87,5,1,129104592774,-1784020178667,1,23,122577125,95,6,1,129080077349,83666564435,2,87,147092550,31,147092550,119,6,1,129080077349,-1784020178667,2,87,147092550,55,147092550,127,7,1,129055561924,-245925213759,3,119,171607975,95,171607975,63,171607975] ++ [247,7,1,24515425,-1784020178667,1,119,903388933468,255,8,1,0,-476639458495,2,247,196123400,127,1032444495392])))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,247,255],22,255,-2333141903228,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,129227169899,0,1033130927292,[],[0,1,2,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] [⟨1,129202654474,0,1033106411867,[(0, 24515425)],[1,3,5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩]) (HAppend.hAppend [⟨2,129202654474,0,1033106411867,[(0, 24515425)],[2,3,7,11,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend [⟨3,129178139049,0,1033057381017,[(2, 49030850),(1, 49030850)],[3,7,11,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨4,129178139049,0,1033057381017,[(1, 49030850)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨5,129153623624,-1784020178667,1032983834742,[(5, 73546275),(3, 73546275)],[7,15,23,31,39,47,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨6,129178139049,0,1033057381017,[(1, 49030850)],[9,11,13,15,31,47,63,95,127,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨7,129153623624,-1171331902098,1032983834742,[(9, 73546275),(3, 73546275)],[11,15,31,47,63,95,127,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨8,129153623624,10370754608194,1032983834742,[(9, 73546275),(5, 73546275)],[13,15,31,47,63,95,127,255]⟩] (List.replicate 1 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨9,129129108199,1484431621762,1032885773042,[(13, 98061700),(11, 98061700),(7, 98061700)],[15,31,47,63,95,127,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨10,129129108199,-1784020178667,903854726543,[(7, 3173659325987)],[23,31,55,63,87,95,119,127,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,129104592774,593035676190,1032763195917,[(23, 122577125),(15, 122577125)],[31,63,95,127,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨12,129129108199,-1784020178667,1032885773042,[(7, 174113312817)],[39,47,55,63,119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨13,129104592774,593035676190,1032763195917,[(39, 122577125),(15, 174137828242)],[47,63,127,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨14,129104592774,-1784020178667,903732149418,[(39, 3173683841412),(23, 122577125)],[55,63,119,127,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,129080077349,83666564435,1032616103367,[(55, 147092550),(47, 147092550),(31, 147092550)],[63,127,255]⟩] (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨16,129104592774,-1784020178667,903732149418,[(23, 122577125)],[87,95,119,127,247,255]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨17,129080077349,83666564435,1032616103367,[(87, 147092550),(31, 147092550)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 23 (default : Site)) (HAppend.hAppend [⟨18,129080077349,-1784020178667,903585056868,[(87, 147092550),(55, 147092550)],[119,127,247,255]⟩] (List.replicate 7 (default : Site))))) (HAppend.hAppend (HAppend.hAppend [⟨19,129055561924,-245925213759,1032444495392,[(119, 171607975),(95, 171607975),(63, 171607975)],[127,255]⟩] (List.replicate 119 (default : Site))) (HAppend.hAppend [⟨20,24515425,-1784020178667,196123400,[(119, 903388933468)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,0,-476639458495,0,[(247, 196123400),(127, 1032444495392)],[255]⟩]))))))).toArray,[5,7,9,11,13,15,23,31,39,47,55,63,87,95,119,127,247]⟩
def initial : Sparse.Cells := [(21, 60, 447521259460),(20, 9, 164772211416),(19, 51, -52373685327560),(18, 9, -7965728189796),(17, 14, -12444079622430),(16, 3, -2829699258699),(15, 28, -31972629522083),(14, 6, -5137352764047),(13, 11, -17222955690006),(12, 3, -11828705029584),(11, 11, -9616439659432),(10, 3, -2830066990074),(9, 8, -6787721017728),(8, 2, 16075519595032),(7, 3, -10512980138328),(6, 1, -2333068356953),(5, 3, -12351044968035),(4, 1, -2333068356953),(3, 2, -4666136713906),(2, 1, -2333117387803),(1, 1, -2333117387803),(0, 1, -2333141903228)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨5,31,[]⟩,⟨7,52,[]⟩]
def batchB002 : List Choice := [⟨9,14,[]⟩,⟨11,33,[]⟩,⟨13,0,[]⟩,⟨15,2,[]⟩,⟨23,0,[]⟩,⟨31,0,[]⟩,⟨39,12,[]⟩,⟨47,2,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB002)⟩
end NOTTKernel.R01767

namespace NOTTKernel.R01767
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R01767

namespace NOTTKernel.R01767
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R01767

namespace NOTTKernel.R01767
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R01767

namespace NOTTKernel.R01767
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01767

namespace NOTTKernel.R01767
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB002 : batchB002.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R01767

namespace NOTTKernel.R01767
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB002)
end NOTTKernel.R01767

namespace NOTTKernel.R01767
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,7,23,119],5) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R01767
