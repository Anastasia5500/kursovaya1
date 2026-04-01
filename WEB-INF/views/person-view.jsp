<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
            <!DOCTYPE html>
            <html>

            <head>
                <title>Карточка клиента</title>
                <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
            </head>

            <body>
                <div class="container">
                    <h1>📋 Карточка клиента №${person.id}</h1>

                    <div class="card">
                        <div class="card-header">
                            <h2>${person.shifer}</h2>
                            <span class="status-${person.status.id == 1 ? 'active' : 'inactive'}">
                                ${person.status.status}
                            </span>
                        </div>

                        <div class="card-body">
                            <div class="info-row">
                                <span class="label">ИНН:</span>
                                <span class="value">${person.inn}</span>
                            </div>
                            <div class="info-row">
                                <span class="label">Тип клиента:</span>
                                <span class="value">${person.type}</span>
                            </div>
                            <div class="info-row">
                                <span class="label">Вид:</span>
                                <span class="value">${person.veriety.veriety}</span>
                            </div>
                            <div class="info-row">
                                <span class="label">Дата регистрации:</span>
                                <span class="value">
                                    <fmt:formatDate value="${person.data}" pattern="dd.MM.yyyy" />
                                </span>
                            </div>
                        </div>

                        <div class="card-actions">
                            <a href="${pageContext.request.contextPath}/clients?action=edit&id=${person.id}"
                                class="btn-edit">Редактировать</a>
                            <a href="${pageContext.request.contextPath}/clients?action=list" class="btn-cancel">Назад к
                                списку</a>
                        </div>
                    </div>
                </div>
            </body>

            </html>