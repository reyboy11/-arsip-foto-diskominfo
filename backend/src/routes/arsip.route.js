const express = require("express");

const router = express.Router();


const {

uploadArsip,

getArsip,

deleteArsip,

getStatistik

} = require("../controllers/arsip.controller");




router.post(
"/upload",
uploadArsip
);



router.get(
"/",
getArsip
);



router.get(

"/statistik",

getStatistik

);



router.delete(
"/:id",
deleteArsip
);



module.exports = router;