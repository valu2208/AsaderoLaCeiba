import 'idioma.dart';

String texto(String clave) {
  if (Idioma.seleccionado.value == 'English') {
    return ingles[clave] ?? espanol[clave] ?? clave;
  }

  if (Idioma.seleccionado.value == 'Português') {
    return portugues[clave] ?? espanol[clave] ?? clave;
  }

  return espanol[clave] ?? clave;
}

final Map<String, String> espanol = {
  'confirmar_borrar_historial': '¿Quieres borrar todo tu historial? Esta acción no se puede deshacer.',
  'sin_pedidos_historial': 'Aún no tienes pedidos en tu historial.',
  'producto': 'Producto',
  // Mesa, límites, pagos y términos
  'mesa': 'Mesa',
  'mesa_boton': 'Indicar mi mesa',
  'mesa_cambiar': 'cambiar',
  'mesa_titulo': '¿En qué mesa estás?',
  'mesa_requerida': 'Indica tu mesa para que el mesero te encuentre.',
  'mesa_ocupada_aviso': 'Las mesas en rojo están ocupadas.',
  'limite_plato': 'Máximo {n} unidades de un mismo plato por pedido.',
  'limite_pedido': 'Máximo {n} platos por pedido.',
  'pago_al_final':
      'El pago se hace al terminar de comer: cuando pidas la cuenta, entra a Historial y toca "Pagar mi cuenta". Podrás pagar por transferencia (QR) o en efectivo.',
  'pagar_cuenta': 'Pagar mi cuenta',
  'enviar_comprobante': 'Enviar comprobante',
  'pago_revision': 'Pago en revisión',
  'pago_aprobado': 'Pago aprobado',
  'pago_rechazado': 'Pago rechazado: inténtalo de nuevo',
  'pago_pregunta': '¿Cómo vas a pagar?',
  'pago_transferencia': 'Transferencia (QR)',
  'pago_efectivo': 'Efectivo',
  'pago_efectivo_info':
      'Debes pagar {total} en efectivo. Paga al mesero o en el asadero y el administrador confirmará tu pago.',
  'confirmar_efectivo': 'Pagaré en efectivo',
  'pago_efectivo_registrado':
      'Listo. Paga en efectivo y el administrador confirmará tu pago.',
  'pago_efectivo_pendiente': 'Pago en efectivo: pendiente de confirmar',
  'error_pago_efectivo': 'No se pudo registrar el pago en efectivo.',
  'terminos_acepto':
      'Acepto los términos y condiciones y el uso de mis datos personales.',
  'terminos_leer': 'Leer',
  'terminos_requeridos':
      'Debes aceptar los términos y condiciones para registrarte.',
  'terminos_titulo': 'Términos y condiciones',
  'terminos_texto':
      'Al crear tu cuenta en Asadero La Ceiba aceptas estos términos.\n\n1. Datos que recopilamos: nombre, teléfono, correo electrónico, historial de pedidos y comprobantes de pago.\n\n2. Para qué los usamos: crear tu cuenta, tomar y entregar tus pedidos, validar tus pagos, enviarte notificaciones sobre tus pedidos y generar reportes internos del asadero.\n\n3. Tus datos no se venden ni se comparten con terceros, salvo los proveedores necesarios para operar la app (correo, almacenamiento de imágenes y notificaciones).\n\n4. Tus derechos: conocer, actualizar, corregir o solicitar la eliminación de tus datos cuando quieras, escribiendo al asadero.\n\n5. Pedidos: cada pedido tiene un límite de platos y debes indicar tu mesa. El pago se realiza al terminar de comer.\n\n6. El asadero puede actualizar estos términos y te avisará en la app.',

  // Bienvenida, registro e inicio de sesión
  'haz_click_aqui': 'Haz click aquí!',
  'tu_proxima_gran_idea':
      '¡Ven y disfruta el auténtico sabor de Asadero La Ceiba!🍗',
  'mensaje_inicio':
      'Crea tu cuenta en 30 segundos y descubre todo lo que tenemos para ti',
  'comenzar': 'Comenzar ahora',
  'iniciar_sesion': 'Iniciar sesión',
  'iniciar_sesion_titulo': 'Iniciar Sesión',
  'crear_cuenta': 'Crear cuenta',
  'correo': 'Correo electrónico',
  'correo_electronico': 'Correo Electrónico',
  'contrasena': 'Contraseña',
  'mensaje_contrasena': 'La contraseña debe tener mínimo 6 dígitos',
  'confirmar_contrasena': 'Confirmar contraseña',
  'olvidaste_contrasena': '¿Olvidaste Contraseña?',
  'nombre': 'Nombre',
  'telefono': 'Teléfono',
  'recordarme': 'Recordarme',
  'no_tienes_cuenta': '¿No tienes cuenta? Regístrate',
  'continuar_con': 'O Continuar Con',
  'registro': 'Regístrese',
  'crear_cuenta_boton': 'Crear Cuenta',
  'error_contrasenas': 'Las contraseñas no coinciden',
  'correo_registrado': 'Ese correo ya está registrado',
  'error_servidor': 'No se pudo conectar con el servidor',
  'verificando_correo': 'Verificando el Correo',
  'ingresa_codigo': 'Ingresa el código de verificación',
  'verificar_proceder': 'Verificar y Proceder',
  'reenviar_codigo': 'Reenviar código',
  'codigo_reenviado': 'Código reenviado, revisa tu correo',
  'codigo_incorrecto': 'Código incorrecto',
  'recuperar_contrasena': 'Recuperar Contraseña',
  'no_se_pudo_enviar': 'No se pudo enviar el código',
  'verificar_codigo_recuperacion': 'Verificar el código de recuperación',
  'restaurar_contrasena': 'Restaurar Contraseña',
  'escribir_nueva_contrasena': 'Escribir nueva contraseña',
  'nueva_contrasena': 'Nueva contraseña',
  'confirmar_nueva_contrasena': 'Confirmar nueva contraseña',
  'continuar': 'Continuar',

  // Navegación
  'historial': 'Historial de pedidos',
  'resenas': 'Reseñas',
  'menu': 'Menú',
  'perfil': 'Perfil',
  'mensajes': 'Mensajes',
  'cerrar_sesion': 'Cerrar sesión',

  // Inicio y productos
  'lo_mas_pedido': '¡Lo más pedido!',
  'pollo_completo': 'Pollo Asado completo',
  'descripcion_pollo_completo':
      'Delicioso pollo asado, jugoso por dentro y crocante por fuera.',
  'medio_pollo': 'Medio Pollo Asado',
  'descripcion_medio_pollo':
      'Media porción de pollo asado acompañada con papas y arepa.',
  'cuarto_pollo': 'Un Cuarto de Pollo Asado',
  'descripcion_cuarto_pollo':
      'Porción individual de pollo asado con papa, arepa y ensalada fresca.',
  'bienvenido_usuario': '¡Bienvenido, usuario! 👋',
  'buscar': 'Buscar...',
  'descripcion_generica': 'Delicioso producto preparado especialmente para ti.',
  'sin_platos_disponibles': 'Aún no hay platos disponibles',
  'mas_informacion': 'Más información',
  'descripcion_plato_generica':
      'Delicioso plato preparado especialmente para ti.',
  'detalles': 'Detalles',
  'ver_mas': 'Ver más',
  'ver_menos': 'Ver menos',
  'toca_ver_mas': 'Toca para ver más',

  // Menú por categorías
  'categoria_desayuno': 'Desayuno',
  'descripcion_desayuno': 'Huevos, caldos y bebidas para empezar el día',
  'categoria_almuerzo': 'Almuerzo',
  'descripcion_almuerzo': 'Platos fuertes y sopas del día',
  'categoria_gaseosas': 'Gaseosas',
  'descripcion_gaseosas': 'Gaseosas y bebidas frías',
  'categoria_fin_semana': 'Fin de semana',
  'descripcion_fin_semana': 'Especiales de sábado y domingo',
  'menu_desayuno_titulo': 'Desayuno',
  'menu_desayuno_descripcion': 'Huevos, caldos y bebidas para empezar el día',
  'menu_almuerzo_titulo': 'Almuerzo',
  'menu_almuerzo_descripcion': 'Platos fuertes y sopas del día',
  'menu_gaseosas_titulo': 'Gaseosas',
  'menu_gaseosas_descripcion': 'Gaseosas y bebidas frías',
  'menu_fin_semana_titulo': 'Fin de semana',
  'menu_fin_semana_descripcion': 'Especiales de sábado y domingo',
  'menu_fin_semana_aviso': 'Disponible sábado y domingo',

  // Carrito y pedidos
  'carrito': 'Carrito de compras',
  'carrito_vacio': 'Tu carrito está vacío',
  'agrega_favoritos': 'Agrega tus productos favoritos para verlos aquí.',
  'cantidad': 'Cantidad',
  'eliminar_producto': 'Eliminar producto',
  'realizar_pedido': 'Realizar pedido',
  'login_requerido':
      'Para realizar un pedido debes iniciar sesión o registrarte.',
  'pedido_registrado': 'Pedido registrado correctamente.',
  'pedido': 'Pedido',
  'fecha': 'Fecha',
  'total': 'Total',
  'productos': 'Productos',
  'estado': 'Estado',
  'ver_detalle': 'Ver detalle',
  'cerrar': 'Cerrar',
  'sin_fecha': 'Sin fecha',
  'sin_productos': 'Sin productos',
  'producto_generico': 'Producto',
  'sin_pedidos': 'Todavía no tienes pedidos.',
  'reintentar': 'Reintentar',
  'actualizar': 'Actualizar',

  // Historial
  'borrar_historial': 'Borrar historial',
  'borrar_historial_titulo': 'Borrar historial',
  'pregunta_borrar_historial':
      '¿Estás seguro de que deseas borrar todo tu historial de pedidos? Los pedidos no se eliminarán de los registros del asadero.',
  'borrar_todo': 'Borrar todo',
  'cancelar': 'Cancelar',
  'historial_eliminado': 'Historial eliminado correctamente.',
  'error_borrar_historial':
      'No se pudo borrar el historial. Inténtalo nuevamente.',
  'error_cargar_historial':
      'No se pudo cargar el historial. Inténtalo nuevamente.',
  'estado_entregado': 'Entregado',
  'estado_pendiente': 'Pendiente',

  // Cancelación de pedidos
  'cancelar_pedido': 'Cancelar pedido',
  'pregunta_cancelar_pedido': '¿Estás seguro de que deseas cancelar',
  'volver': 'Volver',
  'si_cancelar': 'Sí, cancelar',
  'pedido_cancelado_correctamente': 'Pedido cancelado correctamente.',

  // Perfil
  'mi_perfil': 'Mi perfil',
  'cargando': 'Cargando...',
  'usuario': 'Usuario',
  'informacion_personal': 'Información personal',
  'consulta_datos_cuenta': 'Consulta los datos de tu cuenta',
  'notificaciones': 'Notificaciones',
  'consulta_avisos': 'Consulta tus avisos',
  'salir_cuenta': 'Salir de tu cuenta',
  'ayuda': 'Ayuda',
  'consulta_manual_usuario': 'Consulta el manual de usuario',
  'eliminar_cuenta': 'Eliminar cuenta',
  'borrar_permanentemente_cuenta': 'Borra permanentemente tu cuenta',
  'pregunta_eliminar_cuenta':
      '¿Estás seguro de que deseas eliminar tu cuenta permanentemente? Esta acción no se puede deshacer y podrías perder tus pedidos y otros datos asociados.',
  'eliminar_definitivamente': 'Eliminar definitivamente',
  'cuenta_eliminada': 'Tu cuenta se eliminó correctamente.',
  'pregunta_cerrar_sesion': '¿Seguro que deseas salir de tu cuenta?',
  'salir': 'Salir',
  'foto_actualizada': 'Foto de perfil actualizada correctamente.',
  'tus_avisos': 'Tus avisos',
  'borrar_notificaciones': 'Borrar notificaciones',
  'pregunta_borrar_notificaciones':
      '¿Eliminar las notificaciones que ya leíste? Las que no has leído se quedan.',
  'borrar_todas': 'Borrar todas',
  'borrar_leidas': 'Borrar leídas',
  'notificaciones_eliminadas': 'Notificaciones leídas eliminadas.',
  'hoy': 'Hoy',
  'leida': 'Leída',
  'sin_leer_tocar': 'Sin leer · Toca para ver',
  'tipo_bienvenida': 'Bienvenida',
  'tipo_pedido': 'Pedido',
  'tipo_estado_pedido': 'Estado del pedido',
  'tipo_stock_bajo': 'Stock bajo',
  'tipo_aviso': 'Aviso',
  'sin_notificaciones': 'No tienes notificaciones todavía.',
  'debes_iniciar_sesion_notificaciones':
      'Debes iniciar sesión para ver tus notificaciones.',
  'debes_iniciar_sesion_nuevamente': 'Debes iniciar sesión nuevamente.',
  'error_cargar_notificaciones': 'No se pudieron cargar las notificaciones.',
  'error_marcar_notificacion': 'No se pudo marcar la notificación como leída.',
  'error_eliminar_notificaciones':
      'No se pudieron eliminar las notificaciones.',
  'editar_datos_cuenta': 'Edita los datos de tu cuenta',
  'nombre_completo': 'Nombre completo',
  'ingresa_nombre': 'Ingresa tu nombre',
  'ingresa_telefono': 'Ingresa tu teléfono',
  'telefono_valido': 'Ingresa un teléfono válido',
  'direccion_opcional': 'Dirección (opcional)',
  'barrio_opcional': 'Barrio (opcional)',
  'guardar_cambios': 'Guardar cambios',
  'informacion_actualizada': 'Información personal actualizada correctamente',

  // Pagos
  'metodo_pago': 'Método de pago',
  'pago_presencial': 'Pago presencial',
  'paga_asadero': 'Paga directamente en el asadero.',
  'pago_qr': 'Pago con QR',
  'paga_qr': 'Paga escaneando el código QR.',
  'instruccion_qr': 'Escanea este código QR para realizar tu pago.',
  'qr_no_encontrado': 'No se encontró la imagen del QR.',
  'instruccion_comprobante':
      'Después de pagar, selecciona la foto o captura del comprobante.',
  'seleccionar_comprobante': 'Seleccionar comprobante',
  'cambiar_comprobante': 'Cambiar comprobante',
  'comprobante_seleccionado': 'Comprobante seleccionado',
  'selecciona_comprobante': 'Selecciona la foto del comprobante de pago.',
  'error_seleccionar_imagen': 'No se pudo seleccionar la imagen.',
  'pedido_comprobante_enviado':
      'Pedido registrado y comprobante enviado. El administrador verificará tu pago.',
  'pedido_registrado_reintentar':
      'Tu pedido ya está registrado. Puedes reintentar el envío del comprobante sin crear otro pedido.',
  'reintentar_envio': 'Reintentar envío',
  'error_enviar_comprobante':
      'No se pudo enviar el comprobante. Inténtalo nuevamente.',

  // Idioma y sesión
  'selecciona_idioma': 'Selecciona tu idioma',
  'cambiar_idioma': 'Cambio de idioma',
  'mensaje_error_sesion': 'No se pudo comprobar la sesión. Intenta nuevamente.',
  'error_registrar_pedido':
      'No se pudo registrar el pedido. Inténtalo nuevamente.',
  'error_actualizar_foto': 'No se pudo actualizar la foto.',
  'error_eliminar_cuenta': 'No se pudo eliminar la cuenta.',
  'error_actualizar_informacion':
      'No se pudo actualizar la información personal.',
  'ingresa_correo_contrasena': 'Ingresa tu correo y contraseña.',
  'error_iniciar_sesion':
      'No se pudo iniciar sesión. Verifica tus datos e inténtalo nuevamente.',
  'error_servidor_dormido': // NUEVO
      'El servidor está despertando. Espera un minuto e inténtalo de nuevo.',
  'error_registro_google': 'No se pudo completar el registro con Google.',
};

