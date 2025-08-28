const multer = require('multer');
//Almacenasmiento en memoria
const storage = multer.memoryStorage();
const upload = multer({ storage});

module.exports = upload;