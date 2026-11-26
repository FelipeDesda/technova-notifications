const notificationService = require('../src/services/notificationService');

describe('NotificationService', () => {
  beforeEach(() => {
    notificationService.clear();
  });

  describe('create', () => {
    it('deve criar uma notificação com todos os campos', () => {
      const notification = notificationService.create({
        orderId: 'order-001',
        customerEmail: 'teste@email.com',
        type: 'order_created',
        message: 'Pedido criado com sucesso'
      });

      expect(notification).toHaveProperty('id');
      expect(notification.orderId).toBe('order-001');
      expect(notification.customerEmail).toBe('teste@email.com');
      expect(notification.type).toBe('order_created');
      expect(notification.status).toBe('sent');
      expect(notification).toHaveProperty('createdAt');
    });
  });

  describe('getAll', () => {
    it('deve retornar array vazio quando não há notificações', () => {
      const notifications = notificationService.getAll();
      expect(notifications).toEqual([]);
    });

    it('deve retornar todas as notificações criadas', () => {
      notificationService.create({
        orderId: 'order-001',
        customerEmail: 'teste1@email.com',
        type: 'order_created',
        message: 'Pedido 1'
      });

      notificationService.create({
        orderId: 'order-002',
        customerEmail: 'teste2@email.com',
        type: 'order_shipped',
        message: 'Pedido 2'
      });

      const notifications = notificationService.getAll();
      expect(notifications).toHaveLength(2);
    });
  });

  describe('getByOrderId', () => {
    it('deve retornar notificações de um pedido específico', () => {
      notificationService.create({
        orderId: 'order-001',
        customerEmail: 'teste@email.com',
        type: 'order_created',
        message: 'Pedido criado'
      });

      notificationService.create({
        orderId: 'order-001',
        customerEmail: 'teste@email.com',
        type: 'order_shipped',
        message: 'Pedido enviado'
      });

      notificationService.create({
        orderId: 'order-002',
        customerEmail: 'outro@email.com',
        type: 'order_created',
        message: 'Outro pedido'
      });

      const notifications = notificationService.getByOrderId('order-001');
      expect(notifications).toHaveLength(2);
      expect(notifications.every(n => n.orderId === 'order-001')).toBe(true);
    });

    it('deve retornar array vazio para pedido inexistente', () => {
      const notifications = notificationService.getByOrderId('order-999');
      expect(notifications).toEqual([]);
    });
  });

  describe('clear', () => {
    it('deve limpar todas as notificações', () => {
      notificationService.create({
        orderId: 'order-001',
        customerEmail: 'teste@email.com',
        type: 'order_created',
        message: 'Pedido criado'
      });

      expect(notificationService.getAll()).toHaveLength(1);
      
      notificationService.clear();
      
      expect(notificationService.getAll()).toHaveLength(0);
    });
  });
});
