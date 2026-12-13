const express = require("express");

const router = express.Router();


const fotoController =
require("../controllers/foto.controller");



router.post(

    "/upload",

    fotoController.uploadFoto

);



router.get(

    "/",

    fotoController.getFoto

);



module.exports = router;