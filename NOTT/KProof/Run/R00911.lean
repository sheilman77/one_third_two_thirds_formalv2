import NOTT.KProof.SharedStart
import NOTT.KProof.IndexedBoard
import NOTT.KProof.Compact
import NOTT.KProof.Prices

namespace NOTTKernel.R00911
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
def key : Node := ([0,0,1,1,7,3,23,3],4)
def packet : Insertion.Rows.Replay.Packet := ⟨1000000000,10005725817713,[],[[437455414261300000,0,3,4],[21723862338600000,0,4,5],[188508251399300000,0,5,6],[8141664549580000,7,4,5],[74434673154000000,3,5,6,5],[9682679915510000,7,6,7],[49817177098000000000,25,7,20,173],[7157272140000000,1,0],[7157272140000000,1,1],[7157272140000000,1,2],[7157272140000000,1,3],[7157272140000000,1,4],[7157272140000000,1,5],[7157272140000000,1,6],[7157272140000000,1,7]]⟩
def wire : List Int := ((([8,4,-9689046445543,38,0,0,0,1002069359669,0,0,1,1,1,1001353632455,0,1,0,715727214,2,1,1,1001353632455,0,1,0,715727214,3,2,1,1512886232956,0,2,2,-1023065201002,1,-1023065201002,5,2,1,1000637905241,0,1,1,1431454428,7,3,1,1512170505742] ++ [0,2,5,-1534597801503,3,2147181642,9,2,1,1000637905241,0,1,1,1431454428,11,3,1,1512170505742,0,2,9,-1534597801503,3,2147181642,13,3,1,999922178027,0,2,9,2147181642,5,2147181642,15,4,1,1511454778528,0,3,13,-2046130402004,11,2862908856,7,2862908856,23,4]) ++ ([1,494927251191,0,1,7,8443527160817,31,5,1,494211523977,0,2,23,3578636070,15,5086216272755,35,3,1,1512765983127,0,1,3,217599372873,39,4,1,1512050255913,0,2,35,2862908856,7,217719622702,43,4,1,1512050255913,0,2,35,2862908856,11,217719622702,47,5,1,1511334528699] ++ [0,3,43,3578636070,39,3578636070,15,217839872531,55,5,1,494807001362,0,2,39,9460770415368,23,601249145,63,6,1,494091274148,0,3,55,4294363284,47,6103459527306,31,721498974,87,5,1,29627254666,0,1,23,4211582496618,95,6,1,28911527452,0,2,87,4294363284,31,4676882493143])) ++ (([119,6,1,29507004837,0,2,87,721498974,55,2791799979150,127,7,1,28791277623,0,3,119,5010090498,95,841748803,63,3257099975675,131,3,1,1484094955333,0,1,3,86373832869,135,4,1,1483379228119,0,2,131,2862908856,7,115165110492,139,4,1,1483379228119,0,2,131,2862908856] ++ [11,115165110492,143,5,1,1482663500905,0,3,139,3578636070,135,3578636070,15,143956388115,151,5,1,466135973568,0,2,135,9460770415368,23,143956388115,159,6,1,465420246354,0,3,151,4294363284,143,6103459527306,31,172747665738,163,4,1,1483974705504,0,2,131,217719622702,35,115165110492,167,5]) ++ ([1,1483258978290,0,3,163,3578636070,135,217839872531,39,143956388115,171,5,1,1483258978290,0,3,163,3578636070,139,217839872531,43,143956388115,175,6,1,1482543251076,0,4,171,4294363284,167,4294363284,143,217960122360,47,172747665738,183,6,1,466015723739,0,3,167,10478013669919,151,721498974,55,172747665738] ++ ([191,7,1,465299996525,0,4,183,5010090498,175,7120702781857,159,841748803,63,201538943361,215,6,1,835977043,0,2,151,4676882493143,87,172747665738,223,7,1,120249829,0,3,215,5010090498,159,5142182489668,95,201538943361,247,7,1,715727214,0,3,215,841748803,183,3257099975675,119,201538943361] ++ [255,8,1,0,0,4,247,5725817712,223,961998632,191,3722399972200,127,230330220984]))))
def view : Image := ⟨[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,131,135,139,143,151,159,163,167,171,175,183,191,215,223,247,255],38,255,-9689046445543,((HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨0,1002069359669,0,6532531929668,[],[0,1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,131,135,139,143,151,159,163,167,171,175,183,191,215,223,247,255]⟩] [⟨1,1001353632455,0,6531816202454,[(0, 715727214)],[1,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,131,135,139,143,151,159,163,167,171,175,183,191,215,223,247,255]⟩]) (HAppend.hAppend [⟨2,1001353632455,0,7556312857884,[(0, 715727214)],[2,3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,131,135,139,143,151,159,163,167,171,175,183,191,215,223,247,255]⟩] [⟨3,1512886232956,0,8579378058886,[(2, -1023065201002),(1, -1023065201002)],[3,7,11,15,23,31,35,39,43,47,55,63,87,95,119,127,131,135,139,143,151,159,163,167,171,175,183,191,215,223,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 1 (default : Site)) [⟨4,1000637905241,0,6530384748026,[(1, 1431454428)],[5,7,13,15,23,31,39,47,55,63,87,95,119,127,135,143,151,159,167,175,183,191,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 1 (default : Site)) (HAppend.hAppend [⟨5,1512170505742,0,8577230877244,[(5, -1534597801503),(3, 2147181642)],[7,15,23,31,39,47,55,63,87,95,119,127,135,143,151,159,167,175,183,191,215,223,247,255]⟩] (List.replicate 1 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨6,1000637905241,0,6530384748026,[(1, 1431454428)],[9,11,13,15,31,43,47,63,95,127,139,143,159,171,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨7,1512170505742,0,8577230877244,[(9, -1534597801503),(3, 2147181642)],[11,15,31,43,47,63,95,127,139,143,159,171,175,191,223,255]⟩] (List.replicate 1 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨8,999922178027,0,6528237566384,[(9, 2147181642),(5, 2147181642)],[13,15,31,47,63,95,127,143,159,175,191,223,255]⟩] (List.replicate 1 (default : Site))) (HAppend.hAppend [⟨9,1511454778528,0,8574367968388,[(13, -2046130402004),(11, 2862908856),(7, 2862908856)],[15,31,47,63,95,127,143,159,175,191,223,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨10,494927251191,0,2999665989368,[(7, 8443527160817)],[23,31,55,63,87,95,119,127,151,159,183,191,215,223,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨11,494211523977,0,3488151695633,[(23, 3578636070),(15, 5086216272755)],[31,63,95,127,159,191,223,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨12,1512765983127,0,9597331268891,[(3, 217599372873)],[35,39,43,47,55,63,119,127,163,167,171,175,183,191,247,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨13,1512050255913,0,9594468360035,[(35, 2862908856),(7, 217719622702)],[39,47,55,63,119,127,167,175,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨14,1512050255913,0,9594468360035,[(35, 2862908856),(11, 217719622702)],[43,47,63,127,171,175,191,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨15,1511334528699,0,9590889723965,[(43, 3578636070),(39, 3578636070),(15, 217839872531)],[47,63,127,175,191,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨16,494807001362,0,2999064740223,[(39, 9460770415368),(23, 601249145)],[55,63,119,127,183,191,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨17,494091274148,0,3487430196659,[(55, 4294363284),(47, 6103459527306),(31, 721498974)],[63,127,191,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨18,29627254666,0,178719754868,[(23, 4211582496618)],[87,95,119,127,215,223,247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨19,28911527452,0,202500941993,[(87, 4294363284),(31, 4676882493143)],[95,127,223,255]⟩])))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 23 (default : Site)) [⟨20,29507004837,0,207264761073,[(87, 721498974),(55, 2791799979150)],[119,127,247,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨21,28791277623,0,230330220984,[(119, 5010090498),(95, 841748803),(63, 3257099975675)],[127,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨22,1484094955333,0,9833142793235,[(3, 86373832869)],[131,135,139,143,151,159,163,167,171,175,183,191,215,223,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) (HAppend.hAppend [⟨23,1483379228119,0,9830279884379,[(131, 2862908856),(7, 115165110492)],[135,143,151,159,167,175,183,191,215,223,247,255]⟩] (List.replicate 3 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨24,1483379228119,0,9830279884379,[(131, 2862908856),(11, 115165110492)],[139,143,159,171,175,191,223,255]⟩] (List.replicate 3 (default : Site))) (HAppend.hAppend [⟨25,1482663500905,0,9826701248309,[(139, 3578636070),(135, 3578636070),(15, 143956388115)],[143,159,175,191,223,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨26,466135973568,0,3263547292361,[(135, 9460770415368),(23, 143956388115)],[151,159,183,191,215,223,247,255]⟩] (List.replicate 7 (default : Site))) (HAppend.hAppend [⟨27,465420246354,0,3723241721003,[(151, 4294363284),(143, 6103459527306),(31, 172747665738)],[159,191,223,255]⟩] (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨28,1483974705504,0,10850975753411,[(131, 217719622702),(35, 115165110492)],[163,167,171,175,183,191,247,255]⟩]))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨29,1483258978290,0,10847397117341,[(163, 3578636070),(135, 217839872531),(39, 143956388115)],[167,175,183,191,247,255]⟩]) (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨30,1483258978290,0,10847397117341,[(163, 3578636070),(139, 217839872531),(43, 143956388115)],[171,175,191,255]⟩])) (HAppend.hAppend (HAppend.hAppend (List.replicate 3 (default : Site)) [⟨31,1482543251076,0,10843102754057,[(171, 4294363284),(167, 4294363284),(143, 217960122360),(47, 172747665738)],[175,191,255]⟩]) (HAppend.hAppend (List.replicate 7 (default : Site)) (HAppend.hAppend [⟨32,466015723739,0,3262825793387,[(167, 10478013669919),(151, 721498974),(55, 172747665738)],[183,191,247,255]⟩] (List.replicate 7 (default : Site)))))) (HAppend.hAppend (HAppend.hAppend (HAppend.hAppend [⟨33,465299996525,0,3722399972200,[(183, 5010090498),(175, 7120702781857),(159, 841748803),(63, 201538943361)],[191,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨34,835977043,0,5972089130,[(151, 4676882493143),(87, 172747665738)],[215,223,247,255]⟩] (List.replicate 7 (default : Site)))) (HAppend.hAppend (HAppend.hAppend [⟨35,120249829,0,961998632,[(215, 5010090498),(159, 5142182489668),(95, 201538943361)],[223,255]⟩] (List.replicate 23 (default : Site))) (HAppend.hAppend [⟨36,715727214,0,5725817712,[(215, 841748803),(183, 3257099975675),(119, 201538943361)],[247,255]⟩] (HAppend.hAppend (List.replicate 7 (default : Site)) [⟨37,0,0,0,[(247, 5725817712),(223, 961998632),(191, 3722399972200),(127, 230330220984)],[255]⟩])))))))).toArray,[1,2,3,5,7,9,11,13,15,23,31,35,39,43,47,55,63,87,95,119,127,131,135,139,143,151,159,163,167,171,175,183,191,215,223,247]⟩
def initial : Sparse.Cells := [(37, 344, 283115149876663),(36, 52, 120513636124602),(35, 62, 73469981207207),(34, 11, 30146127992217),(33, 168, -536304059449036),(32, 30, -24261117331378),(31, 64, -672857453983100),(30, 14, -146256092464340),(29, 14, -146256092464340),(28, 4, -41571867799452),(27, 37, -151263956486171),(26, 8, -13112509381664),(25, 18, -194614774260370),(24, 5, -53538817564518),(23, 5, -53538817564518),(22, 2, -21250044172924),(21, 62, -14565463472926),(20, 11, 14689438579709),(19, 14, 1450401380913),(18, 3, 5325334431523),(17, 37, -151284898012243),(16, 8, -12972460181936),(15, 18, -192883477151766),(14, 5, -52968702947880),(13, 5, -52968702947880),(12, 2, -20987593092916),(11, 11, -55333523565035),(10, 3, -7309413058331),(9, 8, -88724576596954),(8, 2, -19369504164518),(7, 3, -32639994540782),(6, 1, -9686899263901),(5, 3, -32639994540782),(4, 1, -9686899263901),(3, 2, -21422791838662),(2, 1, -9688330718329),(1, 1, -9688330718329),(0, 1, -9689046445543)]
theorem initialOK : Sparse.start view = initial := by decide +kernel
def batchB000 : List Choice := [⟨1,14,[]⟩,⟨2,7,[]⟩,⟨3,6,[]⟩,⟨5,6,[]⟩,⟨7,4,[]⟩,⟨9,11,[10]⟩,⟨11,6,[]⟩,⟨13,10,[7]⟩,⟨15,6,[]⟩,⟨23,2,[]⟩,⟨31,6,[4]⟩,⟨35,0,[]⟩,⟨39,0,[]⟩,⟨43,0,[]⟩,⟨47,0,[]⟩,⟨55,0,[]⟩]
def batchB016 : List Choice := [⟨63,2,[]⟩,⟨87,0,[]⟩,⟨95,0,[]⟩,⟨119,0,[]⟩,⟨127,0,[]⟩,⟨131,0,[]⟩,⟨135,0,[]⟩,⟨139,0,[]⟩,⟨143,0,[]⟩,⟨151,0,[]⟩,⟨159,0,[]⟩,⟨163,0,[]⟩,⟨167,0,[]⟩,⟨171,0,[]⟩,⟨175,0,[]⟩,⟨183,0,[]⟩,⟨191,0,[]⟩,⟨215,0,[]⟩,⟨223,0,[]⟩,⟨247,0,[]⟩]
def row : Evidence := ⟨key,packet,(HAppend.hAppend batchB000 batchB016)⟩
end NOTTKernel.R00911

namespace NOTTKernel.R00911
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passGraph : build wire = some view := Prices.graph_ok (by decide +kernel)
end NOTTKernel.R00911

namespace NOTTKernel.R00911
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passBoard : matchesBoard row wire = true := IndexedBoard.board_ok passGraph (by decide +kernel)
end NOTTKernel.R00911

namespace NOTTKernel.R00911
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passHeader : Sparse.header view row.choices = true := SharedStart.header initialOK (by decide +kernel)
end NOTTKernel.R00911

namespace NOTTKernel.R00911
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB000 : batchB000.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00911

namespace NOTTKernel.R00911
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passB016 : batchB016.all (Sparse.runOne view (Sparse.start view)) = true :=
  SharedStart.batch initialOK (by decide +kernel)
end NOTTKernel.R00911

namespace NOTTKernel.R00911
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
theorem passSigns : checkWire wire row.choices = true :=
  Sparse.accept passGraph passHeader (Sparse.both passB000 passB016)
end NOTTKernel.R00911

namespace NOTTKernel.R00911
open Insertion.Gate Insertion.Tree Insertion.Rows.Graph
set_option autoImplicit false
set_option Elab.async false
set_option maxHeartbeats 0
set_option maxRecDepth 64000
set_option synthInstance.maxSize 4096
noncomputable section
theorem checked : Direct.single row = true := fromWire row wire passBoard passSigns

theorem excluded : Impossible ([0,0,1,1,7,3,23,3],4) := by
  intro α R A L g
  exact Direct.impossible row checked

#print axioms checked
#print axioms excluded
end
end NOTTKernel.R00911