final Map<String, String> ingles = {
  'confirmar_borrar_historial': 'Do you want to delete your whole history? This cannot be undone.',
  'sin_pedidos_historial': 'You have no orders in your history yet.',
  'producto': 'Product',
  // Table, limits, payments and terms
  'mesa': 'Table',
  'mesa_boton': 'Select my table',
  'mesa_cambiar': 'change',
  'mesa_titulo': 'Which table are you at?',
  'mesa_requerida': 'Select your table so the waiter can find you.',
  'mesa_ocupada_aviso': 'Tables in red are occupied.',
  'limite_plato': 'Maximum {n} units of the same dish per order.',
  'limite_pedido': 'Maximum {n} dishes per order.',
  'pago_al_final':
      'You pay when you finish eating: when you ask for the bill, go to History and tap "Pay my bill". You can pay by transfer (QR) or in cash.',
  'pagar_cuenta': 'Pay my bill',
  'enviar_comprobante': 'Send receipt',
  'pago_revision': 'Payment under review',
  'pago_aprobado': 'Payment approved',
  'pago_rechazado': 'Payment rejected: please try again',
  'pago_pregunta': 'How will you pay?',
  'pago_transferencia': 'Transfer (QR)',
  'pago_efectivo': 'Cash',
  'pago_efectivo_info':
      'You have to pay {total} in cash. Pay the waiter or at the restaurant and the administrator will confirm your payment.',
  'confirmar_efectivo': 'I will pay in cash',
  'pago_efectivo_registrado':
      'Done. Pay in cash and the administrator will confirm your payment.',
  'pago_efectivo_pendiente': 'Cash payment: waiting for confirmation',
  'error_pago_efectivo': 'The cash payment could not be registered.',
  'terminos_acepto':
      'I accept the terms and conditions and the use of my personal data.',
  'terminos_leer': 'Read',
  'terminos_requeridos': 'You must accept the terms and conditions to sign up.',
  'terminos_titulo': 'Terms and conditions',
  'terminos_texto':
      'By creating your Asadero La Ceiba account you accept these terms.\n\n1. Data we collect: name, phone, email, order history and payment receipts.\n\n2. What we use it for: creating your account, taking and delivering your orders, validating payments, sending you order notifications and internal reports.\n\n3. Your data is not sold or shared with third parties, except providers needed to run the app (email, image storage and notifications).\n\n4. Your rights: to know, update, correct or request deletion of your data at any time by contacting the restaurant.\n\n5. Orders: each order has a dish limit and you must indicate your table. Payment is made when you finish eating.\n\n6. The restaurant may update these terms and will notify you in the app.',

  // Welcome, registration and login
  'haz_click_aqui': 'Click here!',
  'tu_proxima_gran_idea':
      'Come and enjoy the authentic flavor of Asadero La Ceiba!🍗',
  'mensaje_inicio':
      'Create your account in 30 seconds and discover everything we have for you',
  'comenzar': 'Get started',
  'iniciar_sesion': 'Log in',
  'iniciar_sesion_titulo': 'Log In',
  'crear_cuenta': 'Create account',
  'correo': 'Email',
  'correo_electronico': 'Email',
  'contrasena': 'Password',
  'mensaje_contrasena': 'Password must be at least 6 digits long',
  'confirmar_contrasena': 'Confirm password',
  'olvidaste_contrasena': 'Forgot Password?',
  'nombre': 'Name',
  'telefono': 'Phone',
  'recordarme': 'Remember me',
  'no_tienes_cuenta': 'Don\'t have an account? Sign up',
  'continuar_con': 'Or Continue With',
  'registro': 'Sign Up',
  'crear_cuenta_boton': 'Create Account',
  'error_contrasenas': 'Passwords do not match',
  'correo_registrado': 'That email is already registered',
  'error_servidor': 'Could not connect to the server',
  'verificando_correo': 'Verifying Email',
  'ingresa_codigo': 'Enter the verification code',
  'verificar_proceder': 'Verify and Continue',
  'reenviar_codigo': 'Resend code',
  'codigo_reenviado': 'Code resent, check your email',
  'codigo_incorrecto': 'Incorrect code',
  'recuperar_contrasena': 'Recover Password',
  'no_se_pudo_enviar': 'The code could not be sent',
  'verificar_codigo_recuperacion': 'Verify recovery code',
  'restaurar_contrasena': 'Reset Password',
  'escribir_nueva_contrasena': 'Enter new password',
  'nueva_contrasena': 'New password',
  'confirmar_nueva_contrasena': 'Confirm new password',
  'continuar': 'Continue',

  // Navigation
  'historial': 'Order History',
  'resenas': 'Reviews',
  'menu': 'Menu',
  'perfil': 'Profile',
  'mensajes': 'Messages',
  'cerrar_sesion': 'Log out',

  // Home and products
  'lo_mas_pedido': 'Most Popular!',
  'pollo_completo': 'Whole Roasted Chicken',
  'descripcion_pollo_completo':
      'Delicious roasted chicken, juicy inside and crispy outside.',
  'medio_pollo': 'Half Roasted Chicken',
  'descripcion_medio_pollo':
      'Half a roasted chicken served with potatoes and arepa.',
  'cuarto_pollo': 'Quarter Roasted Chicken',
  'descripcion_cuarto_pollo':
      'Individual serving of roasted chicken with potato, arepa, and fresh salad.',
  'bienvenido_usuario': 'Welcome, user! 👋',
  'buscar': 'Search...',
  'descripcion_generica': 'A delicious product prepared especially for you.',
  'sin_platos_disponibles': 'There are no dishes available yet',
  'mas_informacion': 'More information',
  'descripcion_plato_generica': 'Delicious dish specially prepared for you.',
  'detalles': 'Details',
  'ver_mas': 'See more',
  'ver_menos': 'See less',
  'toca_ver_mas': 'Tap to see more',

  // Menu categories
  'categoria_desayuno': 'Breakfast',
  'descripcion_desayuno': 'Eggs, soups and drinks to start your day',
  'categoria_almuerzo': 'Lunch',
  'descripcion_almuerzo': 'Main dishes and soups of the day',
  'categoria_gaseosas': 'Soft drinks',
  'descripcion_gaseosas': 'Soft drinks and cold beverages',
  'categoria_fin_semana': 'Weekend',
  'descripcion_fin_semana': 'Saturday and Sunday specials',
  'menu_desayuno_titulo': 'Breakfast',
  'menu_desayuno_descripcion': 'Eggs, soups and drinks to start your day',
  'menu_almuerzo_titulo': 'Lunch',
  'menu_almuerzo_descripcion': 'Main dishes and soups of the day',
  'menu_gaseosas_titulo': 'Soft drinks',
  'menu_gaseosas_descripcion': 'Soft drinks and cold beverages',
  'menu_fin_semana_titulo': 'Weekend',
  'menu_fin_semana_descripcion': 'Saturday and Sunday specials',
  'menu_fin_semana_aviso': 'Available Saturday and Sunday',

  // Cart and orders
  'carrito': 'Shopping Cart',
  'carrito_vacio': 'Your cart is empty',
  'agrega_favoritos': 'Add your favorite products to see them here.',
  'cantidad': 'Quantity',
  'eliminar_producto': 'Remove product',
  'realizar_pedido': 'Place order',
  'login_requerido': 'To place an order you must log in or sign up.',
  'pedido_registrado': 'Order registered successfully.',
  'pedido': 'Order',
  'fecha': 'Date',
  'total': 'Total',
  'productos': 'Products',
  'estado': 'Status',
  'ver_detalle': 'View details',
  'cerrar': 'Close',
  'sin_fecha': 'No date',
  'sin_productos': 'No products',
  'producto_generico': 'Product',
  'sin_pedidos': 'You do not have any orders yet.',
  'reintentar': 'Retry',
  'actualizar': 'Refresh',

  // Order history
  'borrar_historial': 'Delete history',
  'borrar_historial_titulo': 'Delete history',
  'pregunta_borrar_historial':
      'Are you sure you want to delete your entire order history? Orders will not be deleted from the restaurant records.',
  'borrar_todo': 'Delete all',
  'cancelar': 'Cancel',
  'historial_eliminado': 'History deleted successfully.',
  'error_borrar_historial': 'Could not clear the history. Please try again.',
  'error_cargar_historial':
      'Could not load your order history. Please try again.',
  'estado_entregado': 'Delivered',
  'estado_pendiente': 'Pending',

  // Order cancellation
  'cancelar_pedido': 'Cancel order',
  'pregunta_cancelar_pedido': 'Are you sure you want to cancel',
  'volver': 'Back',
  'si_cancelar': 'Yes, cancel',
  'pedido_cancelado_correctamente': 'Order cancelled successfully.',

  // Profile
  'mi_perfil': 'My profile',
  'cargando': 'Loading...',
  'usuario': 'User',
  'informacion_personal': 'Personal information',
  'consulta_datos_cuenta': 'View your account information',
  'notificaciones': 'Notifications',
  'consulta_avisos': 'View your notifications',
  'salir_cuenta': 'Sign out of your account',
  'ayuda': 'Help',
  'consulta_manual_usuario': 'Open the user manual',
  'eliminar_cuenta': 'Delete account',
  'borrar_permanentemente_cuenta': 'Permanently delete your account',
  'pregunta_eliminar_cuenta':
      'Are you sure you want to permanently delete your account? This action cannot be undone and you may lose your orders and other associated data.',
  'eliminar_definitivamente': 'Delete permanently',
  'cuenta_eliminada': 'Your account was successfully deleted.',
  'pregunta_cerrar_sesion': 'Are you sure you want to sign out?',
  'salir': 'Sign out',
  'foto_actualizada': 'Profile picture updated successfully.',
  'tus_avisos': 'Your notifications',
  'borrar_notificaciones': 'Delete notifications',
  'pregunta_borrar_notificaciones':
      'Delete the notifications you have already read? Unread ones will stay.',
  'borrar_todas': 'Delete all',
  'borrar_leidas': 'Delete read',
  'notificaciones_eliminadas': 'Read notifications deleted.',
  'hoy': 'Today',
  'leida': 'Read',
  'sin_leer_tocar': 'Unread · Tap to view',
  'tipo_bienvenida': 'Welcome',
  'tipo_pedido': 'Order',
  'tipo_estado_pedido': 'Order status',
  'tipo_stock_bajo': 'Low stock',
  'tipo_aviso': 'Notice',
  'sin_notificaciones': 'You do not have any notifications yet.',
  'debes_iniciar_sesion_notificaciones':
      'You must sign in to view your notifications.',
  'debes_iniciar_sesion_nuevamente': 'You must sign in again.',
  'error_cargar_notificaciones': 'Could not load notifications.',
  'error_marcar_notificacion': 'Could not mark the notification as read.',
  'error_eliminar_notificaciones': 'Could not delete notifications.',
  'editar_datos_cuenta': 'Edit your account information',
  'nombre_completo': 'Full name',
  'ingresa_nombre': 'Enter your name',
  'ingresa_telefono': 'Enter your phone number',
  'telefono_valido': 'Enter a valid phone number',
  'direccion_opcional': 'Address (optional)',
  'barrio_opcional': 'Neighborhood (optional)',
  'guardar_cambios': 'Save changes',
  'informacion_actualizada': 'Personal information updated successfully',

  // Payments
  'metodo_pago': 'Payment method',
  'pago_presencial': 'In-person payment',
  'paga_asadero': 'Pay directly at the restaurant.',
  'pago_qr': 'QR payment',
  'paga_qr': 'Pay by scanning the QR code.',
  'instruccion_qr': 'Scan this QR code to make your payment.',
  'qr_no_encontrado': 'QR image not found.',
  'instruccion_comprobante':
      'After paying, select a photo or screenshot of the receipt.',
  'seleccionar_comprobante': 'Select receipt',
  'cambiar_comprobante': 'Change receipt',
  'comprobante_seleccionado': 'Receipt selected',
  'selecciona_comprobante': 'Select the payment receipt photo.',
  'error_seleccionar_imagen': 'Could not select the image.',
  'pedido_comprobante_enviado':
      'Order registered and receipt sent. The administrator will verify your payment.',
  'pedido_registrado_reintentar':
      'Your order is already registered. You can retry sending the receipt without creating another order.',
  'reintentar_envio': 'Retry sending',
  'error_enviar_comprobante':
      'Could not send the payment receipt. Please try again.',

  // Language and session
  'selecciona_idioma': 'Select your language',
  'cambiar_idioma': 'Change language',
  'mensaje_error_sesion': 'Could not verify the session. Please try again.',
  'error_registrar_pedido': 'The order could not be placed. Please try again.',
  'error_actualizar_foto': 'Could not update the photo.',
  'error_eliminar_cuenta': 'Could not delete the account.',
  'error_actualizar_informacion': 'Could not update personal information.',
  'ingresa_correo_contrasena': 'Enter your email and password.',
  'error_iniciar_sesion':
      'Could not sign in. Check your details and try again.',
  'error_servidor_dormido': // NUEVO
      'The server is waking up. Wait a minute and try again.',
  'error_registro_google': 'Could not complete registration with Google.',
};

