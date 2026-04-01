<%@ page contentType="text/html;charset=UTF-8" language="java" %>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
        <!DOCTYPE html>
        <html>

        <head>
            <title>${person.id != null ? 'Редактировать' : 'Добавить'} клиента</title>
            <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
        </head>

        <body>
            <div class="container">
                <h1>${person.id != null ? '✏️ Редактировать клиента' : '📋 Добавить клиента'}</h1>

                <form action="${pageContext.request.contextPath}/clients" method="post" class="data-form">
                    <input type="hidden" name="action" value="${person.id != null ? 'update' : 'add'}">
                    <c:if test="${person.id != null}">
                        <input type="hidden" name="id" value="${person.id}">
                    </c:if>

                    <div class="form-row">
                        <div class="form-group">
                            <label>Шифр клиента *</label>
                            <input type="text" name="shifer" value="${person.shifer}" required>
                        </div>

                        <div class="form-group">
                            <label>ИНН *</label>
                            <input type="text" name="inn" value="${person.inn}" required>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label>Тип клиента *</label>
                            <select name="type" required>
                                <option value="Физическое" ${person.type=='Физическое' ? 'selected' : '' }>Физическое
                                    лицо</option>
                                <option value="Юридическое" ${person.type=='Юридическое' ? 'selected' : '' }>Юридическое
                                    лицо</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label>Вид клиента *</label>
                            <select name="veriety" required>
                                <option value="">Выберите...</option>
                                <c:forEach var="v" items="${verieties}">
                                    <option value="${v.id}" ${person.veriety !=null && person.veriety.id==v.id
                                        ? 'selected' : '' }>
                                        ${v.veriety}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>

                    <div class="form-row">
                        <div class="form-group">
                            <label>Статус *</label>
                            <select name="status" required>
                                <option value="">Выберите...</option>
                                <c:forEach var="s" items="${statuses}">
                                    <option value="${s.id}" ${person.status !=null && person.status.id==s.id
                                        ? 'selected' : '' }>
                                        ${s.status}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="form-group">
                            <label>Дата регистрации *</label>
                            <input type="date" name="data" value="${person.data != null ? person.data : ''}" required>
                        </div>
                    </div>

                    <div class="form-actions">
                        <button type="submit" class="btn-save">Сохранить</button>
                        <a href="${pageContext.request.contextPath}/clients?action=list" class="btn-cancel">Отмена</a>
                    </div>
                </form>
            </div>
        </body>

        </html>