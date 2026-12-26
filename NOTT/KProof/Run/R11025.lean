import NOTT.KProof.SharedStart
import NOTT.KProof.BoardLink
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R11025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,1,3,3,7,7,31,39],0)
def packet : Insertion.Rows.Replay.Packet := ⟨121471176917000000000,1217697264595113780881776,[],[[4304939350939314537772820000,7,4,5],[163557601572607365699759000000000,5,5,7],[176861949491068546222718000,12,3,5],[365352748097300000,24,7,1214711769170000,9492800247880647],[3731869281392226102220000000,1,0],[3731869281392226102220000000,1,1],[3731869281392226102220000000,1,2],[3731869281392226102220000000,1,3],[3731869281392226102220000000,1,4],[3731869281392226102220000000,1,5],[3731869281392226102220000000,1,6],[3731869281392226102220000000,1,7]]⟩
def wire : List Int := (([8,0,-25528284734391,19,0,0,1,3678105290300,0,0,1,1,1,3675033064134,0,1,0,3072226166,3,2,1,3671960837968,0,1,1,6144452332,7,3,1,5896222502912,0,1,3,-6672784994832,11,3,1,2212889304148,0,1,3,4377214601460,15,4,1,4437150969092,0,2] ++ [11,-8897046659776,7,5836286135280,23,4,1,1468288212318,0,1,7,17711737162376,31,5,1,9216678498,0,2,23,7295357669100,15,22139671452970,39,4,1,8200205238692,0,1,7,-9215930943120,47,5,1,6741133704872,0,2,39,7295357669100,15,-11519913678900,55,5,1,3772270948098,0,2,39,22139671452970]) ++ ([23,-11519913678900,63,6,1,2313199414278,0,3,55,8754429202920,47,26567605743564,31,-13823896414680,95,6,1,6144452332,0,1,31,18433356996,127,7,1,2310127188112,0,2,95,-16127879150460,63,21505583162,167,5,1,5890078050580,0,1,39,11550635940560,175,6,1,4431006516760,0,2,167,8754429202920] ++ [47,13860763128672,183,6,1,1462143759986,0,2,167,26567605743564,55,13860763128672,191,7,1,3072226166,0,3,183,10213500736740,175,30995540034158,63,16170890316784,255,8,1,0,0,2,191,24577809328,127,18481017504896]))
def view : Image := ⟨[0,1,3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191,255],19,255,-25528284734391,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,3678105290300,0,20000627784584,[],[0,1,3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩] [⟨1,3675033064134,0,19997555558418,[(0, 3072226166)],[1,3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨2,3671960837968,0,19991411106086,[(1, 6144452332)],[3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨3,5896222502912,0,27378666542908,[(3, -6672784994832)],[7,15,23,31,39,47,55,63,95,127,167,175,183,191,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨4,2212889304148,0,15614196504626,[(3, 4377214601460)],[11,15,31,47,63,95,127,175,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨5,4437150969092,0,24511243164402,[(11, -8897046659776),(7, 5836286135280)],[15,31,47,63,95,127,175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨6,1468288212318,0,9666929380532,[(7, 17711737162376)],[23,31,55,63,95,127,183,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨7,9216678498,0,2371571711432,[(23, 7295357669100),(15, 22139671452970)],[31,63,95,127,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨8,8200205238692,0,46238513127710,[(7, -9215930943120)],[39,47,55,63,127,167,175,183,191,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨9,6741133704872,0,42763073869676,[(39, 7295357669100),(15, -11519913678900)],[47,63,127,175,191,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,3772270948098,0,24098841674740,[(39, 22139671452970),(23, -11519913678900)],[55,63,127,183,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,2313199414278,0,16195468126112,[(55, 8754429202920),(47, 26567605743564),(31, -13823896414680)],[63,127,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 31 (default : Site)) [⟨12,6144452332,0,2353138354436,[(31, 18433356996)],[95,127,255]⟩]) (HAppend.hAppend (List.replicate 31 (default : Site)) (HAppend.hAppend [⟨13,2310127188112,0,18481017504896,[(95, -16127879150460),(63, 21505583162)],[127,255]⟩] (List.replicate 39 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨14,5890078050580,0,36805684289632,[(39, 11550635940560)],[167,175,183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨15,4431006516760,0,31020117843486,[(167, 8754429202920),(47, 13860763128672)],[175,191,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨16,1462143759986,0,10238078546068,[(167, 26567605743564),(55, 13860763128672)],[183,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨17,3072226166,0,24577809328,[(183, 10213500736740),(175, 30995540034158),(63, 16170890316784)],[191,255]⟩] (HAppend.hAppend (List.replicate 63 (default : Site)) [⟨18,0,0,0,[(191, 24577809328),(127, 18481017504896)],[255]⟩]))))))).toArray,[0,1,3,7,11,15,23,31,39,47,55,63,95,127,167,175,183,191]⟩
def initial : Sparse.Cells := [(18, 26, 61540643638204),(17, 15, 47711717773281),(16, 3, -20836158160501),(15, 4, -93067150176548),(14, 1, -29857148053285),(13, 11, -189830933828853),(12, 3, -19244582271975),(11, 8, -122374758770794),(10, 2, -45268142108124),(9, 3, -113546720712199),(8, 1, -41407783993845),(7, 3, -19299882342963),(6, 1, -14480115888349),(5, 2, -56394467029654),(4, 1, -21141853454433),(3, 1, -32191853050725),(2, 1, -25519068055893),(1, 1, -25525212508225),(0, 1, -25528284734391)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨0,14,[]⟩,⟨1,13,[]⟩,⟨3,12,[]⟩,⟨7,10,[]⟩,⟨11,13,[]⟩,⟨15,8,[]⟩,⟨23,13,[]⟩,⟨31,4,[]⟩,⟨39,0,[]⟩]
def batchB009 : List Choice := [⟨47,0,[]⟩,⟨55,0,[]⟩,⟨63,0,[]⟩,⟨95,1,[]⟩,⟨127,0,[]⟩,⟨167,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB009)⟩
end NOTTKernel.R11025

namespace NOTTKernel.R11025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R11025

namespace NOTTKernel.R11025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := Sparse.board_ok passGraph (by decide +kernel)
end NOTTKernel.R11025

namespace NOTTKernel.R11025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R11025

namespace NOTTKernel.R11025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11025

namespace NOTTKernel.R11025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB009 : batchB009.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R11025

namespace NOTTKernel.R11025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB009)
end NOTTKernel.R11025

namespace NOTTKernel.R11025
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,1,3,3,7,7,31,39],0) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R11025