final Map<String, String> portugues = {
  'confirmar_borrar_historial': 'Quer apagar todo o seu histórico? Esta ação não pode ser desfeita.',
  'sin_pedidos_historial': 'Você ainda não tem pedidos no seu histórico.',
  'producto': 'Produto',
  // Mesa, limites, pagamentos e termos
  'mesa': 'Mesa',
  'mesa_boton': 'Indicar minha mesa',
  'mesa_cambiar': 'mudar',
  'mesa_titulo': 'Em qual mesa você está?',
  'mesa_requerida': 'Indique sua mesa para que o garçom encontre você.',
  'mesa_ocupada_aviso': 'As mesas em vermelho estão ocupadas.',
  'limite_plato': 'Máximo de {n} unidades do mesmo prato por pedido.',
  'limite_pedido': 'Máximo de {n} pratos por pedido.',
  'pago_al_final':
      'O pagamento é feito ao terminar de comer: ao pedir a conta, vá em Histórico e toque em "Pagar minha conta". Você pode pagar por transferência (QR) ou em dinheiro.',
  'pagar_cuenta': 'Pagar minha conta',
  'enviar_comprobante': 'Enviar comprovante',
  'pago_revision': 'Pagamento em análise',
  'pago_aprobado': 'Pagamento aprovado',
  'pago_rechazado': 'Pagamento rejeitado: tente novamente',
  'pago_pregunta': 'Como você vai pagar?',
  'pago_transferencia': 'Transferência (QR)',
  'pago_efectivo': 'Dinheiro',
  'pago_efectivo_info':
      'Você deve pagar {total} em dinheiro. Pague ao garçom ou no restaurante e o administrador confirmará seu pagamento.',
  'confirmar_efectivo': 'Vou pagar em dinheiro',
  'pago_efectivo_registrado':
      'Pronto. Pague em dinheiro e o administrador confirmará seu pagamento.',
  'pago_efectivo_pendiente': 'Pagamento em dinheiro: aguardando confirmação',
  'error_pago_efectivo': 'Não foi possível registrar o pagamento em dinheiro.',
  'terminos_acepto':
      'Aceito os termos e condições e o uso dos meus dados pessoais.',
  'terminos_leer': 'Ler',
  'terminos_requeridos':
      'Você deve aceitar os termos e condições para se cadastrar.',
  'terminos_titulo': 'Termos e condições',
  'terminos_texto':
      'Ao criar sua conta no Asadero La Ceiba você aceita estes termos.\n\n1. Dados que coletamos: nome, telefone, e-mail, histórico de pedidos e comprovantes de pagamento.\n\n2. Para que usamos: criar sua conta, receber e entregar seus pedidos, validar pagamentos, enviar notificações e gerar relatórios internos.\n\n3. Seus dados não são vendidos nem compartilhados com terceiros, exceto provedores necessários para operar o app (e-mail, armazenamento de imagens e notificações).\n\n4. Seus direitos: conhecer, atualizar, corrigir ou solicitar a exclusão dos seus dados a qualquer momento, entrando em contato com o restaurante.\n\n5. Pedidos: cada pedido tem um limite de pratos e você deve indicar sua mesa. O pagamento é feito ao terminar de comer.\n\n6. O restaurante pode atualizar estes termos e avisará no app.',

  // Boas-vindas, cadastro e login
  'haz_click_aqui': 'Clique aqui!',
  'tu_proxima_gran_idea':
      'Venha e desfrute do autêntico sabor do Asadero La Ceiba!🍗',
  'mensaje_inicio':
      'Crie sua conta em 30 segundos e descubra tudo o que temos para você',
  'comenzar': 'Começar agora',
  'iniciar_sesion': 'Entrar',
  'iniciar_sesion_titulo': 'Entrar',
  'crear_cuenta': 'Criar conta',
  'correo': 'E-mail',
  'correo_electronico': 'E-mail',
  'contrasena': 'Senha',
  'mensaje_contrasena': 'A senha deve ter no mínimo 6 dígitos',
  'confirmar_contrasena': 'Confirmar senha',
  'olvidaste_contrasena': 'Esqueceu a senha?',
  'nombre': 'Nome',
  'telefono': 'Telefone',
  'recordarme': 'Lembrar de mim',
  'no_tienes_cuenta': 'Não tem uma conta? Cadastre-se',
  'continuar_con': 'Ou continuar com',
  'registro': 'Cadastre-se',
  'crear_cuenta_boton': 'Criar conta',
  'error_contrasenas': 'As senhas não coincidem',
  'correo_registrado': 'Esse e-mail já está registrado',
  'error_servidor': 'Não foi possível conectar ao servidor',
  'verificando_correo': 'Verificando o E-mail',
  'ingresa_codigo': 'Digite o código de verificação',
  'verificar_proceder': 'Verificar e Continuar',
  'reenviar_codigo': 'Reenviar código',
  'codigo_reenviado': 'Código reenviado, verifique seu e-mail',
  'codigo_incorrecto': 'Código incorreto',
  'recuperar_contrasena': 'Recuperar Senha',
  'no_se_pudo_enviar': 'Não foi possível enviar o código',
  'verificar_codigo_recuperacion': 'Verificar o código de recuperação',
  'restaurar_contrasena': 'Redefinir Senha',
  'escribir_nueva_contrasena': 'Digite uma nova senha',
  'nueva_contrasena': 'Nova senha',
  'confirmar_nueva_contrasena': 'Confirmar nova senha',
  'continuar': 'Continuar',

  // Navegação
  'historial': 'Histórico de pedidos',
  'resenas': 'Avaliações',
  'menu': 'Menu',
  'perfil': 'Perfil',
  'mensajes': 'Mensagens',
  'cerrar_sesion': 'Sair',

  // Início e produtos
  'lo_mas_pedido': 'Mais pedidos!',
  'pollo_completo': 'Frango assado inteiro',
  'descripcion_pollo_completo':
      'Delicioso frango assado, suculento por dentro e crocante por fora.',
  'medio_pollo': 'Meio frango assado',
  'descripcion_medio_pollo':
      'Meia porção de frango assado acompanhada de batatas e arepa.',
  'cuarto_pollo': 'Um quarto de frango assado',
  'descripcion_cuarto_pollo':
      'Porção individual de frango assado com batata, arepa e salada fresca.',
  'bienvenido_usuario': 'Bem-vindo, usuário! 👋',
  'buscar': 'Buscar...',
  'descripcion_generica':
      'Um produto delicioso preparado especialmente para você.',
  'sin_platos_disponibles': 'Ainda não há pratos disponíveis',
  'mas_informacion': 'Mais informações',
  'descripcion_plato_generica':
      'Um prato delicioso preparado especialmente para você.',
  'detalles': 'Detalhes',
  'ver_mas': 'Ver mais',
  'ver_menos': 'Ver menos',
  'toca_ver_mas': 'Toque para ver mais',

  // Menu por categorias
  'categoria_desayuno': 'Café da manhã',
  'descripcion_desayuno': 'Ovos, caldos e bebidas para começar o dia',
  'categoria_almuerzo': 'Almoço',
  'descripcion_almuerzo': 'Pratos principais e sopas do dia',
  'categoria_gaseosas': 'Refrigerantes',
  'descripcion_gaseosas': 'Refrigerantes e bebidas geladas',
  'categoria_fin_semana': 'Fim de semana',
  'descripcion_fin_semana': 'Especiais de sábado e domingo',
  'menu_desayuno_titulo': 'Café da manhã',
  'menu_desayuno_descripcion': 'Ovos, caldos e bebidas para começar o dia',
  'menu_almuerzo_titulo': 'Almoço',
  'menu_almuerzo_descripcion': 'Pratos principais e sopas do dia',
  'menu_gaseosas_titulo': 'Refrigerantes',
  'menu_gaseosas_descripcion': 'Refrigerantes e bebidas geladas',
  'menu_fin_semana_titulo': 'Fim de semana',
  'menu_fin_semana_descripcion': 'Especiais de sábado e domingo',
  'menu_fin_semana_aviso': 'Disponível sábado e domingo',

  // Carrinho e pedidos
  'carrito': 'Carrinho de compras',
  'carrito_vacio': 'Seu carrinho está vazio',
  'agrega_favoritos': 'Adicione seus produtos favoritos para vê-los aqui.',
  'cantidad': 'Quantidade',
  'eliminar_producto': 'Remover produto',
  'realizar_pedido': 'Fazer pedido',
  'login_requerido': 'Para fazer um pedido você deve entrar ou se cadastrar.',
  'pedido_registrado': 'Pedido registrado com sucesso.',
  'pedido': 'Pedido',
  'fecha': 'Data',
  'total': 'Total',
  'productos': 'Produtos',
  'estado': 'Estado',
  'ver_detalle': 'Ver detalhes',
  'cerrar': 'Fechar',
  'sin_fecha': 'Sem data',
  'sin_productos': 'Sem produtos',
  'producto_generico': 'Produto',
  'sin_pedidos': 'Você ainda não tem pedidos.',
  'reintentar': 'Tentar novamente',
  'actualizar': 'Atualizar',

  // Histórico
  'borrar_historial': 'Apagar histórico',
  'borrar_historial_titulo': 'Apagar histórico',
  'pregunta_borrar_historial':
      'Tem certeza de que deseja apagar todo o seu histórico de pedidos? Os pedidos não serão removidos dos registros do restaurante.',
  'borrar_todo': 'Apagar tudo',
  'cancelar': 'Cancelar',
  'historial_eliminado': 'Histórico apagado com sucesso.',
  'error_borrar_historial':
      'Não foi possível limpar o histórico. Tente novamente.',
  'error_cargar_historial':
      'Não foi possível carregar o histórico. Tente novamente.',
  'estado_entregado': 'Entregue',
  'estado_pendiente': 'Pendente',

  // Cancelamento de pedidos
  'cancelar_pedido': 'Cancelar pedido',
  'pregunta_cancelar_pedido': 'Tem certeza de que deseja cancelar',
  'volver': 'Voltar',
  'si_cancelar': 'Sim, cancelar',
  'pedido_cancelado_correctamente': 'Pedido cancelado com sucesso.',

  // Perfil
  'mi_perfil': 'Meu perfil',
  'cargando': 'Carregando...',
  'usuario': 'Usuário',
  'informacion_personal': 'Informações pessoais',
  'consulta_datos_cuenta': 'Consulte os dados da sua conta',
  'notificaciones': 'Notificações',
  'consulta_avisos': 'Consulte seus avisos',
  'salir_cuenta': 'Sair da sua conta',
  'ayuda': 'Ajuda',
  'consulta_manual_usuario': 'Consulte o manual do usuário',
  'eliminar_cuenta': 'Excluir conta',
  'borrar_permanentemente_cuenta': 'Excluir sua conta permanentemente',
  'pregunta_eliminar_cuenta':
      'Tem certeza de que deseja excluir sua conta permanentemente? Esta ação não pode ser desfeita e você poderá perder seus pedidos e outros dados associados.',
  'eliminar_definitivamente': 'Excluir definitivamente',
  'cuenta_eliminada': 'Sua conta foi excluída com sucesso.',
  'pregunta_cerrar_sesion': 'Tem certeza de que deseja sair da sua conta?',
  'salir': 'Sair',
  'foto_actualizada': 'Foto de perfil atualizada com sucesso.',
  'tus_avisos': 'Seus avisos',
  'borrar_notificaciones': 'Excluir notificações',
  'pregunta_borrar_notificaciones':
      'Excluir as notificações que você já leu? As não lidas continuam aqui.',
  'borrar_todas': 'Excluir todas',
  'borrar_leidas': 'Excluir lidas',
  'notificaciones_eliminadas': 'Notificações lidas excluídas.',
  'hoy': 'Hoje',
  'leida': 'Lida',
  'sin_leer_tocar': 'Não lida · Toque para ver',
  'tipo_bienvenida': 'Boas-vindas',
  'tipo_pedido': 'Pedido',
  'tipo_estado_pedido': 'Estado do pedido',
  'tipo_stock_bajo': 'Estoque baixo',
  'tipo_aviso': 'Aviso',
  'sin_notificaciones': 'Você ainda não tem notificações.',
  'debes_iniciar_sesion_notificaciones':
      'Você precisa entrar na sua conta para ver suas notificações.',
  'debes_iniciar_sesion_nuevamente': 'Você precisa entrar novamente.',
  'error_cargar_notificaciones': 'Não foi possível carregar as notificações.',
  'error_marcar_notificacion':
      'Não foi possível marcar a notificação como lida.',
  'error_eliminar_notificaciones': 'Não foi possível excluir as notificações.',
  'editar_datos_cuenta': 'Edite os dados da sua conta',
  'nombre_completo': 'Nome completo',
  'ingresa_nombre': 'Digite seu nome',
  'ingresa_telefono': 'Digite seu telefone',
  'telefono_valido': 'Digite um telefone válido',
  'direccion_opcional': 'Endereço (opcional)',
  'barrio_opcional': 'Bairro (opcional)',
  'guardar_cambios': 'Salvar alterações',
  'informacion_actualizada': 'Informações pessoais atualizadas com sucesso',

  // Pagamentos
  'metodo_pago': 'Método de pagamento',
  'pago_presencial': 'Pagamento presencial',
  'paga_asadero': 'Pague diretamente no restaurante.',
  'pago_qr': 'Pagamento com QR',
  'paga_qr': 'Pague escaneando o código QR.',
  'instruccion_qr': 'Escaneie este código QR para realizar seu pagamento.',
  'qr_no_encontrado': 'Imagem do QR não encontrada.',
  'instruccion_comprobante':
      'Após pagar, selecione uma foto ou captura de tela do comprovante.',
  'seleccionar_comprobante': 'Selecionar comprovante',
  'cambiar_comprobante': 'Alterar comprovante',
  'comprobante_seleccionado': 'Comprovante selecionado',
  'selecciona_comprobante': 'Selecione o comprovante de pagamento',
  'error_seleccionar_imagen': 'Não foi possível selecionar a imagem.',
  'pedido_comprobante_enviado':
      'Pedido registrado e comprovante enviado. O administrador verificará seu pagamento.',
  'pedido_registrado_reintentar':
      'Seu pedido já está registrado. Você pode tentar enviar o comprovante novamente sem criar outro pedido.',
  'reintentar_envio': 'Tentar enviar novamente',
  'error_enviar_comprobante':
      'Não foi possível enviar o comprovante. Tente novamente.',

  // Idioma e sessão
  'selecciona_idioma': 'Selecione seu idioma',
  'cambiar_idioma': 'Alterar idioma',
  'mensaje_error_sesion':
      'Não foi possível verificar a sessão. Tente novamente.',
  'error_registrar_pedido':
      'Não foi possível registrar o pedido. Tente novamente.',
  'error_actualizar_foto': 'Não foi possível atualizar a foto.',
  'error_eliminar_cuenta': 'Não foi possível excluir a conta.',
  'error_actualizar_informacion':
      'Não foi possível atualizar as informações pessoais.',
  'ingresa_correo_contrasena': 'Digite seu e-mail e sua senha.',
  'error_iniciar_sesion':
      'Não foi possível entrar. Verifique seus dados e tente novamente.',
  'error_servidor_dormido': // NUEVO
      'O servidor está acordando. Aguarde um minuto e tente novamente.',
  'error_registro_google': 'Não foi possível concluir o cadastro com o Google.',
};