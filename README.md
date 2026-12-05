# Back_par-final
# Backend Microservicios - Restaurante Salmón (Sushi Bar)

Arquitectura distribuida en 4 microservicios independientes desarrollados en PHP 8+, Slim Framework y Eloquent ORM.

## Puertos de Ejecución Local
* **ms-auth:** `http://localhost:8001`
* **ms-reservas:** `http://localhost:8002`
* **ms-productos:** `http://localhost:8003`
* **ms-pedidos:** `http://localhost:8004`

---

## Documentación de Endpoints

### 1. Microservicio de Autenticación (`ms-auth` - Puerto 8001)
| Método | Endpoint | Descripción | Body / Headers |
| :--- | :--- | :--- | :--- |
| `POST` | `/login` | Inicia sesión y genera token | `{"usuario": "admin", "contrasena": "123"}` |
| `POST` | `/logout` | Cierra sesión e invalida token | Header `Authorization: Bearer <token>` |
| `GET` | `/validar-sesion` | Verifica si el token está activo | Header `Authorization: Bearer <token>` |

### 2. Microservicio de Reservas y Mesas (`ms-reservas` - Puerto 8002)
| Método | Endpoint | Descripción | Body / Parámetros |
| :--- | :--- | :--- | :--- |
| `GET` | `/mesas` | Lista todas las mesas | Header `Authorization` |
| `POST` | `/mesas` | Crea una nueva mesa | `{"numero": "MESA-5", "capacidad": 4, "estado": "disponible"}` |
| `PUT` | `/mesas/{id}` | Edita capacidad o estado de mesa | `{"capacidad": 6, "estado": "ocupada"}` |
| `GET` | `/reservas` | Lista reservas (filtros: fecha, cliente, estado) | Query params opcionales |
| `POST` | `/reservas` | Crea una nueva reserva | `{"nombre_cliente": "...", "telefono_cliente": "...", "cantidad_personas": 2, "fecha": "2026-06-15", "hora": "20:00", "mesa_id": 1}` |
| `PUT` | `/reservas/{id}` | Modifica una reserva existente | Datos actualizados de la reserva |
| `DELETE` | `/reservas/{id}` | Cancela una reserva | ID de la reserva |

### 3. Microservicio de Productos (`ms-productos` - Puerto 8003)
| Método | Endpoint | Descripción | Body / Parámetros |
| :--- | :--- | :--- | :--- |
| `GET` | `/categorias` | Lista las categorías del menú | Header `Authorization` |
| `GET` | `/productos` | Lista los productos (filtro por categoría/disponibilidad) | Query params opcionales |
| `POST` | `/productos` | Crea un producto de sushi | `{"nombre": "Salmón Roll", "precio": 32000, "disponible": true, "categoria_id": 1}` |
| `PUT` | `/productos/{id}` | Edita un producto | Datos actualizados |
| `DELETE` | `/productos/{id}` | Elimina un producto del menú | ID del producto |

### 4. Microservicio de Pedidos (`ms-pedidos` - Puerto 8004)
| Método | Endpoint | Descripción | Body / Parámetros |
| :--- | :--- | :--- | :--- |
| `GET` | `/pedidos` | Lista pedidos (filtro por estado) | Query param `?estado=pendiente` |
| `GET` | `/pedidos/{id}` | Consulta el detalle de un pedido | ID del pedido |
| `POST` | `/pedidos` | Registra un pedido con sus ítems | `{"mesa_id": 2, "detalles": [{"producto_id": 1, "cantidad": 2}]}` |
| `PUT` | `/pedidos/{id}/estado` | Cambia el estado del pedido | `{"estado": "en_preparacion"}` |