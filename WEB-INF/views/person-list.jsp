<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Учет клиентов компании</title>
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
            </head>

            <body>
                <div class="container">
                    <h1>🏢 Информационная подсистема учета клиентов</h1>

                    <div class="search-form">
                        <form action="${pageContext.request.contextPath}/clients" method="post">
                            <input type="hidden" name="action" value="search">
                            <select name="criteria">
                                <option value="shifer">Шифр</option>
                                <option value="inn">ИНН</option>
                                <option value="type">Тип клиента</option>
                            </select>
                            <input type="text" name="searchValue" placeholder="Поиск..." value="${searchValue}">
                            <button type="submit">Найти</button>
                            <a href="${pageContext.request.contextPath}/clients?action=list">Показать все</a>
                        </form>
                    </div>

                    <div class="actions">
                        <a href="${pageContext.request.contextPath}/clients?action=add" class="btn-add">+ Добавить
                            клиента</a>
                    </div>

                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>ID</th>
                                <th>Шифр</th>
                                <th>ИНН</th>
                                <th>Тип</th>
                                <th>Вид</th>
                                <th>Статус</th>
                                <th>Дата регистрации</th>
                                <th>Действия</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${empty persons}">
                                    <tr>
                                        <td colspan="8" class="no-data">Клиенты не найдены</td>
                                    </tr>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="p" items="${persons}">
                                        <tr>
                                            <td>${p.id}</td>
                                            <td>${p.shifer}</td>
                                            <td>${p.inn}</td>
                                            <td>${p.type}</td>
                                            <td>${p.veriety.veriety}</td>
                                            <td>
                                                <span class="status-${p.status.id == 1 ? 'active' : 'inactive'}">
                                                    ${p.status.status}
                                                </span>
                                            </td>
                                            <td>
                                                <fmt:formatDate value="${p.data}" pattern="dd.MM.yyyy" />
                                            </td>
                                            <td>
                                                <a
                                                    href="${pageContext.request.contextPath}/clients?action=view&id=${p.id}">👁</a>
                                                <a
                                                    href="${pageContext.request.contextPath}/clients?action=edit&id=${p.id}">✏</a>
                                                <a href="${pageContext.request.contextPath}/clients?action=delete&id=${p.id}"
                                                    onclick="return confirm('Удалить клиента?')">🗑</a>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>

                    <div class="footer">
                        <p>Всего клиентов: ${persons.size()}</p>
                    </div>
                </div>
            </body>

            </html>