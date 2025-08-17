<?php
// --- MODO DE DESARROLLO: Mostrar todos los errores ---
ini_set('display_errors', 1);
ini_set('display_startup_errors', 1);
error_reporting(E_ALL);
// ----------------------------------------------------


// Headers requeridos para permitir peticiones desde cualquier origen (CORS) y definir el tipo de contenido.
header("Access-Control-Allow-Origin: *");
header("Content-Type: application/json; charset=UTF-8");

// --- CONFIGURACIÓN DE LA BASE DE DATOS ---
$host = "localhost";
$db_name = "mante_equipos"; // <-- ¡IMPORTANTE! Reemplaza con el nombre de tu base de datos.
$username = "root";         // <-- Reemplaza con tu usuario de la base de datos (usualmente 'root').
$password = "";             // <-- Reemplaza con tu contraseña (usualmente vacía en XAMPP por defecto).
// -----------------------------------------

// Crear la conexión a la base de datos
$conn = new mysqli($host, $username, $password, $db_name);

// Verificar si la conexión falló
if ($conn->connect_error) {
    // Si la conexión falla, se envía una respuesta de error del servidor.
    http_response_code(500);
    echo json_encode(
        array("message" => "Conexión a la base de datos fallida: " . $conn->connect_error)
    );
    die(); // Detiene la ejecución del script.
}

// Consulta SQL para obtener los equipos.
// NOTA: Esta consulta asume que tienes tablas 'marcas', 'modelos' y 'estados_equipo' relacionadas.
// Ajusta los nombres de las tablas y columnas (`id_modelo`, `id_marca`, `id_estado`) según tu esquema SQL.
$query = "
    SELECT 
        e.id, 
        e.codigo,
        ma.nombre AS marca_nombre,
        mo.nombre AS modelo_nombre,
        e.anio,
        e.dominio,
        es.nombre AS estado_nombre
    FROM 
        equipos e
    LEFT JOIN 
        modelos mo ON e.id_modelo = mo.id
    LEFT JOIN 
        marcas ma ON mo.id_marca = ma.id
    LEFT JOIN
        estados_equipo es ON e.id_estado = es.id
    ORDER BY 
        e.id DESC
";

$result = $conn->query($query);

// Primero, verificamos si la consulta SQL falló
if ($result === false) {
    http_response_code(500); // Internal Server Error
    echo json_encode(
        array("message" => "Error en la consulta SQL: " . $conn->error)
    );
    die();
}

if ($result->num_rows > 0) {
    // Si se encontraron registros
    $equipos_arr = array();
    $equipos_arr["records"] = array();

    while ($row = $result->fetch_assoc()) {
        // Aseguramos que los campos numéricos sean tratados como números en el JSON
        $row['id'] = intval($row['id']);
        $row['anio'] = intval($row['anio']);
        array_push($equipos_arr["records"], $row);
    }

    http_response_code(200); // OK
    echo json_encode($equipos_arr);
} else {
    // Si no se encontraron registros
    http_response_code(200); // No es un error del servidor, simplemente no hay datos
    echo json_encode(
        array("records" => array(), "message" => "No se encontraron equipos.")
    );
}

// Cerrar la conexión
$conn->close();
?>