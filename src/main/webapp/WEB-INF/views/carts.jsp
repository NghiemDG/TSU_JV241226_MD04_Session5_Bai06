<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%--
  Created by IntelliJ IDEA.
  User: dogia
  Date: 9/5/2025
  Time: 8:43 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>Giỏ hàng - Cửa hàng điện tử</title>
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      min-height: 100vh;
      padding: 20px;
    }

    .container {
      max-width: 1000px;
      margin: 0 auto;
      background: rgba(255, 255, 255, 0.95);
      border-radius: 20px;
      padding: 30px;
      box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
      backdrop-filter: blur(10px);
      animation: slideUp 0.6s ease-out;
    }

    @keyframes slideUp {
      from {
        opacity: 0;
        transform: translateY(50px);
      }
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }

    .header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 30px;
      flex-wrap: wrap;
      gap: 20px;
    }

    .header-title {
      text-align: left;
    }

    .header-title h1 {
      color: #333;
      font-size: 2.5rem;
      background: linear-gradient(45deg, #667eea, #764ba2);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      margin-bottom: 5px;
    }

    .header-title p {
      color: #666;
      font-size: 1.1rem;
    }

    .back-button {
      background: linear-gradient(45deg, #95a5a6, #7f8c8d);
      color: white;
      padding: 12px 20px;
      border: none;
      border-radius: 20px;
      font-size: 14px;
      font-weight: 600;
      cursor: pointer;
      transition: all 0.3s ease;
      text-decoration: none;
      display: flex;
      align-items: center;
      gap: 8px;
      box-shadow: 0 5px 15px rgba(149, 165, 166, 0.3);
    }

    .back-button:hover {
      transform: translateY(-2px);
      box-shadow: 0 8px 20px rgba(149, 165, 166, 0.4);
    }

    .cart-summary {
      background: linear-gradient(135deg, rgba(102, 126, 234, 0.1), rgba(118, 75, 162, 0.1));
      border-radius: 15px;
      padding: 25px;
      margin-bottom: 30px;
      border: 1px solid rgba(102, 126, 234, 0.2);
    }

    .summary-header {
      font-size: 18px;
      font-weight: 700;
      color: #333;
      margin-bottom: 15px;
      display: flex;
      align-items: center;
      gap: 10px;
    }

    .summary-stats {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
      gap: 15px;
    }

    .stat-item {
      background: white;
      padding: 15px;
      border-radius: 10px;
      text-align: center;
      box-shadow: 0 3px 10px rgba(0, 0, 0, 0.05);
    }

    .stat-number {
      font-size: 1.5rem;
      font-weight: 700;
      color: #667eea;
      display: block;
    }

    .stat-label {
      font-size: 12px;
      color: #666;
      text-transform: uppercase;
      letter-spacing: 0.5px;
      margin-top: 5px;
    }

    .cart-items {
      display: flex;
      flex-direction: column;
      gap: 20px;
      margin-bottom: 30px;
    }

    .cart-item {
      background: white;
      border-radius: 15px;
      padding: 25px;
      box-shadow: 0 8px 25px rgba(0, 0, 0, 0.08);
      transition: all 0.3s ease;
      border: 2px solid transparent;
    }

    .cart-item:hover {
      transform: translateY(-3px);
      box-shadow: 0 15px 35px rgba(0, 0, 0, 0.12);
      border-color: rgba(102, 126, 234, 0.2);
    }

    .item-form {
      display: grid;
      grid-template-columns: 80px 1fr auto auto;
      gap: 20px;
      align-items: center;
    }

    .product-image {
      width: 80px;
      height: 80px;
      background: linear-gradient(135deg, #f5f7fa, #c3cfe2);
      border-radius: 12px;
      display: flex;
      align-items: center;
      justify-content: center;
      font-size: 36px;
    }

    .product-info {
      display: flex;
      flex-direction: column;
      gap: 8px;
    }

    .product-name {
      font-size: 18px;
      font-weight: 700;
      color: #333;
    }

    .product-price {
      font-size: 16px;
      color: #e74c3c;
      font-weight: 600;
    }

    .product-total {
      font-size: 14px;
      color: #666;
    }

    .quantity-controls {
      display: flex;
      flex-direction: column;
      align-items: center;
      gap: 10px;
    }

    .quantity-label {
      font-size: 12px;
      font-weight: 600;
      color: #666;
      text-transform: uppercase;
      letter-spacing: 0.5px;
    }

    .quantity-input-group {
      display: flex;
      align-items: center;
      gap: 5px;
      background: #f8f9fa;
      border-radius: 8px;
      padding: 5px;
    }

    .quantity-btn {
      width: 32px;
      height: 32px;
      border: none;
      border-radius: 6px;
      background: linear-gradient(45deg, #667eea, #764ba2);
      color: white;
      font-size: 16px;
      font-weight: bold;
      cursor: pointer;
      display: flex;
      align-items: center;
      justify-content: center;
      transition: all 0.3s ease;
    }

    .quantity-btn:hover {
      transform: scale(1.1);
      box-shadow: 0 3px 10px rgba(102, 126, 234, 0.3);
    }

    .quantity-input {
      width: 50px;
      height: 32px;
      border: 1px solid #e1e1e1;
      border-radius: 6px;
      text-align: center;
      font-size: 14px;
      font-weight: 600;
      background: white;
    }

    .quantity-input:focus {
      outline: none;
      border-color: #667eea;
      box-shadow: 0 0 8px rgba(102, 126, 234, 0.2);
    }

    .item-actions {
      display: flex;
      flex-direction: column;
      gap: 8px;
      align-items: flex-end;
    }

    .update-btn {
      background: linear-gradient(45deg, #2ecc71, #27ae60);
      color: white;
      border: none;
      padding: 8px 16px;
      border-radius: 20px;
      font-size: 12px;
      font-weight: 600;
      cursor: pointer;
      transition: all 0.3s ease;
      display: flex;
      align-items: center;
      gap: 5px;
      box-shadow: 0 3px 10px rgba(46, 204, 113, 0.3);
    }

    .update-btn:hover {
      transform: translateY(-2px);
      box-shadow: 0 5px 15px rgba(46, 204, 113, 0.4);
    }

    .remove-btn {
      background: linear-gradient(45deg, #e74c3c, #c0392b);
      color: white;
      border: none;
      padding: 8px 16px;
      border-radius: 20px;
      font-size: 12px;
      font-weight: 600;
      cursor: pointer;
      transition: all 0.3s ease;
      display: flex;
      align-items: center;
      gap: 5px;
      box-shadow: 0 3px 10px rgba(231, 76, 60, 0.3);
    }

    .remove-btn:hover {
      transform: translateY(-2px);
      box-shadow: 0 5px 15px rgba(231, 76, 60, 0.4);
    }

    .total-section {
      background: white;
      border-radius: 15px;
      padding: 30px;
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
      border: 3px solid rgba(102, 126, 234, 0.1);
    }

    .total-header {
      font-size: 20px;
      font-weight: 700;
      color: #333;
      margin-bottom: 20px;
      text-align: center;
    }

    .total-breakdown {
      display: flex;
      flex-direction: column;
      gap: 15px;
      margin-bottom: 20px;
    }

    .total-row {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 10px 0;
    }

    .total-row.subtotal {
      border-bottom: 1px solid #e1e1e1;
    }

    .total-row.final {
      border-top: 2px solid #667eea;
      padding-top: 15px;
      font-size: 1.3rem;
      font-weight: 700;
      color: #333;
    }

    .total-label {
      color: #666;
      font-weight: 500;
    }

    .total-value {
      color: #e74c3c;
      font-weight: 600;
    }

    .checkout-actions {
      display: flex;
      gap: 15px;
      justify-content: center;
      flex-wrap: wrap;
    }

    .checkout-btn {
      background: linear-gradient(45deg, #667eea, #764ba2);
      color: white;
      border: none;
      padding: 15px 30px;
      border-radius: 25px;
      font-size: 16px;
      font-weight: 600;
      cursor: pointer;
      transition: all 0.3s ease;
      display: flex;
      align-items: center;
      gap: 10px;
      box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
      position: relative;
      overflow: hidden;
    }

    .checkout-btn::before {
      content: '';
      position: absolute;
      top: 0;
      left: -100%;
      width: 100%;
      height: 100%;
      background: linear-gradient(90deg, transparent, rgba(255,255,255,0.3), transparent);
      transition: left 0.6s;
    }

    .checkout-btn:hover::before {
      left: 100%;
    }

    .checkout-btn:hover {
      transform: translateY(-3px);
      box-shadow: 0 12px 35px rgba(102, 126, 234, 0.4);
    }

    .continue-btn {
      background: transparent;
      color: #667eea;
      border: 2px solid #667eea;
      padding: 15px 30px;
      border-radius: 25px;
      font-size: 16px;
      font-weight: 600;
      cursor: pointer;
      transition: all 0.3s ease;
      display: flex;
      align-items: center;
      gap: 10px;
      text-decoration: none;
    }

    .continue-btn:hover {
      background: #667eea;
      color: white;
      transform: translateY(-3px);
      box-shadow: 0 8px 20px rgba(102, 126, 234, 0.3);
    }

    .empty-cart {
      text-align: center;
      padding: 60px 20px;
      color: #666;
    }

    .empty-cart-icon {
      font-size: 64px;
      margin-bottom: 20px;
      opacity: 0.5;
    }

    .empty-cart h3 {
      font-size: 24px;
      margin-bottom: 10px;
      color: #333;
    }

    .success-message {
      background: linear-gradient(45deg, #2ecc71, #27ae60);
      color: white;
      padding: 15px 20px;
      border-radius: 10px;
      margin-bottom: 20px;
      display: none;
      align-items: center;
      gap: 10px;
      animation: slideDown 0.5s ease-out;
    }

    @keyframes slideDown {
      from {
        opacity: 0;
        transform: translateY(-20px);
      }
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }

    @media (max-width: 768px) {
      .container {
        padding: 20px;
        margin: 10px;
      }

      .header {
        flex-direction: column;
        text-align: center;
      }

      .header-title h1 {
        font-size: 2rem;
      }

      .item-form {
        grid-template-columns: 1fr;
        gap: 15px;
        text-align: center;
      }

      .product-image {
        margin: 0 auto;
      }

      .item-actions {
        align-items: center;
      }

      .checkout-actions {
        flex-direction: column;
        align-items: stretch;
      }

      .summary-stats {
        grid-template-columns: repeat(2, 1fr);
      }
    }
  </style>
</head>
<body>
<div class="container">
  <div class="success-message" id="success-message">
    <span>✅</span>
    <span>Giỏ hàng đã được cập nhật thành công!</span>
  </div>

  <div class="header">
    <div class="header-title">
      <h1>🛒 Giỏ hàng của bạn</h1>
      <p>Xem lại và cập nhật sản phẩm trước khi thanh toán</p>
    </div>
    <a href="/home" class="back-button">
      <span>←</span>
      <span>Tiếp tục mua sắm</span>
    </a>
  </div>

  <div class="cart-items">
    <c:forEach items="${carts}" var="c">
      <c:forEach items="${products}" var="p">
        <c:if test="${p.id == c.productId}">
          <div class="cart-item">
            <form class="item-form" method="post" action="carts/update/${c.productId}">
              <div class="product-info">
                <div class="product-name">${p.productName}</div>
                <div class="product-price">${p.price}₫ / cái</div>
                <div class="product-total">Thành tiền: <strong>${p.price * c.quantity}₫</strong></div>
              </div>
              <div class="quantity-controls">
                <div class="quantity-label">Số lượng</div>
                <div class="quantity-input-group">
                  <input type="number" name="quantity" class="quantity-input" value="${c.quantity}" min="1" max="100">
                </div>
              </div>
              <div class="item-actions">
                <button type="submit" class="update-btn">
                  <span>🔄</span>
                  <span>Cập nhật</span>
                </button>
                <a href="carts/delete/${c.productId}" class="remove-btn">
                  <span>🗑️</span>
                  <span>Xóa</span>
                </a>
              </div>
            </form>
          </div>
        </c:if>
      </c:forEach>
    </c:forEach>




    <div class="total-section">
    <div class="total-header">💰 Chi tiết thanh toán</div>
    <div class="total-breakdown">
      <div class="total-row subtotal">
        <span class="total-label">Tạm tính (${cartCounter}sản phẩm):</span>
        <span class="total-value">${total}₫</span>
      </div>

      <div class="total-row final">
        <span class="total-label">Tổng cộng:</span>
        <span class="total-value">${total}₫</span>
      </div>
    </div>

    <div class="checkout-actions">
      <button class="checkout-btn">
        <span>💳</span>
        <span>Tiến hành thanh toán</span>
      </button>
      <a href="/home" class="continue-btn">
        <span>🛍️</span>
        <span>Tiếp tục mua sắm</span>
      </a>
    </div>
  </div>
</div>
</body>
</html>