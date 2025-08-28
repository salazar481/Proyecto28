const express = require('express');
const router = express.Router();
const CrudController = require('../controllers/crud.controller');

// Instanciamos el controlador
const crud = new CrudController();

// Tabla y campo que usaremos para este CRUD
const tabla = 'users';
const idCampo = 'id';

// Obtener todas las personas
router.get('/', async (req, res) => {
    try {
        const personas = await crud.obtenerTodos(tabla);
        res.json(personas);
    } catch (error) {
        res.status(500).json({ error: error.message });
    }
});

// Obtener una persona por su ID
router.get('/:id', async (req, res) => {
    try {
        const persona = await crud.obtenerUno(tabla, idCampo, req.params.id);
        res.json(persona);
    } catch (error) {
        res.status(500).json({ error: error.message });
    }
});

// Crear una nueva persona
router.post('/', async (req, res) => {
    try {
        const nuevaPersona = await crud.crear(tabla, req.body);
        res.status(201).json(nuevaPersona);
    } catch (error) {
        res.status(500).json({ error: error.message });
    }
    });

