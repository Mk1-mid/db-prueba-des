import { MongoClient } from 'mongodb';

let db;

export const connectDB = async () => {
  try {
    // Selecciona la URI según el entorno
    const uri =
      process.env.NODE_ENV === 'production'
        ? process.env.MONGO_ATLAS_URI
        : process.env.MONGO_LOCAL_URI;

    const client = new MongoClient(uri);
    await client.connect();

    // Extrae el nombre de la base desde la URI
    const dbName = new URL(uri).pathname.replace('/', '');
    db = client.db(dbName);

    console.log(`MongoDB conectado: ${client.options.hosts?.[0] ?? uri}`);
  } catch (error) {
    console.error(`Error de conexión: ${error.message}`);
    process.exit(1);
  }
};

// Devuelve la instancia de la base de datos para usar en cualquier módulo
export const getDB = () => {
  if (!db) throw new Error('La base de datos no está conectada aún');
  return db;
};