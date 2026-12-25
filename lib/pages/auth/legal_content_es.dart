// Textos legales en español (España / UE) : política de privacidad, condiciones de uso, aviso legal.
// Basado en legal_content_en.dart, adaptado al RGPD / LOPDGDD (AEPD) e incluyendo el tratamiento por IA (OpenAI).
// ⚠️ Revisión jurídica recomendada antes de publicar.

import 'legal_document_page.dart';

const LegalDoc kPrivacyPolicyEs = LegalDoc(
  subtitle: 'Última actualización: 13 de diciembre de 2026',
  sections: [
    LegalSection('1. Responsable del tratamiento', [
      LegalBlock.p('Los datos personales recogidos a través de la aplicación **LexDay** son tratados por:'),
      LegalBlock.ul([
        '**Empresa**: LexDay SAS (sociedad francesa por acciones simplificada)',
        '**Domicilio social**: 60 rue François 1er, 75008 París, Francia',
        '**Registro mercantil**: RCS Paris 101 652 329',
        '**Contacto**: hello@lexday.fr',
      ]),
      LegalBlock.p('Tratamos los datos personales de conformidad con el Reglamento General de Protección de Datos de la UE (**RGPD**) y, para los usuarios en España, con la Ley Orgánica 3/2018 de Protección de Datos Personales y garantía de los derechos digitales (**LOPDGDD**).'),
    ]),
    LegalSection('2. Datos personales que recogemos', [
      LegalBlock.p('Cuando utilizas LexDay, podemos recoger los siguientes datos.'),
      LegalBlock.h3('2.1 Datos que nos facilitas directamente'),
      LegalBlock.ul([
        'Dirección de correo electrónico',
        'Nombre de usuario / seudónimo',
        'Foto de perfil (opcional)',
        'Contenido que publicas (registros de lectura, anotaciones escritas o de voz, comentarios, reseñas, interacciones)',
      ]),
      LegalBlock.h3('2.2 Datos relativos al uso de la aplicación'),
      LegalBlock.ul([
        'Libros que sigues o guardas (título, autor, ISBN, portada)',
        'Actividad de lectura (sesiones, duraciones, progreso, historial)',
        'Participación en retos, insignias o clasificaciones',
        'Tus preferencias (recordatorios, notificaciones, idioma)',
      ]),
      LegalBlock.h3('2.3 Datos a los que se accede mediante permisos del dispositivo'),
      LegalBlock.p('Con tu permiso expreso, solicitado la primera vez que usas la función correspondiente, la aplicación puede acceder a:'),
      LegalBlock.ul([
        '**Cámara** — para fotografiar portadas, escanear códigos de barras ISBN, fotografiar pasajes o escanear tu estantería. El reconocimiento de texto se realiza en tu dispositivo (Google ML Kit). Cuando usas el escaneo de portadas o de estantería, la imagen se envía a nuestro proveedor de IA (véase la sección 6) para identificar los libros.',
        '**Micrófono** — para grabar anotaciones de voz vinculadas a tu lectura. Las grabaciones se guardan en tu cuenta de LexDay. Si usas la transcripción, el audio se envía a nuestro proveedor de IA (véase la sección 6) para transcribirlo y resumirlo.',
        '**Ubicación** — únicamente para la función de «librerías cercanas». Tu posición GPS no se almacena en nuestros servidores.',
        '**Contactos** — solo si pides invitar o encontrar amigos en LexDay. No se envían datos de contactos sin una acción expresa tuya.',
        '**Fotos / multimedia** — para que puedas elegir una imagen de tu galería o guardar una tarjeta para compartir generada por la aplicación.',
        '**Notificaciones** — para enviarte recordatorios de lectura y notificaciones de la aplicación.',
      ]),
      LegalBlock.h3('2.4 Datos técnicos'),
      LegalBlock.ul([
        'Tipo de dispositivo y sistema operativo',
        'Dirección IP (recogida de forma indirecta)',
        'Identificadores técnicos necesarios para el servicio (token de notificaciones push, identificador anónimo de instalación)',
        'Registros técnicos necesarios para el funcionamiento y la seguridad',
        'Eventos de uso agregados y seudonimizados (pantallas visitadas, funciones utilizadas) para mejorar el producto',
      ]),
      LegalBlock.h3('2.5 Datos de pago'),
      LegalBlock.p('La aplicación ofrece suscripciones de pago. Las transacciones las gestionan exclusivamente Apple (App Store) y Google (Google Play Billing). LexDay no recibe los datos de tu tarjeta ni de tu cuenta bancaria. Nuestro proveedor RevenueCat recibe únicamente un identificador seudónimo de suscripción y su estado (activa, caducada, etc.) para gestionar tu acceso a las funciones premium.'),
    ]),
    LegalSection('3. Para qué usamos tus datos', [
      LegalBlock.p('Usamos los datos personales con las siguientes finalidades:'),
      LegalBlock.ul([
        'Crear y gestionar tu cuenta, incluido el acceso con Apple o Google',
        'Ofrecer las funciones de lectura, anotación y estadísticas',
        'Ofrecer las funciones sociales (interacciones, retos, clasificaciones)',
        'Ofrecer las funciones de inteligencia artificial que decidas usar (recomendaciones de lectura, asistente Muse, ficha de lectura, transcripción de notas de voz, identificación de libros por foto)',
        'Moderar los contenidos públicos (comentarios, nombres de usuario, fotos de perfil), en parte con ayuda de herramientas automatizadas',
        'Gestionar las suscripciones y el acceso premium',
        'Enviar notificaciones push (recordatorios de lectura, comunicaciones del servicio)',
        'Mejorar la experiencia de usuario mediante analítica seudonimizada',
        'Seguridad y prevención de abusos',
        'Comunicaciones relacionadas con el servicio',
      ]),
    ]),
    LegalSection('4. Bases jurídicas', [
      LegalBlock.p('Nos basamos en las siguientes bases jurídicas del artículo 6 del RGPD:'),
      LegalBlock.ul([
        '**Ejecución de un contrato** (crear tu cuenta, hacer funcionar la aplicación, gestionar suscripciones)',
        '**Consentimiento** (acceso a cámara, micrófono, ubicación y contactos; notificaciones push; publicación de contenido público; comunicaciones comerciales opcionales). Puedes retirarlo en cualquier momento.',
        '**Interés legítimo** (seguridad, prevención de abusos, moderación, mejora del servicio mediante analítica seudonimizada), que ponderamos frente a tus derechos y libertades',
      ]),
    ]),
    LegalSection('5. Carácter obligatorio o facultativo de los datos', [
      LegalBlock.ul([
        'Los datos necesarios para crear una cuenta son obligatorios',
        'El resto de los datos (perfil, contenido, permisos del sistema) son facultativos',
        'Rechazar un permiso del sistema no impide usar la aplicación, pero puede desactivar la función correspondiente',
      ]),
    ]),
    LegalSection('6. Con quién compartimos los datos', [
      LegalBlock.p('Los datos son accesibles para el personal autorizado de LexDay SAS. Para prestar el servicio recurrimos a los siguientes encargados del tratamiento, mediante contratos escritos conformes al artículo 28 del RGPD:'),
      LegalBlock.ul([
        '**Supabase** (Supabase Inc., Estados Unidos) — base de datos, autenticación y almacenamiento del contenido de los usuarios. Los datos se alojan en la Unión Europea (región de Fráncfort).',
        '**OpenAI** (OpenAI, L.L.C., Estados Unidos) — funciones de inteligencia artificial y moderación. Según la función que uses, se le envían: tus mensajes al asistente y los datos de lectura necesarios para las recomendaciones; el texto de tus anotaciones para generar fichas de lectura; el audio de tus notas de voz para transcribirlas; las imágenes de portadas o estanterías que escanees; y los comentarios, nombres de usuario y fotos de perfil que se publican, para su moderación automatizada.',
        '**Google Firebase** (Google LLC, Estados Unidos) — notificaciones push (Firebase Cloud Messaging) y servicios de Google asociados.',
        '**RevenueCat** (RevenueCat Inc., Estados Unidos) — gestión de suscripciones y derechos premium.',
        '**PostHog** (PostHog Inc., Estados Unidos) — analítica de producto seudonimizada. Instancia alojada en la Unión Europea.',
        '**Google Sign-In** y **Sign in with Apple** — proveedores de acceso opcionales.',
        '**Resend** (Resend Inc., Estados Unidos) — correos transaccionales (confirmación, restablecimiento de contraseña).',
        '**Google Books API** y **Google Places API** — búsqueda de libros y localización de librerías.',
        '**Notion** (Notion Labs Inc., Estados Unidos) — solo si activas expresamente la integración con Notion (exportación de anotaciones).',
      ]),
      LegalBlock.p('No vendemos datos personales a terceros ni los utilizamos con fines publicitarios.'),
      LegalBlock.p('Cuando interactúas con el asistente Muse o con otras funciones de IA, estás interactuando con un sistema de inteligencia artificial, no con una persona. Las respuestas pueden contener errores.'),
    ]),
    LegalSection('7. Transferencias internacionales', [
      LegalBlock.p('LexDay SAS está establecida en Francia, dentro del Espacio Económico Europeo.'),
      LegalBlock.p('Algunos encargados del tratamiento (OpenAI, Firebase, RevenueCat, PostHog, Resend, Notion) se encuentran en Estados Unidos. Esas transferencias se amparan, según el caso, en:'),
      LegalBlock.ul([
        'las **cláusulas contractuales tipo** de la Comisión Europea; o',
        'el **Marco de Privacidad de Datos UE–EE. UU.** (decisión de adecuación), cuando el proveedor está certificado.',
      ]),
      LegalBlock.p('Siempre que es posible, el alojamiento se configura en regiones europeas (Supabase Fráncfort, PostHog UE).'),
    ]),
    LegalSection('8. Seguridad', [
      LegalBlock.p('Aplicamos medidas técnicas y organizativas para garantizar:'),
      LegalBlock.ul([
        'La confidencialidad (cifrado en tránsito con TLS, control de acceso)',
        'La integridad de los datos',
        'La seguridad de los datos (copias de seguridad periódicas, aislamiento por cuenta)',
      ]),
    ]),
    LegalSection('9. Plazo de conservación', [
      LegalBlock.p('Los datos se conservan:'),
      LegalBlock.ul([
        'Mientras tu cuenta esté activa',
        'Después se suprimen o anonimizan en un plazo de 12 meses desde que eliminas tu cuenta',
      ]),
      LegalBlock.p('Los registros técnicos y los datos de analítica seudonimizada pueden conservarse durante un período más corto (normalmente 13 meses) por motivos de seguridad y mejora del producto.'),
    ]),
    LegalSection('10. Tus derechos', [
      LegalBlock.p('Conforme al **RGPD** tienes derecho a:'),
      LegalBlock.ul([
        'Acceder a tus datos',
        'Rectificar los datos inexactos',
        'Suprimir tus datos',
        'Limitar el tratamiento',
        'Oponerte al tratamiento',
        'Portabilidad de los datos',
        'Retirar tu consentimiento en cualquier momento',
        'No ser objeto de decisiones basadas únicamente en un tratamiento automatizado que produzcan efectos jurídicos significativos sobre ti (LexDay no toma este tipo de decisiones; la moderación automatizada puede ser revisada por una persona si lo solicitas)',
      ]),
      LegalBlock.p('Puedes ejercer estos derechos en cualquier momento escribiendo a hello@lexday.fr. Responderemos en el plazo de un mes. El ejercicio de los derechos es, en principio, gratuito.'),
    ]),
    LegalSection('11. Eliminación de tu cuenta', [
      LegalBlock.p('Puedes eliminar tu cuenta en cualquier momento desde la aplicación (en Ajustes) o poniéndote en contacto con nosotros.'),
      LegalBlock.p('La eliminación conlleva la supresión o anonimización de los datos asociados, salvo que la ley nos obligue a conservarlos.'),
    ]),
    LegalSection('12. Identificadores técnicos y tecnologías similares', [
      LegalBlock.p('La aplicación utiliza los siguientes identificadores técnicos, necesarios para su funcionamiento o para la analítica seudonimizada descrita más arriba:'),
      LegalBlock.ul([
        'Token de notificaciones push (Firebase Cloud Messaging)',
        'Identificador anónimo de instalación para la analítica de producto (PostHog)',
        'Identificador de sesión seguro para la autenticación',
      ]),
      LegalBlock.p('La aplicación no contiene cookies ni rastreadores publicitarios. No se comparten datos con terceros con fines publicitarios.'),
    ]),
    LegalSection('13. Menores', [
      LegalBlock.p('LexDay no está dirigida a menores de 14 años. No recogemos conscientemente datos personales de menores de 14 años. Si crees que un menor nos ha facilitado datos personales, escríbenos a hello@lexday.fr y los suprimiremos.'),
    ]),
    LegalSection('14. Cambios en esta política', [
      LegalBlock.p('Podemos actualizar esta política en cualquier momento. Te informaremos de cualquier cambio importante a través de la aplicación o por correo electrónico.'),
    ]),
    LegalSection('15. Reclamaciones', [
      LegalBlock.p('Si tienes alguna duda, escríbenos primero a hello@lexday.fr para que intentemos resolverla. También tienes derecho a presentar una reclamación ante la autoridad de control:'),
      LegalBlock.ul([
        '**España**: Agencia Española de Protección de Datos (AEPD) — www.aepd.es',
        '**Francia** (autoridad del lugar de nuestro establecimiento): CNIL — www.cnil.fr',
        '**Otro país del EEE**: la autoridad de protección de datos de tu país de residencia',
      ]),
    ]),
  ],
);

