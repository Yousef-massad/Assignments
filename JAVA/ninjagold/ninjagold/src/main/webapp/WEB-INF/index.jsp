<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Ninja Gold Game</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 30px; }
        .gold-input { width: 80px; padding: 4px; margin-left: 8px; }
        .places { display: flex; gap: 20px; margin: 30px 0; }
        .place { border: 2px solid #333; width: 170px; padding: 15px; text-align: center; }
        .place h3 { margin-top: 0; }
        .log { border: 2px solid #333; height: 150px; overflow-y: scroll; padding: 10px; }
        .log p { margin: 4px 0; }
        .win { color: green; }
        .lose { color: red; }
    </style>
</head>
<body>

    <div>
        <strong>Your Gold:</strong>
        <input class="gold-input" type="text" value="${gold}" readonly>
    </div>

    <div class="places">

        <form class="place" action="/process_money" method="post">
            <input type="hidden" name="building" value="farm">
            <h3>Farm</h3>
            <p>(earns 10-20 gold)</p>
            <input type="submit" value="Find Gold!">
        </form>

        <form class="place" action="/process_money" method="post">
            <input type="hidden" name="building" value="cave">
            <h3>Cave</h3>
            <p>(earns 5-10 gold)</p>
            <input type="submit" value="Find Gold!">
        </form>

        <form class="place" action="/process_money" method="post">
            <input type="hidden" name="building" value="house">
            <h3>House</h3>
            <p>(earns 2-5 gold)</p>
            <input type="submit" value="Find Gold!">
        </form>

        <form class="place" action="/process_money" method="post">
            <input type="hidden" name="building" value="quest">
            <h3>Quest</h3>
            <p>(earns/takes 0-50 gold)</p>
            <input type="submit" value="Find Gold!">
        </form>

    </div>

    <strong>Activities:</strong>
    <div class="log">
        <c:forEach var="activity" items="${activities}">
            <p class="${activity.win ? 'win' : 'lose'}">${activity.message}</p>
        </c:forEach>
    </div>

</body>
</html>
