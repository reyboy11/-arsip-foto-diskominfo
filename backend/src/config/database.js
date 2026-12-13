const { Pool } = require("pg");
require("dotenv").config();


const pool = new Pool({

    user: process.env.DB_USER,

    host: process.env.DB_HOST,

    database: process.env.DB_NAME,

    password: process.env.DB_PASSWORD,

    port: process.env.DB_PORT

});


pool.connect()
.then(() => {
    console.log("Database PostgreSQL berhasil terkoneksi");
})
.catch((err)=>{
    console.log("Database gagal konek");
    console.log(err);
});


module.exports = pool;