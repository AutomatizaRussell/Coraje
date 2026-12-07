-- =====================================================================
-- U41 · El ADMIN puede actuar sobre cualquier ticket
--
-- Hasta aquí el ADMIN heredó de AGENTE (hoy COLABORADOR) las acciones de
-- gestión con alcance PROPIO: solo podía reasignar, responder o escribir
-- notas en los tickets de los que era responsable. Desde el 07-dic-2026, por
-- decisión del usuario, el ADMIN actúa sobre cualquier ticket.
--
-- Solo se amplían las acciones de quien ATIENDE el ticket. Quedan fuera, a
-- propósito, las que son la voz de una persona concreta y no de un gestor:
--   - ticket.crear: PROPIO significa «a nombre propio», no «qué tickets».
--   - ticket.solicitante.comentar y ticket.calificar: la voz de quien radicó.
--   - ticket.aprobacion.responder: solo la persona a quien se pidió aprobar.
--   - ticket.redirigir: el portal está desconectado desde U20.
--
-- Con TOTAL, reasignar ya no se limita a la propia área (reassignTicket).
-- Upsert: una regla que falte se crea; ninguna se borra.
-- =====================================================================

INSERT INTO "app"."permiso_regla" ("rol", "codigo_accion", "alcance")
VALUES
    ('ADMIN', 'ticket.reasignar', 'TOTAL'),
    ('ADMIN', 'ticket.responder', 'TOTAL'),
    ('ADMIN', 'ticket.nota_interna', 'TOTAL'),
    ('ADMIN', 'ticket.notificacion.reenviar', 'TOTAL'),
    ('ADMIN', 'ticket.observador.gestionar', 'TOTAL'),
    ('ADMIN', 'ticket.validacion.solicitar', 'TOTAL')
ON CONFLICT ("rol", "codigo_accion")
DO UPDATE SET "alcance" = EXCLUDED."alcance", "updated_at" = NOW();