const LegalDoc kTermsOfUseEs = LegalDoc(
  subtitle: 'Aplicación LexDay — en vigor desde el 13 de diciembre de 2026',
  sections: [
    LegalSection('1. Objeto', [
      LegalBlock.p('Las presentes Condiciones de Uso (las «Condiciones») regulan el acceso y el uso de la aplicación LexDay (la «Aplicación») por parte de los usuarios («Usuario» o «tú»).'),
      LegalBlock.p('LexDay es una aplicación de club de lectura social que te permite:'),
      LegalBlock.ul([
        'Hacer el seguimiento de tus lecturas,',
        'Compartir tu actividad de lectura,',
        'Interactuar con otros usuarios,',
        'Participar en retos, insignias y clasificaciones.',
      ]),
      LegalBlock.p('Al usar la Aplicación aceptas estas Condiciones íntegramente.'),
    ]),
    LegalSection('2. Editor', [
      LegalBlock.p('La Aplicación está editada por:'),
      LegalBlock.ul([
        'Empresa: LexDay SAS',
        'Forma jurídica: SAS (sociedad por acciones simplificada)',
        'Capital social: 1.000 €',
        'Domicilio social: 60 rue François 1er, 75008 París, Francia',
        'Registro mercantil: RCS Paris 101 652 329',
        'Correo electrónico: hello@lexday.fr',
      ]),
    ]),
    LegalSection('3. Acceso a la Aplicación', [
      LegalBlock.p('La Aplicación está disponible como aplicación móvil y/o interfaz web para cualquier persona con acceso a internet.'),
      LegalBlock.p('Procuramos ofrecer un acceso continuo, pero no garantizamos una disponibilidad permanente.'),
      LegalBlock.p('Podemos:'),
      LegalBlock.ul([
        'Suspender el acceso por tareas de mantenimiento,',
        'Modificar, interrumpir o hacer evolucionar total o parcialmente las funciones.',
      ]),
    ]),
    LegalSection('4. Tu cuenta', [
      LegalBlock.p('Algunas funciones requieren crear una cuenta. Debes tener al menos 14 años para crearla.'),
      LegalBlock.p('Te comprometes a:'),
      LegalBlock.ul([
        'Facilitar información veraz al registrarte,',
        'Mantener tu información actualizada,',
        'Mantener la confidencialidad de tus datos de acceso.',
      ]),
      LegalBlock.p('Se presume que toda actividad realizada desde una cuenta la lleva a cabo su titular.'),
    ]),
    LegalSection('5. Funciones', [
      LegalBlock.p('LexDay te permite, entre otras cosas:'),
      LegalBlock.ul([
        'Registrar tus lecturas,',
        'Seguir tu progreso de lectura,',
        'Publicar actividad o comentarios,',
        'Interactuar con otros miembros de la comunidad,',
        'Participar en retos y clasificaciones,',
        'Usar funciones de inteligencia artificial (asistente Muse, recomendaciones, fichas de lectura, transcripción). Los resultados generados por IA son orientativos y pueden contener errores.',
      ]),
      LegalBlock.p('Podemos modificar las funciones en cualquier momento.'),
    ]),
    LegalSection('6. Suscripciones y pagos', [
      LegalBlock.p('Algunas funciones están disponibles mediante una suscripción de pago (LexDay Premium). Las suscripciones se compran, facturan y gestionan a través de tu cuenta de Apple App Store o Google Play y están sujetas a las condiciones de Apple o Google. Los precios se muestran en tu moneda local antes de suscribirte.'),
      LegalBlock.p('Las suscripciones se renuevan automáticamente hasta que las canceles. Puedes cancelarlas en cualquier momento en los ajustes de suscripciones de App Store o Google Play, al menos 24 horas antes del final del período en curso. Las pruebas gratuitas, cuando se ofrecen, se describen antes de suscribirte.'),
      LegalBlock.p('Los reembolsos los gestionan Apple o Google conforme a sus políticas. Esto no afecta a tus derechos legales como consumidor, incluido, en su caso, el derecho de desistimiento previsto en la normativa de consumidores.'),
    ]),
    LegalSection('7. Tu comportamiento', [
      LegalBlock.p('Te comprometes a comportarte con respeto y lealtad.'),
      LegalBlock.p('No debes:'),
      LegalBlock.ul([
        'Publicar contenido ilícito, difamatorio, abusivo o que incite al odio,',
        'Suplantar la identidad de otra persona,',
        'Hacer un uso de la Aplicación contrario a su finalidad social y cultural,',
        'Perturbar el buen funcionamiento de la Aplicación.',
      ]),
      LegalBlock.p('Podemos suspender o eliminar cualquier cuenta que incumpla estas normas. Puedes denunciar un contenido desde la propia Aplicación o escribiendo a hello@lexday.fr.'),
    ]),
    LegalSection('8. Contenido que publicas', [
      LegalBlock.p('Eres el único responsable del contenido que publicas (texto, comentarios, reseñas, datos de lectura).'),
      LegalBlock.p('Al publicar contenido en LexDay nos concedes una licencia no exclusiva, gratuita y mundial, durante el período de protección legal, para alojar, mostrar y promocionar el contenido en relación con la Aplicación.'),
      LegalBlock.p('Confirmas que dispones de los derechos necesarios sobre el contenido que publicas.'),
    ]),
    LegalSection('9. Responsabilidad', [
      LegalBlock.p('La Aplicación se ofrece «tal cual», en la medida en que la ley lo permita.'),
      LegalBlock.p('Sin perjuicio del párrafo siguiente, no respondemos de:'),
      LegalBlock.ul([
        'Las interrupciones del servicio,',
        'Los errores u omisiones,',
        'Las consecuencias de utilizar información compartida por otros Usuarios.',
      ]),
      LegalBlock.p('Eres el único responsable del uso que hagas de la Aplicación y de tus interacciones con la comunidad.'),
      LegalBlock.p('Nada de lo dispuesto en estas Condiciones excluye o limita nuestra responsabilidad cuando la ley no lo permita, ni afecta a tus derechos legales como consumidor (incluidos los reconocidos por el Texto Refundido de la Ley General para la Defensa de los Consumidores y Usuarios si resides en España).'),
    ]),
    LegalSection('10. Propiedad intelectual', [
      LegalBlock.p('La Aplicación LexDay, incluidos su nombre, interfaz, código, estructura y elementos gráficos, está protegida por la legislación sobre propiedad intelectual.'),
      LegalBlock.p('Queda estrictamente prohibida cualquier reproducción o uso no autorizados.'),
    ]),
    LegalSection('11. Datos personales', [
      LegalBlock.p('Cumplimos la normativa aplicable en materia de protección de datos, en particular el RGPD y la LOPDGDD.'),
      LegalBlock.p('La forma en que recogemos y tratamos los datos se explica en nuestra Política de Privacidad, disponible en la Aplicación.'),
    ]),
    LegalSection('12. Duración y terminación', [
      LegalBlock.p('Estas Condiciones se aplican por tiempo indefinido.'),
      LegalBlock.p('Puedes eliminar tu cuenta en cualquier momento.'),
      LegalBlock.p('Podemos suspender o eliminar una cuenta si se incumplen estas Condiciones.'),
    ]),
    LegalSection('13. Modificación de las Condiciones', [
      LegalBlock.p('Podemos modificar estas Condiciones en cualquier momento. Las nuevas versiones se aplican desde su publicación; te informaremos de los cambios importantes a través de la Aplicación o por correo electrónico.'),
    ]),
    LegalSection('14. Legislación aplicable y jurisdicción', [
      LegalBlock.p('Estas Condiciones se rigen por la ley francesa.'),
      LegalBlock.p('Si eres consumidor, esto no te priva de la protección que te otorgan las disposiciones imperativas de consumo del país en el que resides. Si resides en España, puedes acudir a los juzgados y tribunales de tu domicilio; en los demás casos, y a falta de solución amistosa, serán competentes los tribunales del lugar de nuestro domicilio social.'),
    ]),
    LegalSection('15. Contacto', [
      LegalBlock.p('Para cualquier consulta sobre estas Condiciones: hello@lexday.fr'),
    ]),
  ],
);

