const express = require("express");

const router = express.Router();

const {
    getKegiatan,
    getKegiatanById,
    createKegiatan
} = require("../controllers/kegiatan.controller");


// ambil semua kegiatan
router.get("/", getKegiatan);


// ambil detail kegiatan
router.get("/:id", getKegiatanById);


// tambah kegiatan
router.post("/", createKegiatan);


module.exports = router;