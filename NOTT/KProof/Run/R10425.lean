import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R10425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,7,7,15,47,63,3],7)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10020922627663,[],[[284285806098500000,4,4,5],[134231966507350000,2,6,7],[22744684062610000,7,7,8],[219803420260700000,6,8],[23247364070000000,1,0],[23247364070000000,1,1],[23247364070000000,1,2],[23247364070000000,1,3],[23247364070000000,1,4],[23247364070000000,1,5],[23247364070000000,1,6],[23247364070000000,1,7],[23247364070000000,1,8]]⟩
def wire : List Int := (([9,7,-19063097072385,26,0,0,0,2218956830267,0,0,1,1,0,2216632093860,0,1,0,2324736407,2,1,0,2216632093860,0,1,0,2324736407,3,2,1,2984043660672,0,2,2,-1534823133624,1,-1534823133624,5,2,1,2214307357453,0,1,1,4649472814,7,3,1,3188678991105] ++ ([0,2,5,-2923114900956,3,-613905991299,15,4,1,3393314321538,0,1,7,-818541321732,23,4,1,136536126874,0,1,7,12208571456924,31,5,1,341171457307,0,2,23,-1023176652165,15,15260714321155,47,5,1,6026887579277,0,1,15,-13167866288695,63,6,1,2974744715046,0,2,47,18312857185386] ++ [31,-15801439546434,111,6,1,3339923512723,0,1,47,16121784399324,127,7,1,287780648492,0,2,111,21365000049617,63,18808748465878,191,7,1,2817271780149,0,1,63,1102310544279,255,8,1,130307713595,0,2,191,21495712532432,127,1259783479176,259,3,1,2853735947077,0,1,3,390923140785,263,4])) ++ ([1,3058371277510,0,2,259,-818541321732,7,521230854380,271,5,1,3263006607943,0,2,263,-1023176652165,15,651538567975,279,5,1,6228413279,0,2,263,15260714321155,23,651538567975,287,6,1,210863743712,0,3,279,-1227811982598,271,18312857185386,31,781846281570,303,6,1,5896579865682,0,2,271,-15801439546434] ++ ([47,781846281570,319,7,1,2844437001451,0,3,303,21365000049617,287,-18435012804173,63,912153995165,367,7,1,3209615799128,0,2,303,18808748465878,111,912153995165,383,8,1,157472934897,0,3,367,24417142913848,319,21495712532432,127,1042461708760,447,8,1,2686964066554,0,2,319,1259783479176,191,1042461708760,511,9] ++ [1,0,0,3,447,24182676598986,383,1417256414073,255,1172769422355])))
def view : Image := ⟨[0,1,2,3,5,7,15,23,31,47,63,111,127,191,255,259,263,271,279,287,303,319,367,383,447,511],26,511,-19063097072385,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,2218956830267,0,13194113492898,[],[0,1,2,3,5,7,15,23,31,47,63,111,127,191,255,259,263,271,279,287,303,319,367,383,447,511]⟩] (HAppend.hAppend [⟨1,2216632093860,0,13191788756491,[(0, 2324736407)],[1,3,5,7,15,23,31,47,63,111,127,191,255,259,263,271,279,287,303,319,367,383,447,511]⟩] [⟨2,2216632093860,0,13961525059710,[(0, 2324736407)],[2,3,7,15,23,31,47,63,111,127,191,255,259,263,271,279,287,303,319,367,383,447,511]⟩])) (HAppend.hAppend [⟨3,2984043660672,0,15496348193334,[(2, -1534823133624),(1, -1534823133624)],[3,7,15,23,31,47,63,111,127,191,255,259,263,271,279,287,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,2214307357453,0,13187139283677,[(1, 4649472814)],[5,7,15,23,31,47,63,111,127,191,255,263,271,279,287,303,319,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,3188678991105,0,16110254184633,[(5, -2923114900956),(3, -613905991299)],[7,15,23,31,47,63,111,127,191,255,263,271,279,287,303,319,367,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨6,3393314321538,0,20520516745057,[(7, -818541321732)],[15,31,47,63,111,127,191,255,271,287,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨7,136536126874,0,3901682727709,[(7, 12208571456924)],[23,31,63,127,191,255,279,287,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨8,341171457307,0,5259802423902,[(23, -1023176652165),(15, 15260714321155)],[31,63,127,191,255,287,319,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨9,6026887579277,0,39554158552795,[(15, -13167866288695)],[47,63,111,127,191,255,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 15 (default : Site)) [⟨10,2974744715046,0,21241301367409,[(47, 18312857185386),(31, -15801439546434)],[63,127,191,255,319,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 47 (default : Site)) (HAppend.hAppend [⟨11,3339923512723,0,23797552951148,[(47, 16121784399324)],[111,127,255,367,383,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨12,287780648492,0,2432552901531,[(111, 21365000049617),(63, 18808748465878)],[127,255,383,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨13,2817271780149,0,22668481954787,[(63, 1102310544279)],[191,255,447,511]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 63 (default : Site)) (HAppend.hAppend [⟨14,130307713595,0,1172769422355,[(191, 21495712532432),(127, 1259783479176)],[255,511]⟩] (List.replicate 3 (default : Site)))) (HAppend.hAppend [⟨15,2853735947077,0,17692317159157,[(3, 390923140785)],[259,263,271,279,287,303,319,367,383,447,511]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨16,3058371277510,0,18510858480889,[(259, -818541321732),(7, 521230854380)],[263,271,279,287,303,319,367,383,447,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨17,3263006607943,0,22790813327718,[(263, -1023176652165),(15, 651538567975)],[271,287,303,319,367,383,447,511]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend [⟨18,6228413279,0,3250144159734,[(263, 15260714321155),(23, 651538567975)],[279,287,319,383,447,511]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,210863743712,0,4477956142332,[(279, -1227811982598),(271, 18312857185386),(31, 781846281570)],[287,319,383,447,511]⟩])))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨20,5896579865682,0,44277968996122,[(271, -15801439546434),(47, 781846281570)],[303,319,367,383,447,511]⟩] (List.replicate 15 (default : Site)))) (HAppend.hAppend [⟨21,2844437001451,0,22912968946505,[(303, 21365000049617),(287, -18435012804173),(63, 912153995165)],[319,383,447,511]⟩] (HAppend.hAppend (List.replicate 47 (default : Site)) [⟨22,3209615799128,0,25834399327921,[(303, 18808748465878),(111, 912153995165)],[367,383,511]⟩]))) (HAppend.hAppend (HAppend.hAppend (List.replicate 15 (default : Site)) (HAppend.hAppend [⟨23,157472934897,0,1417256414073,[(367, 24417142913848),(319, 21495712532432),(127, 1042461708760)],[383,511]⟩] (List.replicate 63 (default : Site)))) (HAppend.hAppend [⟨24,2686964066554,0,24182676598986,[(319, 1259783479176),(191, 1042461708760)],[447,511]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨25,0,0,0,[(447, 24182676598986),(383, 1417256414073),(255, 1172769422355)],[511]⟩]))))))).toArray,[3,5,7,15,23,31,47,63,111,127,191,255,259,263,271,279,287,303,319,367,383,447]⟩
def initial : Sparse.Cells := [(25, 140, 395439069897118),(24, 51, -1031567962569350),(23, 68, 75090310826624),(22, 14, -253678963884941),(21, 42, -905640511773146),(20, 11, -405319548675863),(19, 22, -139833760708802),(18, 8, -54395314429330),(17, 8, -174896107631898),(16, 5, -104880975423880),(15, 2, -40409344657634),(14, 21, -2401378934861),(13, 9, -188220512300436),(12, 12, -22759681176425),(11, 3, -57992110319231),(10, 9, -198141307198947),(9, 3, -106357463517203),(8, 6, -51913777959298),(7, 3, -27772526315150),(6, 3, -66853864651118),(5, 3, -64398240685922),(4, 1, -19056122863164),(3, 2, -41191190939204),(2, 1, -19060772335978),(1, 1, -19060772335978),(0, 1, -19063097072385)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨3,22,[]⟩,⟨5,25,[]⟩,⟨7,24,[]⟩,⟨15,6,[]⟩]
def batchB004 : List Choice := [⟨23,22,[]⟩,⟨31,4,[]⟩,⟨47,0,[]⟩,⟨63,0,[]⟩,⟨111,0,[]⟩,⟨127,0,[]⟩,⟨191,0,[]⟩,⟨255,0,[]⟩,⟨259,7,[]⟩,⟨263,6,[]⟩,⟨271,2,[]⟩,⟨279,4,[]⟩,⟨287,1,[]⟩,⟨303,0,[]⟩,⟨319,0,[]⟩,⟨367,0,[]⟩,⟨383,0,[]⟩,⟨447,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB004)⟩
end NOTTKernel.R10425

namespace NOTTKernel.R10425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R10425

namespace NOTTKernel.R10425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R10425

namespace NOTTKernel.R10425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R10425

namespace NOTTKernel.R10425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10425

namespace NOTTKernel.R10425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB004 : batchB004.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R10425

namespace NOTTKernel.R10425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB004)
end NOTTKernel.R10425

namespace NOTTKernel.R10425
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,7,7,15,47,63,3],7) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R10425