const LegalDoc kLegalNoticeEs = LegalDoc(
  subtitle: 'Última actualización: 13 de diciembre de 2026',
  sections: [
    LegalSection('Editor de la aplicación', [
      LegalBlock.ul([
        'Denominación social: LexDay SAS',
        'Forma jurídica: SAS (sociedad por acciones simplificada)',
        'Capital social: 1.000 €',
        'Domicilio social: 60 rue François 1er, 75008 París, Francia',
        'Registro mercantil: RCS Paris – 101 652 329',
        'Correo electrónico de contacto: hello@lexday.fr',
      ]),
    ]),
    LegalSection('Alojamiento', [
      LegalBlock.p('Alojamiento del sitio web: Vercel Inc., 440 N Barranca Avenue #4133, Covina, CA 91723, Estados Unidos — privacy@vercel.com'),
      LegalBlock.p('Alojamiento de los datos de la aplicación: Supabase Inc. (datos alojados en la Unión Europea, región de Fráncfort) — support@supabase.io'),
      LegalBlock.p('La lista completa de proveedores que tratan datos personales figura en nuestra Política de Privacidad.'),
    ]),
    LegalSection('Propiedad intelectual', [
      LegalBlock.p('Toda la aplicación LexDay, incluidos textos, gráficos, logotipos, interfaces, funciones y código fuente, está protegida por la legislación sobre propiedad intelectual.'),
      LegalBlock.p('Queda estrictamente prohibida cualquier reproducción, representación, modificación o utilización, total o parcial, sin autorización previa.'),
    ]),
    LegalSection('Datos personales', [
      LegalBlock.p('Los datos personales de los usuarios se tratan conforme a la normativa aplicable, en particular el RGPD y la LOPDGDD.'),
      LegalBlock.p('La forma en que recogemos y tratamos los datos se explica en nuestra Política de Privacidad, disponible en la aplicación.'),
    ]),
    LegalSection('Responsabilidad', [
      LegalBlock.p('Ponemos el cuidado razonable para que la información publicada a través de la aplicación LexDay sea exacta y esté actualizada. No respondemos de errores, omisiones o indisponibilidades temporales del servicio, salvo que la ley no permita excluir la responsabilidad.'),
    ]),
    LegalSection('Legislación aplicable', [
      LegalBlock.p('Este aviso legal se rige por la ley francesa, sin perjuicio de las disposiciones imperativas de protección de los consumidores del país en el que resides.'),
    ]),
  ],
);
